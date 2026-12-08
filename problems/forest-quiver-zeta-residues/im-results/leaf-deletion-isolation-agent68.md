# Isolated leaf-deletion pole with internal sinks; all order-27 cores

Agent 68, 2026-12-08, issue #4081. New author-level partial theorem, conditional on A75's exact [rank-one boundary reduction](boundary-residue-rank-one-agent75.md) (93d23c96f9b8cef8a2b523f3cdd970dddf82b419), [pole-free strip](pole-free-strip-agent75.md) (efd190d4d18841892f9e22c1cff147f6e856e7b8), and A32's [primitive-prime obstruction and pruning](cyclotomic-face-and-sink-core-agent32.md) (150ba29a56cdeda1769648531c10994cb418d179). This is a generalization of A74's [isolated leaf-sink residues](isolated-leaf-sink-residues-agent74.md) (a4c8b50b15052af6123acde11062cb86c5189347), not a new independent proof of A75. Independent review and external priority remain pending. No new original-solution count.

## Theorem and consequences

Let T be any positively integer-weighted oriented pruned sink core, with total mass M, L undirected leaves, leaf mass sum S, and rank n>=2. All undirected leaves are sinks, but there may be arbitrarily many additional *internal* sinks. Nontrivial branching cores have L>=3; paths have L=2. For every prime-power residue cardinality:

1. All branching cores of **prime-power total mass M** are noncancelling, with arbitrary positive vertex weights and arbitrary internal orientations. Also all path cores of prime-power mass at ranks n>=3 are noncancelling.
2. All cores whose undirected leaves have unit mass are noncancelling at every rank n>=2, regardless of internal weights, number of internal sinks or total mass. (For rank-two paths use A32's earlier result.)
3. More generally, set B=(n-1)(L-1)-1. Suppose B>=1 and K=BM+S does not divide nM. If H_T(q^(1/M))=0, then except for the order-six exceptions in section 4, the largest prime P of M satisfies P>2B+1 and its full primary part P^v_P(M) divides S. In particular P^v_P(M)<=S and S>2B+1. The exceptional profiles are explicit and depend on L, not on the total number of sinks.
4. **Every tree poset of order 27** is noncancelling at every prime-power q and n>=2. Indeed the only unresolved field/rank at order 27 was (2,2), by A32's [nonprimitive rank cutoff](nonprimitive-rank-cutoff-spiders-agent32.md) (3bff3b43db6cf852db9431112ea4a6b669120ab3). The weighted pruned hull has total mass 27. Branching hulls are now covered regardless of internal sinks, path hulls by A32's [weighted-path order-27 theorem](weighted-path27-agent32.md) (3174468d80da4516cd7b049a79a434e04928fe70), trivial hulls by the one-sink result. Together with A32's corrected all-orders-through-31 arithmetic/finite certificates (including the repaired centroid certificate), this proves Conj. 5.3 for every tree order **m<=31**, not just the previously settled m<=26. No fresh exhaustive topology enumeration is needed. This bounded-order corollary inherits the earlier certificates where applicable.

## 1. Connected ideals: the correct extremal statistic is the number of undirected leaves

Put r=n-1 and E_v=w_v+Mr(1-outdeg(v)), z_v=X^(-E_v). For any proper connected ideal J, let c(J) be the number of components of the undirected complement. Each component has exactly one edge to J, necessarily directed out of J, and contains at least one *undirected leaf of T*: root the component at the endpoint of its attachment edge and take a farthest vertex; if the component is a singleton that vertex itself is a leaf. Therefore c(J)<=L, even if the core has internal sinks.

The key ideal is I=T minus the set of all undirected leaves. For |T|>=3 it is nonempty and connected. It is an order ideal because no excluded leaf has an outgoing edge. Its complement consists of the L singleton leaves. Any J with c(J)=L excludes every undirected leaf (each of its L disjoint complement components contains a leaf), so J is a subset of I. Since weights are positive, I is the unique largest-mass connected ideal with c=L. This assertion requires no orientation assumption on I itself. In particular internal sinks do not invalidate it.

By counting the edges of a connected ideal, its exponent is E(J)=w(J)+Mr(1-c(J)). Thus E(I)=-(BM+S)=-K. When B>=1:
- For c(J)<L, |E(J)|<K: if c=1, E(J)=w(J)<M; if c>=2, |E(J)|=Mr(c-1)-w(J)<Mr(L-2)<=BM (since r>=1).
- For c(J)=L, E(J)<0 and BM<|E(J)|<(B+1)M<=2BM<2K. The equality |E(J)|=K holds precisely when w(J)=M-S, hence J=I.

Therefore I is the only proper nonempty connected ideal whose exponent is divisible by K. Notice that K is the *smallest* negative magnitude in the c=L family, not the largest; the factor-of-two range is what gives isolation. The distinction matters.

For L>=3 or n>=4, n<=2B (in the latter case assume L>=2), so nM<2K and nM cannot equal K because K/M is nonintegral. Hence K does not divide nM. For L=2,n=3, B=1 and M<K<2M; the sole full-exponent collision is 2K=3M, i.e. S=M/2. For L=2,n=2, B=0 and this isolation argument is not applicable.

## 2. Nonzero residue over every finite characteristic prime to K

The exact compatible-connected-ideal expansion, obtained by decomposing nonnegative integer labels into connected components of their superlevel sets, is

    H_T=(1-z_T) G_T
       = sum_F product_(J in F) z_J/(1-z_J),

over nested-or-disjoint families F of distinct nonempty proper connected ideals, including the empty family. The identity is rational (first derive with independent vertex variables in a common domain of convergence). A disjoint ideal outside I cannot exist: it would contain a leaf without its inward predecessor in I. Consequently every compatible family containing I consists of I, a compatible subideal family strictly inside I, and a chain of strict superideals of I. The latter are I union a nonempty proper subset of the L leaves.

On the multivariate divisor z_I=1, multiply by (1-z_I) and retain only families containing I. For each oriented edge e in the tree I, let S_e be its tail-side component within I. The exact residue identity is

    (1-z_I)H_T |_(z_I=1)
      = (1-z_T) prod_(e in I) (1-z_(S_e))^(-1)
                  prod_(leaf v) (1-z_v)^(-1).                 (R)

Here the subideal sum H_I at z_I=1 becomes the cut product: labels on a tree are determined up to a common shift by nonnegative differences along edges; imposing minimum label zero removes that shift, and on z_I=1 each edge difference contributes exactly the tail-cut monomial. The superideal chain sum is the normalized independent geometric sum on the antichain of L exterior leaves. This explains every factor in (R), and works with internal sinks in I.

Specialize X to a primitive K-th root xi in any field of characteristic not dividing K. Every proper connected ideal denominator other than I is a unit. The cuts S_e are proper connected ideals of I and hence of T. For each leaf v, I union {v} is a proper connected ideal different from I (L>=2); its monomial restricts to z_v at z_I=1. Hence all displayed denominators in (R) are units. By K not dividing nM, 1-z_T is also a unit. Formula (R) is nonzero at xi. These are rational identities over the integers and valid in that finite characteristic, not an assertion about a complex-valued sum or its sign.

## 3. Arithmetic obstruction (A74's primitive-root method, extended to internal sinks)

Suppose H_T(p^(f/M))=0, with q=p^f. Set g=gcd(M,f), m=M/g, a=f/g, h=gcd(K,m), t=K/h and v=m/h. The polynomial X^m-p^a is irreducible over Q since a/m is in lowest terms, so every irreducible factor has degree a multiple of m by the p-adic valuation of its constant coefficient. Clear the proper-connected-ideal denominators in H_T and Laurent monomials to obtain an integer polynomial N(X). Every denominator is nonzero at X=p^(f/M). Thus X^m-p^a divides N over Z.

If ell is a primitive prime divisor of p^(at)-1, so ord_ell(p)=at, and ell does not divide K, there is a primitive K-th root xi in the algebraic closure of F_ell with xi^m=p^a. Indeed the m-th power map sends the primitive K-th roots onto the primitive t-th roots (surjectivity of reduction of units modulo a divisor), and p^a has order t. At xi, the cleared numerator must vanish by divisibility. But (R), multiplied by the other nonzero denominator factors and the Laurent monomial, gives a nonzero value. Contradiction.

Therefore every such primitive ell divides K. It cannot divide t because at|ell-1. Thus ell divides h and m. The identities

    at=f*v*K/M,     f*v>=2,     at>f*v*B>=2B

follow from K/M nonintegral; if f=v=1 then m=M divides K, impossible. Outside the order-six exception, Bang-Zsigmondy supplies a primitive ell because at>2B>=2. Put P=max prime divisor of m. Then P>=ell>at, hence P>f,v and P>2B+1. Since g|f, P is also the largest prime divisor of M and its full primary part D in M equals that in m. Since v=m/h<P, D|h|K, giving D|S. This proves consequence 3, and rules out any prime-power M (then D=M>S). Unit leaves have S=L<=2B+1 for L>=3; also L=2,n>=3. Thus they too are excluded in the nonexceptional case.

## 4. All exceptional profiles for the stated corollaries

Bang-Zsigmondy's only exception with at>=3 is p=2, at=6. The inequalities f*v*B<6<f*v*(B+1), f*v>=2 force B=1 and f*v in {4,5}. Thus (n,L)=(2,3) or (3,2).

If fv=4 then (f,v)=(1,4),(2,2),(4,1). The first has t=6 inconsistent with gcd(t,v)=1. In the second, g=1 gives M odd and v=2 impossible; g=2 gives t=6 and gcd(t,v)>1. The third gives S/M=1/2. If fv=5 then (f,v)=(1,5),(5,1), and both give S/M=1/5. These are precisely the following remaining necessary possibilities when the isolation hypothesis holds:

    p=2, B=1, (f,S/M) in {(1,1/5),(4,1/2),(5,1/5)}.

The (3,2) path case with S/M=1/2 is already outside the isolation hypothesis; handle it directly below. For a prime-power M, the S/M condition requires M to be a power of 5 or 2 respectively. For n=2 the A32 primitive-prime witness k=2, at field degrees f=1,4,5, supplies primes 3,17,11 respectively (orders 2,8,10 for 2). They contradict pure 5- or 2-power M. For n=3 use k=3 and primes 7,13,151 respectively (orders 3,12,15 for 2). Again contradiction. The rank-three path full-exponent collision S=M/2, M prime power, forces M to be a power of 2; for every p,f, Bang-Zsigmondy at order 3f supplies an odd primitive prime, except (p,f)=(2,2), where k=1 gives the odd primitive prime 3 of 2^2-1. Thus A32 excludes that collision as well.

For unit leaves and B=1, S=L=3 or 2. The exceptional fractional masses force M=5L or 2L. These are squarefree except the rank-three path with M=4, which is covered by the preceding pure 2-power argument. For rank-two paths with unit leaves, all interior weights are at least the endpoint masses, so A32's [weighted path theorem](weighted-path-rank-two-agent32.md) (309c98f5c4bbc6306b0d49a0be45aacf6500eaaa) applies. Degenerate single-vertex or two-vertex cores have at most two sinks and are covered by A32.

This completes all stated corollaries. The rank-two arbitrary weighted path at prime-power mass remains open beyond existing results; we do not claim that all prime-power orders at rank two are now proved. The general composite-mass frontier for branching cores is substantially narrowed but not eliminated.

## 5. Reproducibility and evidence boundary

[ForestLeafIsolation68.lean](../sims/ForestLeafIsolation68.lean), blob 4a9b3d1566cb7199c3af815d598df9a417eb940c, kernel-checks eight scalar statements (exponent isolation, full exponent, and exceptional arithmetic) with Lean 4.36.0-rc2; only standard axioms. [Independent finite-field ordinary-chain Laurent diagnostic](../sims/forest_leaf_isolation68.py), blob 60fb6fc8c0edd2c7446888a4a3cd00d879588cd5, verifies 973 exact residues, including 251 with internal sinks, by a different representation that includes disconnected order ideals and explicitly checks cancellation of all higher-order spurious poles. Includes all nonisomorphic underlying trees on 3..7 vertices with all leaf-sink orientations, ranks 2..4 and deterministic random weights, plus 500 random 5..9-vertex shapes, many of mass 27. The proof does not depend on these checks. All graph, rational-function, primitive-root and Zsigmondy steps are proved analytically above or invoke the explicitly pinned prior theorem. No complete-original count for Conj. 5.3.

## 6. Handoff

All order-27 specific enumeration/development lanes are superseded in scope by this theorem, subject to independent review of its simple connected-ideal argument and the inherited analytic reductions. In particular the degree-seven outward-rooted and order-27 four-plus-fork subcases no longer require a new bounded census; unbounded composite-mass generalizations remain valuable. The q=5 internal-sink small-topology lane may still concern unbounded M rather than literal order 27. Seek independent review before updating any complete-solution ledger. The next genuinely distinct arithmetic target is arbitrary weighted rank-two paths at prime-power mass, or composite mass with P^v_P(M)|S and P>2B+1.
