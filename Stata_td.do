*Création de l'envioronnement de travail
mkdir"C:\Users\hp\Documents\STATA"
mkdir"C:\Users\hp\Documents\STATA\Graphiques"
mkdir"C:\Users\hp\Documents\STATA\Dofiles"
mkdir"C:\Users\hp\Documents\STATA\Resultats"
mkdir"C:\Users\hp\Documents\STATA\Donnees"
*Définir le répertoire de travail
cd "C:\Users\hp\Documents\STATA\Donnees"

* Vérifier le répertoire courant
pwd
*Création fichier Résultat
log using "C:\Users\hp\Documents\STATA\Resultats_TD"

*2.1. Importation
import excel using "Base123456", sheet("Feuille5") firstrow clear
save "Feuille5.dta", replace

*2.2. Chargement 
* Méthode 1 : Chemin absolu
use "`Donnees'Base6", clear
* Méthode 2 : Chemin relatif
use "Base6", clear
* Méthode 3 et 4 : Interface graphique (à faire manuellement)
* 3. Double-clic sur le fichier
* 4. File > Open

*2.3. Overview 
* Méthode 1 : Browse (visualisation)
browse
* Méthode 2 : Edit (édition)
edit
* Méthode 3 : List (affichage console)
list in 1/5
* Description de la base
describe
* Afficher la 20ième ligne
list in 20
* Afficher les 10 premières lignes
list in 1/10
* Afficher les 3 dernières variables
describe note2 alcool N
* Supprimer la colonne vide N
capture drop N

*2.4. Exportation/Sauvegarde 
export excel BASE6, replace


*3. APUREMENT DES DONNEES
 *3.1. Collecte des données 
 *3.1.1. Scénario 1 : Cas de la fusion des bases de données
* Charger et trier la base Se
use "se", clear
sort identifiant
save, replace
* Charger et trier la base Ba
use "Ba", clear
sort identifiant
save, replace
* Fusionner les deux bases sur l'identifiant
merge 1:1 identifiant using "se"
* Supprimer la variable _merge
drop _merge
* Sauvegarder la base fusionnée
save "BaseFusion", replace

*3.1.2. Scénario 2 : Cas de la concaténation des bases de données 
* Préparation de Base1
use "Base1", clear
destring sexe age tabac experience, replace
save, replace
* Préparation de Base2
use "Base2", clear
destring identifiant, replace
capture rename nivo niveau
save, replace
* Préparation de Base3
use "Base3", clear
destring identifiant, replace
capture rename note note1
save, replace
* Préparation de Base4
use "Base4", clear
save, replace
* Préparation de Base5
use "Base5", clear
save, replace
* Préparation de Base6
use "Base6", clear
capture drop N
save, replace
* Concaténation
use "Base1.dta", clear
append using "Base2" "Base3" "Base4.dta" "Base5" "Base6"
sort identifiant
save "BaseConcat", replace

*3.2. GESTION DES DOUBLONS
*Détection des doublons
duplicates report identifiant
*Création d'une variable indicatrice de doublon
by identifiant: gen doublon = cond(_N==1, 0, _n)
*Vérification des doublons
tab doublon
*Comptage et suppression des doublons
display as result "Suppression des doublons..."
count if doublon > 1
local nb_doublons = r(N)
drop if doublon > 1
drop doublon
display as result "Nombre de doublons supprimés : `nb_doublons'"
*Suppression des observations sans identifiant
display as result "Suppression des observations sans identifiant..."
count if identifiant == .
local nb_sans_id = r(N)
drop if identifiant == .
display as result "Nombre d'observations sans identifiant supprimées : `nb_sans_id'"
*Vérification finale de la base nettoyée
count
display as result "Nombre d'observations après nettoyage : " r(N)

*3.3. Gestion des données manquantes & valeurs extrêmes
* Valeurs manquantes - Age
tab age, missing
summarize age, detail
replace age = r(p50) if age == .
display as result "Valeurs manquantes de 'age' remplacées par la médiane : " r(p50)

* Valeurs extrêmes - Age
graph box age
graph export "C:\Users\hp\Documents\STATA\Graphiques\Graphiquesboxplot_age_avant_traitement.png", replace
replace age = . if age > 16
summarize age, detail
replace age = r(p50) if age == .
graph box age
graph export "C:\Users\hp\Documents\STATA\Graphiques\boxplot_age_apres_traitement.png", replace
display as result "Valeurs extrêmes de 'age' (>16) traitées"

* Valeurs extrêmes - Note2
graph box note2
graph export "C:\Users\hp\Documents\STATA\Graphiques\boxplot_note2.png", replace

* Valeurs extrêmes - Activité
graph box activite
graph export "C:\Users\hp\Documents\STATA\Graphiques\boxplot_activite_avant_traitement.png", replace
replace activite = . if activite > 61.98546
summarize activite, detail
replace activite = r(p50) if activite == .
graph box activite
graph export "C:\Users\hp\Documents\STATA\Graphiques\boxplot_activite_apres_traitement.png", replace
display as result "Valeurs extrêmes de 'activite' traitées"

* Valeurs aberrantes - Tabac
replace tabac = 0 if tabac == 8
display as result "Valeurs aberrantes de 'tabac' (=8) remplacées par 0"


/*
----------------------- Résumé du cours -----------------------
1- Syntaxe d'une commande STATA

[prefix] command [varlist] [if] [in] [kleigth] [, options]

2- Commandes

pwd   : afficher le chemin d'accès du dossier courant
dir   : afficher le contenu d'un dossier
cd    : changer le dossier de travail
mkdir : créer un dossier
browse, edit, list : parcourir une base
describe, codebook : 

3- Ouvrir une base de données
- Copier - Gliser
- Par interface cliquable
- Par commande (chemin absolu/chemin relatif)

*/

* 1. Création de l'environnement de variables

local BASE_DIR = "C:\Users\Alex Lionel\Desktop\ISE\COURS\Semestre 4\Logiciels statistiques STATA & SPSS\Séance 2\"
local DATAS_DIR = "`BASE_DIR'datas\"
local RESULTS_DIR = "`BASE_DIR'results\"
local DOFILES_DIR = "`BASE_DIR'dofiles\"
local GRAPHICS_DIR = "`BASE_DIR'graphics\"

capture {
	mkdir "`BASE_DIR'"
	mkdir "`DATAS_DIR'"
	mkdir "`RESULTS_DIR'"
	mkdir "`DOFILES_DIR'"
	mkdir "`GRAPHICS_DIR'"
}

cd "`DATAS_DIR'"


log using "`RESULTS_DIR'result.smcl", replace

* 2. TD

* 2.1. Importation

import excel using Base123456, sheet("Feuille5") firstrow clear

* import spss using Base1, clear

save Feuille5, replace

* 2.2. Chargement

use Base6, clear

* 2.3. Overview

* describe
* list in 20
* browse in 1/10
* br alcool note2 N
capture{
	drop N
}

* 2.4. Exportation/Sauvegarde
export excel BASE6, replace

* 3. Appurement des données
* 3.1. Collecte des données
* 3.1.1. Cas de la fusion des bases de données

use se, clear
sort identifiant
save, replace

use Ba, clear
sort identifiant
save, replace

merge 1:1 identifiant using se
* order note1, before(note2)
drop _merge

save BaseFusion, replace

* 3.1.2. Cas de la concaténation

use Base1, clear
destring sexe age tabac experience, replace
save, replace

use Base2, clear
destring identifiant, replace
capture{
	rename nivo niveau
}
save, replace

use Base3, clear
destring identifiant, replace
capture{
	rename note note1
}
save, replace

use Base4, clear
save, replace

use Base5, clear
save, replace

use Base6, clear
capture{
	drop N
}
save, replace

use Base1, clear
append using Base2 Base3 Base4 Base5 Base6
sort identifiant
save BaseConcat, replace

* 3.2. Gestion des doublons
* duplicates report identifiant
by identifiant: gen doublon = cond(_N==1,0,_n)
drop if doublon > 1
drop doublon
* duplicates drop identifiant, force
br if identifiant == .
drop if identifiant == .

* 3.3. Gestion des valeurs manquantes & valeurs extrêmes

* tab age, missing
summarize age, detail
replace age = r(p50) if age == .

* tab note1, missing
summarize note1, detail
replace note1 = r(p50) if note1 == .

* Valeurs abberantes age
* graph box age
replace age = . if age > 16
summarize age, detail
replace age = r(p50) if age == .

* Valeurs abberantes note1
* graph box note1
replace note1 = . if note1 > 19.5
summarize note1, detail
replace note1 = r(p50) if note1 == .

* Valeurs abberantes note2
* graph box note2

* Valeurs abberantes activite
* graph box activite
replace activite = . if activite > 61.98546
summarize activite, detail
replace activite = r(p50) if activite == .

* Valeurs abberantes tabac
replace tabac = 0 if tabac == 8

* 3.4. Encodage des variables, attribution des labels et des étiquettes

* Sexe
count if missing(sexe) 
capture label drop sexe
label define sexe 0 "garçon"
label define sexe 1 "fille", add
label value sexe sexe
recode sexe (0=1 "garçon") (1=2 "fille"), gen(sexe_chart) label(sexe_chart)
drop sexe
rename sexe_chart sexe
label variable sexe "Sexe de l'élève"

* Age
count if missing(age)
label variable age "Age de l'élève en année révolue"
recode age (10/12=0 "Moins de 13 ans") (13/16=1 "Plus de 13 ans"), gen(classe_age) label(classe_age)
recode classe_age (0=1 "Moins de 13 ans") (1=2 "Plus de 13 ans"), gen(classe_age_chart) label(classe_age_chart)
drop classe_age
rename classe_age_chart classe_age
label variable classe_age "Classe d'âge de l'élève" 

* Classe
count if missing(classe)
capture label drop classe
label define classe 3 "Troisième" 4 "Quatrième" 5 "Cinquième" 6 "Sixième"
label value classe classe
label variable classe "Classe que fait actuellement l'élève"

* Niveau
count if missing(niveau)
capture label drop niveau
label define niveau 1 "Défavorisé" 2 "Intermédiaire" 3 "Favorisé"
label value niveau niveau
label variable niveau "Niveau social des parents de l'élève"

* Situation
count if missing(situation)
capture label drop situation
label define situation 1 "Nucléaire" 2 "Recompensée" 3 "Monoparentale"
label value situation situation
label variable situation  "Situation familliale de l'élève"

* Activité
count if missing(activite)
label variable activite "Nombre d'heure de sport par mois effectué par l'élève"

*Tabac
count if missing(tabac)
capture label drop tabac
label define tabac 0 "Non fumeur" 1 "Fumeur"
label value tabac tabac
recode tabac (0=1 "Non fumeur") (1=2 "Fumeur"), gen(tabac_chart) label(tabac_chart)
drop tabac
rename tabac_chart tabac
label variable tabac "Tabagisme quotidien de l'élève"


*Experience
count if missing(experience)
capture label drop experience
label define experience 0 "Oui" 1 "Aucune"
label value experience experience
recode experience (0=1 "Oui") (1=2 "Aucune"), gen(experience_chart) label(experience_chart)
drop experience
rename experience_chart experience
label variable experience "Expérimentation des boissons alcoolisées par l'élève"

*Ivresse
count if missing(ivresse)
capture label drop ivresse
label define ivresse 0 "Oui" 1 "Jamais"
label value ivresse ivresse
recode ivresse (0=1 "Oui") (1=2 "Jamais"), gen(ivresse_chart) label(ivresse_chart)
drop ivresse
rename ivresse_chart ivresse
label variable ivresse "L'élève a t-il déjà été ivre au cours de sa vie?"

*Alcool

count if missing(alcool)
encode alcool, gen(Alcool1)
recode Alcool (1=0 "Moins de 10 usages") (2=1 "Plus de 10 usages"), gen(Alcool2) label(Alcool2)
drop alcool Alcool1
rename Alcool2 alcool
label variable alcool "Fréquence d'usage d'alcool par l'élève le mois précédent l'enquête"

* Note1
count if missing(note1)
label variable note1 "Moyenne générale en fin d'année précédente"

* Note2
count if missing(note2)
label variable note2 "Moyenne générale de l'année en cours"

* Différence de notes
gen note = note1 - note2
count if missing(note)
label variable note "Ecart de moyenne"

* Réorganiser les variables

order identifiant age classe_age niveau situation activite tabac experience ivresse alcool note1 note2 note

* tab situation, gen(situation)

save, replace

/*------------------------------------------------------------------------------
SECTION 4 : STATISTIQUES DESCRIPTIVES UNIVARIÉES
------------------------------------------------------------------------------*/
use "BaseConcat.dta", clear

* 4.1. Variables qualitatives
* Ouvrir la base de données concaténée et traitée
use "BaseConcat.dta", clear

* Visualiser la base
browse

* Description de la base de données
describe

* Description détaillée des variables
codebook

* Résumé statistique des variables
summarize

* Résumé détaillé des variables quantitatives
summarize age activite note1 note2 note, detail

* Description des variables qualitatives
tab sexe
tab classe
tab niveau
tab situation
tab tabac
tab experience
tab ivresse
tab alcool

* Liste des premières observations
list in 1/10

* 4.1.1. Répartition selon le sexe
tab sexe, missing
tab sexe

* 4.1.2. Situation familiale
tab situation
count if situation == 1 | situation == 3

* 4.1.3. Diagramme circulaire - Situation familiale
graph pie, over(situation) ///
    pie(1, color(green)) ///
    pie(2, explode color(red)) ///
    pie(3, color(orange)) ///
    plabel(_all percent, size(*1) color(white) format(%8.0f)) ///
    legend(on) ///
    title("Répartition de la situation familiale des élèves") ///
    subtitle("Collegiens scolarisés en France Métropolitaine") ///
    note("Source : Auteurs, 2026")
graph export "C:\Users\hp\Documents\STATA\Graphiques\pie_situation.png", replace

* 4.1.4. Classe des élèves
tab classe, sort
count if classe != 3

*4.1.5. Diagrammes - Classe
graph bar (percent), over(classe, sort(1) descending) ///
    bar(1, color(teal)) ///
    blabel(bar, format(%8.0f)) ///
    title("Répartition des élèves selon la classe") ///
    subtitle("Collégiens scolarises en France Métropolitaine") ///
    note("Source : Auteurs, 2026")
graph export "C:\Users\hp\Documents\STATA\Graphiques\bar_classe.png", replace

graph pie, over(classe) /// 
    plabel(_all percent, size(*1) color(white) format(%8.0f)) /// 
    legend(on) /// 
    title("Répartition des élèves selon la classe") /// 
    subtitle("Collégiens scolarisés en France Métropolitaine") /// 
    note("Source : Auteurs, 2026")
graph export "C:\Users\hp\Documents\STATA\Graphiques\pie_classe.png", replace

*4.1.6. Création de dummies - Niveau social
tab niveau, gen(niveau_dum)
describe niveau_dum*
list identifiant niveau niveau_dum* in 1/5

*4.2.1. Description de l'âge
summarize age, detail 
tabstat age, statistics(n mean sd min p25 p50 p75 max) columns(statistics)

*4.2.2. Représentation graphique de l'âge
histogram age, percent discrete ///
    fcolor(orange) lcolor(white) ///
    title("Distribution de l'age des eleves") ///
    subtitle("Collegiens scolarises en France Metropolitaine") ///
    note("Source : Auteurs, 2026")
graph export "C:\Users\hp\Documents\STATA\Graphiques\hist_age.png", replace  

*  4.2.3. Description activité sportive
summarize activite, detail 
swilk activite

*Représentation graphique activité
histogram activite, percent normal ///
    fcolor(ltblue) lcolor(navy) ///
    title("Distribution de l'activité sportive mensuelle") ///
    subtitle("Collégiens scolarisés en France Métropolitaine") ///
    note("Source : Auteurs, 2026")
graph export "C:\Users\hp\Documents\STATA\Graphiques\hist_activite.png", replace


*4.2.5. Comparaison des notes
tabstat note1 note2, statistics(n mean sd min p50 max) columns(statistics)

*4.2.6. Progression des notes
capture drop note
gen note = note1 - note2
label variable note "Ecart de moyenne (Note1 - Note2)"
summarize note, detail
tabstat note, statistics(p25 p50 p75) columns(statistics)
quietly summarize note, detail
local iqr = r(p75) - r(p25)
display "Intervalle interquartile : " `iqr'

*4.2.7. Box plot de l'âge
graph box age, marker(1, mcolor(red) msize(small)) ///
    title("Distribution de l'age des eleves") ///
    subtitle("Collegiens scolarises en France Metropolitaine") ///
    note("Source : Auteurs, 2026")
graph export "C:\Users\hp\Documents\STATA\Graphiques\boxplot_age.png", replace

*4.3. D'une variable quantitative à une variable qualitative

*4.3.1. Création groupe_age
recode age (10/14=1 "Moins de 15 ans") (15/16=2 "15 ans et plus"), ///
    gen(groupe_age) label(groupe_age)
label variable groupe_age "Groupe d'age"
tab groupe_age
count if groupe_age == 2

*4.3.2. Création variable progression
gen progression = .
replace progression = 1 if note < 0
replace progression = 2 if note >= 0
label define progression 1 "A progresse" 2 "A regresse"
label value progression progression
label variable progression "Evolution de la moyenne entre les deux annees"
tab progression
count if progression == 2

save "BaseConcat.dta", replace

*==============================================================================
* SECTION 5 : STATISTIQUES DESCRIPTIVES BIVARIÉES
*==============================================================================

*5.1. Cas de deux variables qualitatives

*5.1.1. Tableau de contingence niveau × situation
tab niveau situation

*5.1.2. Profils lignes
tab niveau situation, row nofreq

*5.1.3. Profils colonnes
tab niveau situation, col nofreq

*5.1.4. Fréquences conjointes
tab niveau situation, cell nofreq

*5.1.5. Diagramme en barres groupées
graph bar (percent), over(situation) over(niveau) asyvars ///
    bar(1, color(navy)) ///
    bar(2, color(maroon)) ///
    bar(3, color(orange)) ///
    legend(on) ///
    title("Niveau social selon la situation familiale") ///
    subtitle("Collegiens scolarises en France Metropolitaine") ///
    note("Source : Auteurs, 2026")
graph export "C:\Users\hp\Documents\STATA\Graphiques\bar_niveau_situation.png", replace

*5.1.6. Croisements avec progression
tab sexe progression, col nofreq
tab niveau progression, col nofreq
tab situation progression, col nofreq
tab tabac progression, col nofreq
tab experience progression, col nofreq
tab ivresse progression, col nofreq
tab alcool progression, col nofreq

*5.2. Cas de deux variables quantitatives

*5.2.1. Covariance et corrélation
correlate note2 activite, covariance
correlate note2 activite

*5.2.2. Nuage de points
twoway scatter note2 activite, ///
    msymbol(circle_hollow) mcolor(navy) msize(small) ///
    title("Relation entre la note actuelle et l'activite sportive") ///
    subtitle("Collegiens scolarises en France Metropolitaine") ///
    note("Source : Auteurs, 2026")
graph export "C:\Users\hp\Documents\STATA\Graphiques\scatter_note2_activite.png", replace

*5.2.3. Matrice de corrélation
pwcorr age activite note1 note2 note, star(0.05)

*5.2.4. Régression linéaire simple
regress note2 activite

*5.2.5. Régressions simples avec écart de notes
regress note age
regress note activite

*5.3. Cas de deux variables mixtes

*5.3.1. Activité sportive selon le sexe
tabstat activite, by(sexe) statistics(n mean sd min p25 p50 p75 max) columns(statistics)

*5.3.2. Box plot groupé
graph box activite, over(sexe) ///
    title("Activite sportive selon le sexe") ///
    subtitle("Collegiens scolarises en France Metropolitaine") ///
    note("Source : Auteurs, 2026")
graph export "C:\Users\hp\Documents\STATA\Graphiques\boxplot_activite_sexe.png", replace

*5.3.3. Activité selon niveau social
tabstat activite, by(niveau) statistics(n mean sd min p25 p50 p75 max) columns(statistics)

*5.3.4. Histogramme groupé
histogram activite, by(niveau, ///
    title("Distribution de l'activite sportive par niveau social") ///
    subtitle("Collegiens scolarises en France Metropolitaine") ///
    note("Source : Auteurs, 2026")) ///
    percent fcolor(ltblue) lcolor(navy)
graph export "C:\Users\hp\Documents\STATA\Graphiques\hist_activite_niveau.png", replace

*5.3.5. Écart de notes selon variables catégorielles
tabstat note, by(sexe) statistics(n mean sd min p50 max) columns(statistics)
tabstat note, by(niveau) statistics(n mean sd min p50 max) columns(statistics)
tabstat note, by(situation) statistics(n mean sd min p50 max) columns(statistics)
tabstat note, by(tabac) statistics(n mean sd min p50 max) columns(statistics)
tabstat note, by(experience) statistics(n mean sd min p50 max) columns(statistics)
tabstat note, by(ivresse) statistics(n mean sd min p50 max) columns(statistics)
tabstat note, by(alcool) statistics(n mean sd min p50 max) columns(statistics)

*==============================================================================
* SECTION 6 : STATISTIQUES DESCRIPTIVES TRI-VARIÉES
*==============================================================================

*6.1. Notes selon sexe
tabstat note1 note2, by(sexe) statistics(n mean sd min p50 max) columns(statistics)

*6.2. Graphique tri-varié
twoway (scatter note1 note2 if sexe==1, msymbol(circle) mcolor(pink) msize(small)) ///
       (scatter note1 note2 if sexe==2, msymbol(square) mcolor(blue) msize(small)), ///
    legend(order(1 "Garcons" 2 "Filles")) ///
    title("Relation entre notes selon le sexe") ///
    subtitle("Collegiens scolarises en France Metropolitaine") ///
    note("Source : Auteurs, 2026")
graph export "C:\Users\hp\Documents\STATA\Graphiques\scatter_notes_sexe.png", replace

*==============================================================================
* SECTION 7 : ANALYSE INFÉRENTIELLE
*==============================================================================

*7.1. Tests Chi2

*7.1.1 et 7.1.2. Test Chi2 niveau × situation
tab niveau situation
tab niveau situation, row nofreq
tab niveau situation, col nofreq
tab niveau situation, cell nofreq
tab niveau situation, chi2 expected

*7.1.3. Niveau social selon sexe
tab niveau sexe, chi2

*7.1.4. Tests Chi2 avec progression
tab sexe progression, chi2 col nofreq
tab niveau progression, chi2 col nofreq
tab situation progression, chi2 col nofreq
tab tabac progression, chi2 col nofreq
tab experience progression, chi2 col nofreq
tab ivresse progression, chi2 col nofreq
tab alcool progression, chi2 col nofreq

*7.2. Tests de corrélation

*7.2.1. Test corrélation note2 ~ activite
pwcorr note2 activite, star(0.05) sig

*7.2.2. Matrice de corrélation avec p-values
pwcorr age activite note1 note2 note, star(0.05) sig

*7.2.3. Régression avec tests
regress note2 activite
lincom _cons + 16*activite

*7.2.4. Régressions simples - écart de notes
regress note age
regress note activite

*7.3. Tests de comparaison

*7.3.1. Test t activité ~ sexe
tabstat activite, by(sexe) statistics(n mean sd) columns(statistics)
ttest activite, by(sexe)

*7.3.2. ANOVA activité ~ niveau
tabstat activite, by(niveau) statistics(n mean sd) columns(statistics)
oneway activite niveau, tabulate

*7.3.3. Tests avec écart de notes
ttest note, by(sexe)
oneway note niveau
oneway note situation
ttest note, by(tabac)
ttest note, by(experience)
ttest note, by(ivresse)
ttest note, by(alcool)

*==============================================================================
* SECTION 8 : RÉGRESSION LINÉAIRE
*==============================================================================

*8.1. Analyse univariée
regress note age
regress note activite
regress note i.sexe
regress note i.classe_age
regress note i.classe
regress note i.niveau
regress note i.situation
regress note i.tabac
regress note i.experience
regress note i.ivresse
regress note i.alcool

*8.2. Analyse multivariée
regress note age activite i.sexe i.niveau i.situation i.tabac i.experience i.ivresse i.alcool
stepwise, pr(0.10): regress note age activite i.sexe i.niveau i.situation i.tabac i.experience i.ivresse i.alcool
estat ic

*==============================================================================
* SECTION 9 : PROGRAMMATION
*==============================================================================

*9.1. Instruction if

*9.1.1 à 9.1.5
count if age < 15
count if age < 15 & situation == 1 & niveau == 1
count if age == 15 & (ivresse == 1 | alcool == 2)
count if age < 15 & (niveau == 2 | niveau == 3) & activite > 20
count if sexe == 1 & age >= 15 & activite > 12 & (niveau == 1 | niveau == 2) & (note1 > 13 | note2 > 13)

*9.1.6
tab sexe if age > 15, col nofreq
tab sexe if age <= 15, col nofreq

*9.1.7
summarize age if sexe == 2, detail

*9.1.8
tab niveau situation if ivresse == 2, col nofreq

*9.1.9
tabstat activite if sexe == 2 & age < 15 & note2 > 15, by(niveau) statistics(n mean sd)

*9.1.10
graph box note2 if alcool == 1, over(situation) ///
    title("Note selon situation familiale (<10 usages alcool)") ///
    subtitle("Collegiens scolarises en France Metropolitaine") ///
    note("Source : Auteurs, 2026")
graph export "C:\Users\hp\Documents\STATA\Graphiques\boxplot_note2_situation_alcool.png", replace

*9.2. Boucle foreach
foreach var in activite note1 note2 {
    gen `var'_futur = `var' + 2
    label variable `var'_futur "`var' dans 2 ans (+2)"
}

*9.3. Boucle forvalues
forvalues i = 2/6 {
    gen activite_ecole`i' = activite / `i'
    label variable activite_ecole`i' "Heures de sport ecole `i' (÷`i')"
}

*9.4. Combinaison levelsof + foreach + if
levelsof situation, local(situations)
foreach sit of local situations {
    display _newline "═══ Situation : `sit' ═══"
    oneway activite niveau if situation == `sit', tabulate
}

*==============================================================================
* SAUVEGARDE FINALE
*==============================================================================

save "BaseConcat.dta", replace
export excel using "C:\Users\hp\Documents\STATA\Resultats\BaseConcat_Final.xlsx", replace firstrow(variables)

log close

