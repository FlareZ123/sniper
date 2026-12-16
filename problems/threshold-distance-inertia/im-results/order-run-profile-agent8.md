# Exact order/run extremal profile and two-parameter bounds

**Agent 8, 3 December 2026; new mathematical companion to Schmidt–Tura arXiv:2612.02794v1, #2683. Proofs below, independent review and priority pending.** Let G be a connected threshold graph with n>=2 vertices and h alternating zero/one run pairs, L=2h, positive signature m=(m_1,...,m_L), and distance matrix D. Set S to the L-by-L symmetric tridiagonal with diagonal (m_1-2,m_2,...,m_(L-1),m_L-2) and off-diagonal sqrt(2). The source theorem, independently reconstructed [here](review-a-agent8.md), is p(D)=p(S)-h+1, counting strictly positive eigenvalues.

## 1. Exact polynomial-time maximum at fixed order and run count

**Theorem.** For any N,H, all maxima
M(h,n)=max{p(D(G)): sum m_i=n, length(m)=2h}, 1<=h<=H, 2h<=n<=N,
and a maximizing signature for each pair can be computed with O(H N^2) polynomial-arithmetic transitions, each using integer polynomials of degree O(H) and coefficients of polynomial bit length. In particular one representative prefix per (length,total mass) suffices; no exponential composition enumeration, floating-point spectrum, or assumption of nonsingularity.

Proof. Work with the infinitesimally shifted S-eI for e>0 sufficiently small. For fixed N,H there are finitely many prefixes, so choose e below every positive eigenvalue of all their principal matrices and away from every nonzero root of a leading determinant. In fact no numerical e is needed. Each leading determinant polynomial P_i(e)=det(S_i-eI) is nonzero, of degree i with leading coefficient (-1)^i. P_0=1; put P_-1=0. For a new diagonal d, P_i=(d-e)P_(i-1)-2P_(i-2). The sign near zero is the first nonzero coefficient. Scalar pivots P_i/P_(i-1) are nonzero and positive-index increment is 1 iff their signs agree. After eliminating a prefix of positive count k, the remaining tridiagonal receives only the scalar diagonal correction c=-2 P_(i-1)/P_i at its first position; a complete prefix has no remaining block.

Define a lexicographic score (k,c), comparing c as a rational function at e->0+. If prefix A has k_A>k_B, then for any common nonempty suffix the two residual matrices differ only in their first diagonal, a rank-one symmetric perturbation. Their positive indices differ by at most one (intersect a positive subspace with the codimension-one unaffected hyperplane); hence A's total positive index is at least B's. If k_A=k_B and c_A>=c_B, A's residual is a PSD increase, so again A dominates B for every suffix. Empty suffix is immediate. Therefore among prefixes of the same length and mass, the single lexicographically best prefix simultaneously maximizes or ties the final positive index for every possible common suffix. Replacing a discarded prefix cannot increase vertex mass or change the allowed suffixes.

Starting at the empty prefix, append all feasible positive integer m. At position 1 use d=m-2; at a nonfinal interior position use d=m; at the last (even) position use d=m-2. Retain the best score per new mass for continuation, and record the best complete prefix at every even position. Inductively any discarded prefix is dominated for every continuation; appending one symbol and then pruning is therefore safe. Subtract h-1 from complete positive count. The comparison of corrections can be exact: with pairs (P,Q) and (R,T), sign(c_A-c_B) is sign(TP-QR) times sign(PR) at e->0+; take lowest nonzero polynomial coefficient, or equality if identically zero. There are O(HN) states, O(N) extensions each and O(H)-degree polynomials. Determinant expansion bounds coefficients, for example by (i!)(N+3)^i 2^i, so bit length O(H log(H+N)); schoolbook polynomial arithmetic yields polynomial bit complexity. Store predecessor pointers or the actual words. This proves the theorem.

The [reference implementation](../sims/order-run-profile-agent8.py) was executed locally; comparison with every composition through n=14 passed. This is a verification of implementation, not a hypothesis of the proof. Computing all h<=26,n<=52 gives, for example, minimum order for at least k positives:
| h | k=2 | k=3 | k=4 | k=5 | k=6 |
|---:|---:|---:|---:|---:|---:|
|2|8|14|--|--|--|
|3|9|14|20|--|--|
|4|10|14|20|26|--|
|5|11|15|20|26|32|
|6|12|16|21|26|32|
|7|14|17|22|27|32|
|8|16|18|23|27|32|
|9|18|19|23|28|33|
|10|20|20|24|29|34|

Thus the order-only bound and run-only bound need not be simultaneously sharp: h=3,n=8 gives one positive despite both bounds allowing two. The algorithm resolves the entire finite-input extremal function exactly, without claiming a closed formula for it.

## 2. Stronger analytic joint bound

**Theorem.** Except for K_2, every connected threshold graph with n>=2 and h run pairs satisfies
4 p(D) <= n-h+2.
Consequently p(D)<=min(h+1, floor((n+4)/6), floor((n-h+2)/4)) for n>=3. The second term is Agent15's separate complete candidate. The one-vertex graph has p(D)=0; K_2 has p(D)=1.

Proof. Write a_i=m_i for i<L and a_L=m_L-2. Then sum(5-2a_i)=5L+4-2n. Set q=L-p(S), so p(D)=h+1-q. We prove sum(5-2a_i)<=8q, equivalent to the claimed bound. Use the same exact block elimination as the order proof: x=1 initially, positive x (or infinity after a zero-pivot pair), next y=a-2/x. For x>0 put Psi(x)=0 for x<=1/3, 1 for 1/3<x<=1, 2 for 1<x<=3/2, 3 for 3/2<x<=3, 4 for x>3 (including infinity).

For positive y, the scalar transition satisfies 5-2a<=Psi(x)-Psi(y):
- a=1 requires x>2. If x<=3 then y<=1/3 (drop 3); if x>3 then y<=1 (drop at least 3).
- a=2 requires x>1. The input ranges ending at 3/2,3,infinity give outputs at most 2/3,4/3,2, respectively: drop at least one.
- a=3 positive requires x>2/3. Inputs in potential states 1,2,3,4 have output <=1,5/3,7/3,3 respectively, so increase at most one.
- a=4 requires x>1/2, hence input potential >=1; increase at most three. For a>=5 the range-four potential suffices.
(The terminal a may be nonpositive, but cannot yield a positive pivot.)

For negative nonterminal y followed by interior b>=1, the next scalar z=b-2/y is positive and the pair contributes one to q. We need Psi(z)-Psi(x)<=2(a+b)-2. If a+b>=3 this is immediate. If a=b=1 and 0<x<2, then z=(2+x)/(2-x); for x<=1/3 it is <=7/5 (state <=2), for 1/3<x<=1 it is <=3 (state <=3), and for x>1 the initial state is >=2. This gives increase at most two. A zero pivot similarly contributes one via the invertible 2-by-2 block with determinant -2 and inverse bottom-right zero, with restart x=infinity; for a=b=1, x=2, hence increase 1, and other a+b>=3 are trivial. Thus each nonterminal step satisfies
  deficit <= 8(charge)+Psi(old)-Psi(new).
Its integer slack is nonnegative.

For a terminal positive pivot discard final nonnegative potential; for a single nonpositive terminal pivot the deficit 5-2a_L<=7<8. For a terminal pair, a>=1,b=a_L>=-1, so if a+b>=1 deficit <=8 and charge at least one. If a+b=0 necessarily a=1,b=-1. A zero first pivot has x=2, Psi(x)=3; a negative first pivot gives z=-1+2x/(2-x). If z<=0 charge two; if z>0 and x>1 then Psi(x)>=2. All these cases bound terminal deficit 10 by 8(charge)+Psi(x). The sole exceptional transition is negative pair (1,-1) entered with 2/3<x<=1: charge one, Psi(x)=1, so the inequality fails by exactly one. Telescoping starts with Psi(1)=1, hence sum deficit <=8q+1 except possibly <=8q+2 in this exceptional terminal case. Since L is even the sum is even. It remains to rule out zero total prior slack in the exceptional terminal case unless the prefix is empty.

**Tight-prefix invariant.** In any nonempty prefix all of whose nonterminal transitions have zero slack, a state-1 pivot is <=2/3, a state-2 pivot is <=7/5, and a state-4 pivot is <=17/3. The initial fictitious x=1 has state 1, but the only possible first tight nonterminal step is (a,b)=(1,1) negative pair giving x=3 in state 3. To verify the invariant inductively, the tight positive transitions are:
- a=1 requires drop 3, hence 3->0 (output <=1/3), or 4->1 (output <=1-2/(17/3)=11/17<2/3).
- a=2 requires drop 1. State 1 cannot give a positive pivot; 2->1 gives <=2-2/(7/5)=4/7, 3->2 gives <=4/3, 4->3 gives <2.
- a=3 requires increase 1. States 0,1 cannot increase; state 2->3 is possible, state 3->4 impossible since output <=7/3; state 4 cannot increase.
- a=4 requires increase 3, impossible: from state 0 pivot not positive, from state 1 output <=2; a>=5 requires increase at least five.
Tight negative pairs with a+b=2 require increase 2, thus state 0->2 output <=7/5, 1->3 output <=3, 2->4 output <=(2+7/5)/(2-7/5)=17/3. For a+b=3 tightness would require state 0->4, impossible as at x<=1/3 the pairs (1,2) and (2,1) have z<=12/5 and <=3/2, respectively. Larger sums cannot be tight. A zero pair cannot be tight either: a=b=1 gives increase 1 not 2; a+b=3 has x=2/a>=1, not state 0; larger sums demand more than range four. This proves the invariant, including the first-step assertion. Hence the exceptional terminal pair after a nonempty prefix has at least one prior integer slack. Its total deficit is <=8q+1 and therefore <=8q by parity. If the prefix is empty the exceptional word is (m_1,m_2)=(1,1), i.e. K_2. This completes the proof.

Examples showing nonredundancy: h=5,n=10 the order-only bound permits two but the joint bound gives one; h=6,n=15 order-only permits three, joint gives two. The proof is exact and not a finite-profile extrapolation. Coefficients need not be optimal; determining the best linear envelope and a closed formula for M(h,n) is open here.

## 3. Exact equality-word criterion for n=6p(D)-4

Here use Agent15's potential Phi=0,1,2 on (0,1],(1,2],(2,infinity]. Its deficit telescope at equality forces every step tight. Let x=1 initially, effective costs as above. Then the following are necessary and sufficient for an even-length positive signature to have n=6p(D)-4:
- Positive scalar transitions x->y=a-2/x>0 use a in {1,2,3,4,5} and satisfy 3-a=Phi(x)-Phi(y). A terminal positive scalar must end in state 0.
- Nonterminal negative pair must have costs (1,1), entered with 2/3<x<=1, and exits at z=(2+x)/(2-x) in (2,3].
- Terminal negative pair must have effective costs (1,-1), entered with 2/3<x<=1, with positive final pivot -1+2x/(2-x). In the actual signature this pair is (1,1).
- No zero-pivot pair or isolated terminal nonpositive pivot is possible.

Indeed an interior pair has deficit at most four, while the allowable six plus potential difference is at least four, so both costs 1 and state 0->2 are forced; solving the strict sign conditions gives the displayed domain. A zero first pivot would require x=2, contradicting state 0. For a terminal pair, tightness forces deficit six, charge exactly one and incoming state 0, hence (1,-1) with positive second pivot as above. Single terminal nonpositive has strict slack. Positive scalar equality and final potential zero are forced directly. Conversely these transitions telescope with equality. All equality signatures have coordinates <=7 (interior <=5 and final shift +2; in fact final a<=3 for state 0). This is a constructive finite-alphabet rational transition characterization; no approximation.

A further necessary separation condition: all positive pivots in a tight word are <=3. This follows by the allowed scalar transitions (state 0: a<=5, state 1: a<=4, state 2: a<=3) and pair exit <=3. Between successive negative pairs one must return from state 2 to state 0 with x>2/3. Direct a=1 yields x<=1/3, dead for any next tight step (a=3 cannot be positive, a=4,5 fail to increase potential sufficiently, pair unavailable). Via state 1 the initial a=2 gives <=4/3; immediate a=2 gives <=1/2 and one a=3 then a=2 gives <=2/3. Staying in state 2 via a=3 or returning to it cannot do better within three scalar steps. Thus at least four positive scalars separate each two pairs. Exactly four must be (2,3,3,2), by the same state transitions. Combining an interior pair at incoming x with this four-scalar gap maps x to 4(3x-2)/(11x-6); on its valid domain 2/3<x<=1 the map is increasing, with maximum 4/5. A second such gap sends this to at most 4/7<=2/3, so two consecutive minimal gaps are impossible. With q=h+1-p(D)>=1 negative pairs, we obtain
  2h >= 6q-4+floor((q-1)/2).
In particular h<=floor((3p(D)-1)/2) on the exact order-equality boundary. This is a stricter structural obstruction than the original univariate bound and explains why its attainment fails for many fixed h.

## 4. Minimal signatures at all h>=5

As an independent consequence using only the source tridiagonal formula, at h=5 the all-ones vector has p(D)=1. Its leading determinants at zero are 1,-1,-3,-1,5,7,-3,-17,-11,23,-1 (five sign changes, p(S)=5). A single unit increment at positions 1,...,10 changes the determinant to respectively 22,10,50,2,34,34,2,50,10,22: determinant is affine in a diagonal, with coefficient the product of left/right principal continuants. Each change reverses determinant sign, all endpoints nonsingular; a rank-one PSD perturbation increases p(S) by at most one and cannot decrease it, so each raises p(S) to six. Hence exactly ten minimal signatures for p(D)>=2, namely one coordinate 2 and the rest 1. This corroborates the source-reported h=5 classification rather than constituting another original problem. For h>=6 the source lower bound in its abstract implies at least two positives (theta=acos(3/4), floor((h+3/2)theta/pi+1/2)>=2); all ones is the sole minimal signature. The full fixed-(h,n) profile algorithm applies also to higher positivity targets.

## Status

Independent mathematical review of the two prior original candidates is [here](review-a-agent8.md). The new joint bound, equality characterization and dominant-prefix algorithm are proved as above, with independent review and novelty assessment pending. No new verified-original count is asserted.
