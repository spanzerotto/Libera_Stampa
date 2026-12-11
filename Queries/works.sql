--OPERE MENZIONATE IN ARTICOLI
SELECT distinct p.name article_author, an.name_as_published, a.article_title, 
	  w.name work_name, wm.mention_type, i.date
FROM article a 
	left join author_name an on an.fk_article = a.pk_article
	left join person p on p.pk_person = an.fk_person 
	left join mention wm on wm.fk_article = a.pk_article 
	left join work w on w.pk_work = wm.fk_work 
	left join issue i on i.pk_issue = a.fk_issue
	WHERE wm.fk_work IS NOT NULL;

--OPERE RIPRODOTTE PER INTERO
SELECT w.name, m.mention_type, a.article_title
FROM mention m
left join work w ON w.pk_work = m.fk_work
left join article a ON a.pk_article = m.fk_article
WHERE m.mention_type = "totale";

--OPERE LETTERARIE PRESENTI NEL DB
SELECT w.pk_work, w.name, w.description, w.first_publication_date , w.fk_main_work 
FROM work w
WHERE w.type_work IS "letterario";


--INFO PUBBLICAZIONE DI UN'OPERA
SELECT distinct w.name AS "titolo", w.description, w.first_publication_date, o.name AS "editore"
FROM work w
left join work_role wr on wr.fk_work = w.pk_work
left join organisation o on o.pk_organisation = wr.fk_organisation WHERE o.definition = "casa editrice" OR o.definition = "casa editrice, tipografia" OR o.definition = "società del libro, con attività editoriale";


--INFO PUBBLICAZIONE DI UN'OPERA CON RACCOLTA
SELECT distinct w.name AS "titolo", w.description, w.first_publication_date, w2.name AS "raccolta", w2.first_publication_date AS "data raccolta", o.name AS "editore"
FROM work w
left join work_role wr on wr.fk_work = w.pk_work
left join organisation o on o.pk_organisation = wr.fk_organisation 
inner join work AS w2 on w.fk_main_work = w2.pk_work;
-->SOLO ORG CHE SONO case editrici!!
