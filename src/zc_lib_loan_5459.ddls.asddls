@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_LIB_LOAN_5459
  provider contract transactional_query
  as projection on ZR_LIB_LOAN_5459
  association [1..1] to ZR_LIB_LOAN_5459 as _BaseEntity on $projection.LoanUUID = _BaseEntity.LoanUUID
{
  key     LoanUUID,
          @ObjectModel.text.element: [ 'BookTitle' ]
          @Consumption.valueHelpDefinition: [ { entity: { name:    'ZI_LIB_BOOK_VH_5459',
                                                          element: 'BookUUID' } } ]
          BookUUID,
          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_LIB_LOAN_VIRT_5459'
  virtual DaysLate      : abap.int4,

          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_LIB_LOAN_VIRT_5459'
  virtual Fine          : abap.dec( 15, 2 ),

          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_LIB_LOAN_VIRT_5459'
  virtual CurrentStatus : abap.char( 10 ),
          _Book.Title as BookTitle,
          BorrowerName,
          LoanDate,
          DueDate,
          ReturnDate,
          Status,
          @Semantics: {
            user.createdBy: true
          }
          LocalCreatedBy,
          @Semantics: {
            systemDateTime.createdAt: true
          }
          LocalCreatedAt,
          @Semantics: {
            user.localInstanceLastChangedBy: true
          }
          LocalLastChangedBy,
          @Semantics: {
            systemDateTime.localInstanceLastChangedAt: true
          }
          LocalLastChangedAt,
          @Semantics: {
            systemDateTime.lastChangedAt: true
          }
          LastChangedAt,
          _BaseEntity
}
