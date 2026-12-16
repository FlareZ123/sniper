# Five extra unbounded-parameter singleton families

Following the exhaustive total-tail-size <=13 checkpoint and the large-N analytic theorem, the exact bivariate coefficient certificate was run for the individual singleton tails of lengths 14,15,16,17,18. All passed directly at (a0,b0)=(1,1), hence every (a,b,1^k) with positive integer a,b and 14<=k<=18 has only real Ehrhart roots and b+k simple residual roots. Together with the exhaustive theorem this covers every singleton-tail length 1 through 18 with no restriction on the leading parts. This does not certify all ordered tails of total size 14 through 18.

Reproduce using the existing [GMP checker](../sims/two-leading-bezout-agent67.cpp):

    for m in 14 15 16 17 18; do ./two-leading "$m" 0 1 complete; done

The all-singleton composition has enumeration index zero. Each run returned TOTAL 1/1; direct-anchor coefficient-matrix counts respectively 798,915,1040,1173,1314. No shifted parameter region or finite corner necessary. Independent review pending. No original count increment.
