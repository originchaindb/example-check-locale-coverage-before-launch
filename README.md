# Check locale coverage before launch

**Digital publishing** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3909) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#check-locale-coverage-before-launch)

**Can both pages launch in three languages?** An editor wants a clean list of missing translations. Counting every row together could hide a page that hasn't reached the minimum.

Give each article its own folder. Count the different language labels inside that folder before combining anything.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-check-locale-coverage-before-launch.git
cd example-check-locale-coverage-before-launch
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | article | language |
| --- | --- | --- |
| A | News | en |
| B | News | de |
| C | News | es |
| D | Help | en |
| E | Help | es |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.locales` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT article, COUNT(DISTINCT language) AS translations
FROM unishop.locales
GROUP BY article
ORDER BY article;
```

News has three languages and Help has two. A duplicate translation in one language should not increase the count.

### 2. Answer the question

```sql
SELECT article
FROM unishop.locales
GROUP BY article HAVING COUNT(DISTINCT language) < 3;
```

Keep articles below three languages. Help needs attention. In this sample the missing language is German.

```json
[
  {
    "article": "Help"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

A count alone cannot prove the exact languages are right. Compare the required list with the actual codes before launch.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
