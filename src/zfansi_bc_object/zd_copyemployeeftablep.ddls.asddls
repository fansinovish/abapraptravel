@EndUserText.label: 'Copy Employee Table'
define abstract entity ZD_CopyEmployeeFTableP
{
  @EndUserText.label: 'New Employee No'
  @UI.defaultValue: #( 'ELEMENT_OF_REFERENCED_ENTITY: EmployeeId' )
  EmployeeId : ZFEMPLOYEE_ID;
}
