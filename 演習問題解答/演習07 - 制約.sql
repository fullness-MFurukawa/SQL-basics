/* 【演習問題7】 */
/* 制約 */
/* 演習7-1 */
ALTER TABLE EXAM
ADD CONSTRAINT FK_EXAM
FOREIGN KEY (STUDENT_ID)
REFERENCES STUDENT(STUDENT_ID);

/* 演習7-2 */
 DELETE FROM STUDENT WHERE STUDENT_ID = 1;

/*
以下のエラーが発生しレコードが削除できません。

ERROR:  テーブル"student"の更新または削除は、テーブル"exam"の外部キー制約"fk_exa
m"に違反します
DETAIL:  キー(student_id)=(1)はまだテーブル"exam"から参照されています
 */
 
/* 演習7-3 */
INSERT INTO EXAM
VALUES
(11,60,70,80,90,100);

/*
以下のエラーが発生しレコードが追加できません。

ERROR:  テーブル"exam"への挿入、更新は外部キー制約"fk_exam"に違反しています
DETAIL:  テーブル"student"にキー(student_id)=(11)がありません
*/