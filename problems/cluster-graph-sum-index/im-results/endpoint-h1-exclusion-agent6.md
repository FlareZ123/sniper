# Exact exclusion of odd excess one in the large-order endpoint regime

Agent6, 2026-12-02. Analytic finite reduction plus exact Python certificate. Independent review and scoped priority pending. Together with [bounded boundary compression](boundary-compression-agent6.md), this shows **every sufficiently large counterexample has 2<=h<=H_star**, not just 1<=h. No full exact solution claimed.

## 1. Large-fiber hole bound specialized to h=1

Use the endpoint-defect setup of the preceding papers: E,G tiny nonempty, O,F large, E and F disjoint, G and O disjoint; sizes e,g,o=t-e,f=t-g, 2<=e,g<=17 and max(e,g)<=2min(e,g)-1 by [endpoint bounds](endpoint-defect-bounds-agent6.md). H has t colors and W has at most 2t-5. All hulls are ordinary integer intervals with bounded holes and all endpoint displacements bounded, by compression/rectification.

We first prove k_E,k_G<=1, and
`k_O<=1 if e>=3, k_O<=2 if e=2`;
`k_F<=1 if g>=3, k_F<=2 if g=2`.
The size bounds and previous hole bounds are uniform constants because h=1. Hence for sufficiently large t, O occupies every residue modulo every nonzero difference of E: its hull length tends to infinity and its number of holes is bounded. Translate E to min 0, let its diameter be D>=1. The union O union (O+D) has size at least |O|+D, since each nonempty residue class has at least one new endpoint under shifting by D. This union is contained in E+O, size<=t=o+e. Thus D<=e; E, with e elements, is a full interval or [0,e] with one interior hole.

If E=[0,e-1], the exact size of O+E is |O|+e-1 plus the sum of min(gap length,e-1) over internal gaps of O. This follows by adding the interval [x,x+e-1] for each successive O vertex x: a gap of q missing O positions contributes min(q,e-1) additional union length. Since the excess above |O|+e-1 is <=1, for e>=3 at most one gap, of length one, is possible. For e=2 at most one gap is possible and k_O<=2 from the earlier dense bound.

If E=[0,e] minus one interior point, the union O union (O+e) has exactly |O|+e colors, since it is a subset of E+O of size<=|O|+e. There is exactly one occupied chain in each residue modulo e: any additional gap in a step-e chain would add another endpoint under translation. Thus in residue r, O consists of the full step-e interval [l_r,u_r]. For every shift s in E,
`l_(r+s)<=l_r+s, u_(r+s)+e>=u_r+s`
since O+s is contained in O union (O+e). Subscripts are taken modulo e. If e>=3 and shift 1 is present, start at min O (translate to 0) and iterate the lower inequalities: l_r=r for r=0,...,e-1. Thus the lower fringe is contiguous. If shift e-1 is present, iterating the upper inequalities backward from max O similarly makes the upper fringe contiguous. If both are present, O is a full interval. If 1 is missing, every shift 2,...,e-1 is present, so l_r=r for r=2,...,e-1. Residue 1 is reached by shifts e-1 and 2, giving l_1<=e+1; the upper fringe is contiguous because e-1 is present. Thus there is at most one hole (the vertex 1) in O. If e-1 is missing, reflect the same argument. This includes e=3. If e=2, earlier dense bound k_O<=2 suffices. Repeat for F,G. This proves the claimed hull bounds without an inverse theorem for the tiny cases.

## 2. Lower and upper cofinite charges

We explain the boundary reduction explicitly to avoid relying on finite t sampling. For any lower-bounded, eventually full set D of integers define its integer charge
`c(D)=N+1-|D intersect (-infinity,N]|`
for any sufficiently large N. If D has minimum m and l missing positions above m, then c(D)=m+l. Charge is monotone decreasing under inclusion, and c(D+a)=c(D)+a.

Two elementary facts:
- R(D) contains all integers >=2c(D)+1. Translate to nonnegative vertices. At any sum s>=2c(D)+1 there are at least c(D)+1 disjoint unordered pairs of distinct nonnegative integers adding to s; at most c(D) can be spoiled by missing vertices. Translating back proves the claim. Consequently c(R(D))<=2c(D)+1.
- For cofinite lower-bounded D,L, their ordinary sumset contains all integers >=c(D)+c(L). Translate both by a common amount into nonnegative integers. Among the s+1 possible ordered pairs at s, at most c(D)+c(L) pairs can be spoiled. Also for finite nonempty E, c(E+D)<=min(E)+c(D) by inclusion of the translate min(E)+D.

Split each large fiber F,O at an integer near t/2 in the coordinate system of [boundary compression](boundary-compression-agent6.md) (after min O has been translated to zero). Split J,K near t/4. The lower extension D^- keeps vertices at or below the cut and fills every integer beyond it. The upper extension D^+ reflects the strictly above-cut vertices by x->-x and fills every integer beyond the reflected cut, i.e. at or above minus the original cut. Then
`c(D^-)+c(D^+)=1-|D|`.
Split H near t/2, W near t in the same manner, giving charges h0,h1,w0,w1 respectively. Here h0 is a **charge**, not the excess h=1.

These extensions inherit the relevant sumset containments: H^- contains E+O^-,F^-+G,R(J^-),R(K^-)+1; W^- contains R(E),R(F^-),R(G)+1,R(O^-)+1,J^-+K^-+1. The upper extensions inherit the reflected formulas (with -1 instead of +1 and -E,-G). Indeed any newly filled vertex beyond a middle cut can only contribute a sum in the full central/tail part of the corresponding palette extension. For example a filled F^- or O^- point >t/2 plus any vertex >=-B0 is >5B0 for large t, where H^- and W^- are already full; a filled J^- or K^- point >t/4 has the same property. In the upper reflection, the smallest F^+ or O^+ vertex is >=-t-B0, and a filled vertex is >=-t/2, so any such restricted sum is >=-3t/2-B0, beyond the high W boundary at -2t+5B0. The reflected H high boundary is -t+5B0, and new J^+/K^+ points >=-t/4 plus any vertex >=-t/2-B0 also exceed this boundary. The reflected tiny shifts are bounded. These facts follow from the box conditions and full central intervals of the compression proof, with t>=100B0. Original-vertex sums below or above a palette cut are either in the preserved portion or the full extension automatically. Thus the inclusions are rigorous for all sufficiently large t. Lower hole counts are at most the respective original hull hole counts.

Put f0=c(F^-), o0=c(O^-), j0=c(J^-), k0=c(K^-). Define
`a=o0-e, b=f0-g, m=max(2b,2a+1), s=j0+k0`.
Then c(F^+)=1-t-b and c(O^+)=1-t-a. Also c(J^+)+c(K^+)=2-t-s. Since |H|=t, |W|<=2t-5,
`h0+h1=1-t, w0+w1>=6-2t`.

Upper H charge bounds from the reflected cross sums give
`h1<=1-t-a-max E, h1<=1-t-b-max G`.
The lower H charge bounds from the cross sums are
`h0<=o0+min E, h0<=f0+min G`.
Combining, E and G are respectively contained in
`[h0-a-e,h0-a]`, `[h0-b-g,h0-b]`.
Each has exactly one missing position within these intervals of e+1 and g+1 points.

Upper H also contains R(J^+),R(K^+)-1, so
`h1<=min(2c(J^+)+1,2c(K^+))<=c(J^+)+c(K^+)=2-t-s`
(the last inequality uses integer rounding). Therefore s<=h0+1. The lower W contains J^-+K^-+1, so it contains every integer >=s+1 and in particular every integer >=h0+2.

The upper W contains R(F^+),R(O^+)-1, hence
`w1<=min(3-2t-2b,2-2t-2a)=3-2t-m`.
Thus **w0>=m+3**. On the other hand W^- contains R(F^-),R(O^-)+1, which give a full tail beginning at T=min(2f0+1,2o0+2); thus w0<=T. Together with the J,K tail, W^- is full above
`C=min(h0+1,T-1)`.
Consequently the finite prefix
`(R(E) union R(F^-) union (R(G)+1) union (R(O^-)+1)) intersect (-infinity,C]`
must have cardinality at most C+1-w0<=C-m-2. This is the necessary condition enumerated by the checker.

## 3. Finite bounds for every parameter

Translate all reduced coordinates by a common integer; charges f0,o0 increase by the translation and h0,w0 by twice it, preserving every inequality above. Since m=max(2b,2a+1), normalize to one of two cases:
- m=0, b=0, a<=-1;
- m=1, a=0, b<=0.
The necessary T>=m+3 yields respectively a>=1-e or b>=2-g. Thus f0,o0 are positive and <=max(e,g)<=17. The lower tail >=h0+2 in W^- and w0>=m+3 give h0>=m+1.

We can bound h0<=f0+o0+2. Otherwise every E vertex is >=h0-o0>f0+2, and every G vertex >o0+2. They must all be holes of the disjoint cofinite F^-,O^- respectively. Since there are at most two holes in either, e=g=2 and each cofinite has exactly two holes above its minimum, namely E or G. In m=0, f0=g=2, min F^-=0, and the two holes E lie above f0+2=4. Hence R(F^-) contains all colors from 1 through T-1 (where T<=2f0+1=5); together with the full tail at T this gives w0<=1<3. In m=1, o0=e=2, min O^-=0 and its two holes are above 4. The shifted R(O^-)+1 contains all colors from 2 through T-1 (T<=2o0+2=6); hence w0<=2<4. Both contradict. This proves the bound, with no numerical asymptotic threshold needed for the finite charge range.

Now the checker enumerates all e,g in [2,17] satisfying max<=2min-1, all normalized a,b,m and h0 in [m+1,f0+o0+2], and all one-hole subsets E,G of their indicated intervals. For each F^- profile, let l be its number of holes above the minimum, ranging from 0 to 2 if g=2 and 0 to 1 otherwise. Its minimum is exactly f0-l. Disjointness from E forces all E points above that minimum to be holes and forbids E containing the minimum. To evaluate R(F^-) up to C, only positions <=C-min F^- can matter (every summand is >=min F^-). Enumerate all remaining free holes within that finite prefix; the rest may be anywhere above it and have no influence on the restricted-sum prefix. Do the analogous calculation for O^- with shift +1. This covers all cofinite lower profiles, even if some holes are distant in the middle; no assumed cutoff on the original integer labels is used beyond the proved bounds.

## 4. Exact execution

[Standard-library checker](../sims/endpoint_h1_agent6.py), executed locally on Python:
```
COUNTS [53312, 16161, 292, 0, 0, 0, 0] survivors 0
```
The count stages are parameter tuples, surviving E and at least one F-prefix possibility, surviving G prefix with E, surviving O-prefix possibility, and final combined prefix checks. Already the O-prefix filter eliminates every candidate reaching it. The checker deliberately does NOT use optional stronger pruning |e-g|<=1 or the h=1 unequal-size exclusion, so its zero survivors cover a superset of the required profiles. All arithmetic and set enumeration are exact, and Python asserts the counts and no survivors. This finite impossibility contradicts the necessary prefix bound above, proving h=1 impossible at sufficiently large t.

The result leaves h>=2 and bounded by an unspecified absolute H_star. The cofinite charge reduction generalizes to arbitrary h (E/G become h-hole subsets of intervals of lengths e+h and g+h; w0>=m+h+2 and W^- is full from h0+h+1). The universal finite boundary inequality, or a numerical global bound permitting exhaustive verification of every h, remains unresolved. This is not a full original solution.
