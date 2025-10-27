/* ロック */
/* 演習10-1 */
/* クライアントA */
/*  1. */
begin;

/*  2. */
UPDATE STUDENT
SET CLASSROOM = '3D'
WHERE STUDENT_ID = 10;

/*  3. */
SELECT * FROM STUDENT;

/*  8. */
 SELECT * FROM STUDENT;

/*  10. */
commit;

/*  11. */
SELECT * FROM STUDENT;

/*  14. */
SELECT * FROM STUDENT;

/*  15. */
begin;

/*  16. */
UPDATE STUDENT
SET CLASSROOM = '3G'
WHERE STUDENT_ID = 1;
/*
ロック解除待ち状態
*/

/*  19. */
/*
ロック解除
*/
/*  20.*/
SELECT * FROM STUDENT;

/*  21. */
commit;

/*  22. */
SELECT * FROM STUDENT;


/* 演習10-2 */
/*  1. */
 begin;

/*  2. */
SELECT * FROM STUDENT
WHERE STUDENT_ID = 5
FOR UPDATE;
*/

/*  5. */
UPDATE STUDENT
SET CLASSROOM = '3A'
WHERE STUDENT_ID = 5;

/*  6. */
commit;

/*  7. */
SELECT * FROM STUDENT;

/* 12. */
SELECT * FROM STUDENT;



