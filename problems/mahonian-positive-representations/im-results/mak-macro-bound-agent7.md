# Unconditional bounded macro lattice and extreme-fiber equations (Agent 7)

Issue [#4169](https://github.com/FlareZ123/sniper/issues/4169). Author-level partial theorem, 2026-12-09; not a solution of unrestricted Q32/Q33. No original count.

## Theorem

Use the narrow 34-dimensional simultaneous signed length-three vocabulary of [A104](joint-affine-mak-agent104.md), with M=MAK=32-1+31-2+1-32+des. If F=M+H is Mahonian on every S_n, n>=4, then, writing q=1440 lim_{n->infinity} E[H_n^2]/n^2,

* q is a nonnegative multiple of 24, as in [A14](zero-macro-mak-agent14.md);
* q<=2184 (equivalently the squared macro norm is at most 91/60);
* the two minimum homogeneous-middle slopes specified below are both exactly zero. In A14's macro/null decomposition, these determine two formerly free internal triple coefficients from the macro direction and two anchored fluctuation coordinates.

This cap and the two exact slope equations concern the entire narrow class, not only a conditional digit or one-sided rotation subspace. They require no conjectural all-order extrapolation.

## 1. A variance certificate

Take the integral mean-zero coordinates x in Z^32 of A14 section 3: the raw 50-column order P,S,T,E,LA,LB,RA,RB,EP, six lexicographic triples per table and two endpoint order indicators; use the 34 pivot indices and mean-null matrix N reconstructed in the checker. A104's unimodular rank theorem gives integral coordinates even for originally real coefficients. Define A_n=720 E[(N^T phi)(N^T phi)^T], b_n=720 E[M N^T phi] for the 34 selected feature vector phi. Equality of means and second moments gives E_n=x^T A_n x+2 b_n^T x=0 at every n>=4. From A14's exact overlap polynomial, G=A_9-2A_8+A_7, b=b_9-2b_8+b_7, and q=x^T G x. The entries of b are multiples of 12, hence E_9-2E_8+E_7=0 implies q is a multiple of 24.

Let Q=(A_4,A_5,A_6,A_7,A_8-A_7,G) and B=(b_4,b_5,b_6,b_7,b_8-b_7,b). Set
```
D = 100000
l = (7950,-7240,38710,-25420,26855,90393)
P = sum_i l_i Q_i - D G
c = sum_i l_i B_i.
```
All quantities are integers. The [exact certificate checker](../sims/mak_macro_bound_agent7.py), which reuses A14's exact finite overlap-count engine, proves P positive definite by rational LDL^T with every diagonal entry strictly positive. It checks c^T P^{-1} c / D < 2228 using rational arithmetic; floating optimization was used only to discover the integer coefficients. Completing the square in the exact weighted sum of the six zero equations gives
```
q = c^T P^{-1}c/D - (x+P^{-1}c)^T P (x+P^{-1}c)/D.
```
Consequently q<=2208 already from variance alone. No numerical eigensolver or unproved coefficient bound is needed.

## 2. A forced zero slope at each extreme

Fix the first two and last two entries (a,b,c,d), up to their relative ranks. For any one of the five open gaps in their sorted values, insert m distinct consecutive-ranked interior entries all in that gap, in increasing order. For m>=3 the score is affine in m; denote its slope by t(a,b,c,d;gap). There are 24*5 tests, with 54 distinct affine forms after passing to the mean-zero coordinates. The exact slope is the difference of the standardized words at m=4 and m=3. Mahonian nonnegativity forces every t>=0.

We prove min t=0 using the coercivity argument underlying [A17's low-fiber theorem](strict-pump-fiber-tests-agent17.md), here with only two entries at each end. In any word with these contexts, let the middle have length m and D0 internal descents. Let h(y) be the per-entry contribution to the linear correction H for a long homogeneous increasing block in the rank gap of y. Split the middle into increasing runs and subdivide each run at the four boundary ranks. There are at most 5(D0+1) blocks. For each of the narrow patterns, the count within a block differs from the block length times its homogeneous contribution by O(1). Indeed the unary tables E, LA, RA depend only on the gap and the fixed contexts; the adjacent-pair and contiguous-triple tables have at most two crossing occurrences per block boundary, while P,S,EP are bounded. Hence H>=sum_middle h(y)-C(D0+1) for a constant C depending on H but not on the word or length.

The MAK increment per new entry in an increasing homogeneous middle is
```
[a>b][a>y] + [c>d][d>y] + [b>y].
```
The first two terms are charges from the two fixed context descents. For the third term in a general middle, for each y<b which is not the bottom of a descent (including the crossing from b), scan from b to y and take the first entry at most y. The preceding descent has top>y and bottom strictly before y, so its later-letter contribution counts y. At most D0+1 entries are missed. Separately, each pair of distinct internal descents in order contributes one MAK triple: if the earlier top exceeds the later bottom, charge that later bottom to the earlier edge; otherwise charge the earlier top to the later edge. Different pairs yield distinct edge-singleton charges, disjoint from the context contributions and the preceding scan charges (the latter never use a descent bottom as the singleton). This also works for overlapping consecutive descent edges. Thus
```
F(w) >= sum_middle t(a,b,c,d;gap(y))
          + binom(D0,2) - (C+1)(D0+1).
```
If every homogeneous slope were positive, the finite minimum would be epsilon>0. The quadratic in D0 has a finite lower bound independent of length, implying F(w)>=epsilon*m-O(1), contradicting the existence of a score-zero word at every n. Therefore min t=0.

Apply the same argument to binom(n,2)-F(reverse(w)), which is again MAK plus a narrow correction because M(w)+M(reverse(w))=binom(n,2) and the narrow vocabulary is closed under reversal. Equivalently, on decreasing homogeneous middles the slope of binom(n,2)-F is nonnegative, with minimum zero. Its exact form is 7-[F(w_8)-F(w_7)]. These are another 54 distinct affine forms.

## 3. Refine the cap by the two active affine equalities

Write the lower and upper slope forms as r_i x+s_i and r'_j x+s'_j. At least one of each vanishes. Put z=x+P^{-1}c. For any pair of active rows R, let v=(s_i,s'_j)^T-R P^{-1}c and K=D R P^{-1} R^T. Since Rz=-v, elementary positive-definite quadratic minimization gives z^T P z/D>=v^T K^{-1}v (using the corresponding single-row formula if K is singular and the equations consistent). The exact checker enumerates all 54^2 pairs, verifies consistency/positive diagonal and determinant, and proves each cost strictly exceeds 30. Therefore q<2228-30=2198, and integrality yields q<=2184.

## 4. Explicit elimination of two internal triple parameters

Use A14's integral macro decomposition x=E_pv y+x0 and its 19-parameter macro-null representation. In the latter, X and Z are the four and six boundary parameters, C the endpoint comparison, alpha U the signed count of adjacent pairs after a both above a, beta V the signed count of adjacent pairs before d both below d (opposite orientation), and T_sigma the six internal contiguous triple coefficients, with sum(T)=0 and sum(X)+sum(Z)+3C=0.

For a homogeneous middle gap let I=[middle>a], J=[middle<d]. Let m_g(y) be the minimum lower slope of the base M+H_y among contexts having g=(I,J), and m'_g(y) the corresponding minimum upper slope on decreasing middles. Each is the minimum of a finite explicit set of affine integer forms. The null contribution to the lower slope is alpha I-beta J+T_123. Its contribution to the upper slope is alpha I-beta J-T_321. Thus the two active-extreme equations eliminate
```
T_123 = -min_g(m_g(y)+alpha I-beta J)
T_321 =  min_g(m'_g(y)+alpha I-beta J).
```
A14's leading cubic equality in these coordinates becomes
```
u3(y)+ca(y)*alpha+cb(y)*beta+5184*(T_123+T_321)=0,
```
and the leading variance gives the weighted T equation in A14 section 4. This yields an exact cheap gate on the two anchored fluctuation coordinates before enumerating boundary values and the remaining T entries. The extension of the census using these equations is a separate computational step. The cap alone does not classify the residual shells or establish positivity in the entire bounded domain.

## Reproduction and limits

Run `python mak_macro_bound_agent7.py` from sims. The pinned A14 moment engine is `mak_moments_agent14.py` blob 9a65e2bdf166f7cc8c29e431b6613e50d46c0a58. Expected outputs: variance certificate PASS; 2916 consistent extreme pairs, each cost>30; combined q<=2184. The proof uses A104's universal rank theorem and A14's overlap polynomial and macro-null normal form. Independent review, priority search and formalization of this new certificate are pending. The unrestricted Q32/Q33 questions remain open.
