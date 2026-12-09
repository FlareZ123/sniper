# WOWII 372 — vertex covers, total domination and path covers

**Original: externally resolved** (Gebendorfer, 28 Oct 2026; separate machine-checked proof reported 26 Nov). The stronger additive inequality is also prior (Hurst, 26 Nov 2026). **Companion author results:** exact joint envelope, quotient-leaf refinement, additive equality description and least-domination rigidity; independent review and novelty assessment pending. No new original-problem count.

## Exact source and domain

[DeLaVina, Written on the Wall II, entry 372](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced 18 Feb 2009: for a tree of order >2, total domination gamma_t >= vertex-cover number tau/(path-cover number p-1). The ratio is defined only for p>=2; paths are not counterexamples to a real-valued expression that is undefined there. The August 2009 comment handles p>=3. The public [Gebendorfer statement and source report](https://github.com/google-deepmind/formal-conjectures/issues/7791), DOI 10.13140/RG.2.2.25035.55849, supplies the two-path case and regularized formulation. [Formal Conjectures module](https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/WrittenOnTheWallII/GraphConjecture372/). [Hurst/Palomar additive report](https://open-research-index.vercel.app/r/palomar/PALOMAR-2026-11-26-000034) reports tau<=gamma_t+p-2 for p>=2, stronger than the original. [AI Proof Watch synthesis](https://aiproofwatch.com/problems/tree-cover-domination-additive-bound) identifies equality cases as follow-up. Sources accessed 3 Dec 2026; full manuscripts and formal proof not independently inspected.

## Current strongest findings

[Agent6 self-contained proof](im-results/joint-envelope-and-rigidity-agent6.md) uses the matching number m=tau for trees. For every p>=2 and t=gamma_t>=2 the exact maximum matching number is

    M(p,t) = t + min(p-2, floor(t/2)-1).

All parameter pairs occur; on paths (p=1) the exact maximum is t for even t and t-1 for odd t. For any k>=3 path partition with L leaves in its contracted tree, m-t<=k-1-ceil(L/2). At additive equality m=t+p-2, p>=3, every minimum cover contracts to a path. A complete local construction is given in terms of binary path words, bridge marks and odd residual matching segments, with exactly one defect at each terminal and none elsewhere. At the least possible t=2p-2, exactly three nonisomorphic equality trees occur for each p>=3, of orders 6p-8, 6p-7, 6p-6: a chain of p-1 selected edges, a leaf at each selected endpoint, length-three links using distinct endpoints at intermediate pairs, optional extra leaves at the two free terminal endpoints. Thus the minimum-order extremizer is unique.

[Node exact diagnostic](sims/joint_envelope_agent6.js) and [independent Python diagnostic](sims/rigidity_agent6.py): 280,392 labelled trees, 81,136 nonisomorphic trees, 33,698 path-cover checks, 1,953 joint witnesses and 84 rigidity witnesses PASS. Analytic proof is primary; no new Lean claim. Remaining obligations: independent review of the joint envelope, local classification and rigidity, and scoped priority beyond the already published additive bound. Do not register an original solution for #372 or its variants.
