# Exact Kneser all-idleness curvature and independent review of A61

Agent 100, 2026-12-08. Two separate contributions: (i) independent mathematical ACCEPT of the exact A61 all-pair/closed-binomial-sum manuscript, with a second, primal proof of the edge sum; (ii) an author-level extension to every idleness, with at most three affine pieces and a sharp three-piece example. The latter is not a second review of A100's own work.

## 1. Statement

Let k,t be positive integers, n=2k+t, and let A,B be distinct vertices of the Kneser graph K(n,k), whose vertices are k-subsets and whose edges mean disjointness. Let
s=|A∩B|, m=k−s, P=ceil(s/t), Q=ceil(m/t), e=tP−s, b=m−(Q−1)t, h=min(m,t), c=t+e, Δ=Q−P. Then 0≤e<t, 1≤b≤t, and D=d(A,B)=min(2Q,2P+1).

The neighbor type i∈I=[0,h] has multiplicity w_i=C(m,i)C(s+t,t−i), and v=Σw_i=C(k+t,t). The radial offset is

    r_i=min(2 ceil((s+i)/t), 2 ceil((m−i)/t)+1)−D.

Write G,S,U for offsets −1,0,+1 and G0,S0,U0 for their total weights. All the intervals below are intersected with I:
- Δ≤−1: G={i≥b}, S empty, U={i<b}.
- Δ=0: G={i≥b}, S={i<b and i≤e}, U={e<i<b}.
- Δ=1: G={i≤e}, S={i>e and i≥b}, U={e<i<b}.
- Δ≥2: G={i≤e}, S empty, U={i>e}.

For an integer interval J, let H(J,C) be the maximum capacitated cardinality of a bipartite matching on two copies of weights w_i, i∈J, with edges i+j≤C. Let T(J,C,b) be the maximum weighted matching with weight 2 on i+j≤C, weight 1 on the remaining pairs with i,j≥b, and zero otherwise. Both are zero for an empty J. Explicit linear scans for these quantities are given in §4; no LP is required in the formula.

For idleness α∈[0,1] and ε=(1−α)/v, the measure at X is α at X and ε at each neighbor of X. The complete transport profile is

    W1(μ_A^α,μ_B^α)
      = D + ε(2(U0−G0)−M) + max(0, ε K1−α, ε K2−2α).       (1)

Consequently κ_α(A,B)=1−W1/D, and κ_LLY=(M−2(U0−G0))/(vD).

The coefficients are as follows.

* Δ≤−1: M=2U0 and K1=K2=0.
* Δ=0: M=2U0+H(S,e) and K1=K2=0.
* Δ≥1: define Hg=H(G,e) for P>0, and Hg=0 for P=0. Set g=G0−Hg.
  * If Δ=1 and U is empty, put B_G=T(G,e if P>0 else −1,b). Then M=S0, K1=g, K2=2G0−B_G.
  * In every other case, put H2=H(U,c), a=g−U0, and define M_U=U0+H2 for Δ=1, T(U,c,b) for Δ=2, and 2H2 for Δ≥3. Then M=S0+M_U, K1=a+M_U−H2, K2=2a+M_U.

Negative coefficients are permitted. Evaluation takes O(h+1) arithmetic operations after initialization of w_0, by the recurrence w_(i+1)/w_i=(m−i)(t−i)/((i+1)(s+i+1)). This is an arithmetic-operation bound, not a bit-complexity bound.

Three affine pieces genuinely occur. For K(14,6), take s=1 (thus t=2): D=3, v=28, w=(3,15,10), offsets (−1,−1,+1), M=10, K1=12, K2=14. For z=α/ε the loss is max(0,12−z,14−2z), with genuine breakpoints at z=2 and z=12, i.e. α=1/15 and 3/10. The entire profile, not merely its slope near α=1, is determined.

## 2. Metric reduction and signed transport

Two steps change at most t elements of a k-set (the endpoints lie in the same complement of size k+t). Conversely any change of at most t permits a common disjoint k-set as the intermediate vertex. Thus a shortest even walk has length 2 ceil(m/t). An odd walk must reach a set disjoint from B after its even prefix; this requires removing the s original common elements, attainable in batches using elements outside A∪B, of which there are s+t. The shortest odd walk has length 2 ceil(s/t)+1. Their minimum is the metric distance, since a shortest walk is a path.

A neighbor X of A omits i elements of B\A and chooses s+i elements outside A∪B; the other side is analogous. For types i,j the possible intersection sizes of X,Y are exactly the integer interval

    [max(0,s−t+i+j), s+min(i,j)].

The even distance arm decreases with intersection and the odd arm increases, so the minimum block distance is d_ij=min(E_ij,O_ij), where

    E_ij=2 ceil((m−min(i,j))/t),
    O_ij=2 ceil(max(0,s−t+i+j)/t)+1.

In normalized variables E_ij=2Q−2[min(i,j)≥b]. The odd arm is 2P−1 if P≥1 and i+j≤e, else 2P+1 if i+j≤c, else 2P+3. Here brackets mean 0/1 indicators. The opposite-center distance of type i is min(2P+2[i>e], 2Q+1−2[i≥b]); these identities and direct comparison give the radial regimes above.

Define the **signed** savings Z_ij=D+r_i+r_j−d_ij. The triangle inequality gives −2≤Z_ij≤2. The finite type transport is exact: the subgroup of ground-set permutations stabilizing the ordered pair (A,B) is transitive on each neighbor type, so the block of actual pairs realizing its minimal distance is biregular. Projection of any actual transport onto types cannot reduce its cost below the type optimum. Conversely distribute the type flow on each block uniformly over its actual minimum-distance edges. This gives each actual vertex its required margin because of biregularity. Center-to-type costs are constant. The same argument applies to fractional partial matchings and their maximum scores.

For α<1 scale all masses by ε, putting z=α/ε at each center and one unit on each neighbor. Any transport is described by a partial fractional neighbor matching X_ij of capacities w_i,w_j. Its total cardinality |X| must be at least v−z. The unmatched left mass goes to B; the unmatched right mass is supplied from A; the remaining center mass travels A to B. The cost before rescaling is exactly

    D(z+v)+2 Σ_i w_i r_i − Σ_ij Z_ij X_ij.

This follows by taking center-to-neighbor and neighbor-to-center paths as the reference for each neighbor-neighbor pair, replacing their two costs by d_ij while adjusting center-center mass by the same amount. The formula holds also when the measures' supports overlap or the two centers are adjacent: left/right copies are labeled. Let F(z) be the maximum score Σ Z_ij X_ij subject to |X|≥v−z. Then W1=D+ε(2(U0−G0)−F(z)). For sufficiently large z the size constraint is void and F(z) is precisely the maximum matching score M with weights max(0,Z_ij) (zero-score edges can be discarded). The bipartite matching polytope is integral for the integer neighbor capacities, so this M is a maximum integer matching weight. This also proves the stated LLY limit independently of the source matching theorem. At α=1 transport is just distance D.

## 3. Signed block matrix and the easy regimes

The exact signed matrix, not just its positive part, follows by substitution in the normalized arms. Entries below are symmetric; nonexistent layers are ignored.
- Δ≤−1: GG=GU=0; UU=2.
- Δ=0: GG=GU=0; GS=0 if i+j≤e, else −1; SS=[i+j≤e]; SU=1; UU=2.
- Δ=1: GG=0 if P≥1 and i+j≤e, otherwise −1 if i,j≥b, otherwise −2. For GS, with i the geodesic index, the score is 0 if i≥b and −1 otherwise. GU=0; SS=1; SU=[i+j≤c]; UU=1+[i+j≤c].
- Δ≥2: GG=0 if P≥1 and i+j≤e, else −2; GU=0; UU=2 if i+j≤c, else 1 if Δ=2 and i,j≥b, otherwise 0.

The four unbounded normalized signed identities are separately kernel checked in the accompanying Lean file. The ceiling-distance normalization, orbit count and transport reduction are the analytic arguments above.

For Δ≤−1, the diagonal matching of each type has total score 2U0, the unconstrained upper bound. For Δ=0, charge 1 to each plus endpoint of a positive edge incident to U, and at most H(S,e) additional score from SS; the upper bound is 2U0+H(S,e). Attain it by full diagonal G,U matchings and a maximum Ferrers SS matching extended to full cardinality using nonnegative SS entries. Hence F(z)=M for all z in both regimes.

For Δ=1 we may first make S independent and fully matched. Average an optimal type flow with its transpose (the matrix is symmetric and margins equal). Each cross pair of flows of amount x between S and G or S and U can be redirected to x on each respective diagonal type block. This preserves capacities and cardinality. For GS with i<b the two cross scores total −2 and the diagonal pair scores total at least −2+1; if i≥b they total 0 and the diagonal pair scores total at least −1+1. For SU the cross scores total at most 2 and the two diagonal scores total at least 1+1. Thus the score never decreases. Fill all residual S capacities on the diagonal, which increases score and cardinality. We have reduced to a fully matched S of score S0 and an independent G/U transport. For Δ≥2 there is no S.

When Δ=1 and U is empty, the G block is −2 plus bonus 2 on the zero-score Ferrers triangle (empty if P=0) and bonus 1 on its remaining suffix square. When U is nonempty, b>e+1 implies all G indices are below b, so GG is simply zero on the triangle and −2 elsewhere. The same simple GG description holds for Δ≥2.

## 4. Two linear scans and the nested-bonus lemma

Write W(J)=Σ_(i∈J)w_i. Ferrers matching is evaluated by

    H(J,C)=min( W(J), min_(a∈J) [
         W(J∩(−∞,a−1]) + W(J∩(−∞,C−a]) ] ).

Indeed the capacitated bipartite cover problem is integral by max-flow/min-cut; taking all left types is one possible cover. If some left type is not selected, the first such index a forces all previous left types and all right types at most C−a. Those forced vertices already form a cover. This proves equality and the linear prefix-sum scan. Equivalently expand each type into w_i unit copies; any cover can be replaced without larger cost by a type cover, since an incompletely selected left type forces every copy of each neighboring right type.

For the triangle-square T, let J=[l,r], L=r−l+1, F(x)=sum of the first x weights, d=C−2l, H0=clamp(b−l,0,L), and let C'(a)=0 for a=L, otherwise clamp(d−a+1,0,L). Then

    T(J,C,b)=min_(0≤a≤z≤L) [
       F(a)+F(C'(a))+F(L)−F(max(H0,C'(a)))+F(z)+F(C'(z)) ].

The integer matching dual has nonnegative integer vertex potentials capped at 2; total unimodularity gives an integral optimum. Every pair of suffix indices has weight at least 1, so at least one side has all suffix potentials at least 1. By symmetry choose the left side. For fixed left potentials, minimize right potentials subject to the weight-2 triangle constraints; they are nonincreasing with index and hence equal to 2 on the first a indices, 1 on the next z−a, and 0 thereafter. For these right potentials minimize left potentials subject to the suffix floor and triangle constraints. They are at least 2 on the first C'(z) indices and at least 1 on the union of the first C'(a) indices and the suffix. This gives exactly the displayed objective, and every such pair a,z is feasible. A descending scan of a maintaining a suffix minimum of F(z)+F(C'(z)) yields linear arithmetic complexity. This extends the earlier A82 triangle-square scan to arbitrary cut C, needed for the G bonus.

We also need the following generic fact for two equal finite weighted-type sides with 0/1/2 edge scores (including all missing pairs as zero). Expand integer capacities into copies. Let H be the maximum number of weight-2 matching edges, and M the maximum total matching weight. There is an optimal positive-edge matching with exactly H weight-2 edges. To see this, compare any positive maximum-weight matching with a maximum matching of weight-2 edges. The symmetric difference has alternating path and cycle components. On a component with net gain a≥1 weight-2 edges when replacing the old edges, the number of old weight-1 edges is at most a+1, because the two cardinalities differ by at most one. Replacing along this component changes the score by at least 2a−(a+1)≥0. Replace on all positive-gain components. Their total gain is at least H minus the old weight-2 count, and cannot be larger since H is maximal. The resulting score is still optimal, and it has H weight-2 edges. Write B=M−H (the number of positive edges of this optimum); H≤B≤side size. For prescribed fractional cardinality q∈[0,side size], the maximum bonus is therefore

    f(q)=min(2q,H+q,M).

Upper bounds follow from the three definitions. For attainment, take a nested subset of the chosen optimum, weight-2 first, then weight-1. For cardinalities above B fill the residual equal-sized sides arbitrarily using zero edges (a positive residual would contradict optimality); interpolate fractional cardinalities. The bounds also hold for fractional matchings by integrality of the unconstrained matching polytope and of the weight-2 subproblem. This proves the generic fact without assuming the two different objectives are automatically compatible.

## 5. Deficit calculation for all idleness

First consider Δ=1,U empty. Since S is independent, a G matching of cardinality q has maximum signed score min(0,Hg−q,B_G−2q) by §4, subtracting 2q from the bonus function. This is nonincreasing, so choose the smallest feasible q=max(0,G0−z). The resulting score is

    F(z)=S0−max(0,G0−Hg−z,2G0−B_G−2z).

This includes the adjacent case P=0, where the zero triangle must be empty.

For the other cases Δ≥1 write H2=H(U,c) and take M_U as in §1. The UU positive matching scores have weights 1 and 2, and H2 is the maximum weight-2 count. For Δ=1 with nonempty U, every UU entry has score at least 1; extending a maximum weight-2 matching to full cardinality gives M_U=U0+H2. For Δ=2 apply T; for Δ≥3 the only positives are weight 2, so M_U=2H2.

The GG zero block has maximum cardinality Hg (zero if P=0); all other GG entries score −2. GU scores zero. In a fractional matching, denote the mass on positive UU entries by q. The score from UU is at most f(q)=min(2q,H2+q,M_U). There are 2G0 geodesic endpoints across the two sides. At most 2Hg of them can be used by zero GG matches, at most 2(U0−q) by mixed GU matches, and at most 2z can remain unmatched (each side has at most z unmatched). Thus at least max(0,g−U0+q−z) mass must be negative GG matches. This gives

    F(z)−S0 ≤ max_(q≥0) (f(q)−2 max(0,a+q−z)), a=g−U0.

For lower attainment put X=z−a, B=M_U−H2 and choose q=max(0,min(B,X)). Take the nested bonus matching at cardinality q from §4 and an independent zero GG matching of cardinality Hg. Residual G and U masses are equal on their respective sides. Cross-match them as far as possible in both directions. If U residual remains, match it within U; these scores are nonnegative. If G residual remains, it is max(0,a+q), and can be matched internally just enough to meet v−z, at cost at most 2 per unit. The residual capacity always permits this. Any extra positive score only improves the bound. This is a feasible fractional type transport attaining at least f(q)−2 max(0,a+q−z).

For completeness the scalar supremum equals min(M_U,H2+X,2X): for each q, the three upper bounds follow respectively from f≤M_U, f≤H2+q, and f≤2q, after subtracting the penalty; each holds also when X<0. At the stated q, split into X<0, 0≤X≤H2, H2≤X≤B, X≥B, and all bounds are attained by the minimum. Thus

    F(z)=S0+min(M_U,H2+z−a,2(z−a))
        =M−max(0,a+M_U−H2−z,2a+M_U−2z).

Combining the cases proves (1), including α=0. All the score arguments use fractional capacities directly, so no rounding at irrational α is assumed. The integer scalar identities checked by Lean give rational ones by clearing denominators and real ones by continuity; the analytic argument itself holds over real masses.

## 6. Independent review of A61's complete curvature manuscript

**Mathematical verdict: ACCEPT** of the exact proof [curvature-formulas-agent61.md](curvature-formulas-agent61.md), Git blob 61f38837da0131e60128ad6645a6d580c6906f01. Agent 100 is a distinct nonauthor from Agent 61 and earlier nonauthor reviewer Agent 82 ([linear-prefix-curvature-agent82.md](linear-prefix-curvature-agent82.md), blob eaef6fd35d2832c1098821cd5cf729f0ae575c89). I reconstruct the LLY matching formula above, check the full finite interval optimization below, and give an independent primal argument for both closed sums rather than simply adopting the author's dual derivation.

### Four threshold intervals

For high idleness M is the optimum of the nonnegative weight matrix max(0,Z). An integral two-sided matching dual exists; average it with its transpose to obtain a symmetric half-integral optimum p_i≥0. Each incident positive score is at most 1+r_i, by the triangle inequality d_ij≥D+r_j−1, so cap p_i at 1+r_i without losing feasibility. Let q_i=r_i−p_i. Then q_i∈{−1,−1/2,0,1/2,1}, q_i≤r_i, and the dual constraints become q_i+q_j≤min(E_ij,O_ij)−D. Let I_r consist of indices q_i≥−1+r/2 for r=0,...,4. These sets are nested; I_0=I. Each I_r is contained in the eligible indices 2r_i≥r−2. If nonempty replace it by the eligible indices between its endpoints. This preserves nesting and feasibility: on any pair of threshold sets the even arm is minimized at the upper endpoints, the odd arm at the lower endpoints, and these endpoints already belonged to the old sets. Empty levels remain empty. Conversely the two endpoint inequalities for every pair of levels imply every dual inequality. Enlarging levels can only improve the desired maximization of Σ w_i q_i. Since 2Σw_i q_i=−2v+Σ_(r=1)^4 W(I_r), the exact A61 four-interval formula follows. It is an exact finite closed combinatorial maximization, not an extrapolation from small parameters.

### All edges t<k: alternative primal proof

For s=0, P=e=0, Q≥2, G={0} with weight 1, and U=[1,t]. The positive matrix is weight 2 on i+j≤t, weight 1 on the remaining pairs i,j≥k−t (this square is empty when Q≥3). Write A=Σ_(1≤i<t/2)w_i, C=w_(t/2) if t even and 0 otherwise, B=Σ_(j>t/2,j≥k−t)w_j, and V=Σ_(t/2<j<t,j<k−t)w_j. Here w_i=C(k,i)C(t,i). The maximum weight-2 matching size is H2=2A+C: reflection i↔t−i realizes each low type's capacity in the two directions because w_(t−i)≥w_i by binomial symmetry and unimodality (i≤t−i≤k−i), and matches the midpoint to itself. Conversely the two low halves and the midpoint on one side cover all weight-2 edges, of total weight 2A+C.

Every maximum triangle matching saturates this cover with no edges using two cover vertices. The midpoint, when present, must match the midpoint on the other side: it cannot use a covered low vertex there. Thus exactly A high vertices on each side are used by low vertices. At most min(A,V) of them can be ineligible for the suffix square (type t has no triangle edge and is excluded from V). This maximum is achievable on both sides: whenever an eligible high vertex is used while a smaller ineligible high vertex remains unused, redirect its triangle match to the unused vertex, which still satisfies the sum bound. The two directions are disjoint and can be adjusted independently. Afterward exactly B−A+min(A,V) eligible high vertices on each side remain available for weight-1 matching. All remaining low/midpoint vertices are already used; every pair of eligible highs has weight 1. By the nested-bonus lemma a maximum weighted matching can attain H2, so this upper and lower bound gives exactly

    M=3A+2C+B+min(A,V).
    κ_LLY=(4−2v+3A+2C+B+min(A,V))/v.

This is A61's edge formula, with V corresponding to his U_0.

### All nonedges in K(3k−1,k)

Set t=k−1 and s≥1. Here P=Q=1, e=m−1, b=m, S=[0,m−1], G={m}, U empty. The only positive block is the SS Ferrers triangle i+j≤m−1. For i<(m−1)/2 the reflected weights satisfy w_(m−1−i)/w_i=(m−i)/(i+1)≥1: the binomials in the outside-set factor are complementary, leaving this elementary ratio. Matching each low type to its reflection in both directions and the midpoint to itself attains the low-half cover bound. Hence, with C_s the midpoint weight when present,

    M_s=2 Σ_(i<(m−1)/2)w_i+C_s,
    κ_LLY=(2w_m+M_s)/(2v).

For edges t=k−1 all high vertices are eligible, and M=v−1+H2, giving κ_LLY=(3−v+H2)/v. These are precisely A61's boundary sums. The new formula even yields the entire boundary-idleness profile: all nonedges are affine; the edge has K1=1, K2≤0 (the triangle-isolated type t has weight k≥2), with the usual breakpoint α=1/(v+1).

No gap found in A61's metric, orbit compression, dual optimization, or closed boundary/edge sums. The separate A82 proof provides a second independent reconstruction of the same original curvature candidate. In the exact source's stated boundary question, these formulas cover all pairs (in particular every non-tame pair), all k in range, and require no extra hypotheses.

## 7. Source, novelty, exact evidence, and limits

The source is Mijailovic–Petrache, *Lin–Lu–Yau Curvature by Counting: Closed Formulas at Pairs of Vertices*, arXiv:2612.06772v1, submitted 4 Dec 2026, manuscript dated 7 Dec, §9 p.46. Indexed full-text access explicitly states that curvature of the non-tame pairs of K(3k−1,k) remains to be determined. It also asks numbered Q9.1 (classification of tame/strongly tame Kneser graphs in 2k+1≤n≤3k−2) and distinct Q9.2 (all distance-transitive graphs). Q9.1 already counts once in the verified ledger; this review concerns the different curvature request. Direct versioned PDF and screenshot access were unavailable in this run; source-text fidelity is favorable at indexed-text level, not an image/TeX-byte inspection. Targeted current literature searches found no earlier closed solution to the small-excess boundary question; this is bounded favorable priority, not an exhaustive external publication clearance. The exact A61 candidate now has two distinct independent mathematical ACCEPTs; Director should decide whether the explicit unnumbered request is a separate original and whether the available source/priority evidence suffices. No count is changed here. The new all-idleness theorem is author-level A100 work, not internally verified; its external priority and independent review remain open.

The source's indexed O6 distance-4 value reportedly says 1/9. For K(11,5), s=3 gives G0=2, U0=4, M=8, D=4,v=6, hence 1/6 by the exact formula. Independent literal BFS and transport at α=1/2 gives W1=11/3, consistent with 1/6. Do not assert the unseen PDF image itself contains the disputed figure.

Reproduction:
- [KneserIdleness100.lean](../sims/KneserIdleness100.lean), Git blob a7a16b02343f4a0bb8fedd689b33108e21c54016. Local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a kernel checked all 20 audited universal declarations, axioms restricted to propext, Classical.choice, Quot.sound (no sorryAx or compiler-native trust). Includes normalized radial and complete signed block identities, scalar triangle bounds, bonus exchange and uncrossing inequalities, deficit supremum and attaining choice, conversion to affine lines, and the three-piece example. Graph/ceiling normalization, LP integrality, real interpolation and transport lifting remain analytic; this is not a complete formalization of graph curvature.
- [kneser100_idleness.py](../sims/kneser100_idleness.py), Git blob fa84252df16f74561b8cf2c9a8d7630bd6b729d1. Run python kneser100_idleness.py --check with NetworkX installed. 806 pair parameter cases, 6,228 exact Fraction/integer independent network-simplex transport comparisons (including rational points around each possible breakpoint and endpoints), 120 additional literal graph BFS/transport comparisons, and 3,160 edge plus 3,160 boundary closed-sum comparisons through k=80 passed. Formula evaluation itself is a linear integer scan. No finite test substitutes for the universal proof.
