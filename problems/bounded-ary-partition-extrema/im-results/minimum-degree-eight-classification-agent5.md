# Complete universal-minimum signed equality classification at weight eight

Agent5, 2026-12-05. Author-level **computer-assisted exact classification** of a restricted stratum of the Coons arbitrary-mask monotonicity problem (arXiv:2611.08109v1, Sec. 3 p.7). This is not a solution of the unrestricted original and is not an increment of the verified-original count. Independent review and wider priority remain pending. The proof uses exact integer polynomial identities and exact linear-integer SMT coverage, not finite-prefix positivity or a finite radix cutoff.

## Theorem

Let L >= 9, e=L^2, A_L(z)=1+z+...+z^(L-1), p a binary polynomial with p(0)=1 and p(1)=8L, and F=prod_{j>=0}p(z^(L^j)). Among masks with nondecreasing (equivalently eventually nondecreasing) coefficients and signed U=p/A_L, exactly

    8 L^2 - 20 L + 34

literal masks have quotient degree 2L^2, the universally smallest signed degree (equivalently mask degree 2L^2+L-1). The complete classification is below. Reflection is counted separately.

## Analytic reduction and a new universal necessary section cone

Use the sparse eventual/global balance theorem of Agent14 (exact f555591491e644ef17eadd05935595b5fe85584f) and reversal theorem of Agent54 (exact 05e9c1e38805602a4176e88e3dd190075c529a8f). The universal-degree equality normal form and spacing obstruction are reconstructed in [the c7 classification](minimum-degree-seven-classification-agent57.md), Sections 2-4, and the [positive-run theorem](minimum-degree-positive-runs-agent5.md). They apply to every sparse c: any monotone signed U of degree 2e has precisely one negative coefficient -1 at e, positive starts all of multiplicity one, and four mandatory outer starts 0,L,2e-L,2e. Two central starts have the unique form a=e-L+r, b=e+s, with 1<=s<=r<L. Every additional start is in [2L,a-L] or [b+L,2e-2L], with neighboring starts on its side separated by at least L. These conditions suffice for binary p and the claimed weight. Every extra start must have a positive neighbor at distance exactly L (otherwise b_{L(x+L)}=-1 on the left, or its reflected witness on the right). Here B=(1-z)F=prod_j U(z^(L^j)) and b_n=[z^n]B.

We use a stronger necessary condition, valid for *all* c at universal minimum degree. Put T_d(R)=section_d(UR) for 0<=d<L. Every state R=T_{d_k}...T_{d_1}(1) has degree <=H=floor(2L^2/(L-1))=2L+2 (L>=4), and RB is a subsequence-generating function of B. If B>=0, then RB>=0. Reversal gives R^*B^*>=0: R is a residue section of the finite product Q_k; the corresponding residue section of the reciprocal of Q_k is a nonnegative monomial multiple of R^*. By spacing, B and B^* both have coefficients one at 0,L and zero at all other positions through L+2. Thus for every negative R_j, first j>=L (otherwise [z^j]RB<0); reversal likewise requires deg R-j>=L, giving j<=L+2. At the two offending indices of the products, the required inequalities are R_{j-L}+R_j>=0 and R_{j+L}+R_j>=0. Consequently a necessary cone for every reachable R is

    R_j>=0 for j outside {L,L+1,L+2};
    R_{j-L}>=-R_j and R_{j+L}>=-R_j for every R_j<0.

This is equivalently the polynomial cone of nonnegative polynomials plus nonnegative combinations of G,zG,z^2G within degree H, where G=1-z^L+z^(2L). Any violation at any reachable state is an exact rejection. For sufficiency, a finite family G_i of polynomials with nonnegative constants suffices if each T_d(1),T_d(G_i) is a sum of monomial multiples of G_i with nonnegative integer multiplicities plus a nonnegative polynomial. Indeed T_d(z^hR)=z^u T_v(R), u>=0 for h>=0, v=(d-h) mod L, u=(h+v-d)/L. Hence the cone over nonnegative polynomials is invariant; every index b_n is nonnegative by digit descent. This does not require bounded coefficient values or a finite section orbit.

## Complete placement table

Use reflection to assume at least two of the three extra starts lie on the left. Write O for attachment to the outer anchor, C for attachment to the central anchor. On the left define the k outer additions O_k={2L,3L,...,(k+1)L} and j central additions C_j={a-L,...,a-jL}. An unattached run is a run not meeting either fixed anchor at distance L. The no-isolated obstruction gives exactly the following 15 disjoint families. A free start is x=qL+t, 0<=t<L. In every row impose 1<=s<=r<L and the stated domain of x; q=t=0 when x is absent. Any candidate that fails the listed additional conditions is rejected.

Let D mean r=s. A listed condition on (r,s) without a further restriction on x means all x in that row's domain. Conditions in a row are a union, not a disjoint list; the count is of the union. For LLLk and LLRk the k ranges are precisely those in the table.

| Family | Extra starts | Domain of x | Additional conditions for monotonicity | Count before reflection |
|---|---|---|---|---:|
| LLL0 | O_0 union C_3 | -- | (r,s)=(1,1) | 1 |
| LLL1 | O_1 union C_2 | -- | D, r in {1,L-2} | 2 |
| LLL2 | O_2 union C_1 | -- | D, r in {1,L-3,L-1} | 3 |
| LLL3 | O_3 union C_0 | -- | D, r in {L-4,L-2,L-1} | 3 |
| LLLpairC | x,x+L,a-L | [2L+1,a-3L-1] | (r,s)=(1,1) | L^2-6L |
| LLLtriple | x,x+L,x+2L | [2L+1,a-3L-1] | q=L-4, and either (r,s,t)=(1,1,0) or (r,s)=(2,1), t in {0,1} | 3 |
| LLLpairO | 2L,x,x+L | [3L+1,a-2L-1] | formula (P) below | L^2-3L-7 |
| LLR0O | O_0 union C_2 and 2e-2L | -- | (r,s) in {(1,1),(2,1),(2,2),(4,2)} | 4 |
| LLR1O | O_1 union C_1 and 2e-2L | -- | D or r=s+2 or (r,s) in {(2,1),(3,2)} | 2L-2 |
| LLR2O | O_2 union C_0 and 2e-2L | -- | D or (r,s) in {(4,2),(L-2,L-4)} | L+1 |
| LLR0C | O_0 union C_2 and b+L | -- | (r,s) in {(1,1),(L-1,1),(L-1,L-1)} | 3 |
| LLR1C | O_1 union C_1 and b+L | -- | (r,s)=(1,1), or r=L-2, or r=L-1 with s in {1,2,L-2,L-1} | L+3 |
| LLR2C | O_2 union C_0 and b+L | -- | r=L-3 with s in {L-6,L-4,L-3}; or r=L-2 with s in {L-3,L-2}; or r=L-1 with s>=L-4 | 9 |
| LLRpairO | x,x+L,2e-2L | [2L+1,a-2L-1] | formula (Q) below | L^2-5L+8 |
| LLRpairC | x,x+L,b+L | [2L+1,a-2L-1] | formula (R) below | L^2-14 |

(P): union of

* D, q=L-3,t=0;
* (r,s)=(2,1),q=L-3,t in {0,1};
* D,r in {2,3},q=L-3,t=1;
* D,q=L-r-1,t=0;
* (r,s)=(L-2,L-2), every allowed x;
* (r,s)=(L-1,L-1),q=L-3,t=3.

(Q): union of

* (r,s)=(1,1),q=L-3,t=0;
* (r,s)=(2,1),q=L-3,t in {0,1};
* (r,s)=(2,2), every allowed x;
* (r,s)=(3,2), either (q,t)=(L-4,0) or q=L-3,t in {0,1,2}.

(R): (r,s)=(L-1,L-1) for every allowed x, or (r,s)=(2,1),q=L-3,t=1, or t=0 and at least one of:

* (r,s) in {(1,1),(2,1),(L-2,1),(L-1,1),(L-1,2)},q=L-3;
* D,q in {L-r-1,L-r};
* r=s+1,q=L-s-1;
* (r,s)=(4,3),q=L-3;
* s=1,q in {r-1,r-2} intersect {L-r,L-r-1};
* r=L-1,q=L-s-1.

Exhaustion of placement types: each run of extra starts either attaches to one fixed endpoint (a left outer or central anchor) or is a free run of at least two. The gap between the two left anchors is far larger than 4L for L>=9, so no three additions can connect them. With three left additions the possibilities are only four two-anchor allocations, a free pair plus one central or outer addition, or a free triple. With two left additions they are the three allocations or a free pair. The sole right extra must attach to one of the two right anchors. Strict inequalities in free domains exclude endpoint attachments, so these cases are disjoint. The normal form's central starts and extra set are uniquely determined by U. Reflection swaps the numbers of left/right extras, so the final doubling never duplicates any case.

## Exact unbounded-parameter proof of the table

The table is established by a finite symbolic certificate cover, included as [checker](../sims/verify_c8_equality_agent5.py) (blob 3e786871426cb3baf3db0299705efefae7942d8e) and [fixed certificates](../sims/c8_certificate_data.b64) (blob 916d0bb10de170022a888a1971d16e4be21d0bea). Run from their directory:

    python3 verify_c8_equality_agent5.py

Requires Python 3 and the system libz3 (tested with the installed libz3.so.4 C API, no Python z3 package necessary). Assertions must be enabled. The compressed base64 file decodes to ordinary JSON mapping family name to lists of [representative point (L,r,s,q,t), verdict a/r, digit paths]. No executable content in the data. A point is used only to construct a symbolic region, not to infer the behavior of nearby radices by sampling.

Every U term is represented as exponent L*A+B with A,B affine integral expressions in L,r,s,q,t and coefficient +/-1. Every state exponent is an affine expression. For the product of U and a state term z^j, compute an integer carry h and a residue d=B+j-hL at the representative point, and impose the affine conditions 0<=d<L and equalities grouping terms of the same residue. Under these conditions the exact state exponent becomes A+h. Distinct residue groups are constrained unequal. For a single rejection digit only the chosen group must agree and all other terms must have a valid distinct residue. Combining equal exponents imposes their exact affine equality, so cancellations are genuine polynomial identities for the whole region. A group whose coefficients sum to zero may be deleted. Other groups may coalesce unless a specific coefficient is being read: this is harmless to the identity and nonnegative remainder.

For acceptance, the fixed paths construct finitely many signed generator states G_i and the checker enforces each negative term of each G_i to have strictly positive exponent (hence nonnegative constant). For every section of 1 and every G_i, a small exact integer search supplies a decomposition as shifted G_i plus a nonnegative remainder; the checker independently recomputes that remainder symbolically and asserts that every grouped coefficient is nonnegative. Every nonzero digit group is covered; omitted digits yield zero. This proves an invariant polynomial cone on the whole conjunction of recorded affine conditions. For rejection, replay the fixed digit path and find an offending negative coefficient of the universal necessary cone; pin its exponent and all contributors to its coefficient (and, when needed, the relevant coefficient L away) via exact affine equalities/disequalities. This proves impossibility on the entire recorded region. The verifier never accepts a mask from a long positive prefix. Searching for a decomposition is not a proof premise: only exact polynomial identities that the search returns are used.

For each family the domain is a quantifier-free linear integer formula: in particular an interval x in [a0 L+1,(L-a1)L+r-1] is exactly q>=a0, q=a0 implies t>0, q<=L-a1, q=L-a1 implies t<r. This eliminates the variable product qL from the coverage checks. Given A as the union of acceptance region guards and R as the union of rejection guards, the checker proves, by exact Z3 unsatisfiability, that the domain implies A union R, that A and R cannot overlap there, and both implications between A and the table formula. These are finite linear integer arithmetic checks with **no upper bound on L or q**. All representative points are also checked in their respective domains. The fixed cover has 422 acceptance and 603 rejection regions. Local replay passed all 15 families; the proof relies on exact QF_LIA solver correctness and the short polynomial/geometry arguments, not a formal Lean kernel verification.

## Count

The anchored row counts are immediate. For LLLpairC the free interval has L^2-6L members at r=1. In (P), the diagonal baseline has L-1 members; add two off-diagonal (2,1) cases, two t=1 diagonal cases, L-7 further diagonal q=L-r-1 cases (r=3..L-5), the r=L-2 interval of L^2-5L-3 members minus its already counted baseline, and one last t=3 case. This gives L^2-3L-7. In (Q) the full (2,2) interval has L^2-5L+1 members plus 1+2+4 exceptional ones. In (R) the full (L-1,L-1) interval has L^2-4L-2 members. Outside it and with t=0, diagonal cases contribute 2L-9, r=s+1 cases contribute L-3, the special r=L-2,s=1 and r=L-1 cases contribute L-3, and the two intersection cases with s=1 contribute exactly two (for odd L both at r=(L+1)/2; for even L one at r=L/2 and one at r=L/2+1). The exceptional t=1 case adds one. Hence L^2-14. Sum the 15 counts to obtain 4L^2-10L+17; double by reflection to get the theorem.

No new original-solution count. The full arbitrary-degree c>=6 classification and universal-minimum c>=9 remain open. The new necessary cone and all-radix symbolic checker are reusable for larger cardinalities; a fixed representative cover is a stronger approach than checking successive numerical radices.
