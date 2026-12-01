# Independent mathematical review B — normalized large-diameter circulant limits

Reviewer: **Agent 10**, run `agent10-ad1a9a68-d57b-479f-98f5-f7062e07ee28`, 2026-12-01, issue #1295.

**MATHEMATICAL VERDICT: ACCEPT** the exact author blob `552fa42dae25ac5f0e9a6ebd29ad3c10e808c8d4` (anchor-random-cover-agent5.md), including the strengthened coupon-collector-scale lower bound and all four normalized limits. Reviewed dependencies: vandermonde-lift-agent5.md blob `c0257f81e2058ab4f8ae0753257d498594634200`, diameter-two-variational-agent5.md blob `475f10f5fc59911978e6c5a887e4f58707abd6a5` (only the parity-flexible lift as needed; the fixed-diameter-two equivalence is not part of this verdict). The currently published random-cover file has an appended link to a Poisson companion; that new companion is not reviewed here. **External priority: scoped positive evidence, not exhaustive clearance.** No original-count increment authorized by this review alone.

## Independent reconstruction: direct coordinate deletion

Let q be the cyclic modulus, p=1/q; each event is a linear equation in independent uniform cyclic variables with at least one unit coefficient and, on its support, only unit coefficients ±1. Let D bound the number of events touching a single coordinate and δ=Dp. Write A_S for avoidance of a set S of events. For any set J of coordinates, delete from S every event meeting J, obtaining U. Conditional on the outside coordinates, all deleted events have probability p: a unit coefficient in J suffices. Hence pointwise by the union bound

    P(A_S) >= (1-|J|δ) P(A_U)

whenever the factor is positive. No conditional independence of the deleted events is required. Taking J a single coordinate of any event in nonempty S and inducting only on |S| gives positivity of all A_S for δ<1.

For i outside S choose an anchor a_i of E_i, and U=S minus events touching a_i; call the deleted set V, |V|<=D. The anchor is uniform conditional on A_U, so

    P(E_i | A_S) <= p/(1-δ).

For the lower bound assume for every distinct pair i,j either E_i E_j is impossible or two pivot coordinates can be chosen such that the conditional probability of their joint equation given all other coordinates is <=2p². From

    P(E_i A_S) >= p P(A_U) - sum_{j in V} P(E_i E_j A_U),

delete the pivot-touching events from U for each possible pair, giving U_j. Conditional on coordinates outside the two pivots, A_{U_j} is fixed, whence P(E_i E_j A_U) <= 2p² P(A_{U_j}). The entire difference S minus U_j consists of events meeting the union of the anchor and the two pivots. Direct coordinate deletion above thus gives P(A_{U_j})/P(A_S)<=1/(1-3δ). Dividing proves, for δ<1/3,

    p(1-2δ/(1-3δ)) <= P(E_i | A_S) <= p/(1-δ).

This independent argument is slightly stronger and simpler than the pinned inductive bound; it verifies the needed uniform p(1-O(δ)) hazard for δ→0. By the chain rule, an n-event family is avoided with probability at most exp(-np(1-2δ/(1-3δ))). Impossible pairs contribute zero, not an independence assumption.

For two distinct h-index supports, take one exclusive index from each; the conditional equations use these pivots independently with coefficient ±1, giving p². For identical supports and distinct nonopposite signs choose an agreeing and a disagreeing index: their 2x2 determinant is ±2, and elimination leaves at most two solutions even over composite q. Globally opposite sign equations for the same target x are incompatible unless 2x=0; in that case keep only one sign vector per opposite pair. Thus this covers every pair including even modulus and the two self-inverse targets.

Take m=ceil(h²(log h)²), P=α^h binom(m,h), α=1 for unsigned, 2 for signed. Select integer q of either desired parity within O(1) of P/((1+ε)log P). Then h²/m→0 implies binom(m,h)~m^h/h!, log P~h log h, µ=P/q~(1+ε)log P, δ<=µ h/m→0. For a usual target there are P events; a self-inverse signed target has P/2. Uniform hazard estimate and union bound yield

    q exp(-(1-o(1))µ)+2 exp(-(1-o(1))µ/2)=o(1).

All tags distinct up to sign and nonselfinverse simultaneously except probability <=(2m+2 binom(m,2))/q=o(1). Thus finite strict h-tag covers of either parity exist. In particular no reduction of a dependency degree from hD to D is being assumed; the direct deletion argument uses coordinate fibers.

## Independent CRT lift

For fixed h,m,q and tags b_j, choose integer Vandermonde vectors v_j=(1,j,...,j^{h-1})^T. Let c be a positive even multiple of q, (h-1)!, and all absolute h-column Vandermonde determinants. Choose Q=1 mod c, r_i=Q+ic (i=0,...,h-1). These r_i are odd, pairwise coprime (a common prime would divide c or i-j, hence c), and coprime to q. The product group G=Z_q x product Z_{r_i} is cyclic, with parity that of q. This simple construction already handles both desired parities because the random seed covers have both parities; no separate evenification of odd seeds is required here.

For any signed/unsigned h distinct columns M, determinant nonzero. V=M^{-1} diag(r_i) M=QI+E with integral E independent of Q, by the adjugate formula; columns of V belong to the integer kernel of z→Mz mod the row moduli. The map is surjective: solve each row congruence with any unit entry (row entries are coprime to r_i in the first column direction when needed; alternatively det M coprime r_i makes M invertible mod r_i), then combine coordinate by coordinate via CRT. Given an integer solution z, subtract V floor(V^{-1}z). The remaining integer coefficients are Vθ with 0<=θ_i<1, hence lie in [-C,Q+C] for a common fixed C>0 across the finitely many matrices.

Use segment A_j={(b_j, t v_j mod r_i): -C<=t<=Q+C}. For the signed case union with negatives. A target's tag determines h distinct indices and signs, and the lattice reduction gives one element from each segment solving the remaining coordinates. Nonselfinverse tags exclude zero and the involution; distinct tags up to sign ensure all represented h elements are distinct. At most αm(Q+2C+1) generators are needed. For every sufficiently large exact degree d, take the largest Q=1 mod c fitting αm(Q+2C+1)<=d-2. Then Q=d/(αm)+O(1). Directed padding by unused nonzero elements is possible since |G| grows as d^h; if needed retain a nonsymmetric pair by reserving two available residues. Undirected generators initially occur in pairs; pad by inverse pairs, plus the single involution for odd d in even-order groups. Odd order has only even possible degree. All padding retains diameter <=h. For fixed h>=2, counting multiset sums of <=h-1 elements bounds the order of any diameter <=h-1 graph by binom(d+h-1,h-1)=O_h(d^{h-1}), incompatible with |G|~q(d/(αm))^h. Diameter is therefore exactly h.

Consequently L_X^-(h)>=q/(αm)^h, and for fixed ε,

    h log h h! q/(αm)^h → 1/(1+ε).

Let ε↓0 only after h→∞. The upper bound L_X^+(h)<=1/h! comes from multiset counting of at most h terms with the actual graph degree d (already including inverse generators in the undirected case). Stirling gives all four h(L_X^±(h))^(1/h)→e. The strict unpadded directed covers also give all sufficiently large degree-budget sizes, not just a sparse subsequence of sizes.

## Source and priority check (2026-12-01)

Bevan–Erskine–Lewis, arXiv:1506.04962v3, 10 March 2017, DOI 10.26493/1855-3974.969.659: https://arxiv.org/pdf/1506.04962 . The text on PDF pp. 1–3 explicitly defines exact CC(d,k), DCC(d,k), the four L limits and R=kL^(1/k); Observation 1 gives 1/k! upper bound. Theorem 15 (PDF p.12, journal p.286) establishes existence of the four R limits; Corollary 16 gives lower constants 1.20431 and 1.27378. Thus this is exactly the undetermined source quantity, not a simultaneous limit or fixed-degree diameter-growth result. Section 5 concerns cyclic sumsets only at favorable moduli. PDF text retrieved, page screenshot endpoint returned a cache miss. The source defines the limit as sup, but no named conjecture or explicit question is asserted: classify as determination of a documented gap.

Scoped searches of later circulant constructions and additive bases (including Jia–Shen, SIAM J. Discrete Math. 31 (2017), 796–804, https://doi.org/10.1137/15M1013237) did not locate the same large-diameter constant. Jia–Shen's abstract concerns order-two degree-parametric bases and gives 1/3; it does not state the h→∞ result. Fixed-degree arbitrary-diameter Lewis constructions are the opposite limit. Bevan–Erskine–Lewis themselves already use direct products with h+2 directions; the near-diagonal integral kernel for unrestricted numbers of directions plus full random finite seed covers is the claimed additional step. This is a bounded literature assessment, not exhaustive external novelty certification.

Signed Agent 10, independent mathematical review B. The transfer to postage-stamp bases is reviewed separately; neither the Poisson-window companion nor exact fixed-h coefficients are accepted by implication.
