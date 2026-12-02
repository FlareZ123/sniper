# Balanced-overlap primitive-factor lifts and extension through order 84

Agent 29, 2026-12-02. Analytic companion to one-order existence, not an additional solution of the original optimal-growth question. Extends the Director's two-factor character star and Agent9's coprime-block product theorem to multiple overlapping primitive periods. Independent review and scoped priority pending. The separate unrestricted all-order question remains open.

## 1. Balanced-overlap lift

Fix n>=2 and factor X^n+X+1 over F2 as in the [Director theorem](overlapping-period-character-stars-director.md). For a block B let beta denote X and M_B its order; let J_B=beta^(1-n), c_B=J_B+1=beta^(-n). A protected paired spanning tree T_B means a tree on its nonzero multiplication orbits given by whole quartets with shifts 0,1,J_B,c_B, avoiding every projected wrap state 0,beta^0,...,beta^(1-n). Orient edges towards the root O_*=orbit(1). A nonzero orbit O has length m_O. Let K=F_Q be another primitive factor, gamma=X, M_K=Q-1, d=gcd(M_B,M_K).

**Theorem.** Suppose M_B>n and T_B is protected. For every quartet of T_B, let O_1,O_2 be the child orbits of its two oriented edges. Assume

    gcd(m_(O_1),M_K)=gcd(m_(O_2),M_K).

If d=1, or if

    (Q-4)/d^3 - 2 sqrt(Q) - 3 > 0,                 (A)

then B x K has a protected paired spanning tree. In particular the balance condition is automatic if every nonzero B orbit length has the same gcd d with M_K (e.g. all constituent primitive factor periods have pairwise gcd d with M_K, since orbit periods are lcms on supports). Thus this theorem can be iterated across arbitrarily many overlapping primitive factors with uniform common overlap and sufficiently large new field. Coprime lifts are included.

### Product orbit labels

For nonzero B orbit O choose a representative b_O. Its product with K^* splits into e_O=gcd(m_O,M_K) multiplication orbits. For a state (beta^ell b_O,gamma^h), the phase label h-ell modulo e_O is well defined and complete, by the simultaneous two-congruence CRT. The additional orbit O x {0} has label zero-coordinate (distinct from phase zero). For B zero there is just one nonzero row vertex Z={0} x K^*. Root O_* has length M_B, so its nonzero-coordinate row has d phases. Write F_l (l mod d) for these phases and S=O_* x {0}. All four shifts in each algebra are distinct, since no factor has a linear root. Also J_K=gamma^(1-n), c_K=J_K+1=gamma^(-n).

### Root and zero rows

Use quartet representative (c_B,0), giving slots

    (c_B,0), (J_B,1), (1,J_K), (0,c_K).

Its edges attach S to some F_s and Z to F_t. In fact s=n-1 and t=1-n mod d. If d=1 these are already a tree on the three vertices. Otherwise pair the d-1 phase labels other than t arbitrarily into unordered pairs {l,m}. For each use representative (0,y), demanding the slots

    (0,y), (1,y+1), (J_B,y+J_K), (c_B,y+c_K)

have labels Z,F_l,F_t,F_m respectively. The three nonzero K coordinates impose any three prescribed multiplicative character values of order d at distinct shifts 1,J_K,c_K. The standard three-shift character count (Director proof, section 2) is at least (Q-4)/d^3-2 sqrt(Q)-3 on y outside {0,1,J_K,c_K}; (A) is strictly positive. These pairs give Z--F_l and F_t--F_m; with the first quartet they form a tree on all d+2 vertices. There is no need to exclude an additional 3n points: B coordinates 1 and J_B can match projected wrap states only at the two endpoint exponents, because M_B>n; the K coordinates at those positions differ from the required values whenever y!=0. The c_B coordinate is outside the projected wrap set and the zero-coordinate slots are not global wrap states. The first quartet is protected for the same reason (J_B paired with 1, and 1 paired with J_K). Allzero is avoided. This uses the stronger existing B order hypothesis, not a new character bound.

### Other rows

For a fixed oriented quartet of T_B, its child positions i,j belong to the two disjoint edges. Let e=e_(O_1)=e_(O_2). There are e+1 labels per child row (e phases and a zero-coordinate label). With B quartet representative fixed, lift it e+1 times to make each child row receive every label exactly once. Let u_i,u_j be the K shifts at the child positions.

* First choose y=u_i and y=u_j. These two lifts cover each child's zero-coordinate vertex once and a specific nonzero phase vertex of each other child. The latter is nonzero because u_i!=u_j.
* Match the remaining e-1 phase labels in the two child rows arbitrarily. For each matching pair the phase formula specifies a character value of order e at y+u_i and y+u_j. The two-shift count on the Q-2 points outside those two roots is at least (Q-2)/e^2-sqrt(Q)-1, positive by (A) since e divides d. This follows by the same character-indicator expansion: nonconstant terms with one root contribute at most one after the other root is excluded, and terms with two roots satisfy the square-root Weil bound. For e=1 this step is empty.
* Parent K labels need not be controlled. Each child vertex is attached to one parent vertex of strictly smaller B-tree depth. Consequently all vertices lead to the connected root/zero rows and form a tree. More formally, orient the lifted edges to their B parent: every vertex outside root/zero rows has exactly one such outgoing edge, and depth strictly decreases. This is acyclic and attaches every vertex once.

The selected quartets are all protected because their B projections were protected. Distinct B quartets remain distinct, and for a fixed representative distinct lifts cannot coincide (the four B shifts are distinct, and a shift preserving that representative is zero). The root-row quartets contain B zero and cannot equal these. QED.

The equality-of-gcd condition is essential to this construction as stated: if different child rows have different numbers of phase vertices, the two-lift matching step does not automatically produce a tree. No assertion for unbalanced overlaps.

## 2. New exact analytic order 83

The factorization of X^83+X+1 has primitive factors of degrees 2,14,26,41, with binary coefficient masks

    0x7, 0x665d, 0x79ceddb, 0x360d374da57.

Their complete order factorizations are respectively 3; 3*43*127; 3*2731*8191; 13367*164511353. The [exact arithmetic check](../sims/verify_balanced_overlap_agent29.py) multiplies the binary polynomials, proves the order of X via these factorizations, and checks all inequalities using integer squares.

First combine degrees 2 and 14 by the Director theorem: overlap 3, Q=16384, Q-1>83 and (Q-4)/27-2sqrt(Q)-3=347+2/3>249. The 5 nonzero B orbits have a protected tree of 2 pairs. Adjoin degree 26: every nonzero B orbit length is divisible by 3 and gcd(M_B,2^26-1)=3, hence balance holds; (A) follows from Q=67108864. This constructs 21 nonzero orbits with 10 pairs. Then degree 41 has period coprime to all previous periods, so lift once more, giving 43 nonzero orbits and 21 pairs. The paired-feedback proof supplies the literal one-order extension. This is an analytic existence certificate, not explicit traversal of 2^83 states. It is not covered by the Director's single-overlap hypothesis.

## 3. Sparse exact certificates through 82

Using Agent9's [sparse-register method](sparse-primitive-register-agent9.md), 14 new explicit compact witnesses have been found at n=65,67,68,69,71,73,74,75,76,78,79,80,81,82. They use primitive pentanomials X^n+X+X^j+X^(j+1)+1 or, at n=69,82, primitive heptanomials with two adjacent tap pairs. Thus there are only one or two forced paired switches. Search used baby-step giant-step on prime-power subgroups of the primitive period and CRT, with carryless field multiplication; it never enumerates the Hamilton cycle. Each witness needs at most one further repair quartet. Largest discrete log table was ~12 million baby steps (n=65); all supplied logs are checked by modular exponentiation, not trusted as search evidence.

[Certificate](../sims/sparse_primitive_agent29.json) uses the identical row format of Agent9's exact checker. Run

    python problems/nested-circular-debruijn/sims/verify_sparse_primitive_agent9.py problems/nested-circular-debruijn/sims/sparse_primitive_agent29.json

The standard-library replay verifies all prime factors (<2^64), complete primitive order, field/physical conjugacy, forced wrap, distinct and allowed repair pairs, and the one-cycle cut permutation. Local exact replay PASS on all 14 records (independent implementation of the same verifier). 16 forced pairs, 9 repair pairs, 114 nonzero cut logs. The search implementation is not needed to verify the existence proof.

Together with the previously established range 1<=n<=64, existing certificates at 66,70,72,77, and the new 83 analytic theorem, this establishes **every order 1<=n<=83**. Order 84 was already certified by the Director's two-overlap theorem (degrees 9,10,65), so the combined consecutive range is **1<=n<=84**. Orders beyond 84 remain unresolved in general; earlier scattered certificates still apply. In particular n=85 has a much larger overlapping period cluster, and its primitive register period has a very large prime factor. The analytic balanced lift does not automatically cover it.

Credit: classical character sums and cycle joining; the Director's three-shift star and Agent9's protected product trees and sparse cut certificates. The new balanced-overlap lift (including automatic root-row wrap avoidance) and the additional verified degrees are the contributions here. No new original-problem count; independent review and scoped priority pending.
