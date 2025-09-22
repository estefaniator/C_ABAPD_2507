@Metadata.allowExtensions: true
@EndUserText.label: '###GENERATED Core Data Service Entity'
@AccessControl.authorizationCheck: #CHECK
@ObjectModel.sapObjectNodeType.name: 'ZActualizar_vuelos000'
 
define root view entity Z16_C_Flight
  provider contract transactional_query
  as projection on Z16_R_Flight
{
  key CarrierId,
  key ConnectionId,
  key FlightDate,
  Price,
  @Semantics.currencyCode: true
  @Consumption.valueHelpDefinition: 
  [{ entity.name: 'I_CurrencyStdVH',
   entity.element: 'Currency' }]
  CurrencyCode,
  PlaneTypeId,
  LocalCreatedBy,
  LocalCreatedAt,
  LocalLastChangedBy,
  LocalLastChangedAt,
  LastChangedAt
 
}
