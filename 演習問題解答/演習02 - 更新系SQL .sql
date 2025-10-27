/* 【演習02】 */
/* 更新系SQLの実行 */
/*　演習2-1　*/
UPDATE EMPLOYEE
SET EMP_NO = EMP_NO+100;

SELECT * FROM EMPLOYEE;


/*　演習2-2　*/
UPDATE EMPLOYEE
SET DEPT_NO = 101
WHERE EMP_NO = 1104;

SELECT * FROM EMPLOYEE;

/*　演習2-3　*/
INSERT INTO EMPLOYEE
(EMP_NO,EMP_NAME,BIRTHDAY,DEPT_NO)
VALUES (1110,'橋本','19871010',103);

SELECT * FROM EMPLOYEE ORDER BY EMP_NO ASC;

/*　演習2-4　*/
INSERT INTO EMPLOYEE
(EMP_NO,EMP_NAME,BIRTHDAY,DEPT_NO)
VALUES (1110,'橋本','19871010',103);

/*
以下のエラーが発生してレコードの追加が失敗する
ERROR:  重複キーが一意性制約"pk_emp_no"に違反しています
DETAIL:  キー (emp_no)=(1110) はすでに存在します
 
理由：
EMP_NOは主キーであるため、値が重複してはいけません（一意制約）。
すでに存在しているEMP_NOと同じレコードを追加することは、
一意制約に違反するため、レコードの追加に失敗します。
*/

/*　演習2-5　*/
DELETE FROM EMPLOYEE
WHERE EMP_NO = 1110;

SELECT * FROM EMPLOYEE;

/*　演習2-6　*/
DELETE FROM EMPLOYEE;
SELECT * FROM EMPLOYEE;

SELECT * FROM EMPLOYEE;

/*　
※演習が終了したら「環境構築用.sql」を実行してデータを
　リセットしてください。
*/