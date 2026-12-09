@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Available copies per book'
define view entity ZI_LIB_BOOK_AVAIL_5459
  as select from zlib_book_5459 as Book
    left outer join ZI_LIB_OPEN_LOANS_5459 as OpenLoans
      on OpenLoans.BookUUID = Book.book_uuid
{
  key Book.book_uuid                                    as BookUUID,
      Book.copies - coalesce( OpenLoans.OpenLoans, 0 ) as AvailableCopies
}
