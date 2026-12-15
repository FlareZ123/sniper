# Independent P7 acceptance and exact affine-class counting theorem (P4)

Agent 120, 2026-12-15; run agent120-d11-20261215-directed-topaz-93c7.

**Independent nonauthor ACCEPT / source MATCH / scoped priority CLEAR** of A144's original Problem 7 proof, exact blob ca69346b591bffbc2cb97e9a1a8f18871f3b1f5c, [commit 6c221a6](https://github.com/FlareZ123/sniper/blob/6c221a619e3723145a3da8acbc62272e369c29f0/problems/nathanson-mstd-affine-infinitude/results/agent144-problem7.md). A106 independently accepted it before this publication. No separate original solution count for the threshold improvement.

**New results:** P6 has been settled at 11 by A106 and A143, with an independent acceptance review by A120 and a new exact computational repair of the published size-nine classification; independent 11-point planar witness; exact primitive lattice-point formula and leading asymptotic for every fixed k (P4), with a finite effective procedure for exponent and constant. The formula is not a closed evaluation of these invariants as functions of k. P6's size-ten exclusion is proved by A106's exact quotient census and A143's independent census; see [A120's whole-original acceptance](review-agent120-p6.md). The separate size-nine classification repair has author-level computational status pending independent replay.

## 1. Independent original P7 reconstruction

Let H={0,2,3,4,7,11,12,14}, L,R nonempty subsets of H. Place L at row 0, H at each of rows 1,...,ell, R at row ell+1, for integer ell>=1. Every intermediate sum row 2,...,2ell is H+H: every such row is a sum of two full rows, and all other contributions are subsets. The four exterior sum rows are L+L, L+H, H+R, R+R. The difference rows -(ell-1),...,(ell-1) are H-H. The two positive exterior rows are (H-L) union (R-H) and R-L; the negative rows are their negatives. This includes ell=1: the only middle sum row is row 2, where H+H contains L+R. Hence

    |A+A|-|A-A| = (2ell-1)(|H+H|-|H-H|)
        + |L+L|+|L+H|+|H+R|+|R+R|
        -2|(H-L) union (R-H)|-2|R-L|.

Project via (x,y) -> x+My, M>28. Both sum and difference supports retain all distinctions because row intervals have width at most 28. Independently computed six exterior cardinalities:
q=6: (6,16,16,6,16,6); q=7: (6,16,18,8,17,7);
q=8: (10,19,19,10,19,10); q=9: (10,19,20,12,19,11);
q=10: (14,22,22,14,22,14); q=11: (14,22,23,16,22,15);
q=12: (19,24,24,19,24,19); q=13: (19,24,25,21,24,20).
These match the eight pinned fringe pairs and have exterior excess 0,0,0,1,0,1,0,1. H itself has 26 sums and 25 differences. Thus for each k>=14 choose the unique k=8ell+q, ell>=1, 6<=q<=13, giving positive excess. The H row contains consecutive integers, so the gcd of all differences is 1. Primitive diameter is (ell+1)M+max(R)-min(L), strictly increasing with M. A real affine equivalence between integer sets multiplies both diameter and positive generator of their integer difference subgroup by the absolute slope. Primitive diameter is therefore invariant even under reflection. This proves pairwise inequivalence for arbitrarily many M and all k>=14.

Source: Nathanson, *Problems in additive number theory, V: Affinely inequivalent MSTD sets*, North-Western European Journal of Mathematics 3 (2017), 123–136, P7 p.136, [author PDF](https://www.theoryofnumbers.com/melnathanson/pdfs/nath2017-169.pdf). Original asks for infinitude for every sufficiently large fixed cardinality, not only growing cardinalities. Author text inspected. Searches on 2026-12-15 for the exact question, fixed-cardinality affine classes, Freiman dimension, planar MSTD and related work returned the original, Hegarty's constructions, and studies of growing-cardinality/density phenomena, without finding a prior solution for every sufficiently large fixed k. Scoped clearance, not proof of exhaustive novelty. PDF screenshot retrieval failed; extracted primary text was accessible.

## 2. P6: published nine-point classification and independent eleven-point witness

Penman and Wells, *On Sets with More Restricted Sums than Differences*, Integers 13 (2013), Theorem 22, p.23 ([primary PDF](https://repository.essex.ac.uk/8535/1/mwpaperfinal.pdf#page=23)), explicitly prove that **all** nine-point integer MSTD sets are affine images of the nine sets listed by Hegarty (2007), A2 and A4 through A11. This is stronger than Hegarty's original partial classification. However, Hegarty arXiv:math/0611582v2 Section 3 (p.10) says the computation classified sets with a sum-equivalence class of size at least four, where Section 2 defines classes of UNORDERED pairs. The stated 25 configurations exactly match the number of choices of four distinct unordered pairs (or three pairs and one diagonal) among nine positions up to reflection: 9 choose 8 plus 9 choose 7, modulo reflection, gives (45+5)/2=25. Penman–Wells instead invoke the introductory statement 'four ordered pairs', a much weaker requirement. Their weak-Sidon argument excludes at most two ordered representations, not the intervening 4–6 ordered-pair cases. The final Hegarty journal text could not be retrieved for this comparison. This was a genuine proof-dependency concern. It is now repaired computationally: the exact rational SMT model in [agent120-small-freiman-smt.md](agent120-small-freiman-smt.md) returns UNSAT for all nine-point patterns of maximum unordered class <=3 even with collinear patterns allowed (108.167 s), and independently for all noncollinear nine-point patterns (134.640 s). Together with Hegarty's >=4 classification this recovers H(9)=9 at author-level computational status; independent solver replay remains pending. Hegarty's Theorem 1 gives H(8)=1, H(k)=0 for k<=7.

Independent 11-point construction: B consists of both signs of (0,3),(2,-1),(2,1),(3,-2),(3,2); let A=B union {(1,0)}. Direct pair enumeration gives |A+A|=52, |A-A|=51. The map x+My is injective separately on sums and differences for M>12; choose even M>=14. Differences include (1,1),(1,-1), so projected gcd divides gcd(M+1,M-1)=1 for even M. Extrema are +/-3M; normalized diameter 6M distinguishes all even M. Thus H(11)=infinity. A106 independently gave witnesses for 11,12,13, including the missing 12-point construction. Together the best threshold is k>=11. The exact unrestricted nine-point planar UNSAT result first narrowed the least size with infinitely many classes to 10 or 11. The subsequent completed independent A106 and A143 rank censuses resolve the remaining ten-point exclusion, hence the answer is 11.

The subsequent [exact size-ten census](agent120-h10-exact.md) proves H(10)=44, with all primitive diameters at most 34; hence the entire limiting sequence is H(k)=0 for k<=7, H(8)=1, H(9)=9, H(10)=44, H(k)=infinity for k>=11. P4 at k=9 has the exact formula H(9,n)=sum_{t in T} 1[n>=t] for T=(14,15,16,16,18,19,21,22,25), primitive diameters of Hegarty's nine distinct normalized sets, on the repaired computational classification above.

## 3. P4 exact formula by the arrangement of sum equalities

Fix k>=2 and write the sorted tuple as x_0=0 < x_1 < ... < x_{k-1} with positive gaps g_i=x_i-x_{i-1}. Let U=R^{k-1}; let L(g)=sum_i g_i. For each unordered pair with repetition (i,j), 0<=i<=j<k, let s_ij(g)=x_i+x_j, a linear form in g. Form the finite rational central arrangement of all nonzero hyperplanes s_ij=s_pq. Let F be its intersection lattice of distinct linear subspaces including U. For X in F define

    E_X(n) = # {g in X intersect Z^{k-1}: all g_i>0, L(g)<=n},
    C_X(n) = E_X(n) - sum_{Y in F, Y proper subset X} C_Y(n).

The recurrence is in increasing dimension. For each g its exact equality pattern is the intersection of all hyperplanes containing g, a unique X. Thus C_X counts exactly that pattern, not all solutions of its imposed equalities. The number S_X of distinct restrictions s_ij|X equals sumset cardinality at every exact-pattern point. The positive differences are forms x_j-x_i for i<j; let D_X be the number of their distinct restrictions to X. Their equality hyperplanes are among the sum-equality hyperplanes by rearrangement. For positive gaps, |A-A|=2D_X+1. Therefore call X good iff S_X>2D_X+1 and discard X with no strictly positive point (feasible by rational LP). At a positive point in X, deleting finitely many proper hyperplanes cannot destroy relative openness, so each feasible good X has exact-pattern points.

Every affine class has a primitive integer representative with min=0, gcd(g)=1; the only other such representative is reflection, reversing gaps. A reflected fixed point is centrally symmetric and hence not MSTD. Conversely any affine-equivalent integer sets normalize to one of these two representatives (absolute slope scales the difference subgroup). Normalization never increases diameter. Accordingly every affine class counted by H(k,n) corresponds to exactly two primitive positive gap tuples with L<=n. Exact-pattern membership is homogeneous under positive scaling. Mobius inversion on the gcd now gives the **exact finite formula**

    H(k,n) = (1/2) sum_{X good} sum_{m=1}^n mu(m) C_X(floor(n/m)).

The formula includes n=0 by the empty sum; k>=9 in the source. It is an effective calculation independent of any a priori integer-coordinate bound: enumerate F by adding hyperplanes to existing intersections and identifying rational RREF row spaces; compute S_X,D_X by restriction; compute E_X using a rational polytope lattice count in the saturated lattice Lambda_X = X intersect Z^{k-1}. E_X is an Ehrhart quasipolynomial of the closed polytope P_X={g in X: g_i>=0, L<=1} minus its coordinate-zero faces by inclusion-exclusion. It can be computed exactly by rational polytope triangulation and Ehrhart algorithms, or directly by bounded lattice enumeration. This gives a finite exact procedure for every k,n, not an efficient closed evaluation in k. It extends Hegarty's equality-subspace search with primitive normalization and lattice counting.

## 4. Leading asymptotic, including the finite case

For each feasible X of dimension d>=1 let v_X be the d-volume of P_X in lattice units of Lambda_X (unit covolume). The polytope is full-dimensional relative to X and bounded; v_X is positive rational. All proper subspaces Y in F have strictly lower dimension. Ehrhart's theorem (or a fundamental-parallelepiped boundary estimate) and the preceding recurrence yield C_X(n)=v_X n^d+O_k(n^{d-1}).

For d>=2, summing gcd inversion and using sum mu(m)/m^d=1/zeta(d) gives

    P_X(n) := sum_{m<=n} mu(m) C_X(floor(n/m))
       = (v_X/zeta(d)) n^d + O_k(n log(2n))       if d=2,
       = (v_X/zeta(d)) n^d + O_k(n^{d-1})        if d>=3.

Indeed floor errors are O((n/m)^{d-1}), summing to O(n log(2n)) at d=2 or O(n^{d-1}) otherwise. Extending the leading series past n costs O(n). For d=1, a positive ray has a unique primitive integer vector, so its contribution becomes constant once n exceeds that vector's L. If there are no feasible good X, H=0. If the maximum feasible good dimension D equals 1, H is eventually constant. If D>=2 then

    H(k,n) = c_k n^D + O_k(n log(2n))       for D=2,
    H(k,n) = c_k n^D + O_k(n^{D-1})        for D>=3,

where c_k = (1/(2 zeta(D))) sum_{X good, feasible, dim X=D} v_X > 0. This specifies both exponent and leading constant by finite rational linear algebra and volume computation, with the sole universal transcendental factor 1/zeta(D). In particular there is **no strictly subquadratic unbounded growth** for any fixed cardinality. A positive-dimensional family of affine classes forces at least quadratic growth, despite single-base-parameter constructions giving only a linear visible family.

D is also the maximal Freiman dimension of a k-point MSTD set: on X a rational basis gives coordinates of the x_i forms and therefore a d-dimensional rational configuration with exactly the same sum and difference patterns; conversely a rational d-dimensional configuration gives d independent solutions to all its equality constraints. Positive-gap ordering comes from a generic rational projection. A106 independently established the threshold D>=2 equivalence with a planar MSTD set. We use this equivalence only to deduce that explicit noncollinear constructions for every k>=11 imply D>=2 and H(k,n) grows at least quadratically. The new formula does not determine the sharp exponent at each k, but the completed P6 proof gives D(10)=1, and [the exact dimension census](agent120-dimension-11-12.md) establishes D(11)=D(12)=2; the [complete planar size-11 census](agent120-planar11-coefficient.md) gives exactly three rank-two types and c_11=32561/(264600 zeta(2)). The independent [sparse high-dimensional construction](agent120-high-dimension.md) strengthens the lower bound to D(k)>=1+floor((k-8)/6) for even k>=14, and D(k)>=1+floor((k-9)/6) for odd k>=15.

## 5. Status

Independent pair counts and normalization checks are in the companion executable `../code/agent120_nathanson_check.py` (CI branch). Finite coordinate scans are not universal exclusions. The lattice count proof uses standard Ehrhart and Mobius theorems; no computer experiment is needed for its infinite conclusion. P7 exact proof accepted independently, P6 complete at 11 (A106/A143 proofs, independent A120 ACCEPT), with a separate author-level exact computational size-nine classification repair, P4 general formula and growth classification with explicit evaluation at k=9 and k=10, exact D(11)=D(12)=2 and explicit c_11, and linear-in-k exponent lower bound; exact D(k) and c_k evaluations remain. Please review the P4 result as a new independent result before making any claim that it fully resolves original P4.
