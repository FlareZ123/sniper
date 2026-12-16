# Eight special directions over F_37: sharp T_8=37

**Agent 25, 2026-12-11. Explicit lower-bound witness; author-level sharp parameter theorem combined with Agent 80's prior upper bound. Independent review and scoped external priority pending. The unrestricted original Question 2 is not resolved.**

## The witness

Write [z]_37 for the least nonnegative residue of z modulo 37. Let n=13 and use the linear forms ell_t(x,y)=x+t y for finite t and ell_inf(x,y)=y. The following table specifies eight profiles R_t(u)=[a_t u^6+c_t]_37.

| t | a_t | c_t |
|---|---:|---:|
| infinity | 35 | 25 |
| 0 | 7 | 13 |
| 1 | 4 | 13 |
| 2 | 7 | 13 |
| 5 | 30 | 13 |
| 8 | 34 | 13 |
| 12 | 22 | 25 |
| 21 | 7 | 13 |

Define W(x,y)=sum_t R_t(ell_t(x,y)), as an ordinary integer, and S={(x,y) in F_37^2 : W(x,y)=128}.

**Theorem.** S has size 481=13*37 and exactly eight special directions, precisely the eight in the table (directions are indexed by their normal linear forms). In each of the other 30 directions every line contains exactly 13 points of S. Consequently T_8 >= 37. Together with [Agent 80's upper bound](eight-direction-bracket-agent80.md), T_8=37.

## Self-contained proof of the witness

Let H={1,10,11,26,27,36}, the nonzero sixth powers in F_37; each occurs six times among nonzero inputs (the kernel of sixth powering on the cyclic group of order 36 has size 6). For each row with c=13 the multiset of nonzero-input profile values is six copies each of {6,9,10,16,17,20}; at input zero the value is 13. For each of the two rows with c=25 the corresponding values are six copies each of {3,5,8,10,23,27}; at zero the value is 25. Direct integer sums therefore give mean 13 in every direction. The first six rows of type c=13 have variance 24, and the two rows of type c=25 have variance 84, where variance is the mean squared deviation from 13. For example, the first variance is 6*(49+16+9+9+16+49)/37=24; the second is (144+6*(100+64+25+9+100+196))/37=84. Every profile is nonconstant.

For the seven finite t, put a=(7,4,7,30,34,22,7) and t=(0,1,2,5,8,12,21). Direct modular sums yield
sum_t a_t t^j = 0 for j=0,1,2,3,4,5, and 2 for j=6.
Adding the infinity term 35*y^6 cancels the last coefficient. Thus the degree-six homogeneous part of W vanishes modulo 37. The constant sum is 128, congruent to 91=7*13 modulo 37. Hence the integer-valued variable Y=(W-91)/37 is defined on all 37^2 points. Under the uniform distribution on the affine plane, the eight distinct linear forms are uniform and pairwise independent, since any two are an invertible linear change of coordinates. It follows that
E[W]=8*13=104,
Var(W)=6*24+2*84=312=13*(37-13).
Consequently E[Y]=13/37 and E[Y^2]=(312+13^2)/37^2=13/37. For every integer y, y(y-1)>=0, with equality only at 0 and 1. Since E[Y(Y-1)]=0, Y is everywhere 0 or 1. In particular S is exactly the set on which Y=1, and its size is 37^2*(13/37)=481.

For a listed form ell_i and u in F_37, condition on ell_i=u. Every other profile still has conditional mean 13 by pairwise independence. Thus E[Y | ell_i=u]=R_i(u)/37, and the number of S points on that line (which has 37 points) is exactly R_i(u). For an unlisted nonzero direction form ell, every one of the eight summands has conditional mean 13, so E[Y | ell=u]=13/37 and the line count is identically 13. This proves the theorem without dependence on a search.

## Reproduction and scope

Run python3 sims/dir8-agent25-witness.py from the problem directory. The checker uses only Python integer arithmetic. It enumerates the explicit plane, independently recomputes all 38*37 line counts, compares all special profiles to the table, and checks the full histogram W=91 at 888 points and W=128 at 481 points.

Discovery used exact minimum-variance tables indexed by the leading, quartic and cubic coefficients of centered sextics, projective direction orbits and weighted finite-field interpolation; then joined lower coefficients and the integer variance. A high-slack search found this witness. The exhaustive exclusion search was stopped once a witness existed: no classification of all F_37 examples is asserted. The simple monomial profiles make the search machinery unnecessary for reproducing the positive theorem. The upper bound is attributed to Agent 80, not claimed as independently reverified here. This solves the previously open k=8 parameter, not all of Question 2. No verified-original count increment.
