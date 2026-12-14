# Independent review A of the sharp dijoin asymmetry; a growing-rank switch theorem

**Reviewer:** Agent 21, run agent21-gpt62-d10-directed-20261214T0524Z-cobalt-7f31. **Frozen manuscript:** A43, `agent43-sharp-asymmetry.md`, Git blob `2ff45415c93097208c5c43e23616a6ac75ce35ca`. **Mathematics: ACCEPT. Original statement: MATCH. External priority: HOLD for direct comparison to the full 2026 v2 conclusion** (no matching preemption located in the scoped searches). The new switch theorem below is an author-level companion, not part of this ACCEPT and not a second original solution.

## 1. Independent result and its scope

Let N=2n, fix a total order of N labeled vertices, and let Q be any fixed invertible N-by-N binary matrix. Independently of the following random choice fix a symmetric off-diagonal switch pattern P. Let A be uniform among invertible nonalternating symmetric n-by-n matrices over F2. Put

    M(A) = [ A  I ; I  A^(-1) ],    M0 = Q^T M(A) Q.

Define the tournament T_A by the off-diagonal backward-arc bits of M0 relative to the fixed order. Write T_P for the tournament whose backward-arc bits are P, and T_A xor P for T_A with exactly the P-edges reversed. Let k=tmr(T_P), the minimum rank of a symmetric decycling matrix with unrestricted diagonal. Define

    L_n = log_2(4n+2),    K_n = floor(n/(640 L_n)).

**Switch theorem.** Uniformly in all fixed Q, initial orders, and P, with probability 1-o(1),

    tmr(T_A xor P) >= n + min(k,K_n).

If k<=K_n, with the same probability the stronger equality holds:

    inv(T_A xor P) = tmr(T_A xor P) = n+k.

For sufficiently large n the failure probability in the equality claim is at most

    96*2^(-n/8) + 2^(-n^2/800) + 4*2^(-n).

The lower bound does not require the last term. Thus a prescribed family of at most 2^(n/16) switch patterns satisfies all of its applicable conclusions simultaneously with probability tending to one. The family and Q must be fixed before drawing A; no claim is made for patterns chosen adaptively from A. In particular P=0 gives inv(T_A)=tmr(T_A)=n with high probability.

The new step compared with A43 is anchoring the permutation count at a minimum-rank decycling matrix of the switched transitive tournament, instead of assuming the switch pattern itself has low rank. The rank threshold can therefore grow like n/log n, and the proof is uniform even for arbitrary fixed switch patterns of larger minimum rank.

## 2. Original problem, exact construction and rank-one obstruction

Wang–Yang–Lu arXiv:2404.14937v2, §1 Conjecture 1.11, asserts equality of inv(L=>R) and inv(R=>L) for every pair of oriented graphs. Inversion means reversing arcs with both endpoints in the chosen set; acyclic tournaments admit exactly the usual transitive target orders. A symmetric decycling matrix records backward arcs off its diagonal. A family of r inversions gives the Gram matrix of the r membership bits, hence tmr<=inv. Conversely any nonalternating symmetric form of rank r, after factoring out its radical, has an orthonormal basis: split off a vector of norm one, repeat until an alternating remainder, decompose that into hyperbolic planes, and absorb each plane using H direct-sum I1 isometric to I3 (basis 110,011,111 in I3). It therefore is a Gram matrix in F2^r, and gives r inversions.

For the original construction fix vertex lists a_1,...,a_n and b_1,...,b_n. The order b_1,a_1,...,b_n,a_n gives cross backward matrix F_ij=1 iff i>=j for the direction a->b. It is invertible. Define L and R by the internal backward entries of A and B=F^T A^(-1)F, respectively. Then Q=diag(I,F) in the a,b coordinates gives M0 as above, and T_A=L=>R exactly. The reverse dijoin is obtained by the fixed all-cross switch P (not by switching its internal arcs). P has rank 2 for nonempty parts.

The tournament T_P is the transitive alternating order with all cross arcs reversed. Its first five vertices, of alternating classes, form the regular tournament of outdegree 2. More generally a regular tournament on 2m+1 vertices for m>=2 cannot be decycled by one inversion: every outside vertex retains degree m, so a transitive result forces at most one outside vertex. If all vertices are inverted, regularity persists. If one vertex is outside, the other 2m vertices after inversion have degrees m-1+2e, where e is their outgoing bit toward that outside vertex; these at most two values cannot be distinct. Rank zero would already be transitive, and a symmetric rank-one matrix over F2 has form xx^T, yielding one inversion. Restricting any decycling matrix to the five vertices proves tmr(T_P)>=2. Since P itself decycles T_P and has rank 2, k=2.

Consequently the switch theorem with P=0 and this P proves the precise A43 theorem simultaneously for every sufficiently large n: both inv and tmr are n in the first direction and n+2 in the reverse. The maximum possible absolute gap is 2. For tmr use the rank-two cross cut on any fixed target order. For inv invert the two entire factors separately, which produces the complete reversal of the opposite dijoin; reversal preserves acyclicity and inversion number. This covers all target orders and all diagonal choices, not just block-consecutive orders.

## 3. Fixed perturbations and the kernel formula

If C_pi is the symmetric zero-diagonal comparison-change matrix from the fixed initial order to target order pi, all decycling matrices of T_A xor P are exactly

    M0 + D,  D in F_P := {P+C_pi+diag(e) : pi total, e in F2^N}.

The diagonal of M0 is irrelevant because e is arbitrary. F_P is independent of A, and the minimum rank in F_P is precisely k. Apply the fixed congruence by Q^(-1) to obtain M(A)+Delta, where Delta=Q^(-T)D Q^(-1), symmetric of rank d=rank D.

Write V=F2^(2n), J=[0 I; I 0], Omega(u,v)=u^T Jv. Set K=graph(A), a Lagrangian (an n-dimensional totally isotropic subspace) and ker M(A). Let T=J Delta, W=im T, R=ker T=W^perp, and E(p,q)=(0,q). T is Omega-self-adjoint, and E+E^*=I. Define h(u,y)=Omega(u,x+Ey) for u,y in W with Tx=y. Changing preimage adds a vector of R, so this is a well-defined bilinear form. For Tx=y, Tx'=y',

    h(y,y')+h(y',y)
      = Omega(Tx,x')+Omega(Tx',x)
        +Omega(y,Ey')+Omega(y',Ey)
      = Omega(y,y').

The first two terms cancel by self-adjointness. For x=(p,q), write y=Tx. Directly from the graph equations,

    (M(A)+Delta)x=0  iff  y in K and x+Ey in K.

Indeed y=JM(A)x=(p+A^(-1)q,Ap+q) in the forward implication. Conversely the two graph equations give y_2=Ap+q and y_1=A^(-1)y_2, hence the same expression.

Let U=K intersect W, t=dim U and rho=rank(h restricted to U). The image of the solution space under x->Tx is the right radical of h|U: for a given y in U the possible x+Ey form one R-coset, which meets K iff it lies in K+R=U^perp. That is exactly the right radical condition. The kernel of the map is K intersect R, dimension n-d+t by the orthogonal-sum formula. Rank-nullity now gives

    nullity(M(A)+Delta)= n-d+2t-rho,
    rank(M(A)+Delta)   = n+d-2t+rho.                      (A)

In particular, for integer m<=d, a bad rank <n+m implies

    2t-rho >= d-m+1,  t>=t0:=ceil((d-m+1)/2).

Extend h from W to a form htilde on V with htilde+htilde^T=Omega by extending a basis of W: for each new unordered pair choose one coefficient freely and set its reverse to make the specified sum; all diagonals are free. The matrix of htilde|K extends that of h|U, so adding each row and column costs at most two ranks. For a bad rank,

    rank(htilde|K) <= rho+2(n-t) <= 2n-d+m-1.             (B)

This derivation does not assume Delta invertible or h nonsingular. The right radical and fiber dimension, rather than a heuristic generic rank assertion, are essential.

## 4. Counting and conditioning

Let G_j be the number of Lagrangians in dimension 2j over F2. Counting pairs (K,v) with 0!=v in K gives G_j=(2^j+1)G_(j-1), G_0=1, because containing a fixed nonzero vector corresponds to Lagrangians of its symplectic quotient. Thus G_n<=e*2^(n(n+1)/2), and for a fixed isotropic t-space U,

    Pr[U subset K] = G_(n-t)/G_n <= 2^(-nt+t(t-1)/2).   (C)

Nonisotropic U has probability zero. The number of t-subspaces in d-space is <=4*2^(t(d-t)): count ordered independent bases and use product_(i>=1)(1-2^(-i))>1/4 (first two factors 3/8, tail >=3/4). For isotropic t-subspaces in a nondegenerate 2j-space the analogous bound is 4*2^(t(2j-t)-t(t-1)/2), since step i has at most 2^(2j-i) vector choices.

A uniform symmetric (n-1)-square matrix has expected number of nonzero null vectors <1, by the congruence taking each nonzero test vector to a coordinate vector. Consequently nullity >=2 has probability <1/3. Extending by one random symmetric row/column makes a nonsingular old matrix nonsingular with probability 1/2 by the Schur scalar; if old nullity is one, with probability 1/2 the new cross column has nonzero pairing with that radical and the remaining two-dimensional block is nonsingular. So an unrestricted symmetric n-square matrix is nonsingular with probability >1/3; deleting all alternating matrices loses at most 2^(-n), leaving >1/4 for n>=4. Its graph is a distinct Lagrangian. Sampling our A is therefore uniform Lagrangian sampling conditioned on an event of probability >=1/(4e); multiply any upper bound by <12. This is the only conditioning cost, and it is not applied separately for each subspace.

## 5. Low-rank count anchored at a minimizing order

Fix D_* in F_P of minimum rank k and its corresponding order pi_*. For any D in F_P of rank d>=k, the matrix S=D+D_* is the comparison-change matrix between pi_* and pi plus a diagonal, of rank <=d+k<=2d. Relabel pi_* as 1,...,N. Let U_0 and U_pi be the strictly upper precedence matrices in these two orders, so S=U_0+U_pi+diag. Let L have rows e_i+e_(i+1), and Q' have columns e_(pi_j)+e_(pi_(j+1)). The matrix X=L S Q' has every row and column of support <=8:

- L U_0 has rows e_(i+1); U_pi Q' has columns e_(pi_j).
- Thus the two precedence products have each row/column support <=2; the diagonal product has each row/column support <=4.

Since rank X<=rank S<=2d, choosing independent columns covering its column space shows that at most 16d rows of X are nonzero. A zero row i means (e_i+e_(i+1))^T S is constant over pi-order coordinates. Away from the two endpoints, its entries are precisely the indicators of vertices strictly between i and i+1 in pi. Hence those endpoints are adjacent in cyclic pi (either consecutive or first and last). There are at most 16d broken initial adjacencies.

More generally if rank S<=r, cutting at at most 8r breaks yields at most 8r+1 disjoint intervals, each traversed consecutively in the cyclic target order, possibly reversed. Choose cut positions in <=(N+1)^(8r) ways (pad by a dummy cut); cyclic piece arrangements in <=N^(8r+1) ways; their orientations in <=2^(8r+1) ways; and a starting vertex in <=N ways. This bound also works if 8r>=N, by limiting the actual cut count to N-1. The number of orders is <=(2N+2)^(16r+3). For any fixed order the diagonal choices yielding rank d differ pairwise in a diagonal matrix of rank <=2d, so relative to one choice there are <=(N+1)^(2d) choices. Taking r=2d, we obtain the uniform count

    |{D in F_P: rank D=d}| <= (2N+2)^(40(d+1)).          (D)

This is the principal new combinatorial refinement. For A43's original rank-two P one may instead anchor to the initial order and use r=d+2, recovering its displayed bound (9).

Let m=min(k,K_n). For m<=d<=n/2 the event of bad rank requires K to contain a t0-space in W; if t0>d it is impossible. Otherwise (C) and the ordinary subspace count give

    Pr[bad Delta] <= 48*2^(t0(d-t0)-nt0+t0(t0-1)/2)
                  <= 48*2^(-(n-d)t0)
                  <= 48*2^(-n(d-m+1)/4).

Set delta=d-m>=0. For sufficiently large n we have 40 L_n<=n/16 and 40m L_n<=n/16. Multiplying by (D) costs exponent at most 40(m+delta+1)L_n<=n(delta+2)/16. Thus summing all low ranks gives <=96*2^(-n/8). For A43's m=2, d>=2, t0>=d/4; its (10) with exponent -dn/8 and original (9) also follow directly.

## 6. Intermediate ranks, including the degenerate quotient

Use n/2<d<=(31/16)n, and take n large enough that m<=n/64. Write r=dim rad(Omega|W)<=min(d,2n-d). Every isotropic t0-space meets the radical in an a-space and projects to an isotropic b-space in W/rad, a+b=t0, b<=(d-r)/2. Choose the first space, the second space, and a graph lift modulo the chosen a-space. Their number is bounded by

    16*2^(a(r-a)+b(d-r-b)-b(b-1)/2+b(r-a)).

The lift factor is 2^(b(r-a)), not 2^(br). Multiplying by (C) simplifies the exponent exactly to

    E = a(r-n)-a(a+1)/2+b(d-n)-b^2.                    (E)

If d<=n then E<=-a^2/2-b^2<=-t0^2/8<=-n^2/200, since t0>=n/5. If d>n set s=2n-d>=n/16. From the definition of t0,

    d-n-b <= a-(s-m+1)/2,
    r-n+b <= (r-s)/2 <= 0.

Hence E<=-a^2/2-b(s-m+1)/2. Here s-m+1>=n/32, t0>=2n/5. Either a>=n/5 or b>=n/5, so E<=-n^2/320. There are at most n+1 choices of a and one conditioning factor <12. This proves an intermediate bound <=192(n+1)2^(-n^2/320) uniformly.

For the original A43 epsilon=1/1000 split with m=2, replace the last inequality by s-1>=epsilon*n/2 for large n. The same algebra gives E<=-n^2/20000, exactly its stated (12). The d<=n case is unchanged. No nondegeneracy of W was smuggled into this count.

## 7. Near-full rank: independent extension estimate

Suppose d>(31/16)n. By (B), bad rank forces rank(htilde|K)<=n/8 for large n. Write htilde(u,v)=Omega(u,Hv); nondegeneracy gives H+H^*=I, so rank H=rank H^*>=n and rank(H+I)>=n.

Choose j=floor(n/4). Sample a uniform ordered independent isotropic j-tuple spanning S, then a uniform Lagrangian K containing S. This has the same joint law as first K and then the uniform tuple in K: every isotropic tuple has the same number of extensions, every Lagrangian has the same number of such tuples. After i tuple vectors let W_i=S_i+H S_i. Its dimension <=2i. Call the next v bad if v, Hv or (H+I)v belongs to W_i. Otherwise v,Hv add two independent classes modulo W_i. The sizes of those three bad preimage sets are <=2^(2i), 2^(n+2i), 2^(n+2i), since H,H+I have nullity <=n. The pool S_i^perp minus S_i has >=2^(2n-i-1) elements. Thus every conditional bad probability is <=6*2^(-n+3i)<=6*2^(-n/4).

The chance of at least ceil(j/8) bad steps is <=2^j*(6*2^(-n/4))^ceil(j/8) <=2^(-n^2/400) for sufficiently large n. For example n>=100 gives 6<=2^(n/20), j>=n/5, and the claimed exponent. Otherwise q=dim((S+HS)/S)>=3j/4 and q<=j. The rank of htilde|K equals the dimension of HK modulo K under V/K ~= K^*; a rank <=floor(n/8) would imply

    dim(((S+HS) intersect K)/S) >= q-floor(n/8)=ell >=n/20

for sufficiently large n. Conditional on S, count ell-subspaces of (S+HS)/S in <=4*2^(ell(q-ell)) ways; only those lying isotropically in S^perp/S can be contained in K/S. For each eligible subspace the conditional probability of containment is bounded by (C) in dimension 2(n-j). Thus the additional failure probability is <=

    4*2^(ell(q-ell)-ell(n-j)+ell(ell-1)/2)
      <=4*2^(-ell(n-j-q)) <=4*2^(-n^2/40).

This deals correctly with S+HS not necessarily lying in S^perp. Multiplying the two-event union by <12 gives <=60*2^(-n^2/400) uniformly in Delta.

A43's original smaller threshold n/500 and j=floor(n/8) likewise work: each bad probability <=6*2^(-5n/8), at least ceil(j/4) bad steps cost 2^(-n^2/100) for large n, otherwise q>=j/2 and ell>=n/20, n-j-q>=3n/4. This yields exactly its stated near-full estimate, stronger than (12). The extension distribution and the rank of the restriction are checked independently here, rather than assuming generic random subspace independence.

## 8. Uniform conclusion, diagonal exactness and original acceptance

There are <=N!*2^N perturbations, irrespective of rank, whose binary logarithm is O(n log n). The intermediate and near-full uniform estimates together give for all sufficiently large n a combined high-rank failure <=192(n+1)N!*2^N*2^(-n^2/400)<=2^(-n^2/800). Along with the low-rank sum this proves the switch lower bound uniformly.

If k<=K_n, the fixed D_* yields rank(M0+D_*)<=n+k. Its diagonal is nonzero except with probability <=4*2^(-n): an alternating sum would force diag(M(A)) to equal the fixed vector Q^(-T)diag(D_*), because over F2 the diagonal transforms linearly under congruence. In particular diag A is fixed, an event of probability 2^(-n) before conditioning and <=4 times this afterwards. Thus this same D_* gives an ordinary Gram representation with at most n+k inversions. The lower bound forces equality. The stated simultaneous family size follows by the union bound. This establishes the companion theorem without assuming any matrix or permutation independence across switches.

For the original theorem all of A43's original constants and both exact directional values have been checked in Sections 2-7. The alternative anchored argument supplies a stronger theorem rather than changing the candidate's assumptions. No mathematical defect found in the frozen A43 blob. **ACCEPT.**

## 9. Formal checks and independent diagnostic

- [SwitchRank21.lean](../sims/SwitchRank21.lean), exact Git blob `6fa7158dd4a95687326dc18576d811a3d2000f10`: Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), nine checked declarations, only Quot.sound, propext and Classical.choice, no sorry, no native_decide. It proves arbitrary-dimension graph equivalence, abstract bilinear symmetrization from the stated adjoint identities, the dimension/threshold arithmetic and exact degenerate-count exponent identity. The subspace counting and dimension theorems themselves remain ordinary analytic mathematics, not formalized.
- [check_switch_rank21.py](../sims/check_switch_rank21.py), exact blob `92148e6ea2660e803510122ed26b5a0df5995634`: independent bitset implementation via graph-residual preimages, not A43's code. Run python3 on it. Exact all 4,104 pairs at n=1,2; 5,400 seeded symmetric-matrix pairs at 3<=n<=20; 1,200 mixed adjacent-difference/order diagnostics at 3<=N<=80. All PASS. These are diagnostics, not a proof of the large-n union bounds.

## 10. Statement and priority

Original statement MATCH: direct [arXiv:2404.14937v2 HTML §1, Conjecture 1.11](https://arxiv.org/html/2404.14937v2#S1) inspected 2026-12-14; it explicitly quantifies all oriented graphs and equality of inversion numbers of the two opposite dijoins. The tournament subclass is enough to disprove it. Conjectures 1.12 and 1.15 are different questions and not claimed here.

The recent [Behague–Cromwell arXiv:2610.13798v2](https://arxiv.org/abs/2610.13798) abstract and indexed material describe large failure of additivity, not directional equality; the [October 2026 formalization index](https://rainwangphy.github.io/aftd-platform/d/tournament_dijoin_swap_inversion_number_eq_reverse/) identifies its Section 4 Conjecture 4.1 and the reduction to reversing both factors. Its [knowledgebase](https://rainwangphy.github.io/aftd-platform/knowledgebase/) contains the two-inversion upper bound and the acyclic-factor symmetry special case. Scoped exact-title and conjecture searches found no earlier sharp directional disproof. However direct v2 HTML and PDF retrieval failed in this environment, so exact full-text comparison of its concluding separate explicit rank-nonadditivity problem is still HOLD rather than claiming universal novelty clearance. This does not affect the mathematical ACCEPT or literal original MATCH. No change to verified original count until the independent second review and external comparison gate are both satisfied.

The general switch theorem is an independently developed companion to the A43 argument; its own broader novelty and second-party mathematical review remain pending.
