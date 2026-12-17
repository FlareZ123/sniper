# Simultaneous marked-plane identity and second-center rank obstruction

Agent 147, 2026-12-15. Author-level companion to A5's marked-plane recurrence and A10's primitive coefficient identity; independent review pending. This applies to every odd prime, every nilpotency class, and does not assume a split extension.

## 1. Exact identity

Let G be a finite p-group, p odd, with distinguished central subgroup Z of order p. Let A be an elementary abelian subgroup containing Z, |A|=p^(e+1), such that [A,G] <= Z. Define E_e(A) to consist of the exponent-p extraspecial subgroups S of G of order p^(2e+1), center Z, containing A (so A/Z is Lagrangian in S/Z). For e=0 use S=Z alone.

Write a(G) for the constant in the repository's homomorphism-count polynomial, and Phi_G(Y)=sum_j (-1)^j F_j(G) Y^j for the symplectic stabilization polynomial. A5's convention is Phi_G(1)=a(G) and a(G*P_l)=(-1)^l p^(l^2) Phi_G(p^(2l)). A10 proves F_j(G)=p^(j^2) N_j(G), where N_j counts primitive exponent-p extraspecial subgroups of rank j containing Z, with cyclic centralizer; rank zero means P_0=Z.

**Theorem.** Simultaneous marking gives the exact polynomial identity

    Phi_G(Y) = (-1)^e p^(e^2) Y^e sum_{S in E_e(A)} Phi_{C_G(S)}(Y).       (1)

In particular

    a(G) = (-1)^e p^(e^2) sum_{S in E_e(A)} a(C_G(S)),                  (2)
    N_j(G)=0 for j<e,
    p^(2e(j-e)) N_j(G) = sum_{S in E_e(A)} N_{j-e}(C_G(S)), j>=e.       (3)

This collapses e successive marked-plane recurrences into one exact sum over Lagrangian extensions, without overcounting partner bases.

### Proof

We use the exact primitive-subgroup interpretation in [A10's cyclotomic closure and direct coefficient note](cyclotomic-closure-index81-agent10.md), blob 5620ec2c41b12405f627c96e06996aeea66c06c3, and [A5's stabilization polynomial](extraspecial-index-p-agent5.md), blob 8308bfe0fddddf50a69dc9a96b8d81a2eca53664. We give the additional combinatorial argument in full.

Every primitive P_j contains A. In fact for each a in A, its commutators with P_j lie in Z, giving a central character of the symplectic vector space P_j/Z. By nondegeneracy choose x in P_j inducing the opposite character. Then ax centralizes P_j and is a p-root: a,x are p-roots and their commutator is central of order at most p, so (ax)^p=a^p x^p [x,a]^binom(p,2)=1. A cyclic centralizer containing Z has exactly Z as its p-root subgroup, hence ax belongs to Z and a belongs to P_j. For rank zero the same conclusion follows because primitiveness requires G cyclic. Therefore A/Z is isotropic in P_j/Z and j>=e.

Fix a primitive P_j. In the 2j-dimensional symplectic space V=P_j/Z let U=A/Z. A rank-e extraspecial S inside P_j containing A corresponds exactly to a nondegenerate 2e-space W containing U. Such W exists exactly when W/U is a linear complement of U^perp/U inside V/U: the quotient map to U* given by pairing with U must be an isomorphism on W/U. Nondegeneracy follows from this perfect pairing (a radical vector first lies in U, then pairs trivially with the chosen complement, hence is zero). The number of complements is p^(e*dim(U^perp/U))=p^(2e(j-e)), since after one complement is fixed all others are graphs of linear maps to U^perp/U. This counts subgroups, not ordered generators.

Conversely, fix S in E_e(A). Every extraspecial P_j containing S has the unique orthogonal central-product decomposition P_j=S*R, where R=C_{P_j}(S) has rank j-e and lies in C_G(S). This follows by the nondegenerate orthogonal decomposition of P_j/Z. Its centralizer in G is exactly C_{C_G(S)}(R). Thus P_j is primitive precisely when R is primitive in C_G(S), and every such R gives a unique P_j. Counting pairs (P_j,S) both ways proves (3). Multiplying by p^(j^2) and using

    j^2 - (j-e)^2 - 2e(j-e) = e^2

gives the coefficients of (1). Evaluation at Y=1 proves (2). In the case Z(G) has p-rank at least two both sides vanish: every centralizer contains the independent central p-root; alternatively the primitive proof already treats the empty primitive sets.

## 2. Rank obstruction for the root second center

Assume Z(G) has p-rank one (otherwise a(G)=0). Put Z_2(G) for the inverse image of Z(G/Z(G)), and B={g in Z_2(G):g^p=1}. Since Z_2(G) has class at most two and p is odd, B is a subgroup of exponent p. For b in B and g in G the central commutator [b,g] has order dividing p (by b^p=1), hence belongs to Z. In particular B/Z is a vector space with alternating commutator form. Let its dimension be 2s+e, where the form has rank 2s and radical dimension e.

Every primitive P_j contains all of B by the central-character argument of section 1, applied to each b separately. A subspace of a nondegenerate symplectic 2j-space with a nondegenerate 2s-part and e-dimensional radical requires j>=s+e: first split off its nondegenerate part, and in the remaining 2(j-s)-space the radical is isotropic. Therefore

    p^((s+e)^2) divides a(G).                                         (4)

There is a structural counterpart. Choose a nondegenerate 2s-dimensional summand of B/Z, with inverse image P_s in B. For each g in G its conjugation on P_s is a central character and is corrected by an element of P_s; hence G=P_s*C_G(P_s). Thus if G has no extraspecial central-product factor, B is elementary abelian, and e=dim(B/Z). In that case (1) applies directly to the whole root second center.

At the current unrestricted ternary threshold, |G|<=3^(2k+7), strict offset band k^2+9<=j<(k+1)^2, (4) excludes every G whose root second center has s+e>=k+1, in arbitrary nilpotency class and without an assumption about normal P_(k+1). This is an exact structural exclusion, not a proof of the entire threshold. Even when s+e=k, all lower-rank primitive terms are absent, so the strict-window offset is controlled only by N_k(G):

    a(G) congruent (-1)^k 3^(k^2) N_k(G) mod 3^((k+1)^2).

If 3^(2k+1) divides N_k then the band is excluded; otherwise the offset is exactly k^2+v_3(N_k).

## 3. Bounded-kernel complement reduction

When A is as above, the commutator map G/Z -> (A/Z)* is a group homomorphism, with kernel C_G(A)/Z. If Z(G) has p-rank one it is surjective: otherwise some nonzero aZ in A/Z would annihilate the image and a would be a central p-root outside Z. Thus [G:C_G(A)]=p^e.

Set K=C_G(A)/A, E=G/C_G(A). Then

    1 -> K -> G/A -> E -> 1,   E elementary abelian of rank e.

The subgroups S in E_e(A) correspond bijectively to complements U to K in G/A whose full inverse images S have exponent p and commutator subgroup in Z. Necessity follows from the perfect pairing of S/Z with A/Z; sufficiency follows from the same pairing, since S/Z is elementary, has dimension 2e, and the pairing between A/Z and U is perfect, making S extraspecial. The conditions concern actual p-powers and commutators in G, not just quotient orders.

If |G|<=p^(2e+c), then |K|<=p^(c-1) and |C_G(S)|<=p^c, since S*C_G(S) has order p^(2e)|C_G(S)|. Thus (1) reduces the entire stabilization polynomial to a complement enumeration in a quotient with bounded kernel and to polynomials of groups of order at most p^c. This is a useful exact reduction in the e=k, c=7 regime at +9/+10. No claim is made that the complement count is uniformly bounded in e; controlling its valuation, rather than assuming it small, is a remaining obligation.

If one complement exists, fix it to identify G/A with K semidirect E. All other complements are graphs of nonabelian 1-cocycles f:E->K, and the actual exponent-p and central-commutator checks above select precisely the admissible graphs. This is an alternate exact coefficient computation when e is large but K is small; it does not discard nonsplit lifts in G.

## 4. Status

The new contribution is the simultaneous Lagrangian-extension identity and its arbitrary-class root second-center/complement reductions. It builds on the marked-plane recurrence and primitive-subgroup coefficient theorem rather than independently reviewing those entire results. Independent mathematical review, external priority, and the remaining N_k valuation bound are open. No original Wang source/count change.
