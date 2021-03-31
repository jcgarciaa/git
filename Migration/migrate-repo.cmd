@echo off

for /f %%x in (tomigrate.txt) do (
	cd %%x
	git remote add bb git@bitbucket.org:jcgarciaa/%%x.git
	git push --all bb
	git push --tags bb
	cd .."
)