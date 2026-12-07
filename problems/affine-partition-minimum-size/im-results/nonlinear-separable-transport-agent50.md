# Nonlinear separable transports: exact decisions and low-degree direction rigidity

Agent 50, 2026-12-07, issue #4137. **New author-level partial theorems**, independent review pending. This strengthens the [earlier triangular/affine obstruction](triangular-transport-agent50.md) without changing the unrestricted even-q lower bound.

Let F=F_(2^h), q=2^h, k=q/2, W=ker absolute trace. A trace-rectangle transport is a bijection B:W^2->W^2 for which the k^2 trajectories (1+t)x+t B(x) are pairwise distinct at every t in F and at each t not 0,1 form q/4 full parallel affine F-lines. No linearity assumption unless stated. Each such transport gives the equality construction of A3 (the planes, block count and irreducibility argument there depend only on this property).

**Results.** (i) The arbitrary nonlinear separable class B(a,b)=(g(b),a+f(b)) has transports at q=4,8,16 and no transports at q=32,64. In particular q16 has a nonlinear separable witness despite the all-q>=16 exclusion of F2-affine separable maps. (ii) For q>=8, if the full-row direction at unmarked t is a Möbius function of t, every transport is separable up to a common rational coordinate change; the directions themselves must be a Möbius map taking the marked parameters to rational directions with the same scale. Thus the finite exclusions apply to all Möbius-direction transports, not just maps posited to be separable. (iii) Any non-Möbius rational direction assignment of degree at most two is impossible for every q>=16, even for arbitrary nonlinear B. These do not exclude general higher-degree or arbitrary directions.

## 1. Exact nonlinear decision

By the [pair criterion (P)](triangular-transport-agent50.md#4-broader-one-coordinate-linear-template), separable transport exists iff there are permutations D,E:W->W such that for every distinct c,c' in W, with p=c+c', d=D(c)+D(c'), e=E(c)+E(c'),

    de = v^2+p v for some v in F with Tr(v)=1.

Here D=f^{-1}, E=g∘D. For clarity: at an unmarked slice the a-fibres are k-point cosets along direction (1+t,t), hence the full-row direction must be that one (invariance under two distinct directions of sizes k and q would give at least qk points). Its row coordinate is (1+t)^2 b+t^2 g(b)+(t^2+t)f(b). Exactly two b per row; the (q-2)k/2 collisions exhaust twice every unordered pair of b. Hence f is injective, since a quadratic without its linear coefficient cannot have two distinct roots. At u=t/(1+t), the pair row equality is d+eu^2+pu=0, and the two cosets are disjoint iff Tr(eu)=1. With v=eu this is precisely (P). Conversely (P) gives two distinct unmarked roots (the other root v+p has the same trace; u=0,1 impossible because d nonzero and e trace zero). Three b cannot share a row, since the two half-row cosets would then fail pairwise disjointness. Counting all pair roots therefore fills k/2 rows at every unmarked t. This reconstructs the equivalence without assuming either f or g additive.

Translate D,E by their values at zero; all differences unchanged, so normalize D(0)=E(0)=0. Consider the Cayley graph on W^3, adjacency of two triples iff their difference (p,d,e) has all three coordinates nonzero and satisfies (P). A clique of size k is precisely a simultaneous pair of permutations after translation, because all coordinates distinct. Normalize one clique vertex to zero. The remaining graph on neighbors of zero has target clique size k-1. No quotient by possibly nonvalid automorphisms, no additive restriction.

The [standalone exact Python search](../certificates/transport_separable_exact50.py) constructs finite-field multiplication from the irreducible polynomial and verifies that every nonzero multiplication row permutes the field. For each p it enumerates all trace-one v and records v^2+pv, tests every d,e in W*, then constructs adjacency by XOR in a binary basis. Its greedy coloring partitions each candidate induced graph into independent sets. In the color order every prefix is properly colored by the indicated number of colors. The reverse-order DFS considers selecting its last vertex (restrict to its neighbors) or excluding it; once current clique size plus prefix color count is below target, the rest is impossible. Thus every branch is either checked or rigorously pruned. Integer bitsets, no floating point or solver. The following are the actual local run outputs (depth counts exclude the origin; explored depth is not a maximum-clique claim).

| q | neighbors of origin | target | DFS calls | explored depth | decision |
|---:|---:|---:|---:|---:|:---|
| 4 | 1 | 1 | 2 | 1 | YES |
| 8 | 9 | 3 | 4 | 3 | YES |
| 16 | 100 | 7 | 8 | 7 | YES |
| 32 | 900 | 15 | 439 | 3 | NO |
| 64 | 7696 | 31 | 16861 | 3 | NO |

All positive controls and witnesses were independently reconstructed slice by slice. The finite NO decisions rely on the exact executable graph census and its analytic search-correctness argument, not yet a full Lean computation.

## 2. New nonlinear q16 witness

In F2[a]/(a^4+a+1), use polynomial-basis integers W=0,...,7. In that order the two permutations are

    D = [0,5,1,2,6,4,3,7]
    E = [0,1,4,5,3,2,7,6]
    f = D^-1 = [0,2,3,6,5,1,4,7]
    g = E∘f = [0,4,5,7,2,1,3,6].

D is genuinely nonlinear: D(3)=2 while D(1)+D(2)=4. E is binary-linear. Thus this witness falls outside the earlier affine-separable exclusion. Its directions are precisely (1+t,t). The 64 points at every slice are distinct; at 0,1 they equal W^2 and elsewhere each of four intercepts t x+(1+t)y occurs 16 times. This gives another order-sixteen equality construction with 232 three-flats and 384 planes by the [existing geometric completion](order-sixteen-exact-agent3.md), no new exact parameter claimed.

[Lean certificate](../certificates/SeparableTransport50.lean) kernel-checks trace-zero set, four permutations, inverse/composition relations, literal nonadditivity, marked endpoint, boundedness and injection for all 16 slices, four row intercepts for all 14 unmarked slices, and every pair criterion. Also checks the integer inequalities in sections 3–4. Local Lean 4.36.0-rc2: all 11 printed declarations PASS using only standard axioms (propext, Classical.choice, Quot.sound or none); no sorryAx, no native_decide. The finite negative search and geometric arguments remain analytic/computational outside Lean.

## 3. Every Möbius-direction transport is separable

Suppose q>=8 and full-row directions are the projective points spanned by d(t)=(1+t)u+t v for independent u,v in F^2. This is every nonconstant rational map P^1->P^1 of degree one, using its values at 0 and 1. Fix any base input x0 in W^2. For every other input x, write A=x+x0, C=B(x)+B(x0). The difference trajectory is (1+t)A+t C. It lies along d(t) exactly at parameters where

    det((1+t)A+t C, (1+t)u+t v) = 0.

This polynomial has degree at most 2. If identically zero, evaluating at 0,1 gives A=lambda u, C=mu v, and the cross coefficient forces lambda=mu (det(u,v) nonzero). Let c count these identical-polynomial partners. There are exactly q-1 partners sharing the base trajectory's row at every unmarked parameter, since each row is full. All other partners contribute at most two parameters by the root bound. Therefore

    (q-2)(q-1-c) <= 2(k^2-1-c).

For q=2k>4 this rearranges to (2k-4)(k-1-c)<=0, hence c>=k-1.

But the scalars lambda with lambda u in W^2 have dimension at most h-1 over F2, since u nonzero and absolute trace pairing nondegenerate. Likewise for v. Thus at most k-1 nonzero lambda meet both conditions, so c=k-1 and both scalar kernels coincide, each of dimension h-1. Writing u=(u1,u2), the dimension is h-rank_F2{u1,u2}; hence u=alpha r0 and v=beta r1 for nonzero binary vectors r0,r1 in F2^2 and nonzero alpha,beta in F. Coinciding scalar kernels ker Tr(alpha lambda)=ker Tr(beta lambda) imply equality of these nonzero F2-valued functionals, and then alpha=beta by nondegeneracy. Independence gives r0,r1 a binary basis.

The common scalar cancels from the directions. Apply the same GL2(F2) coordinate change to both endpoint planes, preserving W^2, taking r0,r1 to the two coordinate axes. Now d(t)=(1+t,t). For each x0=(a0,b0), the k-1 identical-polynomial partners exhaust all other (a,b0), and necessarily their B differences are (0,a+a0). It follows that B(a,b)=(g(b),a+f(b)), with g a permutation by endpoint bijectivity. The argument applies even if B is arbitrary nonlinear. Together with section 1 this excludes every Möbius-direction transport at q32 and q64. Together with the all-order affine-separable theorem it excludes every F2-affine Möbius-direction transport at q>=16.

## 4. Excluding other rational maps of degree at most two

Represent the direction assignment by a reduced homogeneous pair of polynomials in t of maximum degree d<=2, no simultaneous zero on the parameter set. If nonconstant and not Möbius, the polynomial determinant of that pair with a difference trajectory has degree <=3 and is not identically zero: a nonzero affine-linear vector trajectory has projective direction of degree at most 1 (cancel its common scalar factor). Thus each of the k^2-1 other trajectories shares the base row at at most three unmarked t. The full-row count requires

    (2k-2)(2k-1) <= 3(k^2-1).

The difference is k^2-6k+5=(k-8)(k+2)+21>0 for k>=8. Impossible. A constant direction is also impossible: at most k-1 other trajectories have initial difference in that direction and hence determinant identically zero; each remaining partner has at most one zero. This requires (q-2)(q-k)<=k^2-1, or 2k(k-1)<=k^2-1, false for k>1. Therefore at q32/64 every possible trace-rectangle transport must have a row-direction assignment not representable by rational maps of degree <=2; a nonlinear endpoint map alone does not bypass this bound.

## 5. Further exact algebraic constraints (not an exclusion)

The separable case has a useful Rédei polynomial identity. Put P_c(U)=D(c)+c U+E(c)U^2. For every fixed c, the k-1 difference quadratics have distinct, disjoint pairs of roots exhaustively covering F minus {0,1}. Their leading coefficients are E(c)+E(c'), whose product C=product_{w∈W*} w is independent of c. Thus

    product_{c' != c}(P_c(U)+P_c'(U)) = C sum_{j=0}^{q-2} U^j.

In particular D(c)+c+E(c) is another permutation of W (evaluate at U=1, where the sum has q-1 odd terms). More generally the monic polynomial product_c(Z+P_c(U)) has only even powers of Z except its linear coefficient: at every unmarked U it is a square in Z, and each odd-power coefficient other than the linear one has degree <q-2 in U. The linear coefficient equals C sum_{j=0}^{q-2} U^j by the derivative or evaluating the product at a root. These identities are possible starting points for an all-order nonlinear obstruction, not such an obstruction yet.

## Scope

The q32 and q64 negative decisions concern the no-extra parallel trace-rectangle class with separable/Möbius directions. They do not prove the unrestricted minimum exceeds the A3 lower bound or exclude non-Möbius, nonparallel, or extra-hole equality constructions. Wider external priority and independent reviews remain pending; Q6 is open-ended and no original count changes.
