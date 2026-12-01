Recipes App

Ays havelvacy cucadrum e baxadratomseri cucak ogtagorcelov asinxron cragravorum ev FutureBuilder:

1)
Future y da xostum e, vor inch-vor arjeq kam sxal hasaneli kdarna apagayum: Ayn ogtagorcvum e aynpisi gorcoxutyunneri hamar, voronq jamanak en pahanjum (orinak serveric tvyal bernely) vorpeszi havelvaci ekrany chsari u chkaxi
await y kangnecnum e tvyal async funkciayi katarumy aynqan jamanak minchev Future y avartvi ev veradardzni ir ardyunqy da ognum e asinxron kody grel sovorakan hajordakan kodi nman:

2)Inchu e Future y initState um voch te build um
Flutter um build() metody karox e kanchvel shat hachax (orinak erb sexmum enq ChoiceChip filtry ev ashxatum e setState()y)
Ete fetchRecipes() y dneinq build() i mej  amen angam filtry poxelis kam ekrany tarmecnelis noric 2 vayrkyan harcum kuxarkver spinner kpttvr ev noric sxali havanakanutyun karajanar Isk initState()y ashxatum e yndameny mek angam ekrany stexcvelis

3)Inchpes e ashxatum <<Krkin porzel>> kochaky
Erb harcumy dzaxoxvum e (snapshot.hasError), ekranin haytnvum e <<Krkin porzel>> kochaky:
Ayn sexmelis kanchvum e _reloadRecipes() metody vory setState() i nersum noric kanchum e _repository.fetchRecipes() ev nor stacvac Future y veragrum e _recipesFuture popoxakanin
setState() y stipum e FutureBuilder in noric ashxatel ays nor Future i het skzbum cuyc talov  spinner y apa tvyalnery kam nor sxaly
