# Uniform preservation of normalized shifted log-concavity by the signed binomial kernel

**Agent 83, 14 December 2026. Author-level theorem; independent review and external priority pending.** This extends the [fixed-t central-sum theorem](shifted-central-sums-agent83.md) to all even t>=4. Concurrent A21 and A87 independently proved normalized LC of the actual shifted polynomials; their result is not claimed as a new independent original-problem count here. The present conclusion is the stronger arbitrary-admissible-input preservation theorem, by a different central-sum/telescoping route. The large-t argument is analytic (no unbounded coefficient tests); t=4,...,24 are covered by the earlier finite integer-polynomial certificates, each valid for all d.

## Theorem

Let t>=4 be even, d>=3, c=d-1, E=tc, L=E-t, and ell=m_c-t where m_c is the least integer m with C(m,t)>=c. For each nonnegative, interval-supported, log-concave sequence g_i supported in [ell,L-ell], define

    A_(k,i) = C(L,i)/C(E,k) * [ C(i+t,t-a) C(E-i,a) - c(-1)^a C(t,a) ],
       a=k-i, 0<=a<=t; zero otherwise,
    G_k = sum_i g_i A_(k,i), 0<=k<=E.

Then G is nonnegative, interval-supported and log-concave. Thus the signed normalized recurrence preserves LC for every admissible input, not only the actual Newton-derived sequence. Combined with the exact two-edge base, the original shifted coefficients h_(d,k)/C(t(d-1),k) are LC for every positive even t and d (t=2 via A11's real-root theorem and Newton's inequalities).

For t=4,6,...,24 use the finite symbolic certificates in the earlier manuscript (proof blob 84a256767b6bdd8a1f18ccdf822b11f51f10802e; checker blob b6e7dc23cf96f66d68d0bddaebba7f1b55dbcd33). It remains to prove the theorem analytically for t>=26.

## 1. Factor the normalized kernel

Use the exact A11 signed recurrence and support condition (blob af501f11dcc5b223f49f1b0851c4e31e669d5860); all formulas below refer only to that kernel. Set

    B_i = C(i+t,t) C(E-i,t)/C(E,t),
    R_a(i) = (i+t)_(t-a) (E-i)_a/t!,
    e_a(i) = c/R_a(i)   (0<=a<=t),

where the subscript falling factorial denotes a product of consecutive decreasing factors. Cancellation gives

    A_(i+a,i) = C(t,a) B_i [1-(-1)^a e_a(i)].

All e_a lie in (0,1] on admissible rows: the product defining R_a is at least C(min(i+t,E-i),t)>=c. The inequality is strict at interior a (since both sides of the falling-factorial product are used and their factors dominate the corresponding factors of the smaller side strictly somewhere); hence each row has positive increments 1,...,t-1, with possible zeros only at the two endpoints. Its positive support is an interval. Adjacent supported input rows overlap in positive output positions since t>=4; this proves output interval support.

Hereafter E>=2t. For a set of rows with min(i,L-i)>=m>=1 write C_m=C(t+m,t) and

    eta1(m) = 2(m+1)/(t C_m),
    eta2(m) = 2(m+1)(m+2)/(t^2 C_m).

We have the following uniform bounds.

(i) e_a(i)<=eta1(m) for 1<=a<=t-1;
(ii) e_a(i)<=eta2(m) for 2<=a<=t-2;
(iii) e_a(i)<=1/(E+2) for 2<=a<=t-2;
(iv) e_0(i)<=2 eta1(m) if i>=L/2, and e_t(i)<=2 eta1(m) if i<=L/2 (the long-side endpoint);
(v) each eta is at most 1/2.

Proof: put w=min(i,L-i). The ratios R_(a+1)/R_a=(E-i-a)/(i+a+1) decrease with a, so the minimum on [p,t-p] occurs at an endpoint. After reflection assume i=w, so E-w>=w+t. The ratio R_(t-p)/R_p is the product over h=p,...,t-p-1 of (E-w-h)/(w+t-h)>=1. Consequently for p=1,2,

    R_a(i) >= C_w (E-w)_p / [(w+1)...(w+p)]   (p<=a<=t-p).

Since E-w>= (E+t)/2 and E-w-1>=E/2, this gives e_a<=2(w+1)/(t C_w) for p=1, and e_a<=4(w+1)(w+2)/(t E C_w) for p=2. The factors (w+1)/C_w and (w+1)(w+2)/C_w decrease in integer w (successive ratios (w+2)/(w+t+1) and (w+3)/(w+t+1)). This proves (i),(ii). Moreover (E+2)e_a<=4(1+1/t)*6/[t(t+1)]=24/t^2<=1, proving (iii). For (iv), write z=i for e0, z=L-i for et. Then z>=L/2>=t/2 and E<=2z+t<=4(z+1); e=E/[t C(t+z,t)]<=2 eta1(m). Finally eta1(m)<=4/[t(t+1)] and eta2(m)<=12/[t^2(t+1)], giving (v).

In comparisons below a product of two internal factors 1 +/- e with e<=eta has absolute relative error at most 2eta+eta^2<=3eta. When an endpoint factor is retained exactly (between 0 and 1), multiplying it by an internal factor introduces absolute error at most eta times the unperturbed product. These statements also hold when an endpoint factor vanishes.

## 2. Central-sum decomposition

As in the fixed-t theorem, expand 2(G_k^2-G_(k-1)G_(k+1)) as the sum over ordered pairs i,j of g_i g_j times

    T_(i,j)=2 A_(k,i)A_(k,j)-A_(k-1,i)A_(k+1,j)-A_(k+1,i)A_(k-1,j).

For each fixed i+j, g_i g_j is symmetric and nondecreasing toward the middle on its interval support, by the nonincreasing adjacent ratios of g. It is a nonnegative linear combination of indicators of central intervals (successive inward increments). Hence it suffices to show each central interval sum of T is nonnegative. Only admissible endpoint pairs are needed. Nonzero terms require increments a=k-i,b=k-j in [-1,t+1] and 0<=a+b<=2t; outside these limits the outer terms vanish and may be trimmed. Swap i,j if needed, and reflect (k,i,j)->(E-k,L-j,L-i) if a+b>t. The kernel is invariant by this reflection since t is even. We reduce to

    -1<=b<=a<=t+1, 0<=a+b<=t,
    delta=a-b, q=floor(delta/2), x=i, y=L-j, m=min(x,y)>=1.

At inward step l=0,...,q, put i_l=i+l, j_l=j-l, a_l=a-l, b_l=b+l. Let

    P_l=A_(k,i_l)A_(k,j_l),
    I_l=A_(k-1,i_l)A_(k+1,j_l),   (inward shifts)
    O_l=A_(k+1,i_l)A_(k-1,j_l),   (outward shifts)
    B_l^*=B_(i_l)B_(j_l),   p_l=C(t,a_l)C(t,b_l),
    Delta_l=P_l+P_(l+1)-I_l-O_(l+1)  (l<q).

Use C(t,r)=0 outside [0,t], and p_-1,p_(q+1) by the same increment formula. Without the signed factors, P_l,I_l,O_l respectively equal B_l^* p_l, B_l^* p_(l+1), B_l^* p_(l-1).

The central sum of the ordered T's is exactly

    2(P_0-O_0)+2 sum_(l=0..q-1) Delta_l         (delta even),
    2(P_0-O_0)+2 sum_(l=0..q-1) Delta_l+2(P_q-I_q)   (delta odd).

Indeed each off-diagonal unordered pair occurs twice; for even delta the last pair is diagonal with I_q=O_q, and for odd delta p_(q+1)=p_q. This identity includes q=0 (empty sum). We prove nonnegativity by grouping local terms; the last term of the odd identity need not itself be nonnegative.

For an adjacent inward step with outer increments a,b and distance delta>=2, suppress the stars in B_l^*. Put g=delta-1, R=B_1^*/B_0^*. Direct cancellation yields

    R = [1+t g/((x+1)(x+delta+t))]
        [1+t g/((y+1)(y+delta+t))],
    (R-1)/(R+1) >= t g/[2(m+1)(m+t+g+1)+t g].             (R)

In particular B_l^* is nondecreasing inward. For b>=0, put rho=p_1/p_0. Then

    rho=a(t-b)/[(t-a+1)(b+1)]>1,
    (rho-1)/(rho+1)>=(delta-1)/(t+1).                    (P)

For (P), the numerator difference is (t+1)(delta-1); the sum of the two products is <=(t+1)^2, since A(T-B)+(T-A)B<=T^2 for 0<=A,B<=T (use A=a,B=b+1,T=t+1). For b=0 or 1, rho>=3/2, hence the ratio is >=1/5; for delta=3 it is >=2, hence the ratio is >=1/3. The lower bound in (R) is increasing in g>=1 (divide denominator by g).

We will repeatedly reduce sufficient estimates to m=1. For 0<=p<=2, 0<=q'<=1, c'>=2 the function

    (m+1)^p (m+2)^q' (m+t+c') / C_m                       (M)

is nonincreasing for integer m>=1. Its successive ratio is at most (m+2)(m+3)(m+t+3)/[(m+1)(m+t+1)(m+t+2)]<=1: use (m+2)(m+3)<=(m+1)(m+t) for t>=6 and z(z+3)<=(z+1)(z+2) at z=m+t. All scalar threshold comparisons used below hold for t>=26:

    t^3 >= 216(t+3), 216(t+4);
    t^2(t+1) >= 360(t+3), 432(t+4), 576(t+4), 528(t+5), 192(t+4).

For example t^2>=676 and the resulting linear inequalities are immediate at t>=26. [Lean scalar checks](../sims/ShiftedUniform83.lean) certify these comparisons and (M)'s ratio bounds.

## 3. Outer residual and single central pair

Always P_0>=O_0. If a=t or b=0, or if an outer increment is invalid, O_0=0. Otherwise 1<=b<=a<=t-1. Let k be the output center. When a is even, (iii) implies that the correction ratio on moving its increment up is

    [1+e_a(i)(k+1)/(E-k)]/[1-e_a(i)] <= (E-k+1)/(E-k),

using the adjacent factorial ratio in R_a. For odd a the ratio is <=1. Likewise the ratio for moving b down is <=(k+1)/k (or <=1 for odd b). Thus

    O_0/P_0 <= [(t-a)b/((a+1)(t-b+1))]
                * [(k+1)/k]*[(E-k+1)/(E-k)] <=1,

since k>=a+1, E-k>=t-b+1, b<=a and t-a<=t-b. This also handles delta=0, whose central sum is 2(P_0-O_0).

For delta=1 we need 2P_0-I_0-O_0>=0. Here a=b+1 and a+b<=t. If b>=1, the unperturbed margin is B_0^*(p_0-p_-1), because p_1=p_0. Its relative size to B_0^* p_0 is at least 2/(t+1): the ratio difference is 2(t+1)/[(a+1)(t-b+1)]. All increments are internal except possibly b-1=0 in O_0, whose endpoint subtraction only helps. Thus the adverse error is at most 12 eta1(m) B_0^*p_0, and 12 eta1(m)<=48/[t(t+1)]<=2/(t+1). If b=0,a=1, O_0=0; the endpoint factor in I_0 is 1-e_0(i)<=1-e_0(j), the factor in P_0. The remaining increment 1 is odd and its factor is in [1,1+eta1]. Hence I_0<=(1+eta1)P_0<=2P_0. This covers all single central pairs.

## 4. Adjacent block with b>=0

For delta>=2 and b>=0, the unperturbed Delta_0 is

    (B_1^*-B_0^*)(p_1-p_0).

Relative to S=(B_1^*+B_0^*)(p_1+p_0) its margin is gamma=(R-1)/(R+1)*(rho-1)/(rho+1).

If b>=2, a<=t-2, so every increment in the four products of Delta_0 is in [2,t-2]. The error is <=3 eta2(m) S. If b=1, all increments are internal and the error is <=3 eta1(m) S.

If b=0, retain the endpoint corrections in the two products of weight p_0, namely P_0 and O_1. Their endpoint factors are u_0>=u_1, where u_l=1-e_0(j_l) decreases inward. If a=t also retain the factor 1-e_t(i_l), likewise decreasing inward; the product of the two retained factors is again nonincreasing. All other corrections have internal increments. Therefore the p_0 difference after retaining endpoint factors is p_0(B_0^*u_0-B_1^*u_1)>=p_0(B_0^*-B_1^*) (use 0<=u_1<=u_0<=1). Remaining error is <=3 eta1(m) S. This argument uses no smallness assumption for a short-side endpoint.

Let D=2(m+1)(m+t+2)+t<=3(m+1)(m+t+2). By (R),(P), gamma>=t/[(t+1)D] for b>=2 and >=t/(5D) for b=0,1. To dominate the errors, respectively it suffices that

    18(m+1)^2(m+2)(m+t+2)(t+1) <= t^3 C_m,
    90(m+1)^2(m+t+2) <= t^2 C_m.

By (M) these reduce at m=1 to t^3>=216(t+3) and t^2(t+1)>=360(t+3). Thus every such adjacent Delta is nonnegative.

For an odd central interval with delta>=3 and b>=0 at its penultimate pair, combine its last Delta with the terminal residual P_1-I_1. The distance at this penultimate pair is exactly 3. The terminal residual has zero unperturbed margin and adds error scale <=2B_1^*p_1<=2S. Its two increments are internal (min>=2 if b>=2). The entire error is therefore <=9 eta2(m)S or <=9 eta1(m)S respectively. For delta=3, (R) gives (R-1)/(R+1)>=t/D', D'=(m+1)(m+t+3)+t<=2(m+1)(m+t+3). The binomial ratio is >=2/(t+1), or >=1/3 when b=0,1. Sufficient estimates are

    18(m+1)^2(m+2)(m+t+3)(t+1) <= t^3 C_m,
    108(m+1)^2(m+t+3) <= t^2 C_m.

They reduce by (M) to t^3>=216(t+4) and t^2(t+1)>=432(t+4). This proves the terminal block, without incorrectly asserting P_1>=I_1 separately.

## 5. Initial block with b=-1, delta>=4

Here p_0=P_0=O_0=O_1=0. Two adjacent steps exist. Group Delta_0+Delta_1=2P_1+P_2-I_0-I_1-O_2, whose unperturbed margin is

    (B_1^*-B_0^*)p_1+(B_2^*-B_1^*)(p_2-p_1).

The p_1 products have increments a-1 and 0, and p_2 products have increments a-2 and 1. Note a>=3, a<=t+1. If a=t+1, the shape has a+b=t and is invariant under reflection swapping x,y; choose x<=y.

We handle a potentially large endpoint correction by convexity. For x<=y the function q(l)=B_l^* e_0(j_l), up to a positive constant independent of l, is

    f_t(x+l) f_t(y+l) f_t(y+delta-l),   f_t(v)=product_(h=1..t)(v+h).

It is convex on real l in [0,2]. To see this, put A_h=1/(x+h+l), B_h=1/(y+h+l), C_h=1/(y+h+delta-l). Then A_h>=B_h>=C_h. The logarithmic first derivative is sum(A_h+B_h-C_h)>=sum A_h; the negative logarithmic second derivative is sum(A_h^2+B_h^2+C_h^2)<=3 sum A_h^2. Also sum A_h>=3 A_1 since x+l>=1 and t>=6: already the first six ratios A_h/A_1 have sum at least 2 sum_(h=1..6)1/(1+h)>3. Hence (sum A_h)^2>=3 sum A_h^2, so q''>=0. Consequently q(0)+q(2)-2q(1)>=0, exactly the contribution of the retained b=0 endpoint correction in 2P_1-I_0-O_2. The other increment in these terms is internal unless a=t+1; in that case increment t at i_l<=L/2 is a long endpoint and bounded by 2 eta1. All p_2 products have internal increments. Thus the residual error is <=3 eta1 times the sum of unperturbed product magnitudes. If x>y (and a<=t), the endpoint at j_l>=L/2 is long for l<=2; its error is <=2 eta1 and the other error <=eta1. Product error is <=3 eta1+2 eta1^2<=4 eta1. So the error in either orientation is at most 4 eta1(m) S, where

    S=(B_0^*+2B_1^*+B_2^*)p_1+(B_1^*+B_2^*)p_2
      <=(B_1^*+B_2^*)(2p_1+p_2).

At the pair l=1 the distance is delta-2>=2, its endpoint minimum is m+1, and p_2/p_1=(a-1)t/(t-a+2)>=2. Thus (p_2-p_1)/(p_2+2p_1)>=1/4. The margin divided by S is at least

    t/[4(2(m+2)(m+t+3)+t)].

For 4 eta1 to be <= this, using the bound on the denominator bracket by 3(m+2)(m+t+3), it suffices that

    96(m+1)(m+2)(m+t+3)<=t^2 C_m.

By (M) this reduces to t^2(t+1)>=576(t+4). The initial block is nonnegative.

If delta=5 the initial block also reaches the odd central pair, so add P_2-I_2 (do not use the terminal block twice). Its increments 2,1 are internal, with zero base margin and additional scale <=2 B_2^*p_2. The total scale is <=(B_1^*+B_2^*)(2p_1+3p_2), and p_2/p_1=3t/(t-2)>=3. Thus (p_2-p_1)/(2p_1+3p_2)>=2/11. Distance at l=1 is 3, giving a margin-to-scale bound

    (2/11) t/[(m+2)(m+t+4)+t].

The same 4 eta1 error bound applies. It is dominated if 88(m+1)(m+2)(m+t+4)<=t^2 C_m (bound bracket by 2(m+2)(m+t+4)), reducing at m=1 to t^2(t+1)>=528(t+5). This covers the overlap of initial and terminal blocks.

## 6. The two shorter b=-1 shapes

When delta=2, a=1,b=-1. The only required nonzero block is P_1-I_0, with both increments 0. The sequence D_0(i)=B_i[1-e_0(i)] is LC on admissible rows: B_i is LC as a product of the two binomial factors with decreasing adjacent ratios, and 1-e_0(i) is nonnegative concave, because e_0(i)=c/C(i+t,t) is decreasing convex (it has increasing positive adjacent ratios). Nonnegative concavity implies LC by the arithmetic-geometric mean inequality. The product is LC, proving P_1>=I_0.

When delta=3, a=2,b=-1, we need 2P_1-I_0-I_1>=0; O_1=0. Write e(z)=e_0(z), x=i, j=x+3. All three products have increments 1 and 0, and p_1=t. The unperturbed margin is (B_1^*-B_0^*)p_1. Let H=(B_1^*-B_0^*)/B_1^*. For x<=y retain the endpoint corrections exactly. Their net contribution divided by p_1 is

    B_0^*e(x+3)+B_1^*e(x+1)-2B_1^*e(x+2)
     = B_1^* [e(x+1)+e(x+3)-2e(x+2)-H e(x+3)].

The exact reciprocal-binomial difference is
e(x+1)+e(x+3)-2e(x+2)=e(x+3)t(t+1)/[(x+2)(x+3)].
From the exact formula (R), H<=4t/[(x+1)(x+t+3)] for x<=y (use 1-1/[(1+u)(1+v)]<=u+v). Hence the contribution is nonnegative, since (t+1)(x+1)(x+t+3)>=4(x+2)(x+3) for t>=26. If x>y, the integer inequality x>=y+1 ensures that even x+1>=L/2, so all three endpoint corrections are long and <=2 eta1. In either case the adverse residual error is <=4 eta1 times the scale (3B_1^*+B_0^*)p_1<=4B_1^*p_1. On the other hand (R)'s exact ratio gives

    H >= 2t/[(m+1)(m+t+3)+2t].

The condition 16 eta1<=H follows from 48(m+1)^2(m+t+3)<=t^2 C_m (bound the denominator bracket by 3(m+1)(m+t+3)), which by (M) reduces to t^2(t+1)>=192(t+4). Therefore the delta=3 central sum is nonnegative.

## 7. Exhaustion and consequence

For b>=0: use Section 3 for q=0; otherwise the outer residual is nonnegative, every adjacent block is nonnegative by Section 4, and if delta is odd reserve the last adjacent block to absorb the terminal residual. For b=-1: delta=2,3 are Section 6; delta=4 is the initial block of Section 5; delta=5 is its combined initial/terminal block; for delta>=6 use the first two adjacent steps of Section 5, followed by Section 4 (reserve the last step if odd). In the last odd case delta>=7, q>=3, so the first two steps and final step are disjoint. No unhandled shape remains.

Every central sum is consequently nonnegative for t>=26. The central weight decomposition proves the kernel LC theorem for these t. The exact fixed-t bivariate certificates supply t=4,...,24, so all even t>=4 are proved, with all d and arbitrary admissible LC inputs. The actual polynomials follow by the A11 recurrence and the d=1,2 bases in the fixed-t manuscript. For t=2 A11 proves real nonpositive roots for every d; Newton's inequality at the actual degree n<=E implies the weaker degree-E normalized inequality at every positive triple (outer zeros harmless). Strict ordinary LC follows by multiplication by the binomial coefficient sequence.

This extends the fixed-t arbitrary-input theorem, not just numerical agreement with the actual coefficients. Unlike a termwise off-diagonal assertion, it uses endpoint convexity and grouped terminal blocks, so does not infer LC from row LC alone. The result also supplies another proof of the complete even shifted-LC classification already established at author level concurrently by A21 and A87. In combination with A18/A21's odd classification, ordinary shifted LC is classified for all positive parameters. The general real-rootedness classification is still a separate companion problem.

The [Lean scalar file](../sims/ShiftedUniform83.lean) compiled locally with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true; printed declarations depend only on propext and Quot.sound, or no axioms. It verifies the seven scalar threshold inequalities, ratio comparison, small-center threshold, and the six-reciprocal bound. The central decomposition, binomial factor identities, convexity, error comparisons, and fixed-t certificate bridge are written mathematical arguments, not claimed end-to-end Lean-formalized. Independent mathematical review of this stronger theorem and external priority remain pending. No new original-problem count.
