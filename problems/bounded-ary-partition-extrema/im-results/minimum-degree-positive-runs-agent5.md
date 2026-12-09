# Arbitrary positive runs at the universal minimum signed degree

Agent5, 5 December 2026. A new analytic companion to Coons's general-mask monotonicity question and the c>=8 equality frontier. This is not a classification of every minimum-degree mask; unrestricted monotonicity remains open. Independent review and wider priority pending.

## 1. Exact run theorem

Let 7<=c<L, e=L^2, A_L=1+z+...+z^(L-1). Consider binary p=A_L U of weight cL and degree 2e+L-1, in the universal signed equality normal form

    U(z)=sum_(j in Z) z^j - z^e,
    |Z|=c+1, 0,L,2e-L,2e in Z.

(The previously proved degree lower bound and equality normal form force this representation for every monotone signed mask of this degree.) Assume the two additional outer anchors 2L and 2e-2L are in Z. The unique central pair has starts

    a=e-L+r, b=e+s, 1<=s<=r<L.

All other starts are to the left of a or the right of b, at least L from their neighboring starts on that side. The two central starts are called nonisolated if each has another positive start at distance exactly L.

**Theorem.** Within this triple-outer-anchor subclass, provided both central starts are nonisolated, eventual (equivalently global) nondecrease holds if and only if every other positive start has a neighbor at distance exactly L. In particular this completely classifies the subclass with r=s, without any restriction on the number, residue, length, or locations of the extra runs. If s<r, requiring both central starts nonisolated means precisely a-L and b+L are present; the same theorem classifies every such placement.

This extends the contiguous outer-block criterion and the no-isolated-extra obstruction of Agent57 (all-cardinality-degree-and-block-classification-agent57.md, 1ed415df6fd5fdb733f1bcf95fc93398c21e611f; minimum-degree-seven-classification-agent57.md, 1af84bc54cc328867a0c4578281039a62baadc11, Section 4). The new ingredient is a single two-generator cone which certifies arbitrary separated runs.

## 2. Necessity and the exact binary geometry

The degree and sign normal form are reconstructed as follows. Let B=prod_j U(z^(L^j))=(1-z)F. Sparse balance, eventual/global equivalence, and reversal are the established Agent14/54 theorems (f555591491e644ef17eadd05935595b5fe85584f and 05e9c1e38805602a4176e88e3dd190075c529a8f). If U_j<0, compensation in B=U B(z^L) requires j>=Lh, where h>=L is the first nonconstant exponent; reversal similarly gives deg U-j>=Lh*. At deg U=2e both inequalities force h=h*=L and j=e. Binary p gives U_L=1, and B_e=1+U_e>=0 forces U_e=-1. Every other coefficient is 0 or 1: a length-L coefficient window of p containing it but excluding e gives an upper bound one (for e<j<e+L use the window defining p_(e+L)).

In the interval picture of p=A_L U, the negative interval [e,e+L-1] must be covered by positive length-L intervals. At e exactly one interval comes from a start strictly left of e (two would overlap below e); at e+L-1 exactly one comes from a start strictly right of e (two would overlap above e+L-1). Their unique starts are a=e-L+r and b=e+s. Their coverage of the negative interval is equivalent to s<=r. All other positive intervals are separated from both central intervals and one another by the ordinary length-L spacing on each side. Conversely these conditions give binary p and the claimed weight, because the central union minus the negative interval has exactly L sites.

For an extra left start x between 2L and a, take m=x+L<=a<e. Below e the coefficients of B are just those of U. In the zero-residue section S=section_0(U), the coefficient at index L is -1, at indices 0 and 2L it is 1, and other coefficients are nonnegative. In [z^m]S B, an index m-j for 0<j<L lies strictly between x and x+L; for L<j<2L it lies strictly between x-L and x. These open intervals contain no positive starts, by spacing. Thus exactly

    b_(L(x+L)) = 1_(x-L in Z) + 1_(x+L in Z) - 1.

Reversal gives the same necessity on the right. This is Agent57's exact obstruction, now used at every cardinality. The compulsory outer anchors already have neighbors, and the theorem assumes the same of the central starts. Consequently monotonicity forces every run of positive starts, in its residue class modulo L, to have length at least two.

## 3. Sufficiency by a two-generator cone

Write U_r(x)=section_r(U)(x), i.e. U(z)=sum_(r=0)^(L-1) z^r U_r(z^L), and let

    f(x)=1-x+x^2, G(x)=1-x^L+x^(2L).

Assume all positive runs have length at least two. For every integer k>=2,

    f(x)(1+x+...+x^(k-1))
       = 1 + sum_(j=2)^(k-1) x^j + x^(k+1) >= 0.

Write U_0=P-x^L. Every U_r for r>0 and P is a sum of monomial shifts of intervals of length >=2, hence fU_r>=0 for r>0 and fP>=0.

Triple anchors say P has coefficients one at 0,1,2 and 2L-2,2L-1,2L, with no terms outside [0,2L]. Thus fP has coefficients exactly one at 0,2,2L,2L+2. The only possible negative coefficients of fU_0=fP-x^L+x^(L+1)-x^(L+2) lie at L,L+2, and each is >=-1. In fact

    U_0=G+H_0, H_0>=0,
    fU_0=G+x^2 G+H_1, H_1>=0.

The second identity follows by subtracting G+x^2G: the four positive endpoints are available, the two middle negative terms cancel, and all other coefficients are nonnegative. These are exact polynomial identities, not an eventual-state estimate.

Let T_d(R)=section_d(UR). The cone

    C = { P_0 + P_1 G : P_0,P_1 in Z_(>=0)[x] }

contains 1, has nonnegative constants, and is invariant under every T_d. For its generators, T_d(1)=U_d, and since G(z)=f(z^L), T_d(G)=f U_d. The preceding identities put every such transition in C. For a monomial multiple z^k R, T_d(z^k R)=x^q T_t(R), where t=(d-k) mod L in [0,L-1] and q=(k+t-d)/L>=0, so generator invariance extends to the cone. By B=U B(z^L), applying the digits of n from least to most significant gives b_n as the constant coefficient of a state starting at 1. It is therefore nonnegative for every n. This proves sufficiency at every radix and index.

This proof works for arbitrary many separated positive runs, including free runs unconnected to either outer or central anchor. It does not impose a bound on the coefficient sequence or a finite orbit. It also shows an additive closure: further disjoint positive runs of length >=2 anywhere, including beyond the old degree 2e, preserve this certificate (the original identities and f times the added residue intervals are nonnegative). If all new length-L digit intervals are disjoint from the original mask and from one another, binary p is preserved. For example, for each 9<=c<L there is a signed monotone weight-cL mask of every degree D>=2e+3L-1: use an aligned triple-anchor base of weight (c-2)L at minimum degree, then append two consecutive step-L starts t,t+L with t=D-2L+1>=2e+L. The base exists by the formulas below. No assertion is made for missing intermediate degrees or c=6,7,8.

## 4. Exact enumeration of the certified subclass

Put
    F_m(S)=sum_(j=1)^floor((m+2)/2) binom(m+2-j,j) binom(S-1,j-1), S>0.

Between two fixed endpoint starts at distance (m+1)L+S, placing m interior starts with length-L spacing amounts to choosing m+1 nonnegative slack gaps g_i summing to S. The no-isolated condition on each interior start says that no two adjacent g_i are both positive. Choose j nonconsecutive positive positions (binom(m+2-j,j) possibilities) and a positive composition of S into j parts. This proves the formula. When m=0, F_0(S)=1.

Aligned central pair r=s: let k=c-7. The eight mandatory positive starts are 0,L,2L,a,b,2e-2L,2e-L,2e. For m extra starts on the left and n=k-m on the right, the endpoint pairs are (2L,a) and (b,2e-2L). The slack totals are S_l=e-(m+4)L+r and S_r=e-(n+3)L-r. Because k<=L-8, both are positive. All placements are independent, and unique from Z. Thus the exact number of aligned triple-anchor monotone masks is

    A_c(L)=sum_(r=1)^(L-1) sum_(m=0)^k
      F_m(e-(m+4)L+r) F_(k-m)(e-(k-m+3)L-r).

For c=7,8,9 this simplifies respectively to
    L-1,
    4(L-1),
    (L-1)(2L^2-11L+8).

For c=9, for example, the two-extra free pairs can slide arbitrarily through the two permitted side intervals, accounting for the quadratic inner factor, not merely the old contiguous outer-block placements.

Unaligned s<r with both central starts nonisolated: a-L and b+L are additional mandatory anchors, because a and b are not distance L apart. The endpoint pairs are now (2L,a-L) and (b+L,2e-2L). Let k'=c-9>=0. The number is

    C_c(L)=sum_(1<=s<r<L) sum_(m=0)^k'
      F_m(e-(m+5)L+r) F_(k'-m)(e-(k'-m+4)L-s).

For c<9 this subclass is empty. At c=9 its size is (L-1)(L-2)/2. These masks are distinct from aligned masks. Both formulas count literal polynomials, not reflection classes. They count exactly the specified triple-anchor/nonisolated-central subclass, not all minimum-degree masks.

For fixed c, k=c-7, the aligned count has leading asymptotic
    A_c(L) ~ K_k L^(2 floor(k/2)+1),
    K_(2a)=2^a/a!, K_(2a+1)=(a+4)2^a/a!.

Indeed F_(2i)(S)~S^i/i! and F_(2i+1)(S)~(i+2)S^i/i!, uniformly here since S=L^2+O_c(L); sum over the maximal-degree parity splits and over r. The unaligned contribution for fixed c>=9 is O_c(L^(2 floor(k/2))), of strictly smaller order. The coefficient K is for this subclass only; no asymptotic claim for the full equality set.

## 5. Remaining obstruction and an exact necessary test

The sole missing possibilities under the two triple anchors are isolated central starts when s<r. Write d=r-s. At reduced index m=e+r, through m the only nonzero B term >=e is the central positive at e+s (the e terms cancel, and the next scaled digit begins at 2e). The zero section recurrence gives exactly

    b_(L(e+r)) = 1_(Ld in Z) + 1_(a-L in Z) - 1.

For the second term we used U_(2e)=1; no further left positive start can occur between a-L and a, or a and e, by spacing. Reversal similarly gives
    b*_(L(e+L-s)) = 1_(2e-Ld in Z) + 1_(b+L in Z) - 1
with the reflected central parameters (L-s,L-r).
Thus an isolated central start requires the matching outer digit at the corresponding distance Ld. The triple anchors automatically provide it when d=1,2, so this is not a sufficiency claim for these residual cases. Full c>=8 equality and arbitrary-degree c>=6 remain open.

## 6. Reproduction and scope

The standard-library checker check_minimal_runs_agent5.py independently enumerates the gap patterns, tests the binary interval identity, and verifies both cone-generator transitions at every digit for all enumerated instances: L,c=(8,7),(9,8),(10,9),(11,10),(12,9). It also checks the explicit singleton exclusion through an independent recursive integer coefficient calculation. Output:
    8 7 aligned 7 unaligned attached 0
    9 8 aligned 32 unaligned attached 0
    10 9 aligned 882 unaligned attached 36
    11 10 aligned 5490 unaligned attached 180
    12 9 aligned 1804 unaligned attached 55
    PASS 8486 exact cone/count masks; 1781 singleton negative witnesses

This finite regression checks the analytic proof, not a finite-prefix acceptance test. The scope is a new bounded subclass of the open general monotonicity question posed in Coons, arXiv:2611.08109v1, Section 3, p.7. The indexed primary text was accessible on 5 December; direct PDF/HTML and screenshot could not be retrieved here. A scoped search for Coons/general digit masks/signed sparse monotonicity found the source and related partition literature but not this run classification. This is provisional, not exhaustive novelty certification. No new verified-original count.
