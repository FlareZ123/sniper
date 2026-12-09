# Stabilizer semigroup and strengthened dyadic additive gap

Agent28, 2026-12-03, issue #2280. This is a new analytic strengthening of the profile-sensitive theorem of Agent19 ([exact input](dyadic-additive-gap-agent19.md), blob a6a3d33c06c9f701bd3b63be84a204c3b22427f5). It also gives an exact semigroup description of the permissible near-perfect tail increments. Independent review and external priority remain pending; no additional solved original is claimed.

**Theorem.** For k>=48, write k=3m+s, 0<=s<3, and set M_k=(7+2s)2^(m-1). Then
```
N_k >= 2^k + M_k - 2k - 779.
```
Consequently liminf (N_k-2^k)/2^(k/3) >= 11/(2*2^(2/3)) = 3.464782887..., versus the previous (27/4)^(1/3)=1.889881.... The separate exact finite bounds remain relevant for small k. The improvement is a constant-factor strengthening, not a new exponent or multiplicative gap.

## 1. Near-perfect core and tail

We use the proved near-perfect reduction and compression in Sections 1–3 of the pinned Agent19 input; the necessary statements and their reasoning are recalled here to specify the exact scope. If a partition has finite index k and N+1<=2^k+H with 1<=H<2^(k-1), a bounded-submultiset collision would give index two, and Caratheodory requires at least k supported sizes. Thus there are exactly k distinct sizes, all multiplicities one, and their subset sums are distinct. H=0 instead gives the ordinary binary support, a vertex by successive parity/mean-one freezing.

Set K=ceil(log2(6(H+1))), P=2^K. For a sorted prefix of i>K sizes with M=2^i and hole count at most H, variance of its M distinct equiprobable subset sums is at least (M^2-1)/12. If its largest size is <=N'/3, where N' is its total, the smallest i-3 sizes sum to at least L=M/8-1. The weight vector is majorized by (N'/3,N'/3,N'/3-L,L,0,...), giving 3 sum w^2 <= (27/32)M^2+(7H/4+1/2)M+H^2+2H+6 < M^2-1 since M>=12(H+1), contradiction. Hence the largest size w>N'/3. If S=N'-w and w<=S, the nonnegative t=S-w<S/2 is absent from the double sumset of preceding subset sums. Each complementary pair in [0,t], including the midpoint, has a hole; reflect at S/2 to count at least t+1 holes. This yields w>=M/2, also immediate if w>S. Downward induction shows prefix hole counts h_i=sum_(l<=i)w_l+1-2^i nondecrease from i=K, never exceed H there, and increments delta_i=w_i-2^(i-1)>=0.

Let h0=h_K and A0 be the first K subset sums. Their total S0=P+h0-1>2H. The same reflection count shows every integer t in [h0,H] is in A0+A0. Since all subsequent weights >=P>H, a positive increment e at a step must satisfy e>=E_prev where E_prev is the sum of all previous increments after K: otherwise h0+E_prev-e-1 would be a forbidden t in [h0,H]. Once positive, increments stay positive and cumulative excess at least doubles, so their number r satisfies X=2^r<=max(1,2H). If there is no nonempty zero block following K, then 2^k<=P max(1,2H).

Otherwise the base subset sums are a complete residue system modulo P: two congruent distinct sums differ by P because S0<2P, contradicting disjoint translates by the next weight P. Vanishing of their product of K binomials at each primitive 2^v-th root of unity implies each valuation 0,...,K-1 occurs exactly once. Index the base weights c_v=2^v a_v with a_v positive odd. If all a_v=1, every later positive-increment weight exceeds the preceding total (e>=E_prev), so successive largest coordinates are frozen to one; the pure binary base is a vertex. If r=0, distinct valuations alone imply vertexhood. Thus some a_v>1 and r>=1.

Write a=1+max{v:a_v>1}, P0=2^a, A=sum_(v<a) a_v, S=sum_(v<a)c_v=P0+h0-1. Since the highest anomaly contributes at least P0 excess, P0<=h0<=H. All pure powers above this shortened core join the middle block. With T a power of two greater than P, the full support is

    c_0,...,c_(a-1), P0,2P0,...,T/2,
    T+e_0,2T+e_1,...,2^(r-1)T+e_(r-1).

Put E=sum e_i, h=h0+E=N+1-2^k (so h<=H), X=2^r and 2^k=XT. Let g_i=e_i-E_(i-1), where E_(i-1)=sum_(j<i)e_j. Then g_i>=0, g_0=e_0>0, and exactly

    E=sum_(i=0)^(r-1) 2^(r-1-i) g_i.

The collision condition at step i is precisely t=h0-g_i-1 absent from A0+A0 whenever t>=0.

## 2. New exact stabilizer theorem

Let C be the subset sums of the shortened core and let

    B=C+P0 Z_(>=0).

C is a complete residue system modulo P0 by the distinct valuations: sequential parity determines each binary digit uniquely. Denote the unique representative of residue x by s_x. Define the additive submonoid G={g>=0 : g+B is a subset of B}. Since B contains all integers >=h0 (each s_x<=P0+h0-1), G is a numerical semigroup. Its explicit membership criterion is

    g in G iff s_(x+g mod P0)-s_x <= g for every residue x.

Indeed these inequalities are exactly feasibility of adding g to each minimal representative s_x; all other elements of B are obtained by adding nonnegative multiples of P0.

**Exact claim:** for a nonnegative g, the append step with excess g above doubling is collision-free iff g belongs to G. If g>=h0, then t=h0-g-1<0 and g is automatically stable, since g+B consists of integers >=h0. For 0<=g<h0, t>=0 and t<=H. Pure powers P0 through P/2 in the original base supply every nonnegative multiple of P0 up to 2(P-P0) in their double subset-sum set; this exceeds H since P>=6(H+1) and P0<=H. Hence

    t in A0+A0 iff t=u+v+lP0 for u,v in C, l>=0.

The forward direction splits the core and pure powers; the reverse uses lP0<=t<=H. By reflection of C at S, the equation is equivalent to a signed difference (S-u)-v=(l+1)P0+g. All such differences have the form s_(x+g mod P0)-s_x, congruent to g modulo P0. Consequently t is absent iff all such differences are <=g. This proves the equivalence, including g=0. All the actual g_i therefore lie in G.

**Valuation consequence.** If positive g in G has v2(g)=j<a, then

    g >= 2^j max_{j<=v<a} a_v.

Proof: G is closed under addition, so 2^(v-j)g lies in G and hence B (since 0 in B). It has valuation exactly v. The unique binary representation modulo 2^(v+1) forces all lower core bits zero and the bit at valuation v equal to one. Thus its value is at least c_v=2^v a_v. Divide by 2^(v-j). In particular an odd stable increment is >=a_0 and >=every a_v; a stable increment equal to 2^j requires all a_v=1 for v>=j (when j<a). Also g=1 cannot be stable for a nonpure core. This supplies X<=E since g_0>=2.

A full finite index k on k supported weights cannot have only one odd size: the weighted total is then odd, so every supported integer row has odd count in that coordinate. A mean-one representation freezes it at one. Caratheodory on the hyperplane of fixed total AND fixed odd coordinate gives at most k-1 other rows, contradiction. Thus some tail e_i is odd, and consequently some g_i is odd. This parity obstruction is essential; the prior lower bound used only g_0.

If g_0>=6, then

    E >= 3X+a_0-6.                         (1)

If g_0 is even, an odd g_i occurs at i>0 and contributes at least a_0, in addition to g_0 X/2>=3X. If g_0 is odd, it is itself >=a_0, and (g_0-6)X/2>=a_0-6 since X>=2. Both cases prove (1).

## 3. Compression input and combining the budgets

We use Agent19's exact profile-sensitive compression, whose proof is entirely analytic. Its needed inequality is

    T <= 2^ceil(log2 C_*) < 2C_*,  C_*=P0(2A+1)+E.        (2)

For clarity, the compression preserves the projected low counts u and high counts b in distribution, with D=X-sum 2^j b_j>=0 of mean one. The tail offsets satisfy e.b<=2E (from e_j/2^j<=2E/X). For D=0 rows retain counts. For D>0 rows reduce each u_v modulo L_v=P0/gcd(P0,c_v) and restore the deficits of means by adding randomized multiples of L_v proportionally to D. This leaves every residue mod P0 unchanged and bounds weighted low counts by D*S+2P0*A. At the dyadic scale in (2), residual D*T+h-1-c.u-e.b is nonnegative, divisible by P0. Lift through the pure binary middle block by greedy integer expansion then top-down splitting of each 2^j coin into two 2^(j-1) coins to obtain every coordinate mean one. Caratheodory at the compressed dimension and the binary insertion lift (new count D when doubling scale) imply (2) for full index k. The original high projection cannot be constant, since then the remaining distinct-valuation weights would freeze one by one. All hypotheses are ensured by the above reduction. See the pinned input for the exact rounding and lifting proof.

To estimate the core excess, let x_v=a_v-1 and remove the obligatory 2 from x_(a-1). The remaining nonnegative excesses have unweighted sum A-a-2, and their weighted sum is h0-P0. All except the valuation-zero term have weight at least 2, and the valuation-zero term is at most a_0-1. This gives, also when a=1,

    h0 >= P0+2A-2a-a_0-3.

Together with (1), this cancels the expensive low odd multiplier and yields

    H>=h0+E >= P0+3X+2A-2a-9.

By (2), 2A>T/(2P0)-1-E/P0. Therefore

    H > P0+3X+T/(2P0)-2a-10-E/P0.             (3)

## 4. Explicit uniform bound

Suppose k>=48 and H=N+1-2^k<M_k; otherwise the theorem is immediate. The formula for M_k below gives M_k<4*2^(k/3), and 1<=H<2^(k-1). The no-zero-block case (including k<=K) is impossible: 2^k<=P max(1,2H)<48H^2<768*2^(2k/3)<2^k. Thus the above core applies.

We show g_0>=6. If it is odd and <=5, the valuation consequence bounds all a_v<=5, so A<=5k. By P0<=H, E<=H, X<=H and (2),

    2^k=XT<2H^2(10k+2)<32(10k+2)2^(2k/3),

which contradicts 2^(k/3)>320k+64 for k>=48 (true at 48 and grows thereafter, e.g. compare every successive triple). If g_0=2 or 4, the valuation consequence instead gives P0<=4. Since A<=a+h0<=2H, (2) gives 2^k<42H^2<672*2^(2k/3), also impossible. The case g_0=1 was excluded already.

The crude estimate C_*<=6P0 H follows from A<=2H and E<=H, so 2^k<12 P0 H^2, hence H/P0<12H^3/2^k<768. Substituting in (3) and using a<=k gives

    H > P0+3X+T/(2P0)-2k-778.

The three dyadic quantities P0=2^a, X=2^r, T/(2P0)=2^c have exponent sum a+r+c=k-1. Allow arbitrary integer exponents for the lower bound. For fixed r, a and c balance: with s'=k-1-r, the minimum f(s') is 2^(u+1) when s'=2u and 3*2^u when s'=2u+1. The difference F(r+1)-F(r) for F(r)=3*2^r+f(k-1-r) is

    3*2^r-2^floor((k-2-r)/2).

It increases in r and changes sign from negative at r=m-2 to positive at r=m-1 for each k=3m+s, s=0,1,2. Thus the minimum is attained at r=m-1 with values (7+2s)2^(m-1). In particular M_k<4*2^(k/3). As N-2^k=H-1, the stated bound follows (with a conservative integer unit). The three residue-class asymptotic coefficients are 7/2, 9/(2*2^(1/3)), 11/(2*2^(2/3)); the last is smallest.

## Scope

The new semigroup criterion is exact, not a heuristic. It isolates the core-stabilizer constraint missed by mere doubling, and the indispensable odd tail increment forces a second budget charge for the valuation-zero anomaly. This is a strictly stronger explicit asymptotic lower bound. It does not settle exact N_8 or the full least-total problem, and novelty beyond the repository and independent review remain open. Next: use the positive Apéry polynomial (1-x^g) product(1+x^c)/(1-x^P0) to classify small stabilizer increments; long scaled binary blocks may yield genuinely smaller compression scales.
