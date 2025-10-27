/* 【演習問題9】 */
/* 【DCL演習解答】 */
/* トランザクション */
/* 演習9-1 */
/*  1. */
begin;
/*  2. */
UPDATE STUDENT
SET CLASSROOM = '3C'
WHERE STUDENT_ID = 7;
/*  3. */
SELECT * FROM STUDENT;
/*  4. */
DELETE FROM EXAM
WHERE STUDENT_ID = 10;
/*  5. */
SELECT * FROM EXAM;
/*  6. */
rollback;
/*  7.*/
SELECT * FROM STUDENT;
SELECT * FROM EXAM;

/* 演習9-2 */
/*  1. */
begin;
/*  2. */
UPDATE STUDENT
SET CLASSROOM = '3C'
WHERE STUDENT_ID = 7;
/*  3. */
SELECT * FROM STUDENT;
/*  4. */
DELETE FROM EXAM
WHERE STUDENT_ID = 10;
/*  5. */
SELECT * FROM EXAM;
/*  6. */
commit;
/*  7. */
rollback;
/*
以下のメッセージが表示される
NOTICE:  進行中のトランザクションがありません
ROLLBACK
*/
/*  8. */
SELECT * FROM STUDENT;
SELECT * FROM EXAM;
