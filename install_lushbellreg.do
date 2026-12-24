* Installs lushbellreg for Stata 17 or later.
* First: File > Change working directory..., and choose the folder with this file.
* Then type:  do install_lushbellreg.do
version 17
capture confirm file "lushbellreg.pkg"
if _rc {
    display as error "lushbellreg.pkg is not in the current folder: `c(pwd)'"
    display as error "Use File > Change working directory... to choose the lushbellreg_stata folder."
    exit 601
}
net install lushbellreg, from("`c(pwd)'") replace force
discard
which lushbellreg
display as result "lushbellreg is installed. Now type:  do lushbellreg_test.do"
