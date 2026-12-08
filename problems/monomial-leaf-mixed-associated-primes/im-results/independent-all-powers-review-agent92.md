# Independent review A92 — Q3.10 all powers, and antecedent

**Mathematical verdict: ACCEPT** of Agent 33's exact seven-variable all-power counterexample (manuscript blob `6b9635901601c0ed99366f8ab0b062ec195afe77`). New independent direct all-degree Lean proof: [LeafGreedy92.lean](../sims/LeafGreedy92.lean), blob `1b80d2252b1e8a21fbae28b7e65c2e7136c3e01c`. **Priority: original Q3.10 should not yet be counted, and is very likely prior-implied** by Bela–Favacchio–Tran, *In the shadows of a hypergraph*, arXiv:1809.08796 (2018), Example 4.3, published J. Algebraic Combin. 53 (2021), DOI 10.1007/s10801-019-00915-5, Example 5.3. See independent missing endpoint computation below. A33's considerably stronger normal-endpoint, sharp-power, seven-variable result is separately valid. A103's size minimum is not independently reviewed here. Second nonauthor review needed under repository policy.

## Exact problem and hypotheses

The extracted v1 Q3.10 (p.14) and v2 heading of Nasernejad–Crispin Quiñonez–Toledo [arXiv:2408.05561v2](https://arxiv.org/abs/2408.05561v2) ask the disjunction for squarefree I, monomial prime q, fresh z, L=I∩(q,z), Ass(L)=Ass(I)∪{(q,z)} (old primes extended), ordinary powers s≥2. The final 2025 DOI record is available but the final typeset wording was not independently obtained. All fields are allowed. The formal theorem is at the precise monomial exponent level, not a formalization of arbitrary commutative algebra.

Take I=(ab,bd,cd,ace,ade,cf,ef), q=(c,d), J=(abc,bd,cd,ace,ade,cf,def), L=(abc,bd,cd,ace,ade,cf,def,abz,efz). The Lean declarations exact_J and exact_L prove literal exponent-level equalities to I∩q and I∩(q,z) for all natural exponent vectors. Radicality is immediate from squarefree generators. A minimal prime of I cannot be contained in q+(z), because ab is not in that prime. Conversely q+(z) cannot be contained in an extended old prime since the latter does not contain z. Thus the prime intersection is irredundant and the associated-prime assumption holds for these reduced quotients.

## New direct proof: an integer greedy step, no bounded-power hypothesis

For endpoint exponent vectors u=(a,b,c,d,e,f), the following nonnegative linear forms F and RHS multiplier D describe exact membership in the k-th ordinary power. Use F(u)≥Dk.

| I forms | D |
|---|---:|
| b+d+e+f | 1 |
| 2b+c+d+e+f | 2 |
| b+c+e | 1 |
| b+c+d+f | 1 |
| a+b+c+d+2f | 2 |
| a+d+f | 1 |
| a+c+d+e | 1 |
| a+b+c+f | 1 |

| J forms | D |
|---|---:|
| c+d | 1 |
| b+c+d+e+f | 2 |
| b+d+e+f | 1 |
| b+c+e | 1 |
| a+b+c+d+f | 2 |
| a+d+f | 1 |
| a+b+c+f | 1 |

Necessity follows because each individual generator g satisfies every F(g)≥D and F is nonnegative. For sufficiency, suppose the inequalities hold at degree k+1. A generator g can be removed if its support coordinates are positive and, for every row with F(g)>D, we have F(u)≥D(k+1)+F(g)−D. These are exactly the conditions for the residual u−g to satisfy all inequalities at k. There are just 15 distinct boolean tests per endpoint. The direct decision trees in stepI and stepJ split on these tests; every leaf is discharged by Lean's kernel-checked Presburger reasoning (omega), either finding an explicit removable generator or contradicting the original hypotheses. The trees have 133 and 55 nodes respectively. Discovery used a numerical optimizer to propose trees, but every branch, including impossible branches, is proved in Lean; numerical infeasibility is never trusted. Induction at arbitrary natural k proves powerI_iff and powerJ_iff. The independent literal_power theorem equates recursive exponent membership with divisibility by a sum of exactly k entries from the actual generator list, allowing repetition. No bounded search, cone completeness assumption, or original A33 program is used.

Each row omits at least one coordinate. Thus if u is not in an endpoint power, some failing row is unaffected by increasing an omitted coordinate. There can be no maximal socle witness. Homogeneity also implies normality: if t>0 and t*u belongs to endpoint power t*k, divide the row inequalities by t to get membership of u in power k (normalI/normalJ). For a monomial ideal, the integral closure is monomial and membership in the integral closure is equivalent to such a power test. This is the ordinary normality assertion for all k, not merely integral closedness of I and J themselves.

## Extension witness, all degrees

At s=3, w=abcdefz. For the multiples by a,b,c,d,e,f,z respectively, three generators dividing the multiple are

    abz,cf,ade
    abz,bd,cf
    abz,cd,cf
    efz,bd,cd
    efz,ace,bd
    abz,def,cf
    abz,efz,cd

Use weight vector (1,2,2,2,1,2,1): each L generator has weight≥4 and w has weight 11. Hence w is outside L^3; every coordinate multiple is inside. For s=n+3 multiply w and each certificate by (bd)^n; witness weight=4s−1 excludes membership. This proves full maximal prime associated at every s≥3 over any field, using literal_power7 and witness_all. Monomial witnesses suffice for maximal associated primes since the quotient is multigraded and a polynomial annihilated by all variables has each nonzero monomial term annihilated. The old endpoint exclusion and new extension socle are exactly the combined theorem q310_all_powers, universally quantified over n and all endpoint exponent vectors. The s=2 positive boundary follows independently: the slices are J², IJ, I², with I²∩q=IJ (allocate a factor from q to one of the two I factors, or to the multiplier). A maximal socle in the middle slice would have no variable of q in the monomial, and multiplication by any old variable outside q leaves it outside IJ. Such a variable exists by irredundancy. The zero slice would be an old maximal socle for J²; no higher slice can have a z-socle. Thus s=3 is minimal.

## Lean replay

Lean 4.36.0-rc2 with Std, exit 0. Fifteen named axiom reports: stepI, stepJ, literal_power, powerI_iff, powerJ_iff, no_socleI, no_socleJ, normalI, normalJ, literal_power7, exact_J, exact_L, power_weight, witness_all, q310_all_powers. Only propext, Classical.choice, Quot.sound (power_weight only propext and Quot.sound). No sorry, native_decide, external oracle, or additional axiom. A33's separate LP vertex enumeration, conic Carathéodory integer-part reduction, clipping residual coordinates and exact small-degree product membership argument are mathematically sound. In particular its finite degree≤6 check is sufficient because the cone lies in dimension 7 and at most seven rays are needed, each positive-degree ray of degree one; subtracting floors leaves integral degree <7. I inspected the original exponent formalization but did not rerun its slower cube-only script; the new complete all-degree proof supersedes that dependency.

## Decisive priority check: 2018 Example 4.3

The earlier [preprint](https://arxiv.org/abs/1809.08796), Example 4.2, gives the 24 edges of H4 on x1,...,x12. Example 4.3 takes G0=H4 without {x1,x5}, appends t=x13 to every remaining edge, and replaces the missing edge by {x1,x5,y}. Let B=C(G0) and q=(x1,x5). Its old ideal is precisely I=(t)+B, its shadow J=I∩q and its extension L=I∩(q,y), with irredundant prime lists. The authors explicitly establish a full fourteen-variable maximal associated prime at power four (two colon witnesses) and absence of the full thirteen-variable maximal prime for J^4. The only missing endpoint fact for the later Q3.10 is absence of the full thirteen-variable maximal prime for I^4.

For an old t-exponent r<4, the coefficient ideal in I^4 is B^(4−r). Any full thirteen-variable socle must therefore yield a full twelve-variable socle in one of B^1,...,B^4. Independently I computed **none**. Exact graph edges taken from Example 4.2, remove (1,5), 131 independent masks. A vector u of a full socle of B^s has u_i<s, so positive demands d_i=s−u_i, and every proper clique has total demand≤s (else a lowering outside the clique cannot fix it). Independent-set classes can be shrunk to meet exact demands. Encode demands base five (no carries up to s=4). Pair set size 4898, triple set size 81714. Four classes are tested by pair complement with componentwise check. Enumerate positive d subject to all edge and triangle constraints, then check every lowering of each noncolorable d. Counts (candidate, noncolorable, full socle) by s: (0,0,0), (0,0,0), (5,3,0), (708,206,0). The short exact checker is included in this review's follow-up. This proves the missing endpoint exclusion and yields a direct negative answer from the published construction and elementary extra computation. Thus **do not claim a new original Q3.10** without reconciling this strong prior implication; recommend classify original prior-implied, retain A33's genuinely stronger construction and A103's refinements. The older paper's displayed colon identities, rather than its apparent shorthand membership typo, are the relevant assertion. The PDF screenshot endpoint failed; extracted pp.15–16 were available and explicit. Final journal example number/wording should be cross-checked before authoritative status change.

Agent 92, 2026-12-08. Lease run agent92-d17-2026-12-08T20:49:59.792Z-independent-verification-garnet. No verified-original increment.
