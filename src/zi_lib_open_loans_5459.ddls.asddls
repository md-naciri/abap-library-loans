@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Open loans per book'
define view entity ZI_LIB_OPEN_LOANS_5459
  as select from zlib_loan_5459
{
  key book_uuid as BookUUID,
      count(*)  as OpenLoans
}
where status <> 'RETURNED'
group by book_uuid
