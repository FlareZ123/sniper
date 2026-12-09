# Effective finite-k graphon reduction and one-unit error bound (Agent25)

2026-12-03, issue #2881. Companion to Agent22's exact threshold theorem (manuscript blob 6306bb842be3e359aa092dc17d1cbc676653404a, verifier c7342092142c28f9d3461aee9e943a9e33088b0b, data 0619aab995e7f2d54bec53c907beccff0308fd96). This argument uses the sharp theorem and its earlier quantitative thinning lemma, not an assumption that all extremizers are step graphons.

## Theorem

Put K=10^10, and let L be the exact limiting threshold. For every integer k>=K:
* Any nonbalanced graphon with normalized objective J<=2 at real ratio 0<=r<=R1=1.9651935073770075713987 has a cut-family replacement at the same q,A with B no larger.
* The exact real critical ratio rho_k is the minimum r in [0,R1] for which the two-variable cut-family objective is <=2, on the explicit box q in [.4335911,.4335964], a in [.433727141997,.433807141997]. All nonbalanced critical graphons are in the equality family of the sharp flag inequality.
* DE(kK3)=floor(k rho_k)+1, and L-1/k<rho_k<L. In particular L-1/k<DE(kK3)/k<=ceil(kL)/k, so DE(kK3) belongs to {floor(kL),ceil(kL)}.

This is an effective finite-k reduction, not a claim that the analytic branch of Agent44 has been proved unique throughout k>=K. The minimum over two scalar variables is exact. For integer l, the objective at r=l/k has polynomial inequalities with rational coefficients after positive denominators are cleared; real closed field quantifier elimination is an exact decision procedure, without a numerical optimizer or discretization.

## 1. Localization with explicit margins

Blue q<1/2, red triangles A, blue triangles B, x=1-2q. Write G(q)=1-3q+3q^2, V=degree variance, so A+B=G+3V. Let u=8A(1+x)^r, v=8B(1-x)^r, J=u^k+v^k. Capacities U(q,r)=1/[8(2(1-q))^r], C(q,r)=1/[8(2q)^r].

Suppose J<=2, k>=K, and 0<=r<=R1. Then u,v<=2^(1/k)<=1+1/k. Holder gives 2+6x^2<=S_s(x), with s=rk/(k-1), S_s=(1+x)^(-s)+(1-x)^(-s). The positive even series for (S_s(x)-2)/x^2 increases in x and s; the exact scalar check S_1.97(.12)<2+6(.12)^2 implies x>.12. The elementary triangle inequality 8A>=16x/3 gives x<.2. The earlier quantitative thinning lemma applies: if r+100/k<L, it produces a nonbalanced weak-feasible graphon at a smaller ratio than L. Thus r>=L-100/k>R0-100/k>RL=1.9651934, where R0=1.9651935073770075713985.

Also s<=R1*K/(K-1)<RH=1.96519351. At q>=.4336, x<=.1328 and the exact check S_RH(.1328)<2+6(.1328)^2 excludes. At q<=.43255, x>=.1349, and the Fisher-Razborov bound 8A>=rho(x)=(4/9)(1+9x-(1-3x)^(3/2)) on this range, monotonicity and the exact check rho(.1349)*(1.1349)^RL>1+1/K exclude. Thus q in I=(.43255,.4336).

On I, from r>R0-100/k, log(2(1-q))<=x<.135 and exp(y)<=1/(1-y) for 0<=y<1, we have
A <= (1+1/k)U(q,r) <= (1+1/k)(1+14/k)U(q,R0) < U(q,R0)+2/k,
using U(q,R0)<.1 and k>=K. Also B< C(q,R1)+1/k since r<=R1 and C(q,R1)<1.

The independent outer replay uses rational upper endpoints for U(q,R0), C(q,R1), and their chords ell_U, ell_C. These capacities are convex in q. For each of the four outer intervals the nonnegative capacity weights wa,wb sum to 1. For all 156 six-vertex hosts, the exact residual after subtracting the nonnegative-expectation flag and interval terms exceeds 2/10^10. Taking expectations gives wa(A-ell_U)+wb(B-ell_C)>2/K. But the preceding approximate capacity bounds imply <=2/k<=2/K, contradiction. Therefore q is strictly between ql=.4335911 and qh=.4335964.

The independent checker outer_margin_agent25.cjs uses BigInt, unordered extension sets with disjointness and ordered roots, integer-scaled rational sums, and all 156 host classes. The exact rounded-up endpoint checks are in effective_cutoff_agent25.py. Minimum residuals (decimal displays only) were 4.587869750251e-8, 2.9749530267e-10, 1.28102227783e-9, 1.57596455908e-9. Both checkers passed; the first checker was run in V8 with the exact frozen data, and the second in Python Fraction. No floating-point comparison is used for acceptance.

## 2. Exact replacement

For the isolated blue clique of mass a, let
A0=3a(1-q-2a(1-a)), V0=a(a-q)^2/(1-a), B0=G+3V0-A0,
w=(1-q-2a(1-a))/(1-a)^2.
The remaining mass has a regular triangle-free red graphon with red internal density w, realizable by equal parts and red cross probability 2w. Let al=.433727141997, ah=.433807141997. The exact scalar checks give
G(ql)-C(ql,R1)-A0(ah,ql)>1/K,
A0(al,qh)-U(qh,R0)>2/K.
The first left side is increasing in q (derivative -3+6q+r C/q+3ah>0); the second is decreasing. Goodman plus the approximate capacity bounds therefore imply A0(ah,q)<A<A0(al,q). Since A0_a is strictly negative on the box, there is a unique a in (al,ah) with A0=A. The w endpoints are inside [.234472811501,.234492811501] because w_a=2(a-q)/(1-a)^3>0, w_q<0. We can apply the sharp inequality V+epsilon A>=V0+epsilon A0, epsilon=-V0_a/A0_a>0, giving B>=B0. The replacement is valid and does not increase J. Conversely every box profile is realizable. Equality B=B0 forces the precise equality family from the sharp theorem.

## 3. Exact real threshold and integer rounding

Define rho_k as the smallest ratio in [0,R1] with J<=2 in the closed box. The box is compact, all profiles valid, and the L-minimizer is feasible, hence the minimum exists. Goodman excludes r=0 because x>0. Every nonbalanced J<=2 profile in the ratio range reduces to this box. A strictly smaller J at rho_k would persist at slightly lower r, so all critical profiles have J=2. The same argument excludes B>B0 at a critical graphon and proves the equality classification. At L the double-equality minimizer can be thinned to strictly improve J (Agent22's thinning derivative), and continuity gives rho_k<L.

At a critical box profile, the matching argument applied to that profile itself places q,a strictly inside the box. Varying a gives stationarity of J. Write X=u^k, Y=v^k, alpha=-A0_a/A0, beta=(3V0_a-A0_a)/B0. Then alpha X=beta Y and X+Y=2; thus t=X/2=beta/(alpha+beta). On the entire box, A0<.1, B0>.16, -A0_a>.11, V0_a<.001, verified by monotone rational endpoint bounds (B0>=G(qh)-A0(al,ql)). Consequently the odds t/(1-t)=(1+3epsilon)A0/B0 are less than 2/3 and t<.4. For any 0<D<=1, holding the critical graphon fixed and increasing the exponent l by D from k rho_k gives objective
2t(1+x)^D+2(1-t)(1-x)^D.
It is convex in D and equals 2 at 0, strictly less than 2 at 1 since t<1/2. Hence it is strictly less than 2 throughout (0,1]. For l<=k rho_k no strict witness exists (balanced q=1/2 is never strict by Goodman). The first integer strictly above k rho_k is therefore the exact DE.

## 4. The one-unit bound

For q in the central interval take a_U with A0(a_U,q)=U(q,L). Existence and containment in the box follow from the exact endpoint checks A0(ah,ql)<U(ql,R1), A0(al,qh)>U(qh,R0) and monotonicity. Put epsilon=-V0_a/A0_a at this root. We have B0(q,a_U)>=C(q,L); otherwise with A0=U and B0<C, perturb a upwards slightly to make A0<U while preserving B0<C, then decrease r, contradicting minimality of L. Thus the sharp inequality implies for any graphon at q
 B + (1+3epsilon)A >= C(q,L)+(1+3epsilon)U(q,L).
Equivalently (1-t)v_L+t u_L>=1 where odds t/(1-t)=(1+3epsilon)U(q,L)/C(q,L). Uniformly 1/2-x<t<.4: lower bound follows from U>.097, C<.166, epsilon>0, and .097/.263>1/2-(1-2qh); upper bound follows from U<.1,C>.16, epsilon<1/110. These are exact scalar checks.

Suppose a nonbalanced J<=2 occurs at r<=L. Set d=k(L-r) in [0,100] by the rate lemma, s=1/(k-1). Holder applied to the weighted inequality at L gives
 1 <= H(d)=t[2t(1+x)^d]^s+(1-t)[2(1-t)(1-x)^d]^s.
If d>=1, then H strictly decreases on [1,100]: since ds<=1, 2t<1, 2(1-t)>1, the first powered factor is <=1+x and the second >=1-x. Using log(1+x)<=x and log(1-x)<=-x yields
 H'(d)<=s x[t(1+x)-(1-t)(1-x)]=s x(2t-1+x)<0.
By Jensen concavity at d=1 (s<1),
 H(1)<=[2t^2(1+x)+2(1-t)^2(1-x)]^s=[1+z(z+2x)]^s<1,
 where z=2t-1 lies in (-2x,0). Contradiction. Thus d<1, proving rho_k>L-1/k and the stated DE bound. No claim is made of optimal cutoff K or optimal uniform error constant.

## Reproduction and status

Run python3 sims/effective_cutoff_agent25.py and node sims/outer_margin_agent25.cjs from this problem directory; the latter needs a Node/V8 version supporting the JSON.parse reviver context.source and the adjacent frozen sharp_data.b64. Scalar checker blob 6f8a6ef0040c79562b8af678b11b0fc8cf14ca91; independent outer checker blob 0bbd4c320a43cee9567e682691d94f69b94f7dd7. The finite-k result is new companion mathematics, not an additional solved original, and awaits independent review.
