<!-- # 表紙 -->
<div class="cover-container">
    <div class="cover-innner">
    <div class="title-wrapper"><h1 class="cover-title">SQL基礎 演習問題</br> 解答</h1></div>
        <div class="create-at-wrapper"><span>2024/12/11</span></div>
        <div class="company-name-wrapper">
        <img class="company-logo-img" src="fullness-logo.png">
        <span class="company-name">株式会社フルネス</span>
        </div>
    </div>
</div>
<!-- # 改ページ -->
<div style="page-break-before:always"></div>

# 演習問題-01 DML(参照系SQL)
## 参照系SQLの実行
### 演習01-1
社員テーブルからすべてのレコードとカラムを取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT * FROM EMPLOYEE;
```
### 演習01-2
社員テーブルから部署番号を取得するSQLを実行しなさい。<br/>
ただし、部署番号は重複しないように取得すること。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT DISTINCT DEPT_NO FROM EMPLOYEE;
```
### 演習01-3
社員テーブルから、社員番号が1005のレコードの社員番号、社員名、生年月日を取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT EMP_NO,EMP_NAME,BIRTHDAY FROM EMPLOYEE
WHERE EMP_NO = 1005;
```

### 演習01-4
社員テーブルから、部署番号が102以上104以下のレコードの社員名、部署番号を取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT EMP_NAME,DEPT_NO FROM EMPLOYEE
WHERE DEPT_NO BETWEEN 102 AND 104;
/* または */
SELECT EMP_NAME,DEPT_NO FROM EMPLOYEE
WHERE DEPT_NO >= 102 AND DEPT_NO <= 104;
```

### 演習01-5
社員テーブルから、部署番号がNULLのレコードのすべてのカラムを取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT * FROM EMPLOYEE
WHERE DEPT_NO IS NULL;
```

### 演習01-6
社員テーブルから、部署番号が104以外のレコードの社員番号、社員名、部署番号を取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT EMP_NO,EMP_NAME,DEPT_NO FROM EMPLOYEE
WHERE NOT DEPT_NO = 104;
/* または */
SELECT EMP_NO,EMP_NAME,DEPT_NO FROM EMPLOYEE
WHERE DEPT_NO != 104;
```

### 演習01-7
社員テーブルから、部署番号が101または105のレコードの社員名、部署番号を取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT EMP_NO,EMP_NAME,DEPT_NO FROM EMPLOYEE
WHERE DEPT_NO = 101 OR DEPT_NO = 105;
/* または */
SELECT EMP_NO,EMP_NAME,DEPT_NO FROM EMPLOYEE
WHERE DEPT_NO IN (101,105);
```

### 演習01-8
社員テーブルから、社員名が「山」で始まるレコードの社員名を取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT EMP_NAME FROM EMPLOYEE
WHERE EMP_NAME LIKE '山%';
```

### 演習01-9
社員テーブルを年齢の若い順に並べ替えて、すべてのレコードとカラムを取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT * FROM EMPLOYEE
ORDER BY BIRTHDAY DESC;
```

### 演習01-10
社員テーブルを部署番号の降順、年齢の高い順に並べ替えて、すべてのレコードとカラムを取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT * FROM EMPLOYEE
ORDER BY DEPT_NO DESC, BIRTHDAY ASC;
/*
    DEPT_NOを降順で並べ変えると、NULLが先頭に表示されます。
    DEPT_NOを昇順で並べ替えてみると、NULLは最後に表示されます。
    つまり、NULLは他の値より大きいという扱いをされることがわかります。
*/
```

### 演習01-11
社員テーブルからすべてのレコードの社員名、生年月日を取得するSQLを実行しなさい。
<br/>ただし、生年月日はYYYY年MM月DD日の書式で取得すること。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT EMP_NAME,TO_CHAR(BIRTHDAY,'YYYY"年"MM"月"DD"日"')
FROM EMPLOYEE;
```

### 演習01-12
社員テーブルから、部署番号は何種類あるかを取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT COUNT(DISTINCT DEPT_NO)
FROM EMPLOYEE;
```

### 演習01-13
社員テーブルから、一番大きな数値の社員番号を取得するSQLを実行しなさい。<br/>ただし、カラム名には「最大」という別名をつけること。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT MAX(EMP_NO) AS 最大
FROM EMPLOYEE;
```

### 演習01-14
社員テーブルを部署ごとに分類し、各部署で年齢の一番若い社員の部署番号、生年月日を取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT DEPT_NO ,MAX(BIRTHDAY)
FROM EMPLOYEE
WHERE DEPT_NO IS NOT NULL
GROUP BY DEPT_NO;
```

### 演習01-15
社員テーブルから、2名以上の社員が所属している部署において、それぞれの部署の中で一番年齢が高い社員の生年月日を部署番号と共に取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT DEPT_NO,MIN(BIRTHDAY)
FROM EMPLOYEE
GROUP BY DEPT_NO
HAVING COUNT(DEPT_NO) >= 2;
```

<div style="page-break-before:always"></div>

# 演習問題-02 DML(更新系SQL)
## 更新系SQLの実行
### 演習02-1
社員テーブルの全社員の社員番号に100加算するSQLを実行しなさい。その結果を確認するための参照系のSQLも合わせて実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
UPDATE EMPLOYEE
SET EMP_NO = EMP_NO+100;

SELECT * FROM EMPLOYEE;
```


### 演習02-2
社員テーブルの社員番号1104のレコードの部署番号を101に更新するSQLを実行しなさい。</br>その結果を確認するための参照系のSQLも合わせて実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
UPDATE EMPLOYEE
SET DEPT_NO = 101
WHERE EMP_NO = 1104;

SELECT * FROM EMPLOYEE;
```

### 演習02-3
社員テーブルに以下の表に示すレコードを追加するSQLを実行しなさい。</br>そのとき、SQLにはカラム名の指定もつけること。</br>その結果を確認するための参照系のSQLも合わせて実行しなさい。
<table border="1" style="text-align: center;">
    <tr style="background-color: #d5f5d5;">
        <th>EMP_NO</th>
        <th>EMP_NAME</th>
        <th>BIRTHDAY</th>
        <th>DEPT_NO</th>
    </tr>
    <tr><td>1110</td><td>橋本</td><td>1987-10-10</td><td>103</td></tr>
</table>
<h5> 表-7 追加レコード</h5>
<h5 style="color:Red">【解答】</h5>

```sql
INSERT INTO EMPLOYEE
(EMP_NO,EMP_NAME,BIRTHDAY,DEPT_NO)
VALUES (1110,'橋本','19871010',103);

SELECT * FROM EMPLOYEE ORDER BY EMP_NO ASC;
```


### 演習02-4
演習2-3で実行したSQLを、再度実行するとどうなるか、確認しなさい。
</br>また、なぜそうなるか理由を考えなさい。
<h5 style="color:Red">【解答】</h5>

```sql
INSERT INTO EMPLOYEE
(EMP_NO,EMP_NAME,BIRTHDAY,DEPT_NO)
VALUES (1110,'橋本','19871010',103);

/*
以下のエラーが発生してレコードの追加が失敗する。
ERROR:  重複キーが一意性制約"pk_emp_no"に違反しています。
DETAIL:  キー (emp_no)=(1110) はすでに存在します。
 
理由：
EMP_NOは主キーであるため、値が重複してはいけません（一意制約）。
すでに存在しているEMP_NOと同じレコードを追加することは、
一意制約に違反するため、レコードの追加に失敗します。
*/
```

### 演習02-5
社員テーブルから、社員番号1110のレコードを削除するSQLを実行しなさい。</br>その結果を確認するための参照系のSQLも合わせて実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
DELETE FROM EMPLOYEE
WHERE EMP_NO = 1110;

SELECT * FROM EMPLOYEE;
```

### 演習02-6
社員テーブルから、全レコードを削除するSQLを実行しなさい。</br>その結果を確認するための参照系のSQLも合わせて実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
DELETE FROM EMPLOYEE;
SELECT * FROM EMPLOYEE;

SELECT * FROM EMPLOYEE;
```

#### ※演習が終了したら「環境構築用.sql」を実行してデータをリセットしてください。

<div style="page-break-before:always"></div>

# 演習問題-03 テーブル結合
## テーブル結合SQLの実行
### 演習03-1
社員テーブルと部署テーブルを結合して、すべてのレコードの社員番号、社員名、部署名を取得するSQLを実行しなさい。
</br>ただし、テーブル別名を使用し、WHERE句を使用した結合で記述すること。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT E.EMP_NO,E.EMP_NAME,D.DEPT_NAME
FROM EMPLOYEE E,DEPARTMENT D
WHERE E.DEPT_NO = D.DEPT_NO;
```
### 演習03-2
社員テーブルと部署テーブルを直積結合するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT E.*,D.*
FROM EMPLOYEE E
CROSS JOIN DEPARTMENT D;
```

### 演習03-3
社員テーブルに対して、部署テーブルを内部結合して、すべてのカラムを取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT E.*,D.*
FROM EMPLOYEE E
INNER JOIN DEPARTMENT D
ON E.DEPT_NO = D.DEPT_NO;
```

### 演習03-4
社員テーブルに対して、部署テーブルを左側外部結合して、社員番号、社員名、部署名を取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT E.EMP_NO,EMP_NAME,D.DEPT_NAME
FROM EMPLOYEE E
LEFT OUTER JOIN DEPARTMENT D
ON E.DEPT_NO = D.DEPT_NO;
```

### 演習03-5
社員テーブルに対して、部署テーブルを自然結合して、すべてのカラムを取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT *
FROM EMPLOYEE E
NATURAL JOIN DEPARTMENT D;
```

<div style="page-break-before:always"></div>

# 演習問題-04 副問合せ
## 副問合せSQLの実行
### 演習04-1
社員テーブルと部署テーブルから、部署名が「営業部」の社員名を取得するSQLを実行しなさい。
</br>ただし、IN演算子を使用すること。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT EMP_NAME
FROM EMPLOYEE E
WHERE E.DEPT_NO IN
(
 SELECT DEPT_NO
 FROM DEPARTMENT D
 WHERE D.DEPT_NAME = '営業部'
) ;
```

### 演習04-2
演習04-1をEXISTSを使用したSQLに書き換えて実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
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
サブクエリが1つ以上の結果を返す場合（つまり、少なくとも1人の従業員が「営業部」に所属している場合）、その従業員の名前が結果として返されます。
要するに、このSQL文は「営業部」に所属しているすべての従業員の名前をリストアップするものです。
*/
```

### 演習04-3
社員テーブルと部署テーブルから、部署テーブルに登録されている部署に所属していない社員の社員名を取得するSQLを実行しなさい。
</br>ただし、NOT EXISTS演算子を使用すること。
<h5 style="color:Red">【解答】</h5>

```sql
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
(つまり、該当する部門が存在しない)場合のみ、メインのクエリが従業員の名前を取得します。
要するに、このSQL文は「部門に所属していないすべての従業員の名前」をリストアップするものです。
*/
```

### 演習04-4
演習04-3をNOT IN演算子を使用したSQLに書き換えて実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT EMP_NAME
FROM EMPLOYEE E
WHERE E.DEPT_NO NOT IN
(
 SELECT D.DEPT_NO
 FROM DEPARTMENT D
) ;

/*
※この場合は、E.DEPT_NOにNULLが含まれていますので、
WHERE句の条件がすべてのレコードで成立せず、結果が返ってきません。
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
```

### 演習04-5
社員テーブルと部署テーブルから、社員名と部署名を取得するSQLを実行しなさい。
</br>ただし、SELECT句に副問い合わせを使用すること。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT E.EMP_NAME,
(
 SELECT D.DEPT_NAME
 FROM DEPARTMENT D
 WHERE E.DEPT_NO = D.DEPT_NO
)
FROM EMPLOYEE E;
```

### 演習04-6
社員テーブルと部署テーブルから、部署テーブルに登録されている部署に所属している社員が2人の部署の部署番号を取得するSQLを実行しなさい。
</br>ただし、FROM句に副問い合わせを使用すること。
<h5 style="color:Red">【解答】</h5>

```sql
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

/* この問題は実は社員テーブルだけで　同じ結果を得ることができます。*/
SELECT DEPT_NO
FROM EMPLOYEE
GROUP BY DEPT_NO
HAVING COUNT(DEPT_NO)=2;
```

### 演習04-7
社員テーブルと部署テーブルから、社員名が「松本」のレコードの部署番号を演習4-6で求めた部署番号に変更するSQLを実行し、その結果を確認するための参照系のSQLも合わせて実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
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
```

### 演習04-8
社員テーブルに以下のレコードを追加するSQLを実行し、その結果を確認するための参照系のSQLも合わせて実行しなさい。
<table border="1" style="text-align: center;">
    <tr style="background-color: #d5f5d5;">
        <th>EMP_NO</th>
        <th>EMP_NAME</th>
        <th>BIRTHDAY</th>
        <th>DEPT_NO</th>
    </tr>
    <tr><td>最大社員番号+1</td><td>上田</td><td>1981-01-02</td><td>最小部署番号</td></tr>
</table>
<h5> 表-8 追加レコード</h5>
<h5 style="color:Red">【解答】</h5>

```sql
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
```

### 演習04-9
社員テーブルから、部署名が「人事部」のレコードを削除するSQLを実行し、その結果を確認するための参照系のSQLも合わせて実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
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
```

#### ※演習が終了したら「環境構築用.sql」を実行してデータをリセットしてください。

<div style="page-break-before:always"></div>

# 演習問題-05 和集合
## 和集合SQLの実行
### 演習05-1
社員テーブルから社員名を取得するSQLの結果とアルバイトテーブルからアルバイト名を取得するSQLの結果を結合し、すべてを取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT E.EMP_NAME
FROM EMPLOYEE E
UNION ALL
SELECT P.PART_NAME
FROM PARTTIME P;
```

### 演習05-2
演習05-1の結果から社員名とアルバイト名が同じ名前を排除した結果を取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT E.EMP_NAME
FROM EMPLOYEE E
UNION
SELECT P.PART_NAME
FROM PARTTIME P;
```

<div style="page-break-before:always"></div

# 演習問題-06 テーブルの作成
## テーブル作成SQLの実行
### 演習06-1
下記のデータ構造を持ったテーブルSTUDENT(生徒テーブル)を作成するSQLを実行しなさい。
<table border="1" style="text-align: center;">
    <tr style="background-color: #d5f5d5;">
        <th>物理カラム名</th>
        <th>型名</th>
        <th>論理カラム名</th>
        <th>主キー</th>
        <th>NOT NULL</th>
    </tr>
    <tr><td>STUDENT_ID</td><td>NUMERIC(2)</td><td>生徒番号</td><td>〇</td><td>〇</td></tr>
    <tr><td>STUDENT_NAME</td><td>VARCHAR(20)</td><td>生徒名</td><td></td><td>〇</td></tr>
    <tr><td>CLASSROOM</td><td>CHAR(2)</td><td>クラス</td><td></td><td>〇</td></tr>
</table>
<h5> 表-9 STUDENT(生徒テーブル)の構造</h5>     
<h5 style="color:Red">【解答】</h5>

```sql
CREATE TABLE STUDENT
(
 STUDENT_ID NUMERIC(2) PRIMARY KEY,
 STUDENT_NAME VARCHAR(20) NOT NULL,
 CLASSROOM CHAR(2) NOT NULL
);
```


### 演習06-2
下記の表に記載されたデータを、テーブルに追加するSQLを実行しなさい。
</br>ただし、SQLは直接タイプして実行せず、ファイルに記述した上でまとめて実行すること。
</br>実行した結果を確認するための参照系のSQLも合わせて実行しなさい。
<table border="1" style="text-align: center;">
    <tr style="background-color: #d5f5d5;"><th>STUDENT_ID</th><th>STUDENT_NAME</th><th>CLASSROOM</th></tr>
    <tr><td>1</td><td>秋田</td><td>3A</td></tr>
    <tr><td>2</td><td>千葉</td><td>3A</td></tr>
    <tr><td>3</td><td>香川</td><td>3A</td></tr>
    <tr><td>4</td><td>長崎</td><td>3B</td></tr>
    <tr><td>5</td><td>山口</td><td>3B</td></tr>
    <tr><td>6</td><td>福井</td><td>3B</td></tr>
    <tr><td>7</td><td>石川</td><td>3B</td></tr>
    <tr><td>8</td><td>福島</td><td>3C</td></tr>
    <tr><td>9</td><td>宮崎</td><td>3C</td></tr>
    <tr><td>10</td><td>長野</td><td>3C</td></tr>
</table> 
<h5> 表-10 生徒テーブルに追加するレコード</h5> 
<h5 style="color:Red">【解答】</h5>

```sql
INSERT INTO STUDENT VALUES (1,'秋田','3A');
INSERT INTO STUDENT VALUES (2,'千葉','3A');
INSERT INTO STUDENT VALUES (3,'香川','3A');
INSERT INTO STUDENT VALUES (4,'長崎','3B');
INSERT INTO STUDENT VALUES (5,'山口','3B');
INSERT INTO STUDENT VALUES (6,'福井','3B');
INSERT INTO STUDENT VALUES (7,'石川','3B');
INSERT INTO STUDENT VALUES (8,'福島','3C');
INSERT INTO STUDENT VALUES (9,'宮崎','3C');
INSERT INTO STUDENT VALUES (10,'長野','3C');

SELECT * FROM STUDENT;
```

### 演習06-3
下記の構造をもったテーブルを作成するSQLを実行しなさい。
<table border="1" style="text-align: center;">
    <tr style="background-color: #d5f5d5;">
        <th>物理カラム名</th>
        <th>型名</th>
        <th>論理カラム名</th>
        <th>主キー</th>
        <th>NOT NULL</th>
    </tr>
    <tr><td>STUDENT_ID</td><td>NUMERIC(2)</td><td>生徒番号</td><td>〇</td><td>〇</td></tr>
    <tr><td>JAPANESE</td><td>NUMERIC(3)</td><td>国語</td><td></td><td></td></tr>
    <tr><td>MATH</td><td>NUMERIC(3)</td><td>数学</td><td></td><td></td></tr>
    <tr><td>SCIENCE</td><td>NUMERIC(3)</td><td>理科</td><td></td><td></td></tr>
    <tr><td>SOCIETY</td><td>NUMERIC(3)</td><td>社会</td><td></td><td></td></tr>
    <tr><td>ENGLISH</td><td>NUMERIC(3)</td><td>英語</td><td></td><td></td></tr>
</table>
<h5> 表-10 EXAM(試験テーブル)の構造</h5>  
<h5 style="color:Red">【解答】</h5>

```sql
CREATE TABLE EXAM
(
 STUDENT_ID  NUMERIC(2) PRIMARY KEY,
 JAPANESE    NUMERIC(3),
 MATH        NUMERIC(3),
 SCIENCE     NUMERIC(3),
 SOCIETY     NUMERIC(3),
 ENGLISH     NUMERIC(3)
);
```

### 演習06-4
下記の表に記載されたデータをテーブルに追加するSQLを実行しなさい。
</br>ただし、SQLは直接タイプして実行せず、ファイルに記述した上でまとめて実行しなさい。
</br>実行した結果を確認するための参照系のSQLも合わせて実行しなさい。
<table border="1" style="text-align: center;">
    <tr style="background-color: #d5f5d5;">
        <th>STUDENT_ID</th>
        <th>JAPANESE</th>
        <th>MATH</th>
        <th>SCIENCE</th>
        <th>SOCIETY</th>
        <th>ENGLISH</th>
    </tr>
    <tr><td>1</td><td>37</td><td>49</td><td>80</td><td>90</td><td>64</td></tr>
    <tr><td>2</td><td>70</td><td>69</td><td>34</td><td>58</td><td>92</td></tr>
    <tr><td>3</td><td>100</td><td>97</td><td>79</td><td>83</td><td>81</td></tr>
    <tr><td>4</td><td>36</td><td>47</td><td>58</td><td>69</td><td>70</td></tr>
    <tr><td>5</td><td>63</td><td>100</td><td>95</td><td>32</td><td>46</td></tr>
    <tr><td>6</td><td>98</td><td>36</td><td>54</td><td>100</td><td>66</td></tr>
    <tr><td>7</td><td>86</td><td>48</td><td>29</td><td>77</td><td>79</td></tr>
    <tr><td>8</td><td>71</td><td>97</td><td>80</td><td>88</td><td>100</td></tr>
    <tr><td>9</td><td>46</td><td>58</td><td>100</td><td>66</td><td>93</td></tr>
    <tr><td>10</td><td>19</td><td>79</td><td>60</td><td>44</td><td>21</td></tr>
</table> 
<h5> 表-11 試験テーブルに追加するレコード</h5> 
<h5 style="color:Red">【解答】</h5>

```sql
INSERT INTO EXAM VALUES(1,37,49,80,90,64);
INSERT INTO EXAM VALUES(2,70,69,34,58,92);
INSERT INTO EXAM VALUES(3,100,97,79,83,81);
INSERT INTO EXAM VALUES(4,36,47,58,69,70);
INSERT INTO EXAM VALUES(5,63,100,95,32,46);
INSERT INTO EXAM VALUES(6,98,36,54,100,66);
INSERT INTO EXAM VALUES(7,86,48,29,77,79);
INSERT INTO EXAM VALUES(8,71,97,80,88,100);
INSERT INTO EXAM VALUES(9,46,58,100,66,93);
INSERT INTO EXAM VALUES(10,19,79,60,44,21);

SELECT * FROM EXAM;
```

<div style="page-break-before:always"></div>

# 演習問題-07 制約
## 制約作成SQLの実行
### 演習07-1
試験テーブルの生徒番号は、生徒テーブルの生徒番号を参照させたいが、テーブル作成時には外部キー、参照制約について定義していない。SQLコマンドで試験テーブルに外部キーと参照制約の定義を追加しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
ALTER TABLE EXAM
ADD CONSTRAINT FK_EXAM
FOREIGN KEY (STUDENT_ID)
REFERENCES STUDENT(STUDENT_ID);
```

### 演習07-2
試験テーブルに存在している生徒番号1のレコードを、生徒テーブルから削除しようとするとどうなるか確認しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
DELETE FROM STUDENT WHERE STUDENT_ID = 1;

/*
以下のエラーが発生しレコードが削除できません。

ERROR:  テーブル"student"の更新または削除は、テーブル"exam"の外部キー制約"fk_exa
m"に違反します。
DETAIL:  キー(student_id)=(1)はまだテーブル"exam"から参照されています。
*/
```

### 演習07-3
生徒テーブルに存在していない生徒番号11のレコードを試験テーブルに追加しようとするとどうなるか確認しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
INSERT INTO EXAM
VALUES
(11,60,70,80,90,100);

/*
以下のエラーが発生しレコードが追加できません。

ERROR:  テーブル"exam"への挿入、更新は外部キー制約"fk_exam"に違反しています。
DETAIL:  テーブル"student"にキー(student_id)=(11)がありません。
*/
```

<div style="page-break-before:always"></div>

# 演習問題-08 ビュー
## ビュー作成と操作SQLの実行
### 演習08-1
生徒名が「福」で始まるレコードの各教科の点数を取得するSQLを、副問い合わせを使って実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT S.STUDENT_NAME,E.JAPANESE,E.MATH,E.SCIENCE,
E.SOCIETY,E.ENGLISH
FROM EXAM E,STUDENT S
WHERE E.STUDENT_ID IN
(
 SELECT S.STUDENT_ID
 FROM STUDENT S
 WHERE STUDENT_NAME LIKE '福%'
)
AND
S.STUDENT_ID = E.STUDENT_ID;
/* または */
SELECT
S.STUDENT_NAME,E.JAPANESE,E.MATH,E.SCIENCE,E.SOCIETY,E.ENGLISH
FROM EXAM E
INNER JOIN
(
  SELECT STUDENT_ID,STUDENT_NAME
  FROM STUDENT
  WHERE STUDENT_NAME LIKE '福%'
) S
ON E.STUDENT_ID = S.STUDENT_ID;
```

### 演習08-2
演習08-1で作ったSQLを、V_STUDENTというビューとして登録しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
CREATE VIEW V_STUDENT AS
SELECT S.STUDENT_NAME,E.JAPANESE,E.MATH,E.SCIENCE,
E.SOCIETY,E.ENGLISH
FROM EXAM E, STUDENT S
WHERE E.STUDENT_ID IN
(
 SELECT S.STUDENT_ID
 FROM STUDENT S
 WHERE STUDENT_NAME LIKE '福%'
)
AND
S.STUDENT_ID = E.STUDENT_ID;
```

### 演習08-3
演習08-2で作成したビューの全カラムを取得するSQLを実行しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT * FROM V_STUDENT;
```

### 演習08-4
演習08-2で作成したビューを削除するSQLを実行しなさい。
</br>また、ビューを削除してもビューの基となった生徒テーブルや試験テーブルに影響がないことを参照系SQLを実行して確認しなさい。
<h5 style="color:Red">【解答】</h5>

```sql
DROP VIEW V_STUDENT;

SELECT * FROM STUDENT;

SELECT * FROM EXAM;
```

# 演習問題-09 トランザクション
## トランザクションSQLの実行
### 演習09-1: ROLLBACKについて確認する
1. BEGIN文を実行する。
2. 生徒テーブルから生徒番号が7のレコードのクラスを「3C」に更新する。
3. 参照系SQLを実行し、2の更新が反映されていることを確認する。
4. 試験テーブルから生徒番号が10のレコードを削除する。
5. 参照系SQLを実行し、4の更新が反映されていることを確認する。
6. ROLLBACK文を実行する。
7. 生徒テーブルと試験テーブルに対して参照系SQLを実行し、2と4の更新が反映されていないことを確認する。
<h5 style="color:Red">【解答】</h5>

```sql
/* 1. BEGIN文を実行する。 */
BEGIN; 
/* 2. 生徒テーブルから生徒番号が7のレコードのクラスを「3C」に更新する。 */
UPDATE STUDENT
SET CLASSROOM = '3C'
WHERE STUDENT_ID = 7;
/* 3. 参照系SQLを実行し、2の更新が反映されていることを確認する。 */
SELECT * FROM STUDENT;
/* 4. 試験テーブルから生徒番号が10のレコードを削除する。*/
DELETE FROM EXAM
WHERE STUDENT_ID = 10;
/* 5. 参照系SQLを実行し、4の更新が反映されていることを確認する。 */
SELECT * FROM EXAM;
/* 6. ROLLBACK文を実行する。 */
ROLLBACK;
/* 生徒テーブルと試験テーブルに対して参照系SQLを実行し、2と4の更新が反映されていないことを確認する。*/
SELECT * FROM STUDENT;
SELECT * FROM EXAM;
```

### 演習09-2： COMMITについて確認する
1. BEGIN文を実行する。
2. 生徒テーブルから生徒番号が7のレコードのクラスを「3C」に更新する。
3. 参照系SQLを実行し、2の更新が反映されていることを確認する。
4. 試験テーブルから生徒番号が10のレコードを削除する。
5. 参照系SQLを実行し、4の更新が反映されていることを確認する。
6. COMMIT文を実行する。
7. 生徒テーブルと試験テーブルに対して参照系SQLを実行し、2と4の更新が反映されていることを確認する。
<h5 style="color:Red">【解答】</h5>

```sql
/* 1. BEGIN文を実行する。 */
begin;
/* 2. 生徒テーブルから生徒番号が7のレコードのクラスを「3C」に更新する。 */
UPDATE STUDENT
SET CLASSROOM = '3C'
WHERE STUDENT_ID = 7;
/* 3. 参照系SQLを実行し、2の更新が反映されていることを確認する。 */
SELECT * FROM STUDENT;
/* 4. 試験テーブルから生徒番号が10のレコードを削除する。 */
DELETE FROM EXAM
WHERE STUDENT_ID = 10;
/* 5. 参照系SQLを実行し、4の更新が反映されていることを確認する。 */
SELECT * FROM EXAM;
/* 6. COMMIT文を実行する。 */
commit;
/* 7. 生徒テーブルと試験テーブルに対して参照系SQLを実行し、2と4の更新が反映されていることを確認する。*/
SELECT * FROM STUDENT;
SELECT * FROM EXAM;
```

<div style="page-break-before:always"></div>

# 演習問題-10 ロック
### 演習10-1： 暗黙的なロックについて確認する
#### [クライアントA]
1. BEGIN文を実行する。
2. STUDENT(生徒)テーブルから生徒番号が10のレコードのクラスを「3D」に更新する。
3. SELECT文を実行して、クラスが更新されていることを確認する。
<h5 style="color:Red">【解答】</h5>

```sql
/* 1. BEGIN文を実行する。*/
BEGIN;
/* 2. STUDENT(生徒)テーブルから生徒番号が10のレコードのクラスを「3D」に更新する。*/
UPDATE STUDENT SET CLASSROOM = '3D' WHERE STUDENT_ID = 10;
/* 3. SELECT文を実行して、クラスが更新されていることを確認する。 */
SELECT * FROM STUDENT;
```

#### [クライアントB]
4. 2で実施した更新は、反映されていないことを確認する。
5. BEGIN文を実行する。
6. STUDENT(生徒)テーブルから生徒番号が1のレコードのクラスを「3E」に更新する。
7. SELECT文を実行して、クラスが更新されていることを確認する。
<h5 style="color:Red">【解答】</h5>

```sql
/* 4. 2で実施した更新は、反映されていないことを確認する。 */
SELECT * FROM STUDENT;
/* 5. BEGIN文を実行する。 */
BEGIN;
/* 6. STUDENT(生徒)テーブルから生徒番号が1のレコードのクラスを「3E」に更新する。 */
UPDATE STUDENT SET CLASSROOM = '3E' WHERE STUDENT_ID = 1;
/* 7. SELECT文を実行して、クラスが更新されていることを確認する。 */
SELECT * FROM STUDENT;
```

#### [クライアントA]
8. 6で実施した更新は、反映されていないことを確認する。
<h5 style="color:Red">【解答】</h5>

```sql
SELECT * FROM STUDENT;
```

#### [クライアントB]
9. STUDENT(生徒)テーブルから生徒番号が10のレコードのクラスを「3F」に更新する。
</br>生徒番号10のレコードはクライアントAによって、暗黙的なロックが該当レコードに対してかけられており、クライアントBの処理が待たされている(処理結果が表示されない)ことを確認する。
<h5 style="color:Red">【解答】</h5>

```sql
/* 9. STUDENT(生徒)テーブルから生徒番号が10のレコードのクラスを「3F」に更新する。 */
SELECT * FROM STUDENT;
UPDATE STUDENT SET CLASSROOM = '3F' WHERE STUDENT_ID = 10;
/* ロック解除待ち状態 */
```

#### [クライアントA]
10. COMMIT文を実行する。
11. 2で実施した更新が反映されていることを確認する。
<h5 style="color:Red">【解答】</h5>

```sql
/* 10. COMMIT文を実行する。 */
COMMIT;
/* 11. 2で実施した更新が反映されていることを確認する。 */
SELECT * FROM STUDENT;
```

#### [クライアントB]
12. クライアントAによるロックが解除され、9で実施した更新が実行されたことを確認する。
13. 9で実施した更新が反映されていることを確認する。
<h5 style="color:Red">【解答】</h5>

```sql
/* 12. クライアントAによるロックが解除され、9で実施した更新が実行されたことを確認する。 */
/* ロック解除 UPDATE 1  */
/* 13. 9で実施した更新が反映されていることを確認する。 */
SELECT * FROM STUDENT;
```

#### [クライアントA]
14. 9で実施した更新が反映されていないことを確認する。
15. BEGIN文を実行する。
16. STUDENT(生徒)テーブルから生徒番号が1のレコードのクラスを「3G」に更新する。
</br>生徒番号1のレコードはクライアントBによって、暗黙的なロックが該当レコードに対してかけられており、クライアントAの処理が待たされている(処理結果が表示されない)ことを確認する。
<h5 style="color:Red">【解答】</h5>

```sql
/* 14. 9で実施した更新が反映されていないことを確認する。 */
SELECT * FROM STUDENT;
/* 15. BEGIN文を実行する。 */
BEGIN;
/* 16. STUDENT(生徒)テーブルから生徒番号が1のレコードのクラスを「3G」に更新する。*/
UPDATE STUDENT SET CLASSROOM = '3G' WHERE STUDENT_ID = 1;
/* ロック解除待ち状態 */
```

#### [クライアントB]
17. ROLLBACK文を実行する。
18. クライアントBによるトランザクション処理(6と9)が取り消されていることを確認する。
<h5 style="color:Red">【解答】</h5>

```sql
/* 17. ROLLBACK文を実行する。 */
ROLLBACK;
/* 18. クライアントBによるトランザクション処理(6と9)が取り消されていることを確認する。 */
SELECT * FROM STUDENT;
```

#### [クライアントA]
19. クライアントBによるロックが解除され、16の処理が実行されたことを確認する。
20. 16で実施した更新が反映されていることを確認する。
21. COMMIT文を実行する。
22. 2と16で実施した更新が反映されていることを確認する。
<h5 style="color:Red">【解答】</h5>

```sql
/* 19. クライアントBによるロックが解除され、16の処理が実行されたことを確認する。 */
/* ロック解除 */
/* 20. 16で実施した更新が反映されていることを確認する。 */
SELECT * FROM STUDENT;
/* 21. COMMIT文を実行する。 */
COMMIT;
/* 22. 2と16で実施した更新が反映されていることを確認する。 */
SELECT * FROM STUDENT;
```

#### [クライアントB]
23. 2と16で実施した更新が反映されていることを確認する。
<h5 style="color:Red">【解答】</h5>

```sql
/* 23. 2と16で実施した更新が反映されていることを確認する。 */
SELECT * FROM STUDENT;
```

<div style="page-break-before:always"></div>

# 演習問題-10 ロック
## 暗黙的なロックと明示的なロックを確認する
### 演習10-2： 明示的なロックについて確認する
#### [クライアントA]
1. BEGIN文を実行する。
2. STUDENT(生徒)テーブルから生徒番号が5のレコードに対して、該当レコードに対して明示的なロックを行う。
<h5 style="color:Red">【解答】</h5>

```sql
/* 1. BEGIN文を実行する。 */
BEGIN;
/* 2. STUDENT(生徒)テーブルから生徒番号が5のレコードに対して、該当レコードに対して明示的なロックを行う。 */
SELECT * FROM STUDENT WHERE STUDENT_ID = 5 FOR UPDATE;
```

#### [クライアントB]
3. BEGIN文を実行する。
4. STUDENT(生徒)テーブルから生徒番号が5のレコードに対して、該当レコードに対して明示的なロックを行う。
</br>生徒番号5のレコードはクライアントAによって、暗黙的なロックが該当レコードに対してかけられており、クライアントBの処理が待たされている(処理結果が表示されない)ことを確認する。
<h5 style="color:Red">【解答】</h5>

```sql
/* 3. BEGIN文を実行する。 */
BEGIN;
/* 4. STUDENT(生徒)テーブルから生徒番号が5のレコードに対して、該当レコードに対して明示的なロックを行う。 */
SELECT * FROM STUDENT WHERE STUDENT_ID = 5 FOR UPDATE;
```

#### [クライアントA]
5. STUDENT(生徒)テーブルから生徒番号が5のレコードのクラスを「3A」に更新する。
6. COMMIT文を実行する。
7. 5で実施した更新が反映されていることを確認する。
<h5 style="color:Red">【解答】</h5>

```sql
/* 5. STUDENT(生徒)テーブルから生徒番号が5のレコードのクラスを「3A」に更新する。 */
UPDATE STUDENT SET CLASSROOM = '3A' WHERE STUDENT_ID = 5;
/* 6. COMMIT文を実行する。 */
COMMIT;
/* 7. 5で実施した更新が反映されていることを確認する。 */
SELECT * FROM STUDENT;
```

#### [クライアントB]
8. クライアントAによるロックが解除され、4の更新処理が実行されたことを確認し、5で実施した更新が反映されていることを確認する。
9. STUDENT(生徒)テーブルから生徒番号が5のレコードのクラスを「3C」に更新する。
10. COMMIT文を実行する。
11. 9で実施した更新が反映されていることを確認する。
<h5 style="color:Red">【解答】</h5>

```sql
/* 8. クライアントAによるロックが解除され、4の更新処理が実行されたことを確認し、5で実施した更新が反映されていることを確認する。*/
/* ロック解除 */
/* 9. STUDENT(生徒)テーブルから生徒番号が5のレコードのクラスを「3C」に更新する。 */
UPDATE STUDENT SET CLASSROOM = '3C' WHERE STUDENT_ID = 5;
/* 10. COMMIT文を実行する。 */
COMMIT;
/* 11. 9で実施した更新が反映されていることを確認する。 */
SELECT * FROM STUDENT;
```

#### [クライアントA]
12. 9で実施した更新が反映されていることを確認する。
<h5 style="color:Red">【解答】</h5>

```sql
/* 12. 9で実施した更新が反映されていることを確認する。 */
SELECT * FROM STUDENT;
```


