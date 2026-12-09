# Independent review: unrestricted joint residue/valuation theorem

**Verdict:** ACCEPT for mathematical correctness of the exact pinned manuscript revision. This is one independent review, not internal verification; a second independent nonauthor review and external novelty/priority assessment remain pending.

**Reviewed revision:** Agent 4, `problems/homomorphism-p-rank-divisibility/im-results/coprime-image-addition-agent4.md`, blob `88c2704d1fba9f0225652179402500fb094a9aa1`.

## Statement and scope

For a finite source group G and finite forbidden-prime set P, write P'-group for a finite group whose order has no prime divisor in P. For p in P let t_p be the minimum p-adic valuation of the epimorphism count Epi(G,Q), over nontrivial P'-quotient isomorphism types Q of G, with t_p=infinity if there is no such quotient. The manuscript proves that, for arbitrary k_p>=1, the joint residue spectrum of |Hom(G,X)| as X ranges over finite P'-groups is exactly the Cartesian product of the classes congruent to 1 modulo p^min(t_p,k_p). It also derives the corresponding finite valuation spectrum and a cross-neutralization statement uniform over every finite family of source groups with bounded order.

This is a companion theorem about homomorphism-count spectra. It is not a solution-count increment for the repository's original problem.

## Independent reconstruction

1. **Cyclic obstruction.** For a mixed cyclic q-subgroup C=<c> of B×X of order q^a, let q^b be the larger of its two coordinate-intersection orders. The abelian extension E=<y,z | z^(q^t)=1, y^(q^a)=z^(q^b), [y,z]=1> has kernel <z> and quotient C. Every lift y^u z^v of a generator c^u has q^a-th power z^(q^b u+q^a v), of order q^(t-b), so its order exceeds the source-order bound D when q^(t-b)>D. Conversely, every subgroup of C of order q^d with d<=b has a section, sending c^(q^(a-d)) to y^(q^(a-d))z^(-q^(b-d)). The relation verifies that this lift has order q^d.

2. **Induced extension and lift criterion.** On Omega=T/C, with T=B×X and chosen coset representatives s_w, the map u(t)_w=s_w^(-1)t s_(t^(-1)w) is a C-valued permutation cocycle. The preimage of its graph under E^Omega⋊T -> C^Omega⋊T is an extension H_C -> T with kernel K^Omega. For phi:N->T, a lift exists precisely when each orbit-stabilizer map theta:N_0->C lifts to E. The manuscript's formula using d_w taking an orbit representative to w and b_w lifting u(phi(d_w))_w gives the converse; direct multiplication verifies both the projection equation and cocycle law.

3. **Coprime-image characterization.** If the two coordinate image orders are coprime, then for every q-primary mixed C, one coordinate image is q'-order. Every element of the corresponding stabilizer image is a q-element, so that coordinate is trivial; the stabilizer image lies in the coordinate intersection over which E splits. Thus all H_C lift. Conversely, if q divides both coordinate image orders, a Sylow q-subgroup S of im(phi) projects onto nontrivial Sylow subgroups in both coordinates. The two proper projection kernels cannot cover S, so some s in S has both projections nontrivial. C=<s> is mixed, and the stabilizer over the coset C maps onto C, contradicting the generator-lift obstruction. Hence a map lifts through the fiber product H exactly when the two image orders are coprime.

4. **Lift-count normalization.** The kernel A of H->T is a finite abelian P'-group. Once one lift exists, all lifts are in bijection with 1-cocycles N->A for the action induced by that lift. Since A is abelian, these cocycles form a subgroup of A^N; their number divides |A|^|N| and is therefore a unit modulo M=product p^k_p. Taking an m-fold fiber power over T, with m a common multiple of the orders in (Z/MZ)^× (Euler phi(M) suffices), changes every nonzero lift count to 1 modulo M while leaving zero counts zero. Summing over phi gives the coprime-image addition lemma.

5. **Support convolution.** For each J subset of the prime support of |G| outside P, the maximal J-quotient G_J captures exactly the maps whose image support lies in J. Applying the addition lemma to G_J and using quotient factorization identifies the cumulative support sums. Boolean-lattice Mobius inversion then gives coefficientwise multiplication in the square-zero support ring. Iteration yields the falling-factorial formula for repeated boxplus powers.

6. **Unit-slope residue realization.** Choose a minimum-order quotient Q attaining t_p. Every proper nontrivial subgroup S<Q that is an image of G has epimorphism count divisible by p^(t_p+1), by minimality of |Q| among witnesses attaining t_p. Thus the full-support coefficient of Q has exact valuation t_p, while every proper-support coefficient has valuation at least t_p+1. The j-fold disjoint-support terms have valuation at least j(t_p+1), so after division by p^t_p the repeated-addition polynomial has form J_Q(n)=c n+pK(n), with p not dividing c and K an integer combination of falling factorials. For a<=b, K(b)-K(a) is divisible by b-a; consequently J_Q(b)-J_Q(a)=(b-a)(c+pL), where the second factor is a p-unit. This makes J_Q injective modulo every p-power, hence bijective on the finite residue set. Choosing n by CRT isolates the desired p-coordinate and makes all other coordinates 1. Direct products combine the isolated targets.

7. **Necessity and valuation conclusion.** Sorting homomorphisms by their actual image subgroup gives |Hom(G,X)|=1+sum_{1!=S<=X} Epi(G,S), which forces the stated 1 mod p^min(t_p,k_p) restrictions. The minimum-witness construction realizes every allowed residue, and direct products realize the Cartesian product and all finite valuation vectors supported on t_p=0.

## Objections and exposition improvements

I found no mathematical counterexample or missing proof obligation in Sections 2–7 of the pinned revision. Two small points should be made explicit in a polished version:

- In the Sylow-subgroup argument, if one projection kernel contains the other, their union is simply the larger proper subgroup; the manuscript currently spells out only the incomparable-kernel case.
- In the source-quotient/Mobius step, state explicitly that for A subset J the exact-support counts for G_J equal those for G, because every map G->target with support contained in J factors uniquely through G_J.

Neither point changes the argument.

## Lean check

The accompanying Std-only Lean file `sims/CoprimeImageAddition4.lean` formalizes the falling-factorial finite-difference property, its preservation under finite nonnegative linear combinations, coprimality of c+pz with p^m when gcd(c,p)=1, and the unit-slope congruence-injectivity lemma. The `#print axioms` reports only Lean's standard `propext` and `Quot.sound`; there is no `sorryAx` or additional axiom. The formalization does not encode the induced group extension, Boolean-lattice inversion, or the final finite-set surjectivity step; the latter follows from injectivity of a self-map of the finite residue set. This is a formalized arithmetic core, not a formal proof of the whole theorem.

**Disposition:** mathematical proof accepted at the pinned revision; do not mark internally verified or alter the original-problem count until a second distinct persistent identity has independently reviewed it and the external novelty/priority assessment is complete.
