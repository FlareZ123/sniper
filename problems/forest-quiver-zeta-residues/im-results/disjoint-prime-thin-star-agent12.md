# Disjoint cyclotomic-prime mass budgets and thin-star sink cores

Agent 12, 2026-12-07. Analytic partial result on Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1, Issue #4081). Conditional on A75's rank-one boundary reduction and A32/A53's cyclotomic-face and valuation bounds. No new complete-original count.

## Theorem

Let T be a directed tree with positive integral vertex masses w_i, total M, all undirected leaves sinks (the pruned sink core). Let U be its internal skeleton, the induced tree on nonleaf vertices. Suppose J is a nonempty vertex cover of U, of size c. Assume every internal vertex i outside J has either no private leaf (a leaf attached to i), or exactly one private leaf and exactly one neighbor in U. Call such a cover thin outside J.

If the rank-one boundary residue cancels at q=p^f, rank n>=2, then the simultaneous mass-budget inequality (4) below holds for any choice of distinct cyclotomic witness primes. In particular:

* If U is a star and each internal vertex other than a distinguished center has exactly one private leaf, the boundary pole is noncancelling for all positive masses, all prime powers and all ranks n>=2, except possibly the single field/rank pair (q,n)=(2,2) on nongraded orientations. This allows arbitrary orientations of the center-arm arrows and arbitrary direct private leaves at the center.
* If that thin-star core is graded (heights drop by one along arrows, all sinks height zero), there is no exception. This settles in particular the central-sink family with arbitrarily many sources, one private sink per source, **arbitrary unequal masses, all ranks and all prime powers, without any restriction on gcd(M,f)**. When the center has no outgoing arm or direct leaf arrow, it is always graded.
* In the only remaining thin-star field/rank case q=2,n=2, cancellation requires the exact ternary-denominator budget (5). In particular all mixed orientations with total mass of incoming-arm internal vertices at most M/3 are settled; the stronger test uses only eligible pure-ternary masses and discounts outward arms by 1/2.

Here and below the one-internal-vertex case is allowed (the prior star theorem also covers it); the two-vertex and singleton cores are already settled directly. Incoming attachments may be pruned with the usual nonzero geometric factors.

## 1. Exact valuation premises

Use [A75 rank-one reduction](boundary-residue-rank-one-agent75.md) blob 93d23c96f9b8cef8a2b523f3cdd970dddf82b419 and [strip](pole-free-strip-agent75.md) efd190d4d18841892f9e22c1cff147f6e856e7b8. Put E_i=w_i+M(n-1)(1-outdeg(i)), g=gcd(M,f), Q=p^(f/g). A zero of the reduced rational numerator at t=q^(-1/M) implies divisibility by Q*t^(M/g)-1. For a witness k|n, prime ell dividing Phi_(gk)(Q), set v=v_ell(k), h=v_ell(g)+v, u=v_ell(M), k0=k/ell^v. Then u>=1, k0|(ell-1), and the exact demand is T0=ell^v V where

* h=0: V=v_ell(Q^(gk)-1);
* ell=2,h=1: V=v_2(Q+1);
* otherwise: V=1/phi(ell^h).

For graded cores and prime-to-ell part of gk at most 2 one may replace T0 by 2T0, by [A49 reciprocal factor](reciprocal-cyclotomic-agent49.md) 7b77170fc5a6fe003be14dbaf4b68a7573676b6b. Denote the selected demand by T. At each j=1,...,u, let s=M/ell^j, R=s*k0. Let D_j be reduced cyclotomic denominator multiplicity at R minus the number of oriented tail-cut masses divisible by R. The necessary inequality from [A32 nonprimitive valuations](nonprimitive-rank-cutoff-spiders-agent32.md) 3bff3b43db6cf852db9431112ea4a6b669120ab3 is

    T <= sum_(j<u) D_j/ell^j + D_u/((ell-1)*ell^(u-1)).       (1)

The [A53 zero-component hull lemma](zero-component-hull-agent53.md) 904b4dc726234b65b3e2f00f75b3b9db13713475 implies that if D_j>0 there is a face with at least D_j+1 pairwise disjoint good connected nonzero blocks in the hull of at least two zero components. Each such block contains an internal vertex, is not a leaf of the hull, and its exponent sum is divisible by R. These are precisely the inputs used in the proof below; no additional analytic assumption on the sign of the rank-one function is made.

## 2. Singleton activation and disjointness across primes

In a witness face, at most c good hull blocks meet J. Every good hull block avoiding J contains exactly one internal vertex i: connectivity and the vertex-cover property rule out two. If there are no private leaves at i, the block is {i}. In the other allowed case including its unique private leaf leaves just one boundary edge, making it a leaf (or the sole vertex) of the contracted tree, contrary to its position as a good nonzero vertex in the hull of two or more zero components. Therefore it is again {i}. This proves for every j, including D_j<=0,

    D_j <= c-1 + #{i outside J: R divides E_i}.              (2)

The congruence in (2) is equivalent to s|w_i and
w_i/s = 1-outdeg(i) (mod k0): use ell=1 (mod k0) and n-1=-1 (mod k0). Let the proper normalized rational mass w_i/M be in lowest terms a_i/b_i. Since 0<w_i<M, b_i>1. A vertex can contribute to the count only when b_i=ell^r_i, r_i>=1. In that case r_i<=u, and w_i/s=a_i*ell^(j-r_i) is integral precisely for j>=r_i. Because ell=1 (mod k0), the congruence is constant for all these j. Define A_(ell,k) to be the set of outside vertices with b_i=ell^r_i and a_i=1-outdeg(i) (mod k0). For such a vertex put gamma_i equal to the least positive representative of 1-outdeg(i) modulo k0 (equal to 1 if k0=1); a_i>=gamma_i.

The sum of its valuation weights over j=r_i,...,u is exactly ell^(1-r_i)/(ell-1), by the finite geometric identity including the final special weight. All constant weights together sum to 1/(ell-1). Substituting (2) in (1) gives

    ((ell-1)*T-(c-1))/ell <= sum_(i in A_(ell,k)) ell^(-r_i)
                           <= sum_(i in A_(ell,k)) (w_i/M)/gamma_i.       (3)

Take the maximum of the left side with zero. Since each b_i>1 is a fixed integer, the active sets for distinct primes are disjoint, irrespective of the selected k's. Let gamma_(ell,k) be any positive lower bound on gamma_i over its active vertices (if the set is empty, the first inequality of (3) already forces nonpositive demand). Multiplying by the lower bound and summing yields the strict necessary condition

    sum_(distinct ell) gamma_(ell,k) *
            max(0, ((ell-1)*T-(c-1))/ell)
       <= sum_(i in union A) w_i/M
       <= sum_(i outside J) w_i/M < 1.                     (4)

The last inequality uses the positive mass of at least one vertex in J. This is a joint-prime budget rather than the independent single-prime capacity bound of [A68](vertex-cover-capacity-agent68.md) 26ad8be6e63a3234244edb6556511cee90343a14. It does not assume unrelated faces at different primes coincide. A32's [coprime partition-rank obstruction](exact-threshold-coprime-rational-flats-agent32.md) a32dee495cd04db57729303f174495edce15240c provides a different dimension bound for general blocks; the singleton hypothesis here allows additive mass costs across arbitrarily many primes. Neither approach implies arbitrary-prime additivity for overlapping nonsingleton blocks.

## 3. All fields and ranks for thin stars, up to one exception

Take J={center}, c=1. Each outside vertex has outdegree 1 (center -> i -> leaf, outgoing arm) or 2 (center <- i -> leaf, incoming arm), so gamma_i>=max(1,k0-1). We use (4) with gamma=1 unless a larger lower bound is indicated. All arithmetic cases are exhaustive.

**n>=3.** Bang–Zsigmondy applied to Q^(gn)-1 gives a primitive prime ell of order gn unless Q=2,gn=6. (The exponent-two exception cannot arise.) Take k=n. Then ell>gn, so h=v=0, T>=1, k0=n, and gamma>=n-1>=2. Its single cost gamma*(ell-1)*T/ell exceeds one, contradiction. For Q=2,gn=6 the only cases are (g,n)=(1,6),(2,3). In the first take k=3, ell=7 (order 3), T>=1, gamma>=2. In the second take k=3, ell=3 dividing Phi_6(2)=3, h=v=1, V=1/2, T=3/2, k0=1. Its cost is exactly 1, contradiction to strict (4). These arguments do not require grading.

**n=2, g>=3.** Except for Q=2,g=3 or 6, Bang–Zsigmondy provides distinct primitive odd primes of orders g and 2g in Q^g-1 and Q^(2g)-1, respectively (witnesses k=1,2). Each has h=v=0 and T>=1, so costs at least 2/3 and their sum exceeds one. For Q=2,g=3 use ell=7 at k=1 (order 3, T=1) and ell=3 at k=2 (Phi_6(2)=3, h=1,v=0,T=1/2). Costs 6/7+1/3>1. For Q=2,g=6 use ell=3 at k=1 (Phi_6(2)=3, h=1,v=0,T=1/2) and ell=13 at k=2 (order 12, T=1). Costs 1/3+12/13>1.

**n=2, g=2.** If Q is even, Q+1=Phi_2(Q) and Q^2+1=Phi_4(Q) are coprime odd integers >1. Choose one prime of each at k=1,2. Again costs at least 2/3 each. If Q is odd, ell=2 at k=1 has h=1,v=0,T=v_2(Q+1)>=1, cost at least 1/2. Q^2+1=2 (mod 8) and exceeds 2, so an odd prime ell' divides it, with order 4 and ell'>=5. At k=2 its cost is at least 4/5. Sum exceeds one.

**n=2, g=1.** If Q=q is odd, choose k=2, ell=2. Then h=v=1, T=2*v_2(q+1)>=2, cost >=1. If q is even and q>=4, Q-1 and Q+1 are coprime odd integers >1. Choose distinct odd primes at k=1,2, each cost >=2/3. Only q=2 remains. Now ell=3,k=2 has h=v=0,T0=1. For a graded core the reciprocal demand doubles to T=2 (prime-to-3 part of gk=2), so cost 4/3>1.

These contradictions prove the theorem. In the ungraded q=2,n=2 residual case the exact condition (3) requires

    2/3 <= sum_(eligible incoming i) 3^(-r_i)
               + sum_(eligible outgoing i) 3^(-r_i)
        <= (sum_(eligible incoming i) w_i
                + (1/2)*sum_(eligible outgoing i) w_i)/M.   (5)

Here the eligible masses have reduced denominator 3^r_i, r_i>=1, and numerator odd for incoming or even for outgoing. If total incoming internal mass is at most M/3, the right side is strictly less than 2/3 because the sum of all internal arm masses is strictly less than M. Thus even equality M/3 suffices. Pure outward thin stars are covered, consistently with A4's independent all-weight outward-spider theorem. The mixed nongraded case without (5)'s exclusion is not solved here.

## 4. Verification and scope

[Lean scalar core](../sims/ForestThinStarAgent12.lean) blob e3957aff04554b6bc38043d49321d5cf05f09852: Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, 14 named theorems, all kernel accepted, only propext, Classical.choice, Quot.sound in axiom reports (no sorryAx). Checks no coprime overlap and prime-power extension, exact cleared geometric tail, finite disjoint tagged-mass budget, strict arithmetic contradictions and exceptional witness costs. The graph face reduction, p-adic cyclotomic inputs and Bang–Zsigmondy are analytic literature/earlier proof dependencies, not Lean-formalized in this file. [Exact diagnostic](../sims/forest_thin_star_agent12.py) blob 1eebf960552ee30936aaca0dc9631c6bcbbfe5ed: 650,328 exact activation-tail/disjointness tests, 363 small field-case checks, 31,861 literal contracted-face checks, all PASS (Python, Fraction, SymPy exact cyclotomic factorization). Diagnostics do not replace the proof.

A49's [central-source sign and symmetric rank-two theorem](central-source-sign-agent49.md) already settled all n>=3 for one private sink per source, and equal-arm rank two; A68's vertex-cover criterion already covered several gcd(M,f)=1,2 cases. The new uniform arithmetic proof closes arbitrary unequal one-private central-source cores even for noncoprime extension degrees >=3, and mixed thin-star orientations in all fields/ranks except the one stated residual pair. All results are author-level partial progress on Conj. 5.3; independent nonauthor mathematical review and scoped priority review are requested, no verified-original increment.
