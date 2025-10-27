<!-- # 表紙 -->
<div class="cover-container">
    <div class="cover-innner">
    <div class="title-wrapper"><h1 class="cover-title">SQL基礎 演習問題</h1></div>
        <div class="create-at-wrapper"><span>2024/12/11</span></div>
        <div class="company-name-wrapper">
        <img class="company-logo-img" src="fullness-logo.png">
        <span class="company-name">株式会社フルネス</span>
        </div>
    </div>
</div>
<!-- # 改ページ -->
<div style="page-break-before:always"></div>

# 演習をはじめる前に
## 演習で使用するテーブル構造とデータ構造
### 1. DEPARTMENT(部署テーブル)
<table border="1" style="text-align: center;">
    <tr style="background-color: #d5f5d5;">
        <th>物理カラム名</th>
        <th>型名</th>
        <th>論理カラム名</th>
        <th>主キー</th>
        <th>NOT NULL</th>
    </tr>
    <tr><td>DEPT_NO</td><td>NUMBER(3)</td><td>部署番号</td><td>〇</td><td></td></tr>
    <tr><td>DEPT_NAME</td><td>VARCHAR(20)</td><td>部署名</td><td></td><td></td></tr>
</table>
<h5> 表-1 DEPARTMENT(部署テーブル)の構造</h5> 

<table border="1" style="text-align: center;">
    <tr style="background-color: #d5f5d5;">
        <th>DEPT_NO</th>
        <th>DEPT_NAME</th>
    </tr>
    <tr><td>101</td><td>総務部</td></tr>
    <tr><td>102</td><td>経理部</td></tr>
    <tr><td>103</td><td>人事部</td></tr>
    <tr><td>104</td><td>開発部</td></tr>
    <tr><td>105</td><td>営業部</td></tr>
</table>
<h5> 表-2 部署テーブルのデータ</h5> 

<!-- # 改ページ -->
<div style="page-break-before:always"></div> 

## 演習で使用するテーブル構造とデータ構造
### 2. EMPLOYEE(社員テーブル)
<table border="1" style="text-align: center;">
    <tr style="background-color: #d5f5d5;">
        <th>物理カラム名</th>
        <th>型名</th>
        <th>論理カラム名</th>
        <th>主キー</th>
        <th>NOT NULL</th>
    </tr>
    <tr><td>EMP_NO</td><td>NUMERIC(4)</td><td>社員番号</td><td>〇</td><td></td></tr>
    <tr><td>EMP_NAME</td><td>VARCHAR(20)</td><td>社員名</td><td></td><td></td></tr>
    <tr><td>BIRTHDAY</td><td>DATE</td><td>生年月日</td><td></td><td></td></tr>
    <tr><td>DEPT_NO</td><td>NUMERIC(3)</td><td>部署番号</td><td></td><td></td></tr>
</table>
<h5> 表-3 EMPLOYEE(社員テーブル)の構造</h5> 

<table border="1" style="text-align: center;">
    <tr style="background-color: #d5f5d5;">
        <th>EMP_NO</th>
        <th>EMP_NAME</th>
        <th>BIRTHDAY</th>
        <th>DEPT_NO</th>
    </tr>
    <tr><td>1001</td><td>田中</td><td>1982-02-02</td><td>102</td></tr>
    <tr><td>1002</td><td>鈴木</td><td>1985-03-03</td><td>101</td></tr>
    <tr><td>1003</td><td>佐藤</td><td>1977-04-04</td><td>104</td></tr>
    <tr><td>1004</td><td>井上</td><td>1986-05-05</td><td>105</td></tr>
    <tr><td>1005</td><td>加藤</td><td>1975-06-06</td><td>103</td></tr>
    <tr><td>1006</td><td>松本</td><td>1983-07-07</td><td>104</td></tr>
    <tr><td>1007</td><td>山下</td><td>1979-08-08</td><td>105</td></tr>
    <tr><td>1008</td><td>渡辺</td><td>1971-09-09</td><td>104</td></tr>
    <tr><td>1001</td><td>山本</td><td>1988-01-01</td><td></td></tr>
</table>
<h5> 表-4 社員テーブルのデータ</h5> 

<!-- # 改ページ -->
<div style="page-break-before:always"></div> 

## 演習で使用するテーブル構造とデータ構造
### 3. PARTTIME(アルバイトテーブル)
<table border="1" style="text-align: center;">
    <tr style="background-color: #d5f5d5;">
        <th>物理カラム名</th>
        <th>型名</th>
        <th>論理カラム名</th>
        <th>主キー</th>
        <th>NOT NULL</th>
    </tr>
    <tr><td>PART_NO</td><td>NUMERIC(4)</td><td>アルバイト番号</td><td>〇</td><td></td></tr>
    <tr><td>PART_NAME</td><td>VARCHAR(20)</td><td>アルバイト名</td><td></td><td></td></tr>
</table>
<h5> 表-5 PARTTIME(アルバイトテーブル)の構造</h5> 

<table border="1" style="text-align: center;">
    <tr style="background-color: #d5f5d5;">
        <th>PART_NO</th>
        <th>PART_NAME</th>
    </tr>
    <tr><td>9001</td><td>佐藤</td></tr>
    <tr><td>9002</td><td>森田</td></tr>
    <tr><td>9003</td><td>鈴木</td></tr>
</table>
<h5> 表-6 アルバイトテーブルのデータ</h5> 


<!-- # 改ページ -->
<div style="page-break-before:always"></div>

# 演習問題-01 DML(参照系SQL)
## 参照系SQLの実行
### 演習01-1
社員テーブルからすべてのレコードとカラムを取得するSQLを実行しなさい。
### 演習01-2
社員テーブルから部署番号を取得するSQLを実行しなさい。<br/>
ただし、部署番号は重複しないように取得すること。
### 演習01-3
社員テーブルから、社員番号が1005のレコードの社員番号、社員名、生年月日を取得するSQLを実行しなさい。
### 演習01-4
社員テーブルから、部署番号が102以上104以下のレコードの社員名、部署番号を取得するSQLを実行しなさい。
### 演習01-5
社員テーブルから、部署番号がNULLのレコードのすべてのカラムを取得するSQLを実行しなさい。
### 演習01-6
社員テーブルから、部署番号が104以外のレコードの社員番号、社員名、部署番号を取得するSQLを実行しなさい。
### 演習01-7
社員テーブルから、部署番号が101または105のレコードの社員名、部署番号を取得するSQLを実行しなさい。
### 演習01-8
社員テーブルから、社員名が「山」で始まるレコードの社員名を取得するSQLを実行しなさい。
### 演習01-9
社員テーブルを年齢の若い順に並べ替えて、すべてのレコードとカラムを取得するSQLを実行しなさい。

<div style="page-break-before:always"></div>

# 演習問題-01 DML(参照系SQL)
## 参照系SQLの実行
### 演習01-10
社員テーブルを部署番号の降順、年齢の高い順に並べ替えて、すべてのレコードとカラムを取得するSQLを実行しなさい。
### 演習01-11
社員テーブルからすべてのレコードの社員名、生年月日を取得するSQLを実行しなさい。<br/>ただし、生年月日はYYYY年MM月DD日の書式で取得すること。
### 演習01-12
社員テーブルから、部署番号は何種類あるかを取得するSQLを実行しなさい。
### 演習01-13
社員テーブルから、一番大きな数値の社員番号を取得するSQLを実行しなさい。<br/>ただし、カラム名には「最大」という別名をつけること。
### 演習01-14
社員テーブルを部署ごとに分類し、各部署で年齢の一番若い社員の部署番号、生年月日を取得するSQLを実行しなさい。
### 演習01-15
社員テーブルから、2名以上の社員が所属している部署において、それぞれの部署の中で一番年齢が高い社員の生年月日を部署番号と共に取得するSQLを実行しなさい。

<div style="page-break-before:always"></div>

# 演習問題-02 DML(更新系SQL)
## 更新系SQLの実行
### 演習02-1
社員テーブルの全社員の社員番号に100加算するSQLを実行しなさい。その結果を確認するための参照系のSQLも合わせて実行しなさい。
### 演習02-2
社員テーブルの社員番号1104のレコードの部署番号を101に更新するSQLを実行しなさい。</br>その結果を確認するための参照系のSQLも合わせて実行しなさい。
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

### 演習02-4
演習2-3で実行したSQLを、再度実行するとどうなるか、確認しなさい。</br>また、なぜそうなるか理由を考えなさい。
### 演習02-5
社員テーブルから、社員番号1110のレコードを削除するSQLを実行しなさい。</br>その結果を確認するための参照系のSQLも合わせて実行しなさい。
### 演習02-6
社員テーブルから、全レコードを削除するSQLを実行しなさい。</br>その結果を確認するための参照系のSQLも合わせて実行しなさい。

#### ※演習が終了したら「環境構築用.sql」を実行してデータをリセットしてください。

<div style="page-break-before:always"></div>

# 演習問題-03 テーブル結合
## テーブル結合SQLの実行
### 演習03-1
社員テーブルと部署テーブルを結合して、すべてのレコードの社員番号、社員名、部署名を取得するSQLを実行しなさい。
</br>ただし、テーブル別名を使用し、WHERE句を使用した結合で記述すること。

### 演習03-2
社員テーブルと部署テーブルを直積結合するSQLを実行しなさい。
### 演習03-3
社員テーブルに対して、部署テーブルを内部結合して、すべてのカラムを取得するSQLを実行しなさい。
### 演習03-4
社員テーブルに対して、部署テーブルを左側外部結合して、社員番号、社員名、部署名を取得するSQLを実行しなさい。
### 演習03-5
社員テーブルに対して、部署テーブルを自然結合して、すべてのカラムを取得するSQLを実行しなさい。

<div style="page-break-before:always"></div>

# 演習問題-04 副問合せ
## 副問合せSQLの実行
### 演習04-1
社員テーブルと部署テーブルから、部署名が「営業部」の社員名を取得するSQLを実行しなさい。
</br>ただし、IN演算子を使用すること。

### 演習04-2
演習04-1をEXISTSを使用したSQLに書き換えて実行しなさい。
### 演習04-3
社員テーブルと部署テーブルから、部署テーブルに登録されている部署に所属していない社員の社員名を取得するSQLを実行しなさい。
</br>ただし、NOT EXISTS演算子を使用すること。

### 演習04-4
演習04-3をNOT IN演算子を使用したSQLに書き換えて実行しなさい。
### 演習04-5
社員テーブルと部署テーブルから、社員名と部署名を取得するSQLを実行しなさい。
</br>ただし、SELECT句に副問い合わせを使用すること。

### 演習04-6
社員テーブルと部署テーブルから、部署テーブルに登録されている部署に所属している社員が2人の部署の部署番号を取得するSQLを実行しなさい。
</br>ただし、FROM句に副問い合わせを使用すること。

<div style="page-break-before:always"></div>

### 演習04-7
社員テーブルと部署テーブルから、社員名が「松本」のレコードの部署番号を演習4-6で求めた部署番号に変更するSQLを実行し、その結果を確認するための参照系のSQLも合わせて実行しなさい。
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

### 演習04-9
社員テーブルから、部署名が「人事部」のレコードを削除するSQLを実行し、その結果を確認するための参照系のSQLも合わせて実行しなさい。

#### ※演習が終了したら「環境構築用.sql」を実行してデータをリセットしてください。

<div style="page-break-before:always"></div>

# 演習問題-05 和集合
## 和集合SQLの実行
### 演習05-1
社員テーブルから社員名を取得するSQLの結果とアルバイトテーブルからアルバイト名を取得するSQLの結果を結合し、すべてを取得するSQLを実行しなさい。
### 演習05-2
演習05-1の結果から社員名とアルバイト名が同じ名前を排除した結果を取得するSQLを実行しなさい。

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

<div style="page-break-before:always"></div>

# 演習問題-06 テーブルの作成
## テーブル作成SQLの実行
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

<div style="page-break-before:always"></div>

# 演習問題-07 制約
## 制約作成SQLの実行
### 演習07-1
試験テーブルの生徒番号は、生徒テーブルの生徒番号を参照させたいが、テーブル作成時には外部キー、参照制約について定義していない。SQLコマンドで試験テーブルに外部キーと参照制約の定義を追加しなさい。
### 演習07-2
試験テーブルに存在している生徒番号1のレコードを、生徒テーブルから削除しようとするとどうなるか確認しなさい。
### 演習07-3
生徒テーブルに存在していない生徒番号11のレコードを試験テーブルに追加しようとするとどうなるか確認しなさい。

<div style="page-break-before:always"></div>

# 演習問題-08 ビュー
## ビュー作成と操作SQLの実行
### 演習08-1
生徒名が「福」で始まるレコードの各教科の点数を取得するSQLを、副問い合わせを使って実行しなさい。
### 演習08-2
演習08-1で作ったSQLを、V_STUDENTというビューとして登録しなさい。
### 演習08-3
演習08-2で作成したビューの全カラムを取得するSQLを実行しなさい。
### 演習08-4
演習08-2で作成したビューを削除するSQLを実行しなさい。
</br>また、ビューを削除してもビューの基となった生徒テーブルや試験テーブルに影響がないことを参照系SQLを実行して確認しなさい。

<div style="page-break-before:always"></div>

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
### 演習09-2: COMMITについて確認する
1. BEGIN文を実行する。
2. 生徒テーブルから生徒番号が7のレコードのクラスを「3C」に更新する。
3. 参照系SQLを実行し、2の更新が反映されていることを確認する。
4. 試験テーブルから生徒番号が10のレコードを削除する。
5. 参照系SQLを実行し、4の更新が反映されていることを確認する。
6. COMMIT文を実行する。
7. 生徒テーブルと試験テーブルに対して参照系SQLを実行し、2と4の更新が反映されていることを確認する。

<div style="page-break-before:always"></div>

# 演習問題-10 ロック
## 暗黙的なロックと明示的なロックを確認する
### 演習準備
#### クライアントAの起動
1. [SQL Shell(psql)]を起動し、以下の内容でログインする。
<table border="1">
    <thead>
        <tr style="background-color: #d5f5d5;">
            <th>項目</th>
            <th>値</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <th>Server [localhost]:</th>
            <td>enterキー</td>
        </tr>
        <tr>
            <th>Database [postgres]:</th>
            <td>exercise</td>
        </tr>
        <tr>
            <th>Port [5432]:</th>
            <td>enterキー</td>
        </tr>
        <tr>
            <th>Username [postgres]:</th>
            <td>postgres</td>
        </tr>
        <tr>
            <th>Client Encoding [SJIS]:</th>
            <td>enterキー</td>
        </tr>
    </tbody>
</table>
[exercise=#]が表示される。

#### クライアントBの起動
1. [SQL Shell(psql)]を起動し、以下の内容でログインする。
<table border="1">
    <thead>
        <tr style="background-color: #d5f5d5;">
            <th>項目</th>
            <th>値</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <th>Server [localhost]:</th>
            <td>enterキー</td>
        </tr>
        <tr>
            <th>Database [postgres]:</th>
            <td>exercise</td>
        </tr>
        <tr>
            <th>Port [5432]:</th>
            <td>enterキー</td>
        </tr>
        <tr>
            <th>Username [postgres]:</th>
            <td>postgres</td>
        </tr>
        <tr>
            <th>Client Encoding [SJIS]:</th>
            <td>enterキー</td>
        </tr>
        <tr>
            <th>ユーザー exercise のパスワード:</th>
            <td>exercise</td>
        </tr>
    </tbody>
</table>
[exercise=#]が表示される。

<div style="page-break-before:always"></div>

# 演習問題-10 ロック
## 暗黙的なロックと明示的なロックを確認する
### 演習10-1： 暗黙的なロックについて確認する
#### [クライアントA]
1. BEGIN文を実行する。
2. STUDENT(生徒)テーブルから生徒番号が10のレコードのクラスを「3D」に更新する。
3. SELECT文を実行して、クラスが更新されていることを確認する。
#### [クライアントB]
4. 2で実施した更新は、反映されていないことを確認する。
5. BEGIN文を実行する。
6. STUDENT(生徒)テーブルから生徒番号が1のレコードのクラスを「3E」に更新する。
7. SELECT文を実行して、クラスが更新されていることを確認する。
#### [クライアントA]
8. 6で実施した更新は、反映されていないことを確認する。
#### [クライアントB]
9. STUDENT(生徒)テーブルから生徒番号が10のレコードのクラスを「3F」に更新する。
</br>生徒番号10のレコードはクライアントAによって、暗黙的なロックが該当レコードに対してかけられており、クライアントBの処理が待たされている(処理結果が表示されない)ことを確認する。

#### [クライアントA]
10. COMMIT文を実行する。
11. 2で実施した更新が反映されていることを確認する。
#### [クライアントB]
12. クライアントAによるロックが解除され、9で実施した更新が実行されたことを確認する。
13. 9で実施した更新が反映されていることを確認する。
#### [クライアントA]
14. 9で実施した更新が反映されていないことを確認する。
15. BEGIN文を実行する。
16. STUDENT(生徒)テーブルから生徒番号が1のレコードのクラスを「3G」に更新する。
</br>生徒番号1のレコードはクライアントBによって、暗黙的なロックが該当レコードに対してかけられており、クライアントAの処理が待たされている(処理結果が表示されない)ことを確認する。

#### [クライアントB]
17. ROLLBACK文を実行する。
18. クライアントBによるトランザクション処理(6と9)が取り消されていることを確認する。
#### [クライアントA]
19. クライアントBによるロックが解除され、16の処理が実行されたことを確認する。
20. 16で実施した更新が反映されていることを確認する。
21. COMMIT文を実行する。
22. 2と16で実施した更新が反映されていることを確認する。
#### [クライアントB]
23. 2と16で実施した更新が反映されていることを確認する。

<div style="page-break-before:always"></div>

# 演習問題-10 ロック
## 暗黙的なロックと明示的なロックを確認する
### 演習10-2： 明示的なロックについて確認する
#### [クライアントA]
1. BEGIN文を実行する。
2. STUDENT(生徒)テーブルから生徒番号が5のレコードに対して、該当レコードに対して明示的なロックを行う。
#### [クライアントB]
3. BEGIN文を実行する。
4. STUDENT(生徒)テーブルから生徒番号が5のレコードに対して、該当レコードに対して明示的なロックを行う。
</br>生徒番号5のレコードはクライアントAによって、暗黙的なロックが該当レコードに対してかけられており、クライアントBの処理が待たされている(処理結果が表示されない)ことを確認する。

#### [クライアントA]
5. STUDENT(生徒)テーブルから生徒番号が5のレコードのクラスを「3A」に更新する。
6. COMMIT文を実行する。
7. 5で実施した更新が反映されていることを確認する。
#### [クライアントB]
8. クライアントAによるロックが解除され、4の更新処理が実行されたことを確認し、5で実施した更新が反映されていることを確認する。
9. STUDENT(生徒)テーブルから生徒番号が5のレコードのクラスを「3C」に更新する。
10. COMMIT文を実行する。
11. 9で実施した更新が反映されていることを確認する。
#### [クライアントA]
12. 9で実施した更新が反映されていることを確認する。


