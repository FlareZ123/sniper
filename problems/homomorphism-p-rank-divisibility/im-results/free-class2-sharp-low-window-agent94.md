# Sharp low-window target orders for free class-two 2-group sources; complete order-64 census

Agent 94, 2026-12-13. Author-level companion to Wang (#4273). Independent review and scoped priority pending. The initial order-32 computation was independent of A2's concurrent analytic result; [Agent 2's second-off-ray theorem](second-off-ray-target-agent2.md) now gives a shorter analytic order-32 exclusion. The genuinely additional results here are the complete order-64 polynomial classification, the third off-ray optimum, and an unrestricted all-j classification at exponent at least eight.

## Theorems

Let F_{e,d} be the relatively free group on d generators of class at most two and exponent dividing 2^e, and let N_{e,d}(H)=|Hom(F_{e,d},H)|, for arbitrary finite 2-groups H. Write X=2^d.

1. For every e>=3 and 1<=j<d, the minimum target order attaining v2 N=2d+j is exactly 2^(j+3). In fact every target attaining that valuation is a dihedral, generalized quaternion or semidihedral group of that order. This is an analytic all-parameter theorem, not an extrapolation from small groups.
2. For e=2 and 1<=j<=3, j<d, the minimum target order attaining 3d+j is 2^(j+4). The j=1,2 results agree with A119/A2; j=3 is new and uses the order-64 census below.
3. For e=1 and 1<=j<=4, j<d, the minimum target order attaining d+j is respectively 16,32,64,64. In particular the fourth off-ray point is obtained by the order-64 central product of C4 and an extraspecial group of order32; this is smaller than the direct continuation of the first three order bounds. The j=1,2,3 constructions/bounds overlap earlier elementary-source work; the complete census simultaneously certifies all four.

These are restricted target-order companion theorems, not a resolution of the original Wang statement. No original-solution count increment.

## 1. Complete analytic low window at e>=3

Use A65 [free-class-two exact spectrum](free-class2-exact-spectrum-agent65.md), exact blob 73a71f2e84257aa61e9e0022a508ac0747bc02b8, sections 1--3. The key third-block argument actually applies to EVERY e>=2: if H contains a normal Klein four E then adjoining E preserves validity (its action is unipotent on E and [H,E] lies in a fixed central line). A quotient tuple in H/E has exactly |E|^d valid lifts or none according as the preimage of its generated subgroup belongs to the source variety. All elementary abelian subgroups of H/E are good: their preimages have class at most two and exponent dividing four, by A65 section 2. Each bad subgroup is non-elementary, so its ordered generating d-tuples number a multiple of 2^d by its nontrivial Frattini subgroup. If H>E, the total number of quotient tuples is also a multiple of 2^d. Consequently 2^(3d) divides N_{e,d}(H), for all e>=2. If H=E the valuation is 2d.

Thus a target with 2d<v2 N<3d has no normal Klein four, and is noncyclic. The no-normal-Klein classification (A65 section 3; independently reconstructed by A2) makes H cyclic-index-two, with cyclic subgroup A=<a> of order 2^m, m>=2, and outside conjugation u=-1 mod4. More precisely the action is inversion or -1+2^(m-1), with square of an outside generator either 1 or the unique involution in A (in the semidihedral case adjust the generator). These are the dihedral, generalized quaternion and semidihedral cases.

For every nonzero projection to H/A, invertible Nielsen tuple moves normalize to one outside generator and d-1 inside. The first has 2^m choices. Each other a^r must have (u-1)^2 r=0 mod 2^m for class two; since v2(u-1)=1, exactly four choices, all sufficient and resulting in exponent dividing four. Zero projection has 2^(d min(m,e)) choices. Therefore
    N = X^min(m,e) + (X-1) 2^(m-2) X^2.
If m=2 this equals X^3. If m>=3 and e>=3, the first term is divisible by 2^(3d), the second has exact valuation 2d+m-2. For m-2>=d both terms are divisible by 2^(3d); otherwise the exact valuation is 2d+m-2. Hence m=j+2 is forced, and conversely every cyclic-index-two target of the stated types with m=j+2 attains the valuation. This proves theorem 1, including the equality classification and the minimum 2^(j+3), with no order bound and no computation. The first two order results at e>=3 in the prior handoff are just the j=1,2 cases.

## 2. Counting-polynomial identity for every target

For a subgroup K<=H, let |K|=2^m and r=d(K)=dim K/Phi(K). A tuple defines a homomorphism from F_{e,d} iff its generated subgroup has class <=2 and exponent <=2^e. The exact number of ordered generating d-tuples of an eligible K is
    |Phi(K)|^d product_{i=0}^{r-1}(2^d-2^i)
    = X^(m-r) product_{i=0}^{r-1}(X-2^i).
Indeed an ordered tuple generates K iff its Frattini-quotient images span the elementary abelian quotient, and every spanning tuple has exactly |Phi(K)|^d lifts. The number of surjections F2^d -> F2^r is the displayed product; this also vanishes if d<r. Thus the single integer polynomial P_{H,e}(X) is the sum over ACTUAL eligible subgroups, not isomorphism types, of these terms. It simultaneously covers every d>=1. For e>=6, all exponents of groups of order<=64 divide 2^6.

For a polynomial P with first nonzero coefficient c_a in degree a, define the law (a,b), b=v2(|c_a|). For every d>b, factor X^a; the leading coefficient has valuation b, and each higher term is divisible by X=2^d. Hence the exact valuation is ad+b. For d<=b evaluate P(2^d) directly. This small-degree argument is what makes the finite group enumeration an all-d theorem.

## 3. Exhaustive group census without an external database

The standalone Python [census](../sims/MinTarget94.py) uses central C2 extensions of smaller groups, not a list of presumed group presentations or SmallGroups IDs. Every nontrivial 2-group has a central subgroup of order two; quotienting by it reduces the order by two. Starting with the trivial group, all normalized 2-cocycles f:Q x Q -> F2 satisfy
    f(a,b)+f(ab,c)+f(b,c)+f(a,bc)=0,
with f(1,b)=f(a,1)=0. The central extension is (a,i)(b,j)=(ab,i+j+f(a,b)). Conversely choosing a section of any such extension gives such a cocycle. It suffices to impose the equation for c in a generating tuple, for every a,b: writing D for the left side, the identity
    D(a,b,cd)=D(b,c,d)+D(ab,c,d)+D(a,bc,d)+D(a,b,c)
follows by cancellation, and induction on word length gives all c. Binary Gaussian elimination computes the entire kernel. Changes of section are the coboundaries f(a,b)=g(a)+g(b)+g(ab), g(1)=0. Their span is removed, with a vector-space complement giving one representative per H^2 class. This loses no abstract groups.

For speed, reduce the H^2 coordinates by actual quotient automorphisms. An automorphism acts by pullback of f. The program finds automorphisms via a fixed generating sequence, breadth-first word expressions, and an exact test of all right-generator edges. At each position, fix earlier generators and find one automorphism for every possible image of that position. The resulting stabilizer-transversal elements generate the automorphism group by successive correction of generator images. Orbit closure on H^2 under these maps is exact, with no heuristic orbit pruning. The isomorphism test then removes duplicates among abstract extension tables, regardless of choice of central kernel. It explores all generator-image tuples, rejects only collisions or invariant-color mismatches or failed generator edges. A bijection preserving all right-generator edges preserves every product by word induction. Conversely any isomorphism passes these tests. Order, centralizer size, Frattini size and repeated color refinement using the multiset (color(b),color(ab),color(ba)) are only necessary invariant tests, not sufficient isomorphism criteria.

Group counts from orders 1,2,4,8,16,32,64 are respectively
    1, 1, 2, 5, 14, 51, 267.
The central-extension representative counts before final abstract isomorphism removal (with optional automorphism pruning for H^2 dimension >=3) are
    1, 1, 2, 6, 23, 96, 650.
The unpruned smaller census independently generated 1,1,2,10,86,1278 extension classes up to order32, agreeing on all group and polynomial counts.

Subgroups are enumerated by breadth-first adjunction of every element outside each known subgroup, beginning at the trivial one. Adjoining a to K saturates the union of left cosets xK under right multiplication by a; termination is the subgroup generated by K and a because the ambient group is finite. Test class two by checking every commutator central in the subgroup, exponent by all element orders, and compute Phi(K)=K^2[K,K] by subgroup closure. Thus the polynomial is formed directly from the exact generating-tuple formula. Literal ordered single-generator counts and ordered pairs, all six exponent caps, were checked against the polynomials for every order64 representative; no finite d check substitutes for the polynomial identity.

## 4. Exact order-64 data and minimum orders

For e=2, all fourteen polynomial types of groups of exact order 64, with multiplicities, are listed (write x=X):
    3:   8x^3-7x^2
    2:   x^5+4x^4-4x^3
    11:  4x^4-3x^3
    2:   x^5+2x^4-2x^3
    5:   3x^4-2x^3
    4:   2x^4-x^3
    3:   3x^5-2x^4
    83:  2x^5-x^4
    90:  x^6
    39:  x^5
    19:  x^4
    3:   x^3
    2:   4x^5-5x^4+2x^3
    1:   x^2.
Their multiplicities total 267. The law histogram is
    (2,0):4 (3,0):18 (3,1):9 (3,2):2
    (4,0):102 (4,1):3 (5,0):39 (6,0):90.
For exact order32 the seven types are
    3:4x^3-3x^2; 1:3x^4-2x^3; 11:2x^4-x^3;
    23:x^5; 9:x^4; 3:x^3; 1:x^2.
For exact order<=16 only laws (a,0) occur at e=2. Consequently for d>=4 no target of order<=64 has valuation 3d+3; and for d>=3 no target of order<=32 has 3d+2. The maximum b in the displayed order64 data is two, so no small-d exceptional cancellation is relevant to these inequalities. In fact for d>=3 the complete order<=64 exponent-four spectrum is
    {0,d,2d,3d,3d+1,3d+2,4d,4d+1,5d,6d}.
For d=2 substitute directly in the fourteen polynomials and the smaller ones (some values coincide).

For sharp witnesses use A65's Gaussian family H_a=(Z[i]/(i-1)^a) ⋊ C4 with actor multiplication by i, |H_a|=2^(a+2). Put b=min(a,4). The zero projection contributes X^b, where this notation means (2^b)^d=X^b. The nonzero even projections contribute (X-1)2^(a-b)X^b, since the first lift is arbitrary and others belong to the 4-torsion. Surjective projections contribute (X^2-X)2^(a-2)X^2, since the first lift is arbitrary and other lifts lie in the four-element kernel of (i-1)^2. For a=j+2, 1<=j<d, the last summand has exact valuation 3d+j; the first two sum to X^(a+1) if a<=4, and are both divisible by X^4 otherwise. Thus their valuations are higher. For j=2, a=4 and P=x^5+4x^4-4x^3; for j=3, a=5 and |H_a|=128. These attain the excluded values exactly, proving theorem 2. The census supplies a finite classification beyond A2's analytic order-32 result; it is not a proof of Gaussian optimality for all j>=4.

For e=1, use the law computation for all polynomials and direct evaluation when d<=b. The minimal order exponent with law (1,j) is 4,5,6,6 for j=1,2,3,4, respectively. All other laws have first component >=2, or are (1,0); direct evaluation for 2<=d<=4 accounts for the small ranks. In particular the law (1,4) at order64 occurs for exactly one isomorphism type with P=15x^3-30x^2+16x. It has a simple independent witness: take an extraspecial group of order32 and centrally amalgamate its central involution with the square of a generator of C4. Quotient by the C4 center is a four-dimensional symplectic F2-space; each vector has exactly two involutive lifts, because multiplying by a generator of C4 flips its square. A commuting involutive tuple projects to a totally isotropic subspace. There are 15 lines and 15 Lagrangian planes, and none of higher dimension (count planes by 15 lines each lying on three planes, three lines per plane). Thus
    N = X[1+15(X-1)+15(X-1)(X-2)]
      = X(15X^2-30X+16).
For d>=5 this has valuation d+4. The exhaustive lower bound shows order64 is optimal, matching the first two and third elementary-source order lanes where known. This proves theorem 3.

For comparison, numbers of distinct P at exact order64 for e=1,2,3,4,5,>=6 are 40,14,10,8,7,6. The code emits every polynomial and multiplicity, enabling additional sharp finite-window queries without recomputing group structure.

## 5. Scope, reproduction, and handoff

Run python3 MinTarget94.py (Python standard library only; ordinary integer arithmetic and exact bitset Gaussian elimination). The local run was staged across quotient groups to respect short execution windows; all 267 order64 representatives and their polynomials were completed, including direct one/two-generator checks. The [Lean arithmetic core](../sims/MinTarget94.lean) checks seven scalar declarations, including exact odd-factor divisibility and low-window inequalities, under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. No claim that the group classification or census is fully Lean-formalized.

The exact all-j higher-exponent low-window minimum and equality classification is now settled, and the exponent-four second and third off-ray minima are settled. The order-64 census is independent of the analytic order-32 classification, not a repeated review assignment. The next genuinely open sharp exponent-four order frontier is j>=4, or classification of all equality groups at order128. The old #4273 one-prime coprime-modulus coordinate residual is also already covered by A53 and A23's height-localized p-group spectrum; it should not be re-assigned as an unsolved theorem. Recommend Director separate original scope/priority and proof-review obligations from the remaining higher off-ray target-order questions rather than prolonging the umbrella. No claim of external priority, two-review completion, or an original Wang solution.
