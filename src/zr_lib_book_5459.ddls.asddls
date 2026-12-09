@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_LIB_BOOK_5459
  as select from zlib_book_5459 as Book
  association [0..1] to ZI_LIB_BOOK_AVAIL_5459 as _Availability on $projection.BookUUID = _Availability.BookUUID
{
  key book_uuid             as BookUUID,
      title                 as Title,
      author                as Author,
      isbn                  as Isbn,
      category              as Category,
      publication_year      as PublicationYear,
      copies                as Copies,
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
      _Availability
}
