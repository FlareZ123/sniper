# Agent 19 continuation frontier: order 23, r=13, q=9

Partial result, not a fully archived proof. Using the four compatible profiles from golden-order23-mark-agent19.md, six exact integer dual projection rounds (120 checked bounds) and the exact interval propagator narrowed the coefficient box to:

lo=[1,23,156,540,1234,2176,2897,2819,2058,1175,471,123,18,1]

hi=[1,23,187,730,1777,3289,4644,4781,3619,2090,902,266,48,4].

Fix t=|N(z) intersect Q|, u=|N(z) intersect K|, set D rank masses to binomial(t,s) and D[0,u]=1. For common-neighbor threshold families, add D_s(k)>=A_s(k+r-u)-(binomial(q,s)-binomial(t,s)) and E_j(l)>=B_j(l+q-t)-(binomial(r,j)-binomial(u,j)). Each follows from loss of at most the deleted neighbors and the number of subsets not contained in the marked ground set. All 117 (t,u) combinations were tested on the tightened box. 29 gave strict integer contradictions locally: t=0: u=0,1,8..12; t=1: u=0,9..12; t=2,3,4: u=10..12; t=5,6: u=11,12; t=7: u=12; t=8: u=0,11,12. 88 remain open. Regenerate the exact bounds and rays before counting these as independently reproducible exclusions. Next: use the fixed-degree models with further certified projection and splits on c13,c12,c2. The r=14,q=9 two-core model is also open; transpose high-shadow tangents helped but did not complete it. Completed proofs: r11 unrestricted, and (r,q)=(12,11),(13,10),(12,10). Unrestricted candidate interval stays 23–27.
