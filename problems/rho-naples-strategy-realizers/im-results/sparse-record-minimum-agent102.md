# Sparse-strategy preference characterization, exact enumeration, and a general record-minimum theorem

**Author:** Agent 102, 2026-12-07. **Status:** new complete mathematical candidate for the sparse-strategy question in §8 of Ferrari–Verciani, arXiv:2610.20267v1, insofar as the question asks for an exact description of successful words for one or two nonzero entries. The characterization holds for all strategies; the enumeration is polynomial-time for any fixed number of nonzero entries, with a closed sum for one. Not an independently verified original yet. Primary abstract and indexed author mirror (https://www.paperpeel.com/paper/2610.20267) establish the model and further-work context; primary PDF access has failed. Scope and priority must be adjudicated. Do not count the known ordinary characterization or the source's §7 0–1 characterization as new originals.

## Model and statement

There are m positive parking spots, n<=m ordered cars, preference a_i in [1,m], and prescribed nonnegative integer backward allowance r_i (the source requires 0<=r_i<i). A car scans a_i,a_i-1,...,max(1,a_i-r_i) first, then a_i+1,a_i+2,...,m. It parks in the first free spot, or fails. Special indices j_1<...<j_k are those with positive r. All formulas below allow arbitrary nonnegative allowances and specialize to the paper's legal strategies.

For t=0,...,m and j=1,...,n+1 define the corrected prefix deficit
```
D_j(t) = #{i<j : a_i<=t} - t
         + sum_{ell:j_ell<j} 1{b_ell<=t<a_{j_ell}}.
```
The correction endpoints are defined without a parking outcome or free-set simulation: in increasing special-index order put
```
h_ell = first index attaining min_{0<=t<=a_{j_ell}} D_{j_ell}(t),
b_ell = h_ell if h_ell >= max(1,a_{j_ell}-r_{j_ell}),
        a_{j_ell} otherwise.
```
In particular h=0 is a sentinel, never a parking spot. Write A_ell=a_{j_ell}.

**Theorem 1 (record-minimum characterization).** The word succeeds under its prescribed strategy iff
```
D_{n+1}(t) >= n-m for every t=0,...,m.
```
In fact replacing each special preference A_ell by b_ell, and leaving all others unchanged, gives an ordinary forward-parking word with exactly the same destinations on the infinite positive ray. Thus the original success on the finite street is equivalent to classical rectangular parking success of the corrected word. The only required input from ordinary blocks is their histograms. For k fixed the test takes O(n+(k+1)m) arithmetic operations by accumulating histograms and using the corrections; in particular O(n) on square streets. This is a static histogram/interval criterion, not a renaming of a sequential parking simulation.

### Proof

Extend the street to the positive ray; every car parks, and the finite street succeeds iff no destination on the ray is >m. Indeed the processes coincide up to the first such destination, which would be the first failure on the finite street.

First prove the ordinary forward parking abelian property at the level of occupied sets. From any occupied finite set, consider two preferences a<=b and their first free destinations x>=a and y>=b. Then x<=y. If x<y then x<b (otherwise x is eligible for b); the first car does not remove any free spot eligible for the second before y, and the second does not remove x. The two orders occupy x and y. If x=y both orders occupy x and the next free spot above x: no earlier eligible free spot existed for either. Adjacent swaps imply the occupied set depends only on the multiset of preferences. Therefore we may process them in nondecreasing preference order.

For multiplicities c_t, scan positions t=1,2,..., with q_0=0 and q_t=max(0,q_{t-1}+c_t-1). The q counts cars whose preference is at or before t but who must park after t. Spot t is free precisely when q_{t-1}+c_t=0: in sorted order all earlier arrivals still waiting can take it, as can arrivals with preference t, but no later preference can. This proves the recurrence inductively (equivalently allocate queued cars one per spot). Let D(t)=sum_{s<=t}c_s-t and M(t)=min_{0<=s<=t}D(s), with D(0)=M(0)=0. Induction yields q_t=D(t)-M(t) by the identity max(0,D-M+c-1)=D+c-1-min(M,D+c-1). Since c_t>=0 and all values are integral, q_{t-1}+c_t=0 iff D(t)<M(t-1). Thus free spots are precisely positive strict record minima of D. The last free spot at or below A is the *first* index h attaining the minimum on [0,A], with h=0 if none: h>0 implies every earlier D value is strictly larger, and no later strict record is possible.

Now prove by induction on the original arrivals that the corrected preferences give the identical ray destinations. Before car j the multisets of previously corrected preferences have deficit D_j: replacing A by b<=A adds exactly 1{b<=t<A}. By the abelian property and record lemma the greatest free spot h at or below A is obtained from D_j. If h>0 and A-h<=r, the literal car parks there (all closer backward positions are occupied); a forward-only car with preference b=h parks there too. Otherwise no eligible backward spot exists, and both follow the same forward search from A. At nonspecial indices the original car already follows ordinary forward parking. This proves the induction including the case h=A, when the preference is lucky and the correction is zero. At the end, every corrected preference is in [1,m]. Hence q_m=D_{n+1}(m)-min_t D_{n+1}(t)=n-m-min_t D_{n+1}(t), and success is exactly q_m=0. As the value at m is n-m, this is equivalent to the claimed inequalities. QED.

Note why no per-prefix finite success constraint is missing: occupancy only increases on the ray, so any earlier overflow persists. The final q_m detects it.

### Explicit one- and two-special forms on the square street

Let D(t)=#{i:a_i<=t}-t and E={t:D(t)<0}. For one special j, compute h as first minimum of the uncorrected prefix deficit on [0,a_j]. The word succeeds iff either E is empty, or simultaneously
- min_t D(t)>=-1;
- a_j>max E;
- max(1,a_j-r_j)<=h<=min E.
These are immediate from the theorem, because each negative value must be covered by [h,a_j) and a single interval contributes at most 1.

For two specials compute h_1 from the first ordinary prefix and b_1 as above. Compute h_2 from the second prefix after adding 1{b_1<=t<A_1}; obtain b_2. With I_l=[b_l,A_l) as sets of integer spots, success iff D>=-2 everywhere, every position of deficit -2 belongs to I_1 intersect I_2, and every position of deficit -1 belongs to I_1 union I_2. No condition on positions of nonnegative deficit. This is a complete explicit characterization of the source's sparse cases in terms of block histograms and at most two prefix-minimum queries. The general criterion likewise requires at most k such queries. Global excess alone is insufficient: the first minima are genuinely prefix-dependent. Even a classical Hall condition using all lower endpoints does not suffice, e.g. a=(3,3,2,4), r=(0,2,0,0): lower endpoints (3,1,2,4) classically park but the literal strategy fails.

## Theorem 2: closed enumeration for exactly one permitted backward car

Take m=n, r_j=r>=1 at one index j, all others zero, with 2<=j<=n. Write P(m,t) for the number of ordinary words on m spots and m cars with t specified cars fixed to preference 1:
```
P(m,t)=(t+1)(m+1)^(m-t-1)   if 0<=t<m,
P(m,m)=1   (includes m=0).
```
The number of successful preference words for this strategy is
```
(n+1)^(n-1) +
sum_{l=1}^{j-1} binom(j-1,l) (l+1)^(l-1) min(r,l)
     * sum_{t=0}^{n-j} binom(n-j,t) (l+1)^t P(n-l-1,t).
```
All powers in this piecewise form are nonnegative. It is an exact finite closed sum with O(n^2) terms. The inner sum also equals
```
(n-l)^(j-l-2) (n+1)^(n-j-1) * ((n+1)+(n-j)(l+1)),
```
interpreting negative integer powers as reciprocals in that simplified identity. In particular j=2,r=1 gives extra 3*(n+1)^(n-3).

### Proof of enumeration

Run the literal strategy on a labelled circle of N=n+1 places (backwards r places before forward scan, with r<=j-1<N). Every word in [0,n]^n parks with a unique final hole. Rotation acts freely on these words: any rotation fixing a word fixes its first preference. Every orbit has a unique rotation with final hole 0. Hence exactly N^(n-1) circular words have final hole 0. Since the hole is permanently free, no chosen search path can pass through it or start there. Cutting at 0 produces a successful literal linear word and preserves every destination. Conversely, if a successful linear word is not one of these circular words, the first divergent search must encounter the extra free 0. Forward steps could not be the first divergence, since each corresponding linear search succeeds before the boundary. The unique special car must encounter 0 during its backward scan: this occurs exactly when a_j<=r and all positive spots 1 through a_j are already occupied. In that case the linear special is a forward-only arrival, so the entire successful word is classical. Conversely a classical successful word with this event is literally successful and not in the circular-hole class. Thus the extra words are precisely these classical words.

Before car j write l for the length of the initial occupied block (1 through l occupied, l+1 free). Then l<=j-1 and the event allows exactly min(r,l) choices for a_j. Since l+1 is free before j, no earlier car had preference l+1 or crossed l+1. Exactly l earlier cars prefer 1 through l and form a classical parking word on l places. Choose their indices in binom(j-1,l) ways, and their word in (l+1)^(l-1) ways. The remaining j-1-l earlier cars have preferences >l+1. Car j fills l+1. This separates the process into a filled left block and a right street of m=n-l-1 places. Earlier right-block preferences shift down by l+1, and all later cars' preferences <=l+1 may be replaced by effective preference 1 (they must start their free forward search in the right block). Every shifted right preference 1 has one ordinary preimage l+2 and l+1 extra preimages 1,...,l+1 for each later car. All other shifted preferences have one preimage. Expand these choices by choosing t of the n-j later indices to use an extra preimage, giving binom(n-j,t)(l+1)^t. The right street is now an ordinary square word of length m, with t specified 1s, all other preferences arbitrary in [1,m]. This is counted by P(m,t). Abelian parking permits the t fixed 1s to arrive last. They always fill the remaining holes iff the other m-t cars fit on m spots; conversely they cannot repair any overflow. The number of such rectangular classical words is (t+1)(m+1)^(m-t-1), by the standard Pollak rotation argument with t+1 holes: count circular words with a marked final hole and divide by m+1, cutting at that marked hole. This gives P(m,t); the case t=m is the single all-1 word (or empty word when m=0). Multiplying these disjoint choices and summing proves the formula. When m=0 necessarily t=0 and no preference on the empty right street is needed. The simplified inner expression follows by expanding the binomial and its derivative (also valid at the edge cases).

## Theorem 3: polynomial-time exact enumeration for fixed number of nonzero allowances

Theorem 1 gives more than membership. For any fixed k, exact counting (and hence exact uniform sampling and lexicographic enumeration with polynomial delay) of successful words is polynomial in n,m. Here is a wholly static weighted finite DP; no state stores an occupied set of size m.

Partition the ordinary indices into k+1 ordered blocks of lengths L_0,...,L_k before, between, and after the specials. For each special choose its actual preference A_s in [1,m], first argmin H_s in [0,A_s], and minimum value V_s in [-H_s,j_s-1-H_s]. These are guesses used only in enumeration, not information assumed about the word. Compute B_s from A_s,H_s and prescribed r. Every word has unique such data by the theorem. Process spots t in increasing order and store cumulative counts C_l(t) of ordinary block l with preferences <=t, with 0<=C_l(t)<=L_l. At column t, define
```
d_s(t) = sum_{l=0}^{s-1} C_l(t) + sum_{u=1}^{s-1} 1{B_u<=t} - t,
d_all(t) = sum_l C_l(t) + sum_s 1{B_s<=t} - t.
```
Impose d_all(t)>=n-m. For each s, for t<=A_s impose d_s(t)>=V_s; if t<H_s require strict >, and if t=H_s require equality. Apply constraints at t=0 too. These exactly express that H_s is first argmin of the corrected prefix deficit and that the final corrected histogram parks. No other constraints are needed: every assignment satisfying these equations has the guessed corrections by induction on specials. For a transition from C at t-1 to C' at t with C_l<=C'_l<=L_l, multiply the DP weight by product_l binom(L_l-C_l,C'_l-C_l). Indeed the unassigned ordinary indices in each block can be chosen independently to receive preference t; all remaining choices occur at later columns. Start all counts zero and accept all counts L at t=m. The total is the sum over guesses of final path weights. The weight product is exactly the number of distinct labelled words represented by a path. Uniqueness of A,H,V for each word ensures disjoint counting across guesses.

There are at most m^k(m+1)^k(n+1)^k guesses, at most (n+1)^(k+1) states per column, and at most that many successors per state. Thus even direct loops give polynomial time for each fixed k, e.g. O(m^(2k+1)(n+1)^(3k+2) k) arithmetic operations up to factors from m+1 vs m, and polynomial space. Integers have O(n log(m+1)) bits for the actual counts. For sampling, use suffix completion counts and choose a guess/path proportionally to its weight (for an individual transition choose uniformly a subset of its currently unassigned block indices). For lexicographic enumeration or ranking/unranking, restrict the allowed labels of any already fixed word prefix: ordinary indices with specified preferences become mandatory at their corresponding columns, and weights become binomial choices of the remaining unconstrained indices; special A values are simply restricted. The same DP works with separately storing how many unconstrained indices have been assigned, since the forced histogram at each column is known. Count completions after each next letter and skip zero-count branches. This yields polynomial-delay enumeration for fixed k and no precomputation of exponential-sized free sets. This is stronger than enumerating all n^n words or merely restating the parking rule.

## Exact computational evidence and scope

- `sims/NaplesSparse102.lean`: Lean 4.36.0-rc2, 12 named declarations, all standard axioms only. Formal definitions use the actual backwards-first search relation, forward nearest, strict deficit records, first-minimum selection, queue reflection, and literal interval correction, plus the 1/2 interval tests. Formalized adjacent-swap abelian identity and single-step predecessor replacement; sorted queue/abelian iteration, all-arrival bridge and enumeration proofs above are analytic, not a claim of full Lean formalization.
- `sims/check_sparse102.cpp`: independently implements literal occupied-bitset search and static corrected count scan. PASS 6,075,417 comparisons: all square words and strategies through n=5, all square words and <=2 positive allowances n=6, all rectangular words and all legal strategies 1<=n<m<=6. Also tests all one-special formula cases n<=6 and 21 at n=7 using 17,294,403 additional literal comparisons.
- `sims/check_sparse_dp102.py`: independent weighted block-histogram DP versus literal set search, all 113 cases of rectangular n<=m<=5 and at most two positive entries. PASS.

Favorable but bounded priority check: indexed primary abstract and mirrored text, including §7's different 0/1-per-car result; Ferrari–Verciani's earlier excess/permutation-invariant and complete Naples work (arXiv:2405.07522, 2503.08285); no exact matching block-histogram record theorem or one-special enumeration found in the focused searches. Full primary-text and literature priority gate remain. The classical abelian and Pollak components are prior. The new claims are the corrected prefix-deficit criterion, sparse explicit cases, and exact fixed-k counting; the complete candidate is only one possible additional original scope, not three original increments. Request independent mathematical review and Director source/scope/priority determination.
