/*------------ PROJET SAS ------------*/

/* Importation des données de l'election 2017 : vote */
data WORK.BASE17;
    infile datalines delimiter = ',' MISSOVER DSD lrecl=32767 firstobs=2 ;

    informat "Région"N $200. "Département"N $200. Commune $200. Nom_Candidat $8. Nombre_de_voix Rapport_Inscrit "Rapport_Exprimé"N best32. ;
    format "Région"N "Département"N Commune Nom_Candidat $200. Nombre_de_voix Rapport_Inscrit "Rapport_Exprimé"N best12. ;

    input "Région"N  $ "Département"N  $ Commune  $ Nom_Candidat  $ Nombre_de_voix Rapport_Inscrit "Rapport_Exprimé"N ;

    if _ERROR_ then call symputx('_EFIERR_',1);  /* set ERROR detection macro variable */
    datalines;
"Région","Département","Commune","Nom_Candidat","Nombre_de_voix","Rapport_Inscrit","Rapport_Exprimé"
"Auvergne et Rhône-Alpes","Ain","L'Abergement-Clémenciat","MACRON",272,45.48,60.04
"Auvergne et Rhône-Alpes","Ain","L'Abergement-Clémenciat","LE PEN",181,30.27,39.96
"Auvergne et Rhône-Alpes","Ain","Ambérieux-en-Dombes","MACRON",423,36.09,52.09
"Auvergne et Rhône-Alpes","Ain","L'Abergement-de-Varey","MACRON",93,44.5,62
"Auvergne et Rhône-Alpes","Ain","Ambérieux-en-Dombes","LE PEN",389,33.19,47.91
"Auvergne et Rhône-Alpes","Ain","L'Abergement-de-Varey","LE PEN",57,27.27,38
"Hauts-de-France","Aisne","Achery","MACRON",104,25.74,34.32
"Hauts-de-France","Aisne","Acy","LE PEN",305,38.17,52.14
"Hauts-de-France","Aisne","Agnicourt-et-Séchelles","MACRON",56,38.89,52.34
"Hauts-de-France","Aisne","Agnicourt-et-Séchelles","LE PEN",51,35.42,47.66
"Hauts-de-France","Aisne","Achery","LE PEN",199,49.26,65.68
"Hauts-de-France","Aisne","Acy","MACRON",280,35.04,47.86
"Auvergne et Rhône-Alpes","Allier","Abrest","MACRON",880,42.15,62.37
"Auvergne et Rhône-Alpes","Allier","Agonges","MACRON",116,48.54,67.05
"Auvergne et Rhône-Alpes","Allier","Andelaroche","LE PEN",73,35.61,50.69
"Auvergne et Rhône-Alpes","Allier","Agonges","LE PEN",57,23.85,32.95
"Auvergne et Rhône-Alpes","Allier","Andelaroche","MACRON",71,34.63,49.31
"Auvergne et Rhône-Alpes","Allier","Abrest","LE PEN",531,25.43,37.63
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Allemagne-en-Provence","LE PEN",147,34.35,53.45
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Allons","LE PEN",24,22.22,32
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Angles","LE PEN",26,39.39,49.06
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Allemagne-en-Provence","MACRON",128,29.91,46.55
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Allons","MACRON",51,47.22,68
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Angles","MACRON",27,40.91,50.94
;
run;

/* Importation des données de l'election 2022 : vote */
data WORK.BASE22;
    infile datalines delimiter = ',' MISSOVER DSD lrecl=32767 firstobs=2 ;

    informat "Région"N $200. "Département"N $200. Commune $200. Nom_Candidat $8. Nombre_de_voix Rapport_Inscrit "Rapport_Exprimé"N best32. ;
    format "Région"N "Département"N Commune $200. Nom_Candidat $8. Nombre_de_voix Rapport_Inscrit "Rapport_Exprimé"N best12. ;

    input "Région"N $ "Département"N $ Commune $ Nom_Candidat $ Nombre_de_voix Rapport_Inscrit "Rapport_Exprimé"N ;

    if _ERROR_ then call symputx('_EFIERR_',1);  /* set ERROR detection macro variable */
    datalines;
"Région","Département","Commune","Nom_Candidat","Nombre_de_voix","Rapport_Inscrit","Rapport_Exprimé"
"Auvergne et Rhône-Alpes","Ain","Ambérieux-en-Dombes","LE PEN",503,39.24,52.73
"Auvergne et Rhône-Alpes","Ain","Ambérieux-en-Dombes","MACRON",451,35.18,47.27
"Auvergne et Rhône-Alpes","Ain","L'Abergement-Clémenciat","LE PEN",213,33.13,47.33
"Auvergne et Rhône-Alpes","Ain","L'Abergement-Clémenciat","MACRON",237,36.86,52.67
"Auvergne et Rhône-Alpes","Ain","L'Abergement-de-Varey","LE PEN",48,22.54,33.8
"Auvergne et Rhône-Alpes","Ain","L'Abergement-de-Varey","MACRON",94,44.13,66.2
"Auvergne et Rhône-Alpes","Allier","Abrest","LE PEN",823,36.3866666666667,51.2166666666667
"Auvergne et Rhône-Alpes","Allier","Abrest","MACRON",818,34.6266666666667,48.7833333333333
"Auvergne et Rhône-Alpes","Allier","Agonges","LE PEN",76,31.8,49.35
"Auvergne et Rhône-Alpes","Allier","Agonges","MACRON",78,32.64,50.65
"Auvergne et Rhône-Alpes","Allier","Andelaroche","LE PEN",68,38.64,51.91
"Auvergne et Rhône-Alpes","Allier","Andelaroche","MACRON",63,35.8,48.09
"Hauts-de-France","Aisne","Achery","LE PEN",230,52.63,72.33
"Hauts-de-France","Aisne","Achery","MACRON",88,20.14,27.67
"Hauts-de-France","Aisne","Acy","LE PEN",380,45.83,60.93
"Hauts-de-France","Aisne","Acy","MACRON",229,29.56,39.07
"Hauts-de-France","Aisne","Agnicourt-et-Séchelles","LE PEN",65,44.52,57.52
"Hauts-de-France","Aisne","Agnicourt-et-Séchelles","MACRON",48,32.88,42.48
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Allemagne-en-Provence","LE PEN",170,39.72,60.28
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Allemagne-en-Provence","MACRON",112,26.17,39.72
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Allons","LE PEN",30,26.09,41.67
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Allons","MACRON",42,36.52,58.33
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Angles","LE PEN",26,39.39,56.52
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Angles","MACRON",20,30.3,43.48
;
run;

/* Création d'une clé par concaténation de Département, Commune et Nom_Candidat, et renommage de variables */
%macro processData(baseIn, baseOut, year);
	data &baseOut.;
		set &baseIn.;
		cle = trim(left("Département"N)) || "-" || trim(left(Commune)) || "-" || trim(left(Nom_Candidat));
		rename 
			Rapport_Inscrit = Rapport_Inscrit&year.
			Rapport_Exprimé = Rapport_Exprimé&year.
			Nombre_de_voix = Nombre_de_voix&year.;
	run;
%mend processData;

%processData(base17, base17_2, 17);
%processData(base22, base22_2, 22);

/* Jointure des deux bases */
proc sql;
	create table data as
	select *
	from base17_2
	inner join base22_2 on base17_2.cle = base22_2.cle;
run;


/* Création de tables pour chaque candidat */
proc sql;
	create table macron as
	select *
	from data
	where Nom_Candidat = 'MACRON';
run;

proc sql;
	create table lepen as
	select *
	from data
	where Nom_Candidat = 'LE PEN';
run;

/*****************************************************/
/* Évolution du Rapport_Inscrit par candidat par Région en pourcentage et somme des votes */

proc sql;
	create table evol_M as
	select Région, 
		   (sum(Rapport_Inscrit22) - sum(Rapport_Inscrit17))/sum(Rapport_Inscrit17)*100 as evolution_M,
		   sum(Nombre_de_voix17) as NB_2017_M,
		   sum(Nombre_de_voix22) as NB_2022_M
	from macron
	group by Région;
run;


proc sql;
	create table evol_L as
	select Région, 
		   (sum(Rapport_Inscrit22) - sum(Rapport_Inscrit17))/sum(Rapport_Inscrit17)*100 as evolution_L,
		    sum(Nombre_de_voix17) as NB_2017_L,
		    sum(Nombre_de_voix22) as NB_2022_L
	from lepen
	group by Région;
run;

/* Carte évolution de la majorité dans les Région */

/*Jointure des bases evol_L et evol_M*/
proc sql;
	create table Evol as
	select  EVOL_M.Région,NB_2017_L, NB_2017_M, NB_2022_M, NB_2022_L
	from  EVOL_M
	inner join  EVOL_L on EVOL_M.Région = EVOL_L.Région;
run;

data Majorite;
   set Evol;
   
   /* Define the majorities for 2017 and 2022 */
   if NB_2017_L > NB_2017_M then M_2017 = 'Lepen ';
   else M_2017 = 'Macron';
   
   if NB_2022_L > NB_2022_M then M_2022 = 'Lepen ';
   else M_2022 = 'Macron';

   /* Determine the evolution of the majority based on the previous definitions */
   if M_2017 = 'Macron' and M_2022 = 'Macron' then Evol_Majorite = 1;
   else if M_2017 = 'Lepen' and M_2022 = 'Lepen' then Evol_Majorite = 2;
   else if M_2017 = 'Macron' and M_2022 = 'Lepen' then Evol_Majorite = 3;
   else if M_2017 = 'Lepen' and M_2022 = 'Macron' then Evol_Majorite = 4;

   keep Région M_2017 M_2022 Evol_Majorite;
   /*Cas de l'évolution*/
/* 1 : Majorité pour macron de 2017 à 2022
   2 : Majorité pour lepen de 2017 à 2022
   3 : Majorité changeante macron -> lepen
   4 : Majorité changeante lepen -> macron */
run;

proc print data=Majorite (obs=10); 
run;

proc freq data=Majorite;
   tables Evol_Majorite;
run;

/*****************************************************/
/* Évolution du Rapport_Inscrit par candidat par département en pourcentage et somme des votes */
/*****************************************************/

proc sql;
	create table evol_M as
	select Département, 
		   (sum(Rapport_Inscrit22) - sum(Rapport_Inscrit17))/sum(Rapport_Inscrit17)*100 as evolution_M,
		   sum(Nombre_de_voix17) as NB_2017_M,
		   sum(Nombre_de_voix22) as NB_2022_M
	from macron
	group by Département;
run;


proc sql;
	create table evol_L as
	select Département, 
		   (sum(Rapport_Inscrit22) - sum(Rapport_Inscrit17))/sum(Rapport_Inscrit17)*100 as evolution_L,
		    sum(Nombre_de_voix17) as NB_2017_L,
		    sum(Nombre_de_voix22) as NB_2022_L
	from lepen
	group by Département;
run;

/* Carte évolution de la majorité dans les départements */

/*Jointure des bases evol_L et evol_M*/
proc sql;
	create table Evol as
	select  EVOL_M.Département,NB_2017_L, NB_2017_M, NB_2022_M, NB_2022_L
	from  EVOL_M
	inner join  EVOL_L on EVOL_M.Département = EVOL_L.Département;
run;

data Majorite;
   set Evol;
   
   /* Define the majorities for 2017 and 2022 */
   if NB_2017_L > NB_2017_M then M_2017 = 'Lepen ';
   else M_2017 = 'Macron';
   
   if NB_2022_L > NB_2022_M then M_2022 = 'Lepen ';
   else M_2022 = 'Macron';

   /* Determine the evolution of the majority based on the previous definitions */
   if M_2017 = 'Macron' and M_2022 = 'Macron' then Evol_Majorite = 1;
   else if M_2017 = 'Lepen' and M_2022 = 'Lepen' then Evol_Majorite = 2;
   else if M_2017 = 'Macron' and M_2022 = 'Lepen' then Evol_Majorite = 3;
   else if M_2017 = 'Lepen' and M_2022 = 'Macron' then Evol_Majorite = 4;

   keep Département M_2017 M_2022 Evol_Majorite;
   /*Cas de l'évolution*/
/* 1 : Majorité pour macron de 2017 à 2022
   2 : Majorité pour lepen de 2017 à 2022
   3 : Majorité changeante macron -> lepen
   4 : Majorité changeante lepen -> macron */
run;

proc print data=Majorite (obs=10); 
run;

proc freq data=Majorite;
   tables Evol_Majorite;
run;
/*****************************************************/

/*****************************************************/
/* Évolution du Rapport_Inscrit par candidat par Commune en pourcentage et somme des votes */
/*****************************************************/

proc sql;
	create table evol_M as
	select Commune, 
		   (sum(Rapport_Inscrit22) - sum(Rapport_Inscrit17))/sum(Rapport_Inscrit17)*100 as evolution_M,
		   sum(Nombre_de_voix17) as NB_2017_M,
		   sum(Nombre_de_voix22) as NB_2022_M
	from macron
	group by Commune;
run;


proc sql;
	create table evol_L as
	select Commune, 
		   (sum(Rapport_Inscrit22) - sum(Rapport_Inscrit17))/sum(Rapport_Inscrit17)*100 as evolution_L,
		    sum(Nombre_de_voix17) as NB_2017_L,
		    sum(Nombre_de_voix22) as NB_2022_L
	from lepen
	group by Commune;
run;

/*****************************************************/

/*Jointure des bases evol_L et evol_M*/
proc sql;
	create table Evol as
	select  EVOL_M.Commune,NB_2017_L, NB_2017_M, NB_2022_M, NB_2022_L
	from  EVOL_M
	inner join  EVOL_L on EVOL_M.Commune = EVOL_L.Commune;
run;

data Majorite;
   set Evol;
   
   /* Define the majorities for 2017 and 2022 */
   if NB_2017_L > NB_2017_M then M_2017 = 'Lepen ';
   else M_2017 = 'Macron';
   
   if NB_2022_L > NB_2022_M then M_2022 = 'Lepen ';
   else M_2022 = 'Macron';

   /* Determine the evolution of the majority based on the previous definitions */
   if M_2017 = 'Macron' and M_2022 = 'Macron' then Evol_Majorite = 1;
   else if M_2017 = 'Lepen' and M_2022 = 'Lepen' then Evol_Majorite = 2;
   else if M_2017 = 'Macron' and M_2022 = 'Lepen' then Evol_Majorite = 3;
   else if M_2017 = 'Lepen' and M_2022 = 'Macron' then Evol_Majorite = 4;

   keep Commune M_2017 M_2022 Evol_Majorite;
   /*Cas de l'évolution*/
/* 1 : Majorité pour macron de 2017 à 2022
   2 : Majorité pour lepen de 2017 à 2022
   3 : Majorité changeante macron -> lepen
   4 : Majorité changeante lepen -> macron */
run;

proc print data=Majorite (obs=10); 
run;

proc freq data=Majorite;
   tables Evol_Majorite;
run;
