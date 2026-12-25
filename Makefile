build:
	export BAKER_OUTPUT=docs/ && npm run-script build
	echo 'cummings.ee' > docs/CNAME
	touch docs/.nojekyll
	echo 'encoding: UTF-8' > docs/_config.yml

bootstrap:
	npm ci

serve:
	npm run start

lint:
	pre-commit run --all-files

verify: lint build

.PHONY: build bootstrap serve lint verify
