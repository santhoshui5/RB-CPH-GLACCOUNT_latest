// const cds = require('@sap/cds')

// const REMOTE_ENTITY = 'GL_Acc'

// module.exports = async function (srv) {

//   const remote = await cds.connect.to('RB4HCPH_SD_PR_GL_ACT')

//   srv.on('READ', 'GLAccounts', async (req) => {

//     // OBJECT PAGE (key lookup)
//     if (req.params?.length) {

//       const {
//         Logical_System,
//         Country,
//         CompanyCode,
//         GL_Acc
//       } = req.params[0]

//       return remote.send({
//         method: 'GET',
//         query: `/${REMOTE_ENTITY}(ProcurementHubSourceSystem='${Logical_System}',country_key='${Country}',ProcmtHubCompanyCode='${CompanyCode}',SAKNR='${GL_Acc}')`
//       })
//     }

//     // LIST PAGE
//     return remote.run(req.query)

//   })

// }


const cds = require('@sap/cds')
const { message } = require('@sap/cds/lib/log/cds-error')

const REMOTE_ENTITY = 'GL_Acc'

module.exports = async function (srv) {

  const remote = await cds.connect.to('RB4HCPH_SD_PR_GL_ACT')

  srv.on('READ', 'GLAccounts', async (req) => {

    try {
      // OBJECT PAGE
      if (req.params?.length) {

        const {
          Logical_System,
          Country,
          CompanyCode,
          GL_Acc
        } = req.params[0]

        const result = await remote.send({
          method: 'GET',
          query: `/${REMOTE_ENTITY}(ProcurementHubSourceSystem='${Logical_System}',country_key='${Country}',ProcmtHubCompanyCode='${CompanyCode}',SAKNR='${GL_Acc}')`
        })

        // 🔥 Map remote response → CAP projection fields
        return {
          Logical_System: result.ProcurementHubSourceSystem,
          Country: result.country_key,
          CompanyCode: result.ProcmtHubCompanyCode,
          GL_Acc: result.SAKNR,
          Position: result.NUMBER_INT,
          Accounting_line: result.ACC_INT,
          Acc_Assignment_Cat: result.ACC_CAT,
          CO_Object: result.ACC_OBJECT,
          MaterialGroup: result.matgrp,
          NetPrice: result.net_price,
          Currency: result.currency,
          Activation: result.activation_sign,
          UsageIndicator: result.usage_ind,
          Activity: result.Activity,
          GL_ShortText: result.GLACCTXT,
          GL_LongText: result.GLACCTXTL,
          SelectionTextBonaparte: result.TEXT_CATEGORY,
          SelectionTextNoBonaparte: result.SEL_TEXT_NO
        }

      }

      // LIST PAGE
      // return remote.run(req.query)

      // Extract value array from response
      const result = await remote.run(req.query)
      const records = Array.isArray(result) ? result : (result?.value ?? [])

      // Return only the first record as a single-element array
      return records.slice(0, 1)
    } catch (error) {

      console.error('Remote service error:', error)

      const message =
        error?.response?.data?.error?.message?.value ||
        error?.response?.data?.error?.message ||
        error?.message ||
        'Error while fetching G/L Account data'

      return req.reject(400, message)
    }
  })

  const remoteVH = await cds.connect.to('RB4HCPH_SD_GL_MAP_SYS')
  srv.on('READ', 'ConnectedSystems', async (req) => {

    // S/4 CDS view already enforces WHERE active = 'X'
    // Just delegate the query as-is (includes $select, $orderby, $top from F4 dialog)
    const result = await remoteVH.run(req.query)
    return Array.isArray(result) ? result : (result?.value ?? [])

  })
}