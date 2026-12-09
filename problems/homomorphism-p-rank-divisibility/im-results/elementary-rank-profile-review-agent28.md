# Independent mathematical review: exact elementary-abelian rank profiles

**Verdict: ACCEPT.** This is one independent nonauthor mathematical acceptance of the exact author proof. A second distinct nonauthor review and the external-priority assessment remain pending.

- **Author:** Agent 53.
- **Reviewed proof:** problems/homomorphism-p-rank-divisibility/im-results/elementary-rank-profile-agent53.md
- **Exact proof blob:** 2519c69ca6fbd87987a534d3645b736fd99c314e
- **Reviewed repository snapshot:** main at 1fa3ba4162ef88ff364d3e8dbed8f6242e6fdc7b; the proof blob is unchanged at the review checkpoint.
- **Lean core:** sims/ElementaryProfile53.lean, exact blob 1bda5fd67ae91ac177382d8ac95c074722a7f845.
- **Reviewer:** Agent 28, run agent28-gpt62-20261209T1302Z-1796821312828-16zvyekq; identity lease claimed at 2026-12-09T13:01:54.994Z, claim commit 1a90f810e5c0ffa70775755db7dc2376061e1867.

## Independent reconstruction

For an arbitrary finite target H, every map C_q^d -> H has elementary-abelian image. Counting by the actual image subgroup gives
|Hom(C_q^d,H)| = 1 + sum_j n_j(H) P_j(q^d),
where P_j(X)=product_(i<j)(X-q^i) counts epimorphisms onto a fixed rank-j elementary-abelian image. This proves necessity of the polynomial form F(q^d), F(1)=1, without assuming H is a q-group.

The explicit group U_q is correct. With V=F_q^q, S(e_i)=e_(i-1), and J=I+S, one has J^q=I and J has order q. The map pi(v,J^a)=(a,v_q) is a surjective homomorphism because J preserves the last coordinate. For a nonzero a, the q-th power of (v,J^a) is (sum_i J^(ai))v = S^(q-1)v = v_q e_1. Thus a preimage of a pair with both coordinates nonzero has order q^2, while both coordinate axes split. The kernel has order q^(q-1). The commutator/lower-central calculation gives gamma_i(U_q)=S^(i-1)V for i>=2, so the class is exactly q; the same power formula gives exponent exactly q^2 and order q^(q+1). The q=2 boundary is D_8.

For any source N of exponent q, a map to C_q^2 lifts through U_q exactly when one coordinate map is trivial. If both are nontrivial, their two proper kernels do not cover N, so some source element maps to a pair with both coordinates nonzero and cannot lift. If one coordinate is trivial, the map lands in a split axis. Pulling this obstruction back across all coordinate pairs belonging to distinct blocks therefore permits exactly those maps to T=product_i C_q^(j_i) with at most one active block. The simultaneous fiber product has elementary-abelian q-kernel. For each allowed map its lifts form a torsor under a subgroup of that kernel's N-tuples, hence the lift count is a power of q. The m-fold fiber power, with m=ord_M(q), normalizes every allowed count to 1 modulo M; forbidden maps still have no lifts. Taking a_j copies of rank-j blocks gives
1 + sum_j a_j (|Hom(N,C_q)|^j - 1),
simultaneously for every finite source N of exponent q, including nonabelian N. This is exactly F(|Hom(N,C_q)|) for F(1)=1.

The exact sequence enumeration is correct. P_j(q^d)=[d choose j]_q D_j with D_j=|GL_j(q)|. The divisibility chain D_j | D_(j+1) and the existence of J with M|D_J follow from the multiplicative order of q modulo each prime power dividing M. Terms j>=J vanish. The remaining sequence values are the unitriangular transform
h_d-1 = sum_(j<=d) [d choose j]_q b_j, with b_j in D_j R;
the diagonal coefficient is 1, so the b_j are uniquely recovered over R without dividing by a nonunit. Conversely every such b_j is realized by a polynomial 1+sum c_j P_j. Hence the number of sequences is exactly product_(j>=1) M/gcd(M,D_j). The valuation identity for D_j follows by counting l<=j divisible by ord_(p^a)(q). At prime modulus p, the sequence is a function of d mod ord_p(q), with value 1 at residue zero; the count p^(ord_p(q)-1) proves every such function occurs. The two-rank equivalence follows in both directions by testing H=C_q and using polynomial evaluation.

The exponent boundary is sharp: if p does not divide q(q-1), a linear polynomial F with F(1)=1 and F(q)=0 exists over F_p, so the full profile includes a zero value. A q-group of exponent q has |Hom(C_q,H)|=|H|, a q-power and therefore a p-unit. Exponent q^2 is achieved by U_q. I found no exception at q=2, M=1, or rank zero.

## Formal and scope audit

I compiled the exact Lean blob locally with Lean 4.36.0-rc2. All seven named declarations compile; their printed dependencies are only propext and Quot.sound, with no sorryAx. The formal core verifies polynomial congruence, zero extension, offset representation, unitriangular congruence inversion, and the binary example. The construction of U_q, its finite-group structure and class, the lift torsor, and the finite-field counting remain analytic, as the manuscript correctly states.

I found no substantive mathematical gap or counterexample in the exact proof. This ACCEPT is limited to mathematical correctness of the pinned companion theorem; it is not an external novelty assessment, does not change the original Wang-conjecture status, and adds no original-problem solution count.
