@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_LIB_BOOK_5459
  provider contract transactional_query
  as projection on ZR_LIB_BOOK_5459
  association [1..1] to ZR_LIB_BOOK_5459 as _BaseEntity on $projection.BookUUID = _BaseEntity.BookUUID
{
  key BookUUID,
      Title,
      Author,
      Isbn,
      Category,
      PublicationYear,
      Copies,
      @Semantics: {
        user.createdBy: true
      }
      _Availability.AvailableCopies as AvailableCopies,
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
