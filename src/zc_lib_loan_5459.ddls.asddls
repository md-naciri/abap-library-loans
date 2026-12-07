@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_LIB_LOAN_5459
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_LIB_LOAN_5459
  association [1..1] to ZR_LIB_LOAN_5459 as _BaseEntity on $projection.LOANUUID = _BaseEntity.LOANUUID
{
  key LoanUUID,
  BookUUID,
  BorrowerName,
  LoanDate,
  DueDate,
  ReturnDate,
  Status,
  @Semantics: {
    User.Createdby: true
  }
  LocalCreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  LocalCreatedAt,
  @Semantics: {
    User.Localinstancelastchangedby: true
  }
  LocalLastChangedBy,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  _BaseEntity
}
