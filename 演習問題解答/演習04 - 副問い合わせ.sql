/* 【演習04】 */
/* 副問い合わせ */
/* 演習4-1 */
SELECT EMP_NAME
FROM EMPLOYEE E
WHERE E.DEPT_NO IN
(
 SELECT DEPT_NO
 FROM DEPARTMENT D
 WHERE D.DEPT_NAME = '営業部'
 ) ;

/* 演習4-2 */
SELECT EMP_NAME
FROM EMPLOYEE E
WHERE EXISTS
(
 SELECT *
 FROM DEPARTMENT D
 WHERE D.DEPT_NAME = '営業部'
 AND
 E.DEPT_NO = D.DEPT_NO
 );

/* 演習4-2：補足
EMPLOYEEテーブルからEMP_NAME（従業員の名前）を選択します。
この選択は、サブクエリ内の条件に基づいてフィルタリングされます。
サブクエリはDEPARTMENTテーブルを参照し、部門名が「営業部」であるレコードを探します。
サブクエリの中で、EMPLOYEEテーブルのDEPT_NO（部門番号）とDEPARTMENTテーブルの
DEPT_NOが一致するレコードを探します。
サブクエリが1つ以上の結果を返す場合（つまり、少なくとも1人の従業員が「営業部」に所属している場合）、
その従業員の名前が結果として返されます。
要するに、このSQL文は「営業部」に所属しているすべての従業員の名前をリストアップするものです。
 */

/* 演習4-3 */
SELECT EMP_NAME
FROM EMPLOYEE E
WHERE NOT EXISTS
(
 SELECT *
 FROM DEPARTMENT D
 WHERE E.DEPT_NO = D.DEPT_NO
 ) ;

/* 演習4-3：補足
EMPLOYEEテーブルから従業員の名前（EMP_NAME）を選択します。
この選択は、サブクエリ内の条件に基づいてフィルタリングされます。
サブクエリは、DEPARTMENTテーブルを参照して、従業員が所属している部門（DEPT_NO）が
存在するかどうかをチェックします。
NOT EXISTSというキーワードが使われているので、サブクエリが結果を返さない
（つまり、該当する部門が存在しない）場合のみ、メインのクエリが従業員の名前を取得します。
要するに、このSQL文は「部門に所属していないすべての従業員の名前」をリストアップするものです。
 */

/* 演習4-4 */
SELECT EMP_NAME
FROM EMPLOYEE E
WHERE E.DEPT_NO NOT IN
(
 SELECT D.DEPT_NO
 FROM DEPARTMENT D
 ) ;
 /*
※この場合は、E.DEPT_NOにNULLが含まれていますので、
WHERE句の条件が全てのレコードで成立せず、結果が返ってきません。
テキストではNOT IN句の右辺(副問い合わせ結果)にNULLがある場合
結果を戻さないと解説していますが、このようにNOT IN句の左辺でもNULLの状態があると、
WHERE句がtrueにならず、主問い合わせが値を戻さないので注意が必要です。
NULLが想定される場合はCOALESCE関数を使って以下のように書きます。
COALESCE関数はNULLを任意の値へ置き換えることができる関数です。
 */

SELECT EMP_NAME
FROM EMPLOYEE E
WHERE COALESCE(E.DEPT_NO,9999) NOT IN
(
 SELECT D.DEPT_NO
 FROM DEPARTMENT D
 );

/* 演習4-5 */
SELECT E.EMP_NAME,
(
 SELECT D.DEPT_NAME
 FROM DEPARTMENT D
 WHERE E.DEPT_NO = D.DEPT_NO
 )
FROM EMPLOYEE E;

/* 演習4-6 */
SELECT ED.DEPT_NO
FROM
(
 SELECT D.DEPT_NO,COUNT(*) AS 人数
 FROM EMPLOYEE E,DEPARTMENT D
 WHERE E.DEPT_NO = D.DEPT_NO
 GROUP BY D.DEPT_NO
) AS ED
WHERE 人数 = 2;

 /* または */
SELECT ED.DEPT_NO
FROM
(
 SELECT E.DEPT_NO
 FROM EMPLOYEE E,DEPARTMENT D
 WHERE E.DEPT_NO = D.DEPT_NO
 GROUP BY E.DEPT_NO
 HAVING COUNT(*) =2
) ED;

/*
この問題は実は社員テーブルだけで　同じ結果を得ることができます。
*/
SELECT DEPT_NO
FROM EMPLOYEE
GROUP BY DEPT_NO
HAVING COUNT(DEPT_NO)=2;

/* 演習4-7 */
UPDATE EMPLOYEE
SET DEPT_NO =
(
 SELECT ED.DEPT_NO
 FROM
 (
   SELECT D.DEPT_NO,COUNT(*) AS 人数
   FROM EMPLOYEE E,DEPARTMENT D
   WHERE E.DEPT_NO = D.DEPT_NO
   GROUP BY D.DEPT_NO
  ) ED
 WHERE 人数 = 2
)
WHERE EMP_NAME = '松本';

SELECT * FROM EMPLOYEE WHERE EMP_NAME = '松本';

 /* または */
UPDATE EMPLOYEE
SET DEPT_NO =
( 
  SELECT E.DEPT_NO
  FROM EMPLOYEE E,DEPARTMENT D
  WHERE E.DEPT_NO = D.DEPT_NO
  GROUP BY E.DEPT_NO
  HAVING COUNT(*) =2
)
WHERE EMP_NAME = '松本';

SELECT * FROM EMPLOYEE WHERE EMP_NAME = '松本';
/* 演習4-8 */
INSERT INTO EMPLOYEE
(EMP_NO,EMP_NAME,BIRTHDAY,DEPT_NO)
VALUES
(
 (
   SELECT MAX(EMP_NO)+1
   FROM EMPLOYEE
 ),
 '上田','19810102',
 (
   SELECT MIN(DEPT_NO)
   FROM DEPARTMENT
 )
);

SELECT * FROM EMPLOYEE;
/* 演習4-9 */
DELETE FROM EMPLOYEE
WHERE DEPT_NO =
(
 SELECT DEPT_NO
 FROM DEPARTMENT D
 WHERE DEPT_NAME ='人事部'
);

SELECT *
FROM EMPLOYEE E,DEPARTMENT D
WHERE E.DEPT_NO = D.DEPT_NO;

/*　
※演習が終了したら「環境構築用.sql」を実行してデータを
　リセットしてください。
*/