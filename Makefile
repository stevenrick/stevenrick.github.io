.PHONY: cv

CV_FONT_DIR ?= /Applications/Microsoft Word.app/Contents/Resources/DFonts

cv:
	@command -v tectonic >/dev/null || { echo "Install Tectonic before running make cv." >&2; exit 1; }
	@for font in Calibri.ttf Calibrib.ttf Calibrii.ttf Calibriz.ttf; do \
		test -r "$(CV_FONT_DIR)/$$font" || { echo "Missing $$font in CV_FONT_DIR=$(CV_FONT_DIR)." >&2; exit 1; }; \
	done
	mkdir -p build/cv
	SOURCE_DATE_EPOCH=0 tectonic --keep-logs --outdir build/cv -Z "search-path=$(CV_FONT_DIR)" cv/SRick_CV.tex
	mkdir -p static/cv
	cp build/cv/SRick_CV.pdf static/cv/SRick_CV.pdf
