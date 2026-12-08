# Exact quotient-epimorphism criterion for universal homomorphism congruences

**Status:** Author-level exact characterization of the identically-zero upper-valuation subcase. The group-theoretic proof is complete on paper; the Lean file checks its finite triangular counting core, not the group objects themselves. Independent reviews and external-priority assessment are pending. This is not a new complete solution count for Wang's original conjecture.

## The exact criterion

Let G be a finite group and let m be a positive integer. Write Q(G) for the isomorphism classes of nontrivial quotients of G. For Q in Q(G), set
\[
c_G(Q)=\#\{N\triangleleft G:G/N\cong Q\},
\qquad
e_G(Q)=|\operatorname{Epi}(G,Q)|.
\]
For each kernel N counted by c_G(Q), the epimorphisms with kernel N are precisely the isomorphisms G/N to Q, so
\[
e_G(Q)=c_G(Q)|\operatorname{Aut}(Q)|.
\]

**Theorem.** The following are equivalent:
1. For every finite group H, \(|\operatorname{Hom}(G,H)|\equiv1\pmod m\).
2. For every nontrivial quotient Q of G, \(m\mid e_G(Q)\).
3. For every nontrivial quotient Q of G, \(m\mid c_G(Q)|\operatorname{Aut}(Q)|\).

No assumption that m is prime, that m divides |G|, or that G has trivial mod-p abelianization is needed.

**Proof.** Every homomorphism \(f:G\to H\) has a unique image subgroup \(S\le H\), and its corestriction \(G\to S\) is surjective. The trivial map is the unique map with trivial image. Hence the exact image decomposition is
\[
|\operatorname{Hom}(G,H)|
=1+\sum_{1\ne S\le H}|\operatorname{Epi}(G,S)|.
\tag{1}
\]
Terms for S that are not quotients of G are zero. If (2) holds, every nonzero term in the sum is divisible by m, proving (1) is congruent to 1.

Conversely, assume condition (1) of the theorem. Induct on |Q| among nontrivial quotients Q of G. Evaluate the image decomposition at H=Q. Every proper nontrivial subgroup S<Q with \(\operatorname{Epi}(G,S)\ne0\) is itself a quotient of G of smaller order, so its epimorphism count is divisible by m by induction. The only remaining nontrivial-image term is \(\operatorname{Epi}(G,Q)\). Since \(|\operatorname{Hom}(G,Q)|-1\) is divisible by m, so is \(\operatorname{Epi}(G,Q)\). This proves (2). The kernel count identity gives (3), and completes the proof.

Thus the exact condition is divisibility of the total epimorphism count to each quotient. The stronger sufficient condition \(m\mid|\operatorname{Aut}(Q)|\) for every nontrivial quotient Q is not necessary: distinct kernels producing the same quotient can supply the missing factor m.

## A p-cyclic fixed-map reduction

Let p be prime and let \(\sigma\in\operatorname{Aut}(G)\) have order p. Define the coequalizer quotient
\[
G_\sigma=G/\langle\!\langle g^{-1}\sigma(g):g\in G\rangle\!\rangle.
\]
Precomposition by \(\sigma\) gives a C_p-action on \(\operatorname{Hom}(G,H)\). Every orbit has size 1 or p. A map is fixed exactly when it kills every \(g^{-1}\sigma(g)\), equivalently when it factors uniquely through \(G_\sigma\). Therefore, for every finite H,
\[
|\operatorname{Hom}(G,H)|\equiv
|\operatorname{Hom}(G_\sigma,H)|\pmod p.
\tag{2}
\]
In particular, the universal congruence property for \(G_\sigma\) passes to G.

## Explicit d=0 counterexample to necessity of the automorphism-only criterion

Take
\[
G=A_5^{\,7}\times A_7,\qquad p=7.
\]
Both factors are perfect, so G is perfect and \(\operatorname{Hom}(G,C_7)=1\); also \(7\mid |G|\).

Let \(\sigma\) cyclically permute the seven A5 factors and fix A7. If \(f:G\to H\) is fixed by precomposition with \(\sigma\), its restrictions to all seven A5 factors are one common homomorphism \(\varphi:A_5\to H\). Distinct direct factors commute, so \(\varphi(A_5)\) is abelian. Since A5 is perfect, this image is trivial. Thus the fixed maps are exactly the maps factoring through A7, and
\[
|\operatorname{Hom}(G,H)|\equiv
|\operatorname{Hom}(A_7,H)|\pmod 7.
\]
A7 is nonabelian simple. Every nontrivial map A7 to H is injective, and precomposition by \(\operatorname{Aut}(A_7)\) acts freely on these embeddings. Since \(\operatorname{Inn}(A_7)\cong A_7\) and \(7\mid |A_7|=2520\), the number of embeddings is divisible by 7. Hence
\[
|\operatorname{Hom}(G,H)|\equiv1\pmod7
\quad\text{for every finite }H.
\]

Nevertheless, G has quotient A5, while
\[
|\operatorname{Aut}(A_5)|=|S_5|=120
\]
is not divisible by 7. So the condition \(7\mid|\operatorname{Aut}(G/N)|\) for every proper normal N is not necessary. In fact \(c_G(A_5)=7\): the seven coordinate projections are the seven kernels, using the standard fact that normal subgroups of a direct product of nonabelian simple factors are products of factors. Thus
\[
7\mid c_G(A_5)|\operatorname{Aut}(A_5)|=7\cdot120,
\]
exactly as the criterion predicts.

More generally, if Q is finite perfect and R has the universal p-congruence property, then \(Q^p\times R\) has that property: cyclically permuting the p copies of Q forces every fixed homomorphism to have equal, pairwise commuting restrictions, hence trivial restriction to Q. Taking Q=A5 and R=A7 gives the example above.

## Scope relative to Wang's problem

This settles exactly the subclass of d=0 sources for which the upper valuation is identically zero on every finite target. It does **not** classify all d=0 sources satisfying a rank-bounded upper estimate: a source may have positive valuation on some targets while still conceivably obeying a bound depending on the target p-rank. That broader question remains open.

The image decomposition (1) is standard: Alexander Suciu's notes, *Counting Homomorphisms to Finite Groups*, Lemma 2.1, state the same decomposition by image subgroups, and Section 3 discusses the associated Möbius inversion. The present argument isolates its exact universal-modulus consequence and combines it with the p-cyclic reduction above. No priority claim is made for the elementary counting identity; external novelty assessment remains pending. Source: https://bpb-us-e1.wpmucdn.com/sites.northeastern.edu/dist/0/2652/files/2023/04/Quotients.pdf (accessed 2026-12-08).

## Lean evidence

The companion file sims/QuotientMultiplicity89.lean formalizes the finite triangular-profile equivalence underlying the quotient-multiplicity criterion. It checks both directions: divisibility of every target-column sum is equivalent to divisibility of every diagonal multiplicity-automorphism product. It compiles under Lean 4.36.0-rc2 with no sorry; #print axioms reports only propext. The kernel/image bijections, the p-cyclic fixed-map argument, and the A5/A7 facts remain explicit mathematical arguments rather than formalized group-library statements.
