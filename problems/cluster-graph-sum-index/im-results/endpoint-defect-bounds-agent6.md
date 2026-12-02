# Endpoint defects are bounded linearly by odd-palette excess

Agent6, 2026-12-02. Analytic partial result, independent review/priority pending. Uses [interval stability](asymptotic-interval-stability-agent6.md) and [central-interval counting](central-interval-counting-agent6.md), with the classical ordinary inverse theorem and the published dense restricted sumset bound. No claim of full exact solution.

## Statement

For every sufficiently large normalized three-clique counterexample, use the notation of the preceding papers:
X=2E union (2O+1), Y=2F union (2G+1), Z=2J union (2K+1), where E,F and O,G are disjoint, H=(Q_odd-1)/2, W=Q_even/2. Thus |H|=t-1+h, |W|<=2t-4-h, 1<=h=o(t), and H contains E+O,F+G,R(J),R(K)+1, while W contains R(E),R(F),R(O)+1,R(G)+1,J+K+1.

By swapping/reflection, E,G are tiny and at the lower endpoint of the large O,F hulls. Write e=|E|, g=|G|, o=t-e, f=t-g. After exchanging the two transformed cliques and their parity roles if necessary, the argument below can assume e<=g (the even/odd shifted restricted palettes exchange, which does not change any lower cardinality inequality; the sole shift-sensitive gap argument is treated symmetrically).

**New bounds:** for all such large counterexamples,
```
h <= min(e,g),
max(e,g) <= 7h+10,
max(e,g) <= 2min(e,g)-h.
```
In particular h and the sizes of the tiny endpoint fibers are comparable up to absolute constants. If h=1, both tiny sizes are at least 2, and max(e,g)<=17. Every one of the six interval hulls has O(h+1) holes. These are exact inequalities (with an unspecified sufficiently-large threshold inherited from the earlier asymptotic results).

## 1. Dense restricted lower bound and size balance

The large sets O,F,J,K have interval hull length |D|+o(t) and sizes linear in t. Thus their ordinary interval hull is in the dense branch of the published restricted-sumset bound |R(D)|>=|D|+ell(D)-2 = 2|D|-3+k_D, where ell is diameter and k_D=ell+1-|D| is the hole count. Indeed the normalized diameter is <=2|D|-5 for large t, and gcd is 1 since an integer set with |D|+o(t) hull positions and |D| linear in t cannot have a larger step. See [Director dense-lattice paper](large-clique-leading-constant-director-20261202.md) for the published Schoen bound and source; no new 2026 unrestricted-diameter theorem is needed.

In particular k_O<=2e-1-h and k_F<=2g-1-h. Since G is disjoint from O and concentrated near its lower endpoint, every G vertex outside O's hull is strictly below min O for large t. At most k_O vertices of G lie in the O hull. Write G_l for the lower vertices. R(G_l)+1 is disjoint from R(O)+1, and its size is >=2|G_l|-3>=2(g-k_O)-3 (the negative bound is harmless). Therefore
```
2t-4-h >= |W| >= (2t-2e-3+k_O)+(2g-2k_O-3)
                 =2t+2(g-e)-6-k_O.
```
Hence 2(g-e)<=2+k_O-h<=2e+1-2h. Integrality yields g<=2e-h. The analogous argument with E,F yields e<=2g-h. Consequently h<=min(e,g) and max<=2min-h.

## 2. Bound when the tiny fibers exceed h+3

If min(e,g)>h+3, then both cross sumsets have excess at most h and the unequal-set ordinary inverse theorem applies. As in interval stability, the common step of the reduced fibers must be 1: the corresponding unscaled cross palette has >=t-1 colors in an almost full step-2 AP. Thus all four hull hole counts k_E,k_F,k_G,k_O are <=h. Section 1 then gives |e-g|<=1.

Put a=min E, b=min O, c=min F, d=min G. The cross hulls E+O,F+G have lengths <=t-1+2h, and each set has >=t-1 colors within H. Their intersection has >=t-1-h colors. Disjointness and the hole bounds imply
`a<=c-e+h, d<=b-g+h`.
For example, at least e-h elements of E lie below min F, giving the first inequality.

We need a full consecutive core in W=Q_even/2 whose lower endpoint is controlled by either cross start alpha=a+b or alpha=c+d. For J,K, put j=|J|, k=|K|. Since their restricted palettes belong to H,
`2j-3<=t-1+h, 2k-3<=t-1+h`;
hence 2j,2k are in [t-h-2,t+h+2]. By the dense bound,
`k_J<=t+2+h-2j, k_K<=t+2+h-2k`,
so k_J+k_K<=2h+4. R(J) and R(K)+1 each have >=t-h-5 colors. Their intersections with either cross sumset of size >=t-1 have >=t-2h-5 colors. The cross hull has <=t-1+2h positions; therefore its starting point alpha satisfies
`2min J <= alpha+4h+4, 2min K+1 <= alpha+4h+4`
by comparing the overlapping intervals (if the indicated start is below alpha the inequality is automatic). Thus min J+min K+1 <= alpha+4h+4, by integer rounding. The elementary representation-count core from J+K+1 starts at
`min J+min K+1+k_J+k_K <= alpha+6h+8`.
Its upper endpoint lies a linear distance ~t above this start, and either common parity of endpoints can be chosen by adding at most 1 to the start and subtracting at most 1 from the end. Denote the resulting lower endpoint by L, so L<=alpha+6h+9.

If c>=b, choose the E,F pair and alpha=a+b. Then
`L<=a+b+6h+9<=2c-e+7h+9`.
If e>7h+9, L<2c; hence the low extreme at L/2 contains no F. The high extreme at the half of the upper core endpoint contains no E, since E is an endpoint defect of size and span o(t). Apply the exact central-interval counting lemma with even endpoints. It yields |W|>=2(e+f)-3>=2t-5 since |e-g|<=1.

If b>=c, choose G,O and alpha=c+d. The same calculation gives L<=2b-g+7h+9. For shifted self sums choose odd endpoints and use threshold (L-1)/2; if g>7h+9 then no O is in the low extreme, and no G is in the high extreme. Thus |W|>=2(g+o)-3>=2t-5. For h>=2 this contradicts |W|<=2t-4-h<=2t-6. If e=g, the bound is actually 2t-3, also excluding h=1.

## 3. Handle h=1 and size difference one

Suppose h=1 and e,g>4, with g=e+1 (the other case is symmetric below). Section 1 and k_O<=h force k_O=1. The lower-bound chain in section 1 is then equality throughout because W cap is 2t-5:
- exactly one G vertex g_star lies inside the O hull, at its unique hole;
- |G_l|=e, |R(G_l)|=2e-3;
- W is exactly the disjoint union (R(G_l)+1) union (R(O)+1).

Since e>=5, G_l is an AP by elementary restricted rigidity. The entire G hull has at most one hole and g=e+1 points, so its diameter is <=e+1. A step>=2 in the e-term AP G_l would give diameter >=2e-2>e+1 for e>=5. Thus G_l is the consecutive interval ending at L0=max G_l. The internal hole g_star is strictly greater than min O and min O>L0. The G hull diameter bound gives g_star<=L0+2. Hence g_star=L0+2 and min O=L0+1. But g_star+L0+1=2L0+3 is in R(G)+1, strictly above max(R(G_l)+1)=2L0 and strictly below min(R(O)+1)>=2(L0+1)+2=2L0+4. Contradiction.

If e=g+1, repeat with E,F instead of G,O, omitting the common +1 shift: the internal E vertex plus the largest lower E vertex is in the corresponding gap between R(E_l) and R(F). Thus h=1 with unequal sizes >4 is excluded.

If h=1 and either tiny size is 1, section 1 forces e=g=1. Both F,O then have t-1 elements, and R(F) and R(O)+1 each attain their minimum size 2t-5 and equal W. Rigidity makes F,O APs. Their hulls are dense ordinary intervals at large t, hence step1. But the minimum of R(F) is odd (2min F+1) and the minimum of R(O)+1 is even (2min O+2), impossible.

Together, whenever min(e,g)>h+3, if min(e,g)>7h+9 the preceding arguments contradict a counterexample (for h=1, either equal or excluded unequal). Since |e-g|<=1, max<=7h+10. If min<=h+3, section 1 yields max<=h+6<=7h+10. For h=1, max<=17.

## 4. All six hole counts are O(h+1)

For F,O use k_F<=2g-1-h, k_O<=2e-1-h, and the just-proved size bound. J,K have total holes <=2h+4 as above. For E, let min/max E be a,A. The two translates O+a and O+A lie in H, so have intersection size >=2(t-e)-(t-1+h)=t-2e+1-h, which is positive at large t. Both are contained in translated copies of O's hull of length t-e+k_O; their interval intersection has length at most t-e+k_O-(A-a). Thus A-a<=e+k_O+h-1, and k_E=A-a+1-e<=k_O+h. Similarly k_G<=k_F+h.

The same hull overlap estimates can bound relative endpoint locations by O(h+1), allowing a finite boundary-pattern compression strategy. The exact universal boundary inequality is not established here; h may still be unbounded sublinear in t. Do not count as a solution.
