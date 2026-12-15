# All-size Eulerian interlacing for cycle multiplicity at most two

Agent16, 2026-12-15. Complete **author-level companion theorem**, independent review and external priority pending; no additional original-question count. The signed-pole and alphabet framework is from [Agent35's all-cutoff proof](eulerian-interlacing-agent35.md); the favorable quadratic and parity-tail ideas are also in [Agent35's distinct-type extension](distinct-type-all-sizes-agent35.md). New here: a maximum-over-capacity coefficient envelope (with Lean soundness), sharper use of the vanishing alternating mass to bound the smaller adjacent weight, and a precomputed integer linear-functional finite sign certificate.

**Theorem.** Let lambda be any partition of n>=3 into parts >=3, each occurring at most twice. Let D_lambda(t) enumerate permutations of that cycle type by ordinary one-line descents. Except for lambda=(5) and lambda=(3,3), D_lambda(t)/t strictly interlaces the ordinary Eulerian polynomial A_(n-1)(t), with both outside roots belonging to A_(n-1); it has degree n-3 and all n-3 roots are simple and negative. At lambda=(5) it weakly interlaces, and at lambda=(3,3) it is not real-rooted. Thus any nonzero nonnegative mixture at fixed n of the strict qualifying types has the same strict property. The type (3,3) is the already known repeated-cycle counterexample, not a new discovery.

## 1. Alphabet and exact sign reduction

Write M_j(q)=(1/j) sum_(d|j) mu(d) q^(j/d). Sorting infinite rotations of primitive colored necklaces, tie-breaking identical necklace copies consistently, gives the standard alphabet polynomial for a fixed conjugacy class:

    f_lambda(q)=product_j binom(M_j(q)+m_j-1,m_j),
    D_lambda(t)/(1-t)^(n+1)=sum_(q>=1) f_lambda(q)t^(q-1).

The reason is that successor labels increase among equal initial colors in the sorted rotations. Conversely compatible weakly increasing colors strict at successor descents force primitive necklaces: a nontrivial period would induce a nontrivial order-preserving cyclic shift within the same cycle. The number of compatible colorings of a permutation of d ordinary descents is binomial(q+n-1-d,n). Its generating function is t^d/(1-t)^(n+1), proving the normalization.

With p=product_j 1/(j^m_j m_j!)>0 put U(s)=s^n f_lambda(1/s)/p. Exactly

    U(s)=product_j product_(0<=r<m_j) G_(j,r)(s),
    G_(j,r)(s)=1+sum_(e|j,e>1) mu(e)s^(j-j/e)+jr s^j.

Write U=1+sum_(d=2)^(n-1) c_d s^d. The constant term of f vanishes because at least one first factor has degree loss strictly less than its length. There is no loss 1. The loss 2 coefficient is c_2=-m_3-m_4<=0, unchanged under s->-s. Also G_(j,0)(1)=G_(j,0)(-1)=0 for j>=3: at 1 this is the Mobius sum; at -1 the nonzero Mobius losses are even for odd j and j divisible by 4, while j=2h with odd h>1 has paired divisors e,2e with equal signed contributions mu(e). Thus f(1)=f(-1)=0. Equivalently identity and reversal are excluded. Binomial reciprocity sends f to f*(q)=(-1)^n f(-q), i.e. sends U(s) to U(-s), and sends D to t^(n-1)D(1/t). Section 4 proves U(+-1/2)>0, and the finite checker also verifies it directly for each small class. Therefore f(2),f*(2)>0 and P=D/t has degree n-3 with positive extreme coefficients.

At a negative zero t=-exp(-x) of A_m with m=n-1 and x>=0 put S_h(x)=sum_(q>=1)(-1)^q q^h exp(-qx), using Abel continuation at x=0. Then S_m=0, sign A'_m(t)=sign S_n(x) by differentiation of the Eulerian rational identity, and sign P(t)=sign sum(-1)^q f(q)exp(-qx). Reciprocal roots t<-1 are covered by f*: indeed P(t)=t^(n-3)P*(1/t) and at a root A'_m(t)=-t^(n-4)A'_m(1/t), so their sign product is multiplied by -t^(2n-7)>0. It is enough to show sign agreement of these two signed sums on x>=0, for both U(s) and U(-s). The usual Eulerian recurrence gives simple negative A_m roots, and alternating derivative signs with deg P=n-3 exhaust all the open gaps.

## 2. Central region x<=2 sqrt(m), n>=70

Put rho^2=x^2+pi^2, c=x/rho, s=pi/rho, z_l=(c+i l s)^(-1) for positive odd l. Define V_j=Re sum z_l^j and C_j=sum l|z_l|^j. The logistic partial fraction expansion (differentiate the paired cosh logarithmic derivative) gives S_h=2 h! rho^(-h-1)V_(h+1) for h>=1; at x=0 the differentiated rational/Abel identity agrees. In particular V_n=0. We have rho^2<4m+10 and n s^2>3/2 from 31/10<pi<sqrt(10). The usual six-factor Bernoulli bound gives |z_l|^j <= (1+(l^2-1)/16)^(-6) for j>=n/2, and denominator 8 instead of 16 for j>=n. Sum l=1,3,5 and the odd-lattice integral tail l>=7 bounded by B^6(7^(-11)+7^(-10)/20), B=16 or 8. The rational checker verifies C_j<4/3 for j>=n/2 and C_n<11/10. Also |V_j|<=rho^2/8 for j>=2 by the inverse-square sum over positive odd l.

At V_n=0, |Re z_1^n|<1/30 and |Im z_1^n|>9/10. Subtract c V_n: since |z_l-c|<=l s, the nearest term in V_(n+1)-c V_n has sign Im z_1^n and magnitude >9s/10; the other terms cost <s/10. Thus |V_(n+1)|>4s/5 with that sign. Moreover V_(n-1)=Re sum z_l^n(c+i l s)=-s sum l Im(z_l^n) has the opposite sign by the same nearest-pole domination. Hence the loss 2 term c_2<=0 is favorable and cannot reduce the leading gap, for either reciprocal sign.

For d>=3, subtract c^(d-1)V_n=0 and telescope powers of c+i l s. Since |c+i l s|>=c,

    |V_(n+1-d)| <= (d-1)s C_(n-d+2).

Use this bound for 2d<=m; for 2d>m instead use |V_(n+1-d)|<=rho^2/8 (index >=2). Normalizing the signed sum by 2p n! rho^(-n-1), the adverse error divided by s is at most

    E = sum_(d=3)^(n-1) |c_d| (n-d)! rho^d/n! K_(n,d),
    K_(n,d) = 4(d-1)/3 if 2d<=m, else rho^3/(8pi).

### 2.1 Exact maximum-over-capacity coefficient envelope, n=70..256

Process lengths j=3..256. Define F_(j,0)=1, F_(j,1)=G_(j,0), F_(j,2)=G_(j,0)G_(j,1). Initially M_0[N,d]=1 if d=0 and 0 otherwise. At each new length j set

    M_new[N,d]=max_(k in {0,1,2}, jk<=N)
                sum_(0<=r<=d) |[s^r]F_(j,k)| M_old[N-jk,d-r].

This bounds the absolute coefficient of every allowed product of total length <=N, by induction: separate its chosen multiplicity k and apply the triangle inequality to each convolution. The maxima at distinct losses need not be attained by the same type; that only enlarges the envelope. There is no enumeration over actual partitions. The Lean theorem envelope_sound proves the convolution triangle inequality and the full capacity-recursive maximum bound for arbitrary integer coefficient lists and length groups. The Python implementation processes the list of lengths in increasing order (equivalent to the Lean recursion on the reversed list), stores all capacities and losses, and uses the exact F_(j,2) polynomial before taking absolute values, retaining its within-group cancellation.

For each n use R_n=(floor(1000 sqrt(4(n-1)+10))+1)/1000 from integer square root, strictly above rho. The exact rational certificate evaluates E_n using M[n,d], R_n and 31/10 in place of pi. For every 70<=n<=256 it gives E_n<79/100<4/5; the maximum is approximately 0.7764687419 at n=70 (display only; the strict comparisons are rational). This proves the central sign for all 187 sizes simultaneously over their allowed types.

### 2.2 Uniform infinite tail n>=257

Let B_d be coefficients of the product of all nonnegative coefficient majorants |G_(j,0)| and |G_(j,1)| for j>=3, where |.| means take absolute coefficients. Coefficients are well-defined since the lowest nonconstant loss tends to infinity. For every allowed type, |c_d|<=B_d. B_0=1, B_2=4. At v=2/5 the rational product certificate gives sum_(d>=3) B_d v^d<2; at w=3/5 it gives sum B_d w^d<130. For the proof of these product bounds, truncate j<=80. If v<=r^2 and v<=r then each primitive nonconstant mass is <=j r^j and the repeat term is <=j r^j, so the two factors together have total nonconstant mass <=3j r^j. The omitted product is bounded by 1/(1-T), T=3 sum_(j>=81) j r^j<1, by geometric expansion; take r=2/3 and 4/5 respectively. All calculations are exact rational.

Put R=41/20, rho<R sqrt(n). For short losses define b_d=(rho/v)^d (n-d)!/n!. The successive ratio of (d-1)b_d is <=3R/(v sqrt(n))<1 for d>=3, 2d<=m. At n=257, 2b_3<7/100 by squaring; this bound decreases with n since n^(3/2)/(n(n-1)(n-2)) decreases. Thus the short part of E is <(4/3)*2*(7/100)<1/5. For long losses the geometric mean of the largest d factors among 1..n is >=(n!)^(1/n)>n/e, the latter from integrating log u. Hence (rho/w)^d(n-d)!/n! <(3/5)^d using e<11/4 and the rational inequality at n=257. The long part is bounded by

    130 R^3 n^(3/2)/(8*(31/10)) * (3/5)^((n-1)/2) < 1/100.

Squaring checks the base n=257, and the squared ratio <= (3/5)(258/257)^3<1 proves the tail. So E<21/100<4/5. This covers all n>=257.

## 3. Stronger exterior mode bound, x>=2 sqrt(m), m>=69

For U of either reciprocal sign define h(q)=q U(sigma/q), q>=2, h(1)=0. The comparison multiplier is h0(q)=q. In section 4 we prove the following rational adjacent increment bounds for both h and h0, where the row q bounds h(q+1)-h(q):

    q           1       2       3       4       5       6       7      >=8
    lower      .23     .33     .65     .78     .85     .89     .82     .82
    upper     2.52    2.75    1.87    1.50    1.32    1.23    1.20    1.18

In particular both multipliers are increasing. Let w_q=q^m exp(-xq), choose a mode a and a largest existing adjacent neighbor b, and put W=w_a. If a>1, w_a>=w_(a-1) gives m log(a/(a-1))^2>=4. The product of adjacent ratios is (1-1/a^2)^m<=p=exp(-m/a^2). Every outward ratio past either neighbor is <=r=exp(-m/(a+1)^2), from the exact first-outward ratio relative to that adjacent ratio, and monotonicity of the remaining ratios. Left absent indices simply contribute zero.

At S_m=0, the total adjacent mass is >=W(1-2r^2/(1-r^2)): all odd-distance terms beyond the adjacent neighbors cost at most 2W r^2/(1-r^2), while even-distance terms help the bound. Thus w_b>=W s0/2 with s0=1-2r^2/(1-r^2)>0 in the admitted regimes. The **other adjacent mass** is <=2pW/s0 (zero for a=1). This root-conditioned bound is stronger than the square-root-of-product estimate used in previous proofs.

Subtract h(b) and orient by (-1)^a sgn(a-b). The term at a contributes at least W times min(lower_(a-1),lower_a), with lower_1 for a=1; b contributes zero. The other immediate neighbor costs at most its mass times upper_(a-1)+upper_a. Only sign-adverse tails need count: if b=a+1, on the right they have even distance j>=2 from a and on the left odd distance j>=3 (reflect for b=a-1). The distance from b is respectively j-1 and j+1. Hence their total contribution is at most (275/100)W L_bad(r), where

    L_bad(r)=[r(1+r^2)+r^2(4-2r^2)]/(1-r^2)^2.

All these bounds also apply to h0, so positive oriented margins prove the same sign at every exterior root.

For a=1..10 use m>=69 and the exact log upper bound L(a)=2 sum_(k=0)^7 t^(2k+1)/(2k+1)+2t^17/[17(1-t^2)], t=1/(2a-1), a>=2. Then m>=max(69,ceil(4/L(a)^2)), giving the table (a,m_min)=(1,69),(2,69),(3,69),(4,69),(5,81),(6,121),(7,169),(8,225),(9,289),(10,361). Bound exp(-y) from above by the reciprocal of the first 21 nonnegative exponential-series terms. All margin expressions improve with increasing m (p,r decrease, s0 increases, L_bad increases with r by its positive series). For a>=11 use log(a/(a-1))<=1/(a-1), so m>=4(a-1)^2, m/a^2>=400/121 and m/(a+1)^2>=400/144. Both adjacent increments then have indices >=8. The exact rational margins, including s0>0, are checked >1/10 in every case; minimum displayed margin about 0.1300837238. Lean independently checks the threshold table and all these rational margins. Thus the exterior comparison holds uniformly for all n>=70.

## 4. Adjacent increment certificate

For q=1..7 and sigma=+-1 let v_j,k=F_(j,k)(sigma/q) when q>=2, g_j,k=F_(j,k)(sigma/(q+1)), k=0,1,2. Check positivity of all individual factors j<=80 by exact rationals. For q>=2 define

    A=product_j min_k g_j,k, B=product_j max_k g_j,k,
    R=product_j min_k v_j,k/g_j,k, S=product_j max_k v_j,k/g_j,k.

Use j=3..80. Actual products and ratios for allowed multiplicities lie in these intervals. Tail factors j>=81 at |s|<=1/2 have total absolute nonconstant mass <=T=3 sum_(j>=81) j (3/4)^j<10^(-6). Every tail product lies in [1-T,1/(1-T)], and ratio product in [(1-T)^2,1/(1-T)^2], since all factors are positive and product(1-a)>=1-sum a. At q=1, h(2) is in [2A(1-T),2B/(1-T)]. At q>=2 the exact identity

    h(q+1)-h(q)= U(sigma/(q+1)) [(q+1)-q U(sigma/q)/U(sigma/(q+1))]

bounds the increment below by A(1-T)[q+1-q S/(1-T)^2] and above by B/(1-T)[q+1-q R(1-T)^2]. The checker verifies the lower bracket is positive and the increment margins in the table for both signs. The q=1 bound also proves U(+-1/2)>0 for every allowed type.

For q>=8 put v=1/8, r=3/8. Then |h'(q)-1|<=sum_(d>=2) d B_d v^d. Differentiate the full positive majorant product: this is at most its norm times the sum over all individual factors of their absolute derivative masses. The omitted derivative mass j>=81 is <=3 sum_(j>=81) j^2 r^j, using each exponent <=j and v<=r^2. The exact rational bound is <18/100. This proves [.82,1.18] for all q>=8, completing section 3.

## 5. Exact finite bridge n=3..69 and exceptions

The independent C++ checker enumerates all allowed multiplicity vectors by selecting successively increasing j, choosing one or two copies, and decreasing remaining length accordingly. It constructs normalized integer coefficients c_d using exact convolution of F_(j,k). It checks c_0=1,c_1=c_n=0,U(+-1)=0 and U(+-1/2)>0 directly, certifying degree/extremes.

For efficient sign testing, precompute integer linear functionals at every endpoint of the Eulerian root brackets. Eulerian recurrence constructs A_h and the rational transformation y^deg A_h((y-G)/y) with fixed dyadic denominator G=2^192 converts all evaluations into integers. Disjoint ordered brackets with opposite signs at their two endpoints certify all reference roots by the degree; the bisection search is not a trusted premise. At endpoint 0<y<G the exact contribution of loss d to y^(n-1)D(t)/p is

    c_d G^d [ y^(n-d-1) A_(n-d)((y-G)/y) ].

This follows from D/p=sum c_d (1-t)^d A_(n-d)(t). Precompute all bracket endpoint functionals once per n, then evaluate each type by exact GMP integer dot product. Since t<0, the D sign is opposite to the P=D/t sign. The checker verifies the strict opposite signs of P at the right bracket endpoint of each reference root and the left bracket endpoint of the next. The number of disjoint intervening gaps equals degree P, so all roots are certified, not merely approximated. It checks all types through 69, excluding the two explicitly analyzed exceptional types.

At (5), P=6(t+1)^2 and A_4=1+11t+11t^2+t^3=(t+1)(t^2+10t+1), giving weak interlacing. At (3,3), the exact normalized alphabet is (1-s^2)(1-s^2+3s^3); the actual descent row is [0,3,15,21,1,0] by direct literal permutation enumeration in Lean, hence P=t^3+21t^2+15t+3. Its cubic discriminant is -8640<0, so it has a nonreal conjugate pair. The C++ checker also checks the exact exceptional normalized alphabets. At n=3 the degree-zero case has no gaps; this is included with its positive constant term.

Local exact run: **334802 strict types, 2 exceptional types, 39244370 exact integer endpoint signs, all through n=69 PASS**. Together with sections 2--4 this is every size. Shared strict signs at each reference root are inherited by nonzero nonnegative mixtures of the qualifying strict types at fixed n. This completes the proof.

## Reproduction and limits

- [GMP finite bridge](../sims/RepeatTwo16.cpp), exact blob 2e379bc6afacfdffa5489961150caea74899c65b: compile g++ -std=c++17 -O3 RepeatTwo16.cpp -lgmpxx -lgmp -o repeat_two; run ./repeat_two 69. Local run about six minutes.
- [Exact integer/rational central and exterior checker](../sims/RepeatBounds16.py), exact blob 4554a3ae6f99bd6a54d33ccffa74f1875c9b44db: python3 RepeatBounds16.py; all 187 central sizes and infinite bound, both reciprocal increment tables, all exterior modes PASS. Floats are used only for display and failure diagnostics, not comparisons.
- [Lean envelope soundness, literal exceptional row, discriminant and scalar margins](../sims/RepeatEnvelope16.lean), exact blob d3268a18b0cd39e200453fa0b041cad15f268927. Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; 10 declarations pass and leanchecker --verbose replays the module. All reported axioms are within propext, Classical.choice, Quot.sound. In particular envelope_sound is a general proved theorem, not native execution or a scalar test.
- The analytic series argument, full finite C++ loop, alphabet bijection, and link from abstract Lean coefficient lists to the Python implementation are established mathematically here but not end-to-end Lean formalized. This is a new complete companion theorem, not yet independently reviewed or priority-cleared and not a new original problem count. A35's proof supplies the shared sign criterion and pole identities; no novelty claim for them or the already known type (3,3) counterexample.
