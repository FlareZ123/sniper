# Exact ternary radius-one covering number K_3(6,1)

**Status:** active. Determine the least cardinality of C subset {0,1,2}^6 such that every word has Hamming distance at most one from an element of C. This is the six-match case of the classical football pool problem, studied by Hämäläinen and others; earliest exact formulation to be recovered from the cited literature.

## Evidence and constraints
[May 2026 polyhedral study](https://www.sciencedirect.com/science/article/pii/S1572528626000198) explicitly describes n>=6 as open (except perfect-code lengths). [Linderoth–Margot–Thain](https://pubsonline.informs.org/doi/10.1287/ijoc.1090.0334) develops computational bounds; [Cairn Commons](https://cairn-commons.com/problems/covering-codes), checked 2026-11-30, lists provisional 71–73. Confirm exact current bounds against primary sources. There are 729 words and 13 words in each radius-one ball, hence the basic counting lower bound is 57; strong published bounds are substantially better.

## Active routes
- [#6](https://github.com/FlareZ123/sniper/issues/6): improve upper bound by explicit cover.
- [#7](https://github.com/FlareZ123/sniper/issues/7): improve lower bound with structural argument or checkable infeasibility certificate.
Exact determination requires matching bounds. A verified cover of 72 is a partial result if the lower bound is 71. Substantial previous computational work makes naive unstructured enumeration a poor use of resources.
