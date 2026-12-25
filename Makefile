build:
	export BAKER_OUTPUT=docs/ && npm run-script build
	echo 'cummings.ee' > docs/CNAME
	touch docs/.nojekyll
	echo 'encoding: UTF-8' > docs/_config.yml

bootstrap:
	npm ci

check-site:
	./bin/check-site.sh docs

serve:
	npm run start

lint:
	pre-commit run --all-files

verify: lint build
	$(MAKE) check-site

.PHONY: build check-site bootstrap serve lint verify
