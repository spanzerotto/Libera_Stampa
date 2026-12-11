--BIOGRAPHICAL INFORMATION
SELECT p.name, p.date_birth, p.date_death, p.gender, gp.name AS "luogo nascita", gp.country AS "stato nascita" from person p
left join geographical_place gp on fk_birth_place = gp.pk_geographical_place;

--WORK ROLE
select p.name as person, wr.role, w.name work, w.first_publication_date 
from "work" w, work_role wr, person p
where p.pk_person = wr.fk_person 
and w.pk_work = wr.fk_work;

--ARTICLE ROLE
select p.name as person, an.name_as_published, a.article_title, i.date
from article a, author_name an, person p, issue i
where p.pk_person = an.fk_person
and a.pk_article = an.fk_article
and i.pk_issue = a.fk_issue;


--ROLE IN ORGANISATION
select p.name as person, r.role_type, r.begin_date, r.end_date, o.name 
from organisation o, role r, person p
where p.pk_person = r.fk_person
and o.pk_organisation = r.fk_organisation;

--ROLE IN PERIODICAL
select p.name as person, rl.relation_type, rl.begin_date, rl.end_date, pd.name 
from periodical pd, relation rl, person p
where p.pk_person = rl.fk_person
and pd.pk_periodical = rl.fk_periodical;

--ARTICLE ROLE WITH BIRTH PLACE
select p.name as person, an.name_as_published, a.article_title, i.date,gp.name, gp.country
from article a, author_name an, person p, issue i
left join geographical_place gp on fk_birth_place = gp.pk_geographical_place
where p.pk_person = an.fk_person
and a.pk_article = an.fk_article
and i.pk_issue = a.fk_issue;


--PROVENIENZA AUTORI OPERE LETT MENZIONATE
SELECT  p.name, w.name AS "titolo", gp.country AS "stato origine" , m.mention_type 
FROM person p
LEFT JOIN geographical_place gp ON p.fk_birth_place = gp.pk_geographical_place
LEFT JOIN work_role wr ON p.pk_person = wr.fk_person
LEFT JOIN work w ON w.pk_work = wr.fk_work
LEFT JOIN mention m ON w.pk_work = m.fk_work 
WHERE w.type_work = "letterario";
