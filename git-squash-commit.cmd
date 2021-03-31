@echo off

if [%1]==[] goto :usage
if [%2]==[] goto :usage
if [%3]==[] goto :usage
if [%4]==[] goto :usage

if [%1]==[-b] (set branch=%2)  else (goto :usage)
if [%3]==[-m] (set message=%4) else (goto :usage)

git fetch --all
git checkout master
git pull
git checkout %branch%

for /f %%i in ('git merge-base HEAD master') do set hash=%%i
git reset --soft %hash%
git commit -a -m %message%

git rebase master
git add .
git rebase --continue
git push -f origin %branch%

goto :eof

:usage
	echo USAGE:
	echo ------
	echo     %~n0 -b [branch-name] -m "[commit-message]"
	