@EndUserText.label: 'Employee Table'
@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
define view entity ZI_EmployeeFTable
  as select from ZBC_EMPLOYEE_F
  association to parent ZI_EmployeeFTable_S as _EmployeeFTableAll on $projection.SingletonID = _EmployeeFTableAll.SingletonID
{
  key EMPLOYEE_ID as EmployeeId,
  FIRST_NAME as FirstName,
  LAST_NAME as LastName,
  DEPARTMENT as Department,
  JOINING_DATE as JoiningDate,
  IS_ACTIVE as IsActive,
  CHANGED_BY as ChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  @Consumption.hidden: true
  LOCAL_LAST_CHANGED_AT as LocalLastChangedAt,
  @Semantics.systemDateTime.lastChangedAt: true
  CHANGED_AT as ChangedAt,
  @Consumption.hidden: true
  1 as SingletonID,
  _EmployeeFTableAll
}
