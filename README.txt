lushbellreg - Bell, zero-inflated Bell and hurdle Bell regression for Stata 17+
Eliya Lushiku, Institute of Finance Management (IFM), Dar es Salaam

INSTALL ON YOUR LAPTOP
1. Unzip this folder, for example to your Documents folder. Do not run it inside the zip.
2. In Stata: File > Change working directory... and choose the folder lushbellreg_stata.
3. Type:   do install_lushbellreg.do
4. Type:   do lushbellreg_test.do
   The last line should be "ALL TESTS PASSED". The log is saved as lushbellreg_test.log.
5. Type:   help lushbellreg

USE
   lushbellreg y x1 i.x2                              Bell
   lushbellreg y x1 i.x2, inflate(z1 z2)              zero-inflated Bell
   lushbellreg y x1 i.x2, hurdle(z1 z2) vce(robust)   hurdle Bell
   margins, dydx(*)
   predict p0, pzero

LET OTHER PEOPLE INSTALL IT
Anyone with Stata 17 or later can type, on one line:
   net install lushbellreg, from("https://raw.githubusercontent.com/economistlushiku/lushbellreg/main/") replace

REMOVE
   ado uninstall lushbellreg

METHOD SOURCES (cite these; the distribution and the zero-inflated model are theirs)
Castellares, Ferrari and Lemonte (2018), Applied Mathematical Modelling 56:172-185.
Lemonte, Moreno-Arenas and Castellares (2020), Journal of Applied Statistics 47:265-286.
Test data: the faults and cells data sets distributed with the R package bellreg (MIT licence, see LICENSE-testdata.md).
