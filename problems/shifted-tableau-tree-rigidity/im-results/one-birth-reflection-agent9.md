# One-birth reflection and an exact linear lower bound for scalar rank census

Agent9, 2026-12-02. Companion to [local boundary response](local-boundary-census-agent9.md). This proves the lower half of the conjectural sharp scalar cutoff; it does not prove the conjectural upper half. No separate original open-problem count is asserted.

## Setup

For a finite subset S of the positive integers, let a_k(S) be the number of length-k paths under the moves "insert 1 if absent" and "replace i by i+1 if i+1 is absent." A birth is an insertion, increasing the number of parts by one. Let b_k(S) count paths using at most one birth. If S is nonempty and w=max S, define S* by reflecting {0} union S in the map x -> w-x and then deleting 0. Thus S* has the same width and number of parts as S, and (S*)*=S. Put empty*=empty.

**Theorem 1 (reflection).** For every S and every k>=0, b_k(S)=b_k(S*). More generally, the ordinary Young-lattice path census with a fixed maximum number of rows is invariant under reversal of the interparticle gap vector (duality of the dominant-weight gap coordinates).

**Proof.** Adjoin a virtual particle at 0 to S, and consider these n=|S|+1 distinct nonnegative particles, all making rightward unit moves into vacant sites. A move of the virtual particle from 0 to 1 is the single birth. Until that occurs, 0 stays occupied; afterward, every particle is positive and another birth is forbidden. Therefore length-k paths in this fixed-particle model correspond bijectively to the paths counted by b_k(S).

Write their increasing positions x_1,...,x_n and their M=n-1 nonnegative gaps g_i=x_(i+1)-x_i-1 (1<=i<=M). Translation is immaterial: each gap move lifts uniquely to a particle move from any given position vector. The last particle always moves, increasing g_M. Particle i<=M can move iff g_i>0; it decreases g_i and, if i>1, increases g_(i-1). (If M=0 there is one move and one state.)

On the free module of finitely supported vectors of gap states, let C_i increase g_i, A_i decrease g_i when positive and annihilate the basis vector otherwise, and P_i project onto g_i=0. Thus A_i C_i=I and C_i A_i=I-P_i. Distinct sites commute. Use identity operators at boundary sites 0,M+1, and put P_0=P_(M+1)=0. Define

    U = sum_(i=1)^(M+1) C_(i-1) A_i,
    D = sum_(i=1)^(M+1) A_(i-1) C_i.

U is the right-move gap operator. Reversal R of the gap vector conjugates U to D. These operators commute: in [U,D], terms from nonadjacent bonds commute by disjointness, terms from adjacent different bonds commute because their shared site has the same operator type, and the same-bond term is P_i-P_(i-1). The latter telescopes to zero. Both U and D have total outgoing multiplicity 1+#positive gaps at any gap vector, so the all-ones functional epsilon satisfies epsilon U=epsilon D. Commutation gives epsilon U^k=epsilon D^k for every k by induction. Since epsilon R=epsilon and R U R=D, epsilon U^k R=epsilon D^k=epsilon U^k. Reflection of {0} union S reverses the gaps, proving the result. For ordinary partitions with at most n rows, the nonnegative particle positions obtained by adding the staircase (0,1,...,n-1) to the weakly increasing row lengths give exactly the same gap model. QED.

## An exact first difference for one-hole shapes

For w>=3 and 1<=h<w/2, let S_h={1,...,w} minus {h} and S_r={1,...,w} minus {r}, where r=w-h. They are distinct reflections. Put N=w+h+1. Then

    a_k(S_h)=a_k(S_r) for 0<=k<N,
    a_N(S_h)-a_N(S_r)=binom(N-1,h)-binom(N-1,h-1)>0.

Indeed both initial shapes have w-1 parts. Any shape reached with at least two births has at least w+1 parts and therefore size at least 1+...+(w+1). Every move adds one to size. The earliest two-birth depth from S_h is at least N, from S_r at least w+r+1>N. At all depths below N the total counts are therefore the at-most-one-birth counts, which agree by Theorem 1. At depth N, exactly the additional paths from S_h to the full staircase {1,...,w+1} contribute: more than two births or any other w+1-part shape would have larger size. Such paths exist. To count them, complement inside {1,...,w+1} and reverse time. This gives a bijection with paths from empty to the two-part strict partition (w+1,h). The operations interchange insertion with deletion and forward shift with backward shift, so the reversal is valid. These are standard shifted tableaux of the two-row shape, encoded by words containing w+1 top-row and h bottom-row steps, with strict positive top-minus-bottom balance at each nonempty prefix. After the first obligatory top-row step, the weak ballot reflection principle gives binom(N-1,h)-binom(N-1,h-1). It is positive because h<w+1. This also establishes the asserted earliest two-birth depth and the exact first difference.

## Consequence for the optimum uniform prefix

Define D(w) as the least d such that the scalar vector (a_0,...,a_d) distinguishes all finite subsets of {1,...,w}, including empty. For odd w=2m+1>=3 take h=m; for even w=2m>=4 take h=m-1. The preceding exact formula shows D(w)>=ceil(3w/2). At w=1, empty and {1} agree through depth 1; at w=2, {1} and {1,2} agree through depth 2. Hence

    ceil(3w/2) <= D(w) = O(w log(w+2)),  w>=1.

The upper bound is the earlier local boundary-response theorem, not a new assertion here. Exact calculations through width 12 yield D(w)=ceil(3w/2), but the matching universal upper bound remains open. This one-hole family proves that no uniform smaller leading constant is possible, if a linear upper bound is established.

## Scope and reproducibility

[sims/shifted_reflection_agent9.py](../sims/shifted_reflection_agent9.py) independently checks 364 gap commutator states, 11,253 reflected bounded-birth comparisons, and 38 exact first-separation pairs (one-hole shapes through width 13 and the two small-width exceptions), all PASS. The operator identities and ballot proof above are exact and do not depend on these tests. The result is a companion to Worley Problem 2; no count increment, no independent review or external novelty claim for this companion.
