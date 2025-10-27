/* ロック */
/* 演習10-1 */
/* クライアントB */
/*  4. */
SELECT * FROM STUDENT;

/*  5. */
begin;

/*  6. */
UPDATE STUDENT
SET CLASSROOM = '3E'
WHERE STUDENT_ID = 1;

/*  7. */
SELECT * FROM STUDENT;

/*  9. */
UPDATE STUDENT
SET CLASSROOM = '3F'
WHERE STUDENT_ID = 10;
/*
ロック解除待ち状態
*/

/*  12. */
/*
ロック解除
UPDATE 1
*/

/*  13. */
SELECT * FROM STUDENT;

/*  17. */
rollback;

/*  18. */
SELECT * FROM STUDENT;

/*  23. */
SELECT * FROM STUDENT;

/* 演習10-2 */
/*  3. */
begin;

/*  4. */
SELECT * FROM STUDENT
WHERE STUDENT_ID = 5
FOR UPDATE;
/*
ロック解除待ち状態
*/

/*  8. */
/*
ロック解除
*/

/*  9. */
UPDATE STUDENT
SET CLASSROOM = '3C'
WHERE STUDENT_ID = 5;

/*  10. */
commit;

/*  11. */
SELECT * FROM STUDENT;
