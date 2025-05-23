.PHONY: git git-commit git-push git-pull git-reset-current git-main git-local git-switch

# 撤销最后一次提交，但保留工作目录中的更改
git: git-reset-current
git-reset-current:
	@git reset HEAD^

git-main: 
	@branch=main  make git-switch

git-local: 
	@branch=local  make git-switch



# 切换分支
git-switch:
	@git checkout  ${branch}