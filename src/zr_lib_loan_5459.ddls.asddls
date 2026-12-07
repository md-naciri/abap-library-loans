@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_LIB_LOAN_5459
  as select from zlib_loan_5459 as Loan
  association [0..1] to ZR_LIB_BOOK_5459 as _Book on $projection.BookUUID = _Book.BookUUID
{
  key loan_uuid             as LoanUUID,
      book_uuid             as BookUUID,
      borrower_name         as BorrowerName,
      loan_date             as LoanDate,
      due_date              as DueDate,
      return_date           as ReturnDate,
      status                as Status,
      @Semantics.user.createdBy: true
      local_created_by      as LocalCreatedBy,
      @Semantics.systemDateTime.createdAt: true
      local_created_at      as LocalCreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      _Book
}
