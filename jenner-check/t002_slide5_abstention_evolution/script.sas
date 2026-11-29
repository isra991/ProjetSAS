/* Importation des données de l'election 2017 */
data WORK.BASE17;
    infile datalines delimiter = ',' MISSOVER DSD lrecl=32767 firstobs=2 ;

    informat Région $200. Département $200. Commune $200. Nb_votant Nb_inscrit Nb_noexp Rapport_noexp best32. ;
    format Région Département Commune $200. Nb_votant Nb_inscrit Nb_noexp Rapport_noexp best12. ;

    input Région $ Département $ Commune $ Nb_votant Nb_inscrit Nb_noexp Rapport_noexp ;

    if _ERROR_ then call symputx('_EFIERR_',1);  /* set ERROR detection macro variable */
    datalines;
"Région","Département","Commune","Nb_votant","Nb_inscrit","Nb_noexp","Rapport_noexp"
"Auvergne et Rhône-Alpes","Ain","L'Abergement-Clémenciat",453,598,145,24.2413812154696
"Auvergne et Rhône-Alpes","Ain","Ambérieux-en-Dombes",812,1173,361,30.7190745501285
"Auvergne et Rhône-Alpes","Ain","L'Abergement-de-Varey",150,210,60,28.2368421052632
"Hauts-de-France","Aisne","Acy",585,800,215,26.7886885245902
"Hauts-de-France","Aisne","Agnicourt-et-Séchelles",107,144,37,25.6874509803921
"Hauts-de-France","Aisne","Achery",303,404,101,24.9960804020101
"Auvergne et Rhône-Alpes","Allier","Andelaroche",144,205,61,29.7556164383562
"Auvergne et Rhône-Alpes","Allier","Agonges",173,239,66,27.6131578947368
"Auvergne et Rhône-Alpes","Allier","Abrest",1411,2089,678,32.426120527307
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Allemagne-en-Provence",275,428,153,35.7397959183673
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Allons",75,109,34,30.5625
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Angles",53,67,14,19.705
;
run;

/* Importation des données de l'election 2022 */
data WORK.BASE22;
    infile datalines delimiter = ',' MISSOVER DSD lrecl=32767 firstobs=2 ;

    informat Région $200. Département $200. Commune $200. Nb_votant Nb_inscrit Nb_noexp Rapport_noexp best32. ;
    format Région Département Commune $200. Nb_votant Nb_inscrit Nb_noexp Rapport_noexp best12. ;

    input Région $ Département $ Commune $ Nb_votant Nb_inscrit Nb_noexp Rapport_noexp ;

    if _ERROR_ then call symputx('_EFIERR_',1);  /* set ERROR detection macro variable */
    datalines;
"Région","Département","Commune","Nb_votant","Nb_inscrit","Nb_noexp","Rapport_noexp"
"Auvergne et Rhône-Alpes","Ain","Ambérieux-en-Dombes",954,1282,328,25.57662027833
"Auvergne et Rhône-Alpes","Ain","L'Abergement-Clémenciat",450,643,193,30.0070422535211
"Auvergne et Rhône-Alpes","Ain","L'Abergement-de-Varey",142,213,71,33.3191666666667
"Auvergne et Rhône-Alpes","Allier","Abrest",1641,2262,621,27.4477278250303
"Auvergne et Rhône-Alpes","Allier","Agonges",154,239,85,35.5631578947368
"Auvergne et Rhône-Alpes","Allier","Andelaroche",131,176,45,25.5611764705882
"Hauts-de-France","Aisne","Achery",318,438,120,27.2333043478261
"Hauts-de-France","Aisne","Acy",609,830,221,26.5513947368421
"Hauts-de-France","Aisne","Agnicourt-et-Séchelles",113,147,34,22.6036923076923
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Allemagne-en-Provence",282,428,146,34.1115294117647
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Allons",72,115,43,37.384
"Provence-Alpes-Côte d'Azur","Alpes-de-Haute-Provence","Angles",46,67,21,30.31
;
run;

/* Création d'une clé par concaténation de Département et Commune */
%macro processData(baseIn, baseOut, year);
	data &baseOut.;
		set &baseIn.;
		cle = trim(left(Département)) || "-" || trim(left(Commune));
		rename 
			Nb_votant = Nb_votant&year.
			Nb_inscrit = Nb_inscrit&year.
			Nb_noexp = Nb_noexp&year.
			Rapport_noexp = Rapport_noexp&year.;
	run;
%mend processData;

%processData(BASE17, BASE17_2, 17);
%processData(BASE22, BASE22_2, 22);

/* Jointure des deux bases */
proc sql;
	create table data as
	select *
	from BASE17_2
	inner join BASE22_2 on BASE17_2.cle = BASE22_2.cle;
run;

/* Évolution du Rapport_Noexp par Région en pourcentage */
proc sql;
	select Région, 
		   (sum(Rapport_Noexp22) - sum(Rapport_Noexp17))/sum(Rapport_Noexp17)*100 as Évolution
	from data
	group by Région;
run;

/* Évolution du Rapport_Noexp par département en pourcentage */
proc sql;
	select Département, 
		   (sum(Rapport_Noexp22) - sum(Rapport_Noexp17))/sum(Rapport_Noexp17)*100 as Évolution
	from data
	group by Département;
run;

/* Évolution du Rapport_Noexp par Commune en pourcentage */
proc sql;
	select Commune, 
		   (sum(Rapport_Noexp22) - sum(Rapport_Noexp17))/sum(Rapport_Noexp17)*100 as Évolution
	from data
	group by Commune;
run;


/* Décompte de l'évolution 2 */ 

/* région */ 
proc sql;
    create table temp_evolution as
    select Région, 
           (sum(Nb_Noexp22) - sum(Nb_Noexp17)) as Évolution
	from data
    group by Région;
    
    select 
           sum(case when Évolution > 0 then 1 else 0 end) as augmentation,
           sum(case when Évolution < 0 then 1 else 0 end) as Diminution
    from temp_evolution;
quit;

/* Département */ 
proc sql;
    create table temp_evolution as
    select Département, 
           ((sum(Nb_Noexp22) - sum(Nb_Noexp17))) as Évolution
    from data
    group by Département;
    
    select 
           sum(case when Évolution > 0 then 1 else 0 end) as augmentation,
           sum(case when Évolution < 0 then 1 else 0 end) as Diminution
    from temp_evolution;
quit;

/* Macron Commune */
proc sql;
    create table temp_evolution as
    select Commune, 
           ((sum(Nb_Noexp22) - sum(Nb_Noexp17))) as Évolution
    from data
    group by Commune;
    
    select
           sum(case when Évolution > 0 then 1 else 0 end) as augmentation,
           sum(case when Évolution < 0 then 1 else 0 end) as Diminution
    from temp_evolution;
quit;
