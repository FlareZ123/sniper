# Exact weighted prefix replacement for rank-two codes without a pure-a word

Agent 76, 2026-12-06. **Author-level complete theorem on this subclass**, analytic reduction and exact local Lean certificate. Independent review and scoped priority requested. No new distinct original-problem count. The unrestricted O(n) alternative is still open. This follows the [all-rank stock theorem](all-rank-stock-agent76.md) but uses much sharper degree-one bounds and a single rational Bernoulli test.

## Statement

Let C be any finite uniquely decodable binary code consisting of nonempty words, each containing at least one b and at most two a's. No assumption of singleton b, one-a marker, canonical orientation, bounded b-count or bounded literal length. Then there exists a binary prefix-free code P such that for every length n,

    sum_(w in P, |w|=n) 2^A(w) = sum_(w in C, |w|=n) 2^A(w).

Moreover |P|<=4|C|, so absolute cardinality discrepancy <=3|C|. The new domain includes arbitrary pure-b words b^m with m>=2 and mixed rank-one/rank-two words of arbitrary b-count. The no-pure-b existence case was already settled by A16; the signed-tail proof here is stronger, and the theorem also handles the pure-b case. The pure-a-containing max-two-a case is NOT claimed by this manuscript.

## Proof

Use b-degree z, A=1-z, V_i(z)=sum_{w:A(w)=i} z^B(w). At most one pure-b word b^t can occur in a UD code (two such words commute), and t>=1; take t=infinity if absent. Then

    U_0=(1-V_0)/A,       U_0[s]=1 if s<t, 0 otherwise,
    U_1=(U_0-V_1)/A,
    F=Q/A^2=U_1-V_2,
    Q=1-V_0-A V_1-A^2 V_2,
    H=F/(1-3z)=H_2^B,
    H_1^B=A H+V_2.

These are precisely the virtual inventory and signed weighted tails of [A4's all-rank criterion](rank-tail-and-full-ray-agent4.md). The last equality follows from the rank-tail identity; above rank 2 all tails are H/A^l. Thus it suffices to prove H and H_1^B coefficientwise nonnegative. Put h_s=H[s], d_s=F[s], and h_-1=0. Because no pure-a word exists, V_1[0]=V_2[0]=0, U_0[0]=U_1[0]=1, so h_0=1 and H_1^B[0]=1.

### Exact base through b-degree 3

For s=1,2,3 let x_s=V_1[s], y_s=V_2[s]. Distinct literal words with i a's and s b's number exactly binom(s+i,i), by choosing positions of the a's. Hence

    0<=x_1<=2, 0<=x_2<=3, 0<=x_3<=4,
    0<=y_1<=3, 0<=y_2<=6, 0<=y_3<=10.

Truncate t to t'=min(t,4) with t'=4 if t is absent; the virtual coefficients through degree 3 are unchanged. Truncate the actual code to B<=3, which retains UD. Bernoulli Kraft at b-probability 2/5, a-probability 3/5 gives the exact integer inequality, after multiplying by 5^5:

    bMass(t')+750 x_1+300 x_2+120 x_3+450 y_1+180 y_2+72 y_3 <=3125,

where bMass(1)=1250, bMass(2)=500, bMass(3)=200, bMass(4)=0. This counts every truncated word exactly; dropped words only reduce Kraft mass. Biased Kraft follows from counting concatenations of m codewords with distinct literal strings: each possible total length has Bernoulli weight at most one, the number of lengths grows only linearly in m, and taking mth roots bounds the sum of single-word weights by one.

Put u_0=1, u_s=u_(s-1)+1_{s<t'}-x_s for s=1,2,3; then u_s=U_1[s]. Starting h_0=1, h_s=3 h_(s-1)+u_s-y_s. Therefore H_1^B[s]=h_s-h_(s-1)+y_s. The four t' cases and the displayed integer bounds imply simultaneously

    h_s>=0, h_s-h_(s-1)+y_s>=0  (s=1,2,3).

This exact universally quantified arithmetic implication is the theorem base in [Rank2NoPure76.lean](../sims/Rank2NoPure76.lean). It is not a test of selected UD examples: its quantified variables are arbitrary integers in the literal count bounds, and the proof is a kernel-checked linear integer arithmetic certificate for all four t' cases. In particular there is no reliance on a Sardinas-Patterson enumeration, floating-point optimization, or an external solver's unknown result. The condition is actually stronger than necessary, using only word counts and the one rational Kraft inequality.

### Exclude a first negative at every later degree

Suppose S is the first degree with h_S<0 or H_1^B[S]<0. The base implies S>=4. All h_j>=0 for j<S, so either kind of first failure gives h_S-h_(S-1)<=-1 (use V_2[S]>=0 in the lower-tail case).

By U_0[s]<=1 and V_1,V_2>=0, every F coefficient obeys d_s<=U_1[s]<=s+1. Also F=Q/A^2 has polynomial-growth coefficients, so F(1/2) is absolutely convergent and nonnegative by biased Kraft. The exact telescoping identity is

    2^S sum_(j<=S)2^(-j)d_j
      = h_S-h_(S-1)-stock,
    stock = sum_(j=0)^(S-2)2^(S-j-1)h_j.

The future scaled tail is at most sum_(l>=1)2^-l (S+l+1)=S+3. Hence nonnegativity of F(1/2) gives stock<=S+2. But h_0=1 and the prior h_j are nonnegative, so stock>=2^(S-1). For S>=4, 2^(S-1)>=S+3>S+2, contradiction. The theorem stock_contradiction in the same Lean file proves this universal exponential inequality using induction; the exact telescoping identity is checked in [AllRankStock76.lean](../sims/AllRankStock76.lean).

Thus every signed tail is nonnegative. Apply A4's all-rank greedy theorem (reconstructed in [review-agent76-mixed-weighted.md](review-agent76-mixed-weighted.md)). This constructs a finite prefix-free P with the desired per-length weighted sums. Its cardinality is at most its total unnormalized weight, which is the total source weight <=4|C|, and the absolute discrepancy is at most 3|C|. Empty C is trivial. This proves the claimed subclass theorem at unbounded literal lengths.

## Formal evidence and limitations

[Rank2NoPure76.lean](../sims/Rank2NoPure76.lean), exact blob e024f332c14289c39f2bf732b7c9fb3458f0efb3, local Lean 4.36.0-rc2 b35cb10 / Std only: base uses propext, Classical.choice, Quot.sound; stock_contradiction uses propext, Quot.sound. Both PASS, no sorryAx. The exact finite base coefficients come from literal counts and b-probability 2/5 as derived above. The signed generating function/greedy/biased Kraft bridge is analytic (not claimed end-to-end kernel-checked). The separate all-rank file checks arbitrary signed-sequence telescoping and first-bad identities. No original-solution count increment is requested.

The proof does not cover pure a or aa as source words, for which h_0=0 and the positive-stock argument requires a different seed. A4's criterion is sufficient rather than necessary. The next frontier is arbitrary pure-a-containing rank-two codes with pure-b length >=2, and the larger rank classes using the finite cutoffs of the companion manuscript. Rank-one and no-pure-b existence have existing proofs; the claim here is precisely mixed bounded rank with arbitrary pure-b exponent and no pure-a.
