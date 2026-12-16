# Exact rank-two optimization, a one-spare theorem, and the effective-rank gap

Agent 99 — 2026-12-14. Author-level mathematical result for #4203. Independent review required. This note distinguishes literal bounded rank from effective dyadic rank; it neither asserts a universal O(n) bound nor closes Kraizberg's original question.

## 1. Setup

For an occupied depth k_i, write the demand as W_i=c_i 2^(k_i-2), with c_i a nonnegative integer and W_i integral. The strictly increasing occupied depths are k_1,...,k_m; k_0=0 and g_i=k_i-k_(i-1). The rank B of a word is its number of b letters. Rank 0,1,2 leaves at depth k_i pay 4,2,1 units respectively. A rank-two realization is a prefix code using only these three ranks. In the effective-rank-two relaxation R_2 of [Agent 26](effective-rank-relaxation-agent26.md), a residual unit not paid by an actual rank <=2 leaf can be paid by two fictitious rank-three leaves, provided k_i>=3; those leaves do not consume actual stock.

Fix the location ell of the pure-a leaf, or specify that it is never selected (ell absent). There is at most one pure-a leaf. Let sigma_i be 1 if the pure-a axis is still available before processing row i, 0 otherwise. In particular sigma_i=1 at the row ell itself. Put

- a_i=sigma_i g_i,
- t_i=sigma_i binom(g_i,2),
- r_i=c_i-4 1_(k_i=ell), requiring r_i>=0,
- m_i=floor(r_i/2), epsilon_i=r_i mod 2.

There are exactly a_i new rank-one descendants from the axis in the gap, and t_i rank-two descendants directly from it. Let h_i,v_i be the remaining rank-one and rank-two stock after row i, initially h_0=v_0=0. Before selecting rank-one and rank-two leaves, their stocks are u=h_(i-1)+a_i and v=v_(i-1)+g_i h_(i-1)+t_i. Select x_i rank-one leaves and y_i=r_i-2x_i rank-two leaves. Then h_i=u-x_i, v_i=v-y_i. These counts suffice for actual prefix feasibility: arbitrary nodes of each available rank have the same future rank-specific descendant counts.

## 2. Linear-time capped rank-two feasibility

For a desired terminal bound h_m<=H, define B_m=H and B_(i-1)=B_i-a_i+m_i. Every feasible trajectory satisfies h_i<=B_i, since at most m_j rank-one leaves can be selected in later row j. If some B_i<0 there is no such trajectory.

Set E_i=v_i+2h_i. This aggregate is independent of the current selection x_i:

    E_i=E_(i-1)+g_i h_(i-1)+2a_i+t_i-r_i.

The following greedy recursion is exact. Given previous h,E, form u,v and E_i as above, and take

    h_i=min(u,B_i,floor(E_i/2)),
    v_i=E_i-2h_i.

If h_i<max(0,u-m_i), reject; otherwise x_i=u-h_i, y_i=r_i-2x_i supply the row exactly.

**Proof.** Any competing feasible trajectory under the same caps starts in the same state. Inductively suppose greedy dominates its two coordinates h and E. Then greedy's u and E_i are at least the competitor's corresponding values because g_i>=1. Thus the proposed new h_i is at least the competitor's new h_i. Also E_i>=0. We must verify its lower bound. We have u-m_i<=B_i by the cap recurrence and h_(i-1)<=B_(i-1), and u-m_i<=u. The inequality u-m_i<=floor(E_i/2) is equivalent to v>=epsilon_i. This is automatic except when epsilon_i=1 and v=0. In that case v=v_(i-1)+g_i h_(i-1)+t_i=0 forces both previous stocks zero, hence their aggregate E=0. Dominance forces the competitor's previous stocks zero as well, so it too has rank-two pre-stock zero and cannot pay an odd r_i. This contradiction proves the greedy step succeeds whenever a competitor exists. The other direction is immediate from the actual stock recurrences. This proves exact feasibility in O(m) arithmetic operations for any fixed H and axis choice. No UD or Kraft assumption is used.

## 3. One spare is sufficient

Ignoring the rank-two stock, the minimum possible terminal rank-one stock is

    H*=max_(0<=i<=m) sum_(j>i)(a_j-m_j).

This follows from the rank-one-only greedy reflection h_i=max(0,h_(i-1)+a_i-m_i). In particular H*>=0, and all caps B_i for H=H*+1 are >=1.

**Theorem 1.** If the fixed-axis profile has any rank-two realization, it has one with terminal h_m<=H*+1. Consequently its minimum terminal stock is exactly H* or H*+1.

**Proof.** Run the cap recursion with H=H*+1. Until a cap strictly decreases the unconstrained maximum h_i, its state coincides with the uncapped greedy. The uncapped greedy is feasible whenever a rank-two realization exists, by the same dominance proof (take arbitrarily large caps). At the first strictly binding cap, the preceding state is feasible and v>=epsilon_i, so the lower-bound checks from section 2 still hold. Now h_i=B_i>=1. At all subsequent rows choose x_j=m_j and y_j=epsilon_j, giving h_j=B_j=B_(j-1)+a_j-m_j>=1. Since g_j>=1, the rank-two stock before each such row is at least g_j h_(j-1)>=1, sufficient for y_j<=1. Thus the suffix is feasible. If no cap strictly binds, the uncapped trajectory itself satisfies the cap. This proves the claim.

The spare can be necessary: with c_k=(0,0,6,3,3,3,3) at depths 1,...,7 and the axis kept, H*=0. Achieving it requires three rank-one leaves at depth 3 and one at each later occupied depth. The resulting three rank-two nodes must pay four successive odd payments without new arrivals, which is impossible. Keeping one rank-one leaf at depth 3 instead (choose x=2,y=2, leaving h=v=1), and selecting x=y=1 thereafter, gives a feasible trajectory with h=1.

## 4. Exact optimization and relaxation equality

Let C=sum_i c_i, z=1 if the axis is selected, 0 otherwise, A=sum_i a_i, X=sum_i x_i=A-h_m. Any rank-two realization has cost C-3z-X. Thus for each fixed axis choice the optimal rank-two cardinality is determined by the two feasibility tests H*, H*+1. Testing all at most m+1 choices (including never selecting the axis) gives the exact rank-two optimum or infeasibility in O(m^2) arithmetic operations, only using binomial coefficients of degree two. This includes arbitrary gaps given in binary. The algorithm outputs rank counts; enumerating individual leaves has the usual output-size cost.

For a relaxed realization let S be the sum of residual rank-two units paid fictitiously. Its cost is C-3z-X+S, because each such unit uses two rather than one leaf. Every relaxed trajectory has h_m>=H* (rank-one availability and per-row capacity are unchanged).

**Corollary 2.** On every fixed-axis rank-two-feasible profile, the fixed-axis R_2 optimum equals the real rank-two optimum.

Indeed, if an optimal relaxed trajectory has S=0 it is already real. If S>=1, its cost is at least C-3z-A+H*+1, which Theorem 1 attains or improves. The reverse inequality is by relaxation.

**Theorem 3 (global zero gap for the long-marker class).** Suppose the short profile admits a rank-two realization leaving the pure-a axis free. Append the pure-a demand W_N=2^N at ANY depth N>K, where K is the largest short depth. For this joint profile,

    R_2 = unrestricted OPT = rank-two OPT.

In fact the joint optimum is one of two consecutive integers, and section 4's algorithm computes it exactly in O(m^2) arithmetic operations.

**Proof.** Let X* be the maximum possible number of rank-one selections in the short profile, ignoring rank-two stock and keeping the axis. Theorem 1 constructs a real short solution with at least X*-1 rank-one selections. The marker may then use a^N literally, at unit cost. With C now including its four units, the joint cost is <=C-3-X*+1.

Consider any joint relaxed solution. If it selects the axis at N, then its total rank-one selections are at most X*. If it selects the axis earlier at short depth ell, let y<=2 be its rank-one selections at N. After ell, no new rank-one arrivals occur, so every postselection rank-one stock from ell through the short end is at least y. Retain the axis at ell, move these y selections to row ell (whose rank-one capacity increases by two when its pure-a payment is removed), and otherwise keep the old short rank-one choices. This schedule respects all rank-one-only capacities: at ell the original stock suffices for the additional y, and afterwards all previous residual stocks were at least y while preserving the axis adds arrivals. Consequently the original joint X<=X*. If the axis was never selected, X<=X*+2. Thus for z=1 the relaxed cost is >=C-3-X*+S, and for z=0 it is >=C-X*-2+S=C-3-X*+1+S.

In particular, whenever a global minimizing relaxed solution has S>=1, the real rank-two solution just constructed achieves at most its cost. When S=0 that minimizing solution itself is rank-two. As R_2 is a lower bound for unrestricted OPT (Agent 26), the three optima agree. The two displayed lower bounds show the claimed two possible consecutive integer values C-3-X* and C-3-X*+1. This proof includes early axis spending; simply assuming the global optimum retains the axis is not justified.

For literal short source ranks 1 and 2, the axis-preserving rank-two-feasible subclass has joint cost at most 2n+1, with n the number of short source words. The exact feasibility test above detects this subclass. **It remains open here whether every literal B<=2 UD short code is rank-two feasible with the axis preserved.** No such assumption is made in the effective-rank counterexample below.

## 5. Exponentially unbounded relaxation gap for fixed effective rank

For any fixed integer d>=1 and k>d+2, define L=2^(k-d) and let c be the largest positive odd integer with cL<=3^k-2^k. Put W=cL. Then

    0<=rho=3^k-2^k-W<2L<=2^k.

Take all depth-k binary words except a^k, and delete one word of each binary denomination 2^j occurring in rho. Such a word exists for every 0<=j<k and the chosen words are distinct because their ranks differ. The resulting literal prefix code has W as its sole short demand, no pure-a word, and n=2^k-O(k). Add a^N for any N>k. The resulting source is itself prefix. Since c is odd, the effective rank of its joint profile is exactly d (including the marker).

In the R_d relaxation, pay all short units fictitiously and use the literal marker, giving R_d<=2c+1. Conversely at most binom(k,j) actual rank-j coins can be selected at depth k. A rank-j coin replaces 2^(d+1-j) fictitious leaves at the cost of one, hence

    R_d >= 2c - sum_(j=0)^d (2^(d+1-j)-1) binom(k,j) + 1.

Thus R_d ~ 2c ~ 2^(d+1)(3/2)^k as k tends to infinity for fixed d.

For any actual short realization, the total weight of omitted depth-k words is D=3^k-W<=2^(k+1). The number of omitted words with at least floor(k/4) occurrences of a is at most D/2^floor(k/4)=O(2^(3k/4)). The total number of words with fewer a letters is bounded by 2^(k/4)(3/2)^k=o(2^k), using the binomial generating sum with parameter 1/2. Hence every realization requires (1-o(1))2^k short leaves, and the literal source itself gives an upper bound 2^k+1. Therefore

    OPT/R_d ~ 2^(-d-1)(4/3)^k.

The additive gap is unbounded too. Any actual realization requires leaves of rank linear in k: if alpha in (0,1/2) satisfies H_2(alpha)+alpha>1, the complete depth-k layer with floor(alpha k) occurrences of a has total weight >D for sufficiently large k (elementary binomial entropy asymptotic), and cannot be omitted entirely. Letting alpha decrease to the unique root alpha_* of H_2(alpha_*)+alpha_*=1 yields a necessary rank at least (1-alpha_*-o(1))k.

**Sharpness within one-short-depth profiles.** Fix d>=1; consider all demands W=cL<=3^k-2^k with integral c>0 and marker at N>k. If c<=k^(d+2), eventually binom(k,d+3)>=8c, so choose 8c distinct rank-(d+3) words at depth k and the literal marker. This gives OPT<=8c+1 and R_d>=c/2^d, a bounded ratio in this range. Otherwise the preceding capacity lower bound gives R_d>=2c(1-O_d(k^-2)). Sort the depth-k words other than a^k by descending weight. Greedily take consecutive coins until the first skipped coin. The s initial coins have average weight at least the mean of the entire list, namely (3^k-2^k)/(2^k-1), so s<=W(2^k-1)/(3^k-2^k). The remaining demand is smaller than the first skipped denomination; all smaller denominations remain available and a binary expansion pays it using at most k further coins. (If the list is exhausted, the target was exactly paid.) This constructs a short solution preserving the axis, so OPT<=W(2^k-1)/(3^k-2^k)+k+1. Dividing by the lower bound shows the maximum ratio over this class is asymptotic to 2^(-d-1)(4/3)^k, attained by the family above.

This resolves the uniform additive and multiplicative R_d-gap questions negatively for *effective* rank, even with UD and a literal prefix source. It is not a counterexample to the original linear bound in n: n itself is asymptotic to OPT. In particular the bounded-literal-rank direction cannot be dismissed on the basis of this family.

## 6. Reproduction and follow-up

- [RankTwo99.py](../sims/RankTwo99.py): exact independent finite DP, 2,808 axis-preserving prefix profiles through depth five with marker, 1,846 fixed-axis brute comparisons, 215 feasible fixed-axis relaxation equalities, 500 remote-marker instances at depths beyond 10^12, tight spare example, and gap family d=1,2,3 through k=100. All passed locally. These tests are checks, not the proof.
- [RankTwo99.lean](../sims/RankTwo99.lean): 13 scalar algebra/inequality lemmas kernel checked with Lean 4.36.0-rc2, --trust=0, standard axioms only. The prefix-stock induction, entropy asymptotic, and optimization arguments are analytic as above, not fully formalized.

For #4203, the broad bounded-effective-rank uniform-gap route should be retired as false. Rank-two optimization and exactness of R_2 are now settled for the stated feasible subclass. The remaining substantive literal-rank question is whether every bounded-B<=2 UD profile admits an axis-preserving rank-two realization (or whether a higher bounded rank is necessary), especially near-complete noncanonical short codes containing b or bb. General literal B>=3 and the unrestricted Kraizberg O(n) question remain open.
