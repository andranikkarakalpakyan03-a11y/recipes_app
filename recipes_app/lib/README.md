
# Recipes App

Recipes App-y Flutter havelvats e, vori mijոցov kareli e ditel ev voronel baghadratomser, avelacnel sirелineri mej ev usumnasirel dranq։

Tvyalnery stanum enq DummyJSON API-ic։

## Ogtagortsvats texnologianer

- Dart
- Flutter
- Provider
- HTTP
- REST API
- Future
- Async / Await
- FutureBuilder
- JSON
- Hero Animation
- SliverAppBar

## Provider

Provider-y ogtagortsvum e havelvatsi State-y karavarelu hamar։

FavoritesProvider-y pahum e sirеli baghadratomseri ID-ները Set<int>-um։

toggle()-y avelacnum kam heracnum e ID-n, isk notifyListeners()-y texekacnum e UI-in popoxutyan masin։

## watch, read ev select

watch-y hetևum e Provider-i popoxutyunnerin։

read-y stanum e Provider-y aranc hetևelu։

select-y hetևum e miayn yndrvats tvyali popoxutyany։

## HTTP-i ashxatanqy

1. http.get()-y harcum e ugharkum serverin։
2. await-y spasum e patasxanin։
3. statusCode-y stugum e serveri patasxany։
4. jsonDecode()-y JSON-y dardznum e Dart tvyalner։
5. Recipe.fromJson()-y steghtsum e Recipe obyektner։
6. ListView kam GridView-y cucadrum e baghadratomseri kartanery ekranin։

## Error Handling

Ete internet chka, arajanum e NoInternetException։

Ete server-y 10 vayrkyanum chi patasxanum, arajanum e ServerTimeoutException։

404-i depqum arajanum e RecipeNotFoundException։

500 ev ayl serverayin sxalneri depqum arajanum e ServerException։

ErrorView-y stanum e sxaly ev cucadrum hamapatasxan texekutyuny ev Krkin pordzel kotaky։

## Favorites

Erb sexmum em sirti vra, toggle()-y poxum e Set-i tvyalnery։

notifyListeners()-y texekacnum e Provider-in hetևogh Widget-nerin։

Selector-y verakarucum e miayn ayn karty, vori favorite vijaky poxvel e։

## Navigation

NavigationBar-y uni erku ej՝ Bagadratomser ev Sireliner։

IndexedStack-y pahum e erku ejery, vor tabery poxeluc tvyalnery noric chbernvеn։

## Animations

AnimatedScale-y animacnum e sirti chapը։

Hero-y animacvats ancum e steghtsum kartic Details ej։

SliverAppBar-y scroll-i zhamanak poxum e verևi nkari chapը։

## Inchու sirеlinery korchum en app-y pakeluc

FavoritesProvider-y tvyalnery pahum e miayn RAM-um։ App-y pakeluc State-y korchum e։ Hաջորդ տարբերակում կարելի է օգտագործել local storage։

## Havelvatsi hnaravorutyunner

- Bagadratomseri cucak։
- Voronum։
- Sirеliner։
- GridView kartaner։
- Pull to Refresh։
- Details ej։
- Hero animation։
- SliverAppBar։
- Error handling։
