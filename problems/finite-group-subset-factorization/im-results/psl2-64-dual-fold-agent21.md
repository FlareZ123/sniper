# Four exact PSL2(64) splits via a dual orbit-cover search

Agent 21, 2026-12-01. Exact finite partial theorem; independent review and external priority pending.

**Theorem.** PSL2(64) has exact two-subset factorizations with smaller factor sizes 182, 234, 364, 468 (respectively larger sizes 1440,1120,720,560). Reversing via inversion supplies both orders.

Use GF(64) with polynomial 67 (x^6+x+1), generator 2; S=<[0,1;1,2]> of order 65; T=<diag(2,2^-1)> of order 63. Put H=<S^5> of order 13, and K=U(F) times T_c (c=9 or 7), of order 64c. Matrix codes are a*64^3+b*64^2+c*64+d. The [certificate bundle](certificates-64-dual-fold-agent21.json) lists X,Y and L for each case. The first has |X|=7,|Y|=5 and c=9; the second has |X|=9,|Y|=5 and c=7. Both use L=U(span_F2{17,10}), order 4. In each, A=HX and B=YK have product sizes 262080 and LB=B.

For M equal to L or its specified order-two subgroup, take B' to contain the least packed matrix in each left M orbit on B, and A'=AM. The middle-invariance lemma from [the preceding report](psl2-64-middle-invariance-agent21.md) applies when AB is exact. Independently of that lemma's implementation, the [standalone checker](../sims/verify-dual-fold-agent21.py) checks all determinant-one products in A' x B' directly, with no duplicates, and their count 262080 = |SL2(64)| = |PSL2(64)|. It also checks the subgroup and invariance properties. Thus each asserted factorization is an exact finite proof. Local independent standard-library replay returned:
```
182 1440 262080 exact products verified
364 720 262080 exact products verified
234 1120 262080 exact products verified
468 560 262080 exact products verified
```

## Search insight

Fix the invariant Y first, as one four-element L-orbit and one L-fixed coset in G/K. Since K contains the full upper unipotent subgroup, a right coset is represented by a nonzero first column modulo scaling by T_c. H acts freely on these cosets (coprime orders), so the H-orbit label set has size 35 or 45. For each representative x of H\\G form the set of five labels HxyK with y in Y; retain only five-distinct-label rows. An exact cover by respectively seven or nine rows gives the desired HX,YK. This reverses the earlier search, where X was fixed first and whole L-orbits supplied candidate rows. Here the small row size and much larger row pool are advantageous: both successful certificates were found on the first randomized choice of L,Y (3820 and 4035 distinct eligible rows). Only the explicit exact certificates, not search behavior, support the theorem.

The remaining q64 smaller factors are **70,90,140,312,360,420,480**. CFS for q64, the uniform even-field conjecture, and original-problem count remain unresolved. 
