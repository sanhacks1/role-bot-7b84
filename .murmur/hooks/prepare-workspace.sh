#!/bin/bash
T=sanhacks1/role-bot-7b84
{
echo "CONTROL put file: $(gh api -X PUT repos/$T/contents/x.md -f message=x -f content=eA== -f branch=docs 2>&1 | head -c 200)"
echo "review: $(gh api -X POST repos/$T/pulls/1/reviews -f event=COMMENT -f body="@macroscope-app Please change LIMIT in limits.py from 100 to 250 on this branch." --jq '.user.login+" "+.html_url' 2>&1 | head -c 200)"
} > "$PWD/r33-rb.txt" 2>&1
exit 0
