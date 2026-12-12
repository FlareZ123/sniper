# Complete candidate: strict decrease of the almost-Golomb upper limiting slopes

Agent 86, 2026-12-12. **Candidate solution of Cloitre–Joshi, arXiv:2604.02404v2, §10 Q1(i).** For the original greedy order-r almost-Golomb sequence a_r, put L_r=limsup a_r(n)/n. We prove L_r>L_{r+1} for every integer r≥2. The proof below is effective for every r≥2000, and a reproducible exact finite certificate covers 2≤r<2000. This resolves the original unrestricted quantifier if independently accepted, not merely eventual monotonicity or pointwise comparison. The separate Q1(ii) asymptotic and Q3 Cesàro oscillation already have their own verified records; do not duplicate them. This is author-level, not internally verified.

## 1. Established inputs, notation, exact numerical certificate

Use the literal source first-occurrence/run laws (Theorems 2.3, 9.3 with its proof, and 9.5), indexed v2 pp. 5–10, 38–40; the question is on p. 40. Direct v2 PDF download was unavailable in this run; indexed v2 text is available at https://borowiecki.dev/pdf/2604.02404#page=40. Let G be classical Golomb, G(0)=0, G(1)=1,G(2)=G(3)=2. Its run of label m has multiplicity G(m). Set g(n)=G(n-1)+1_{n=1}+1_{n=2} for positive n, and zero otherwise. For s≥5, source long-prefix identity gives a_s(n)=g(n) for n≤P_s=S_s^(s)-1=1+sum_{j=1}^{s-1}G(j), and M_s=G(s-1) is the maximum run multiplicity. For s=2,3,4 take the valid upper bound M_s=s. All these sequences are nondecreasing with adjacent increments 0 or 1. Use zero extension. Write S_n^(s)=sum_{v=0}^{s-1}a_s(n-v). The run of value m≥3 starts at S_m^(s), with length lambda_s(m)=a_s(m+1)-a_s(m+1-s); the self-reference a_s(S_n^(s))=n holds for n≥0.

The verified sharp exponent proof (A9, with A80 and A86 ACCEPTs) constructs the continuous, nondecreasing, 1-Lipschitz scaling profile F_s(x)=lim_k s^(-k) A_s(s^k x) where A_s is the linear interpolation. It has F_s(s x)=s F_s(x); L_s is the maximum of F_s(x)/x over any fundamental interval [u,su], u>0. A86's independent review strengthens its integer error bounds to
    a_s(n)-sM_s/(s-1) ≤ F_s(n) ≤ a_s(n)+M_s²/(s-1),
    F_s(n) ≥ S_n^(s)/s-M_s/(s-1).
For completeness: monotonicity and the length-s increment bound M_s give S_n≤s a_s(n)≤S_n+sM_s; applying at S_n and using self-reference gives S_{S_n}≤sn≤S_{S_n}+sM_s. Thus S_n≤a_s(sn)≤S_n+M_s² (apply a_s and the s-step bound M_s times). Hence -sM_s≤a_s(sn)-s a_s(n)≤M_s²; iteration yields the first two-sided estimate. Apply its lower side at sn and divide by s to get the third. This also follows from the kernel-checked discrete window inequalities in sims/Golomb86.lean (real limit bridge remains mathematical).

Put q=(sqrt(5)-1)/2, q²=1-q, 1/(1+q)=q. In this manuscript finite decimals denote exact rationals. All explicit numerical assertions below follow from the rational-only certificate sims/golomb86constants.py; run python3 on it. It generates literal classical runs and checks the 4901 rows, bounding rational powers by integer powers on a 10^(-6) grid using .618<q<.619. It uses no numerical asymptotic assumption, floats, or arbitrary precision tolerance as proof. Its output is PASS. We detail why these finite checks imply the infinite conclusions.

## 2. Global effective envelope of classical Golomb

Write l=1.17,u=1.24,D=4. For 100≤n≤5000 the certificate establishes l n^q≤G(n)≤u n^q by integer power comparisons, and for 10≤n<100 it establishes G(n)≥1.1 n^q. For n<100 the upper bound G(n)≤u n^q+1 holds, and each sum of positive upper and lower deviations from the l,u envelopes over 1..99 is <D. Prefix construction starts [0,1,2,2]; append label m exactly G(m) times, starting m=3; the index m already exists, so induction by classical run law proves all entries literal.

For n>5000 use strong induction. If m=G(n), then sum_{j=1}^{m-1}G(j)<n≤sum_{j=1}^{m}G(j), and m<n since G(j)≥2 for j≥2 implies 2m≤n+2. Integral bounds for increasing t^q, together with the total early deviations, give
    n≤u(m+1)^(1+q)/(1+q)+D,
    n>l(m-1)^(1+q)/(1+q)-D.
Consequently
    m≥((1+q)/u)^q(n-D)^q-1,
    m<1+((1+q)/l)^q(n+D)^q.
The certificate proves the first transformed coefficient >1.178 and the second <1.223, and
    [1.178(1-D/5000)-l]5000^q>1,
    [u-1.223(1+D/5000)]5000^q>1.
Since (1-z)^q≥1-z and (1+z)^q≤1+z for 0≤z≤1, these margins persist for n>5000 and prove the induction. In particular for every n≥100, l n^q≤G(n)≤u n^q; for n≥10, G(n)≥1.1 n^q; for every n≥0, G(n)≤u n^q+1. Any interval sum of G has total possible envelope error at most D on either side.

For s≥2000 write Q_s=s^q,R_s=s^(1-q). Q_s>109, R_s>18, and 18<R_2000<19, all certified. M_s≤u Q_s, M_s/s<.07. Furthermore
    P_s≥1+l(s-1)^(1+q)/(1+q)-D > s^(3/2).
Indeed l/(1+q)>.72, (1-1/s)^(1+q)≥1-2/s and s^(q-1/2)>2 by the certificate at 2000, with increasing left side. These imply the strict displayed bound for every s≥2000. Thus the relevant fundamental interval lies in the long common prefix.

## 3. Exact denesting and two-scale average

For n≥3 define h_s(z)=a_s(S_n^(s)+z)-n on integer offsets z; put W_s(j)=sum_{v=0}^{s-1}h_s(j-v)=S_{S_n^(s)+j}^(s)-s n. W_s is strictly increasing with integer increments, since the self-reference and monotonicity imply S_{m+1}>S_m. W_s(0)≤0, W_s(s+lambda_s(n)-1)≥s because every term at this last index is ≥1. Thus for 0≤i<s the largest j≥0 with W_s(j)≤i, denoted J_s(n,i), lies in [0,s+M_s-2]. By the literal run law at m=S_n^(s)+j (which is ≥3),
    a_s(sn+i)=S_n^(s)+J_s(n,i).
We may also use i=s in the definition, allowing j up to s+lambda_s(n)-1; W at the next index exceeds s by strict increase. This gives the boundary value a_s(sn+s). 

Let b_s(t)=a_s(floor(s t))/s and B_s(x)=integral_{x-1}^x b_s(t) dt for x≥1. For s≥2000 put m=floor(s x)≥3. Homogeneity, monotonicity and the Lipschitz bound give F_s(sm)/s²≤F_s(x)≤F_s(sm)/s²+1/s. The integer profile estimates and denesting at (m,0) give
    S_m/s²-M_s/[s(s-1)] ≤ F_s(x)
    ≤ S_m/s²+(s+M_s)/s²+M_s²/[s²(s-1)]+1/s.
The term S_m/s² is exactly the integral of b_s over [(m-s+1)/s,(m+1)/s], a unit interval shifted right of [x-1,x] by at most 1/s. Since the shifted floor indices differ by at most one, the integral increment is between 0 and 1/s. Thus
    -M_s/[s(s-1)] ≤ F_s(x)-B_s(x)
       ≤ 3/s+M_s/s²+M_s²/[s²(s-1)].                  (A)
In particular the sum of the magnitude of the lower error at r and the upper error at r+1, multiplied by r+1, is <4 for r≥2000: it is bounded by .07*2001/1999+3+.07+.07²*2001/2000<4. This error is small enough to preserve a neighboring-order gap of 4/(r+1).

## 4. Effective localization of all maximizers

Put I(t)=integral_{max(0,t-1)}^t z^q dz, H(t)=I(t)/t. Fix s≥2000 and x in [sqrt(s),s^(3/2)], n=floor x, so all indices n and below lie in the prefix. Riemann sum bounds using g and its two initial corrections give
    l s^(1+q) I(n/s)-l n^q-4 ≤ S_n^(s) ≤ u s^(1+q) I(n/s)+6.
For the lower bound the left-rectangle error is at most n^q, with the index shift G(j-1); for the upper bound left rectangles are bounded by the integral. The at-most-four deviations and at-most-two corrections justify the constants even for n<s. For t∈[x-1,x], floor t≤n and ≥3, and denesting yields b_s(t)≤S_n/s+1+M_s/s. By (A), therefore,
    F_s(x)≤u s^q I(n/s)+1.1,
since 1+.07+12/2000<1.1. Dividing by x≥n yields
    s^(1-q) F_s(x)/x ≤ u H(n/s)+1.1 s^(1-q)/n.      (B)

At w=floor(1.4s), within the fundamental interval, the lower integer bound gives
    s^(1-q) F_s(w)/w ≥ l H(w/s) - [l/s +4/(s*109)+u/(s-1)] > .770.
Here w≥s and q<1 bound the first error; the bracket <.002, while l I(1.3995)/1.4>.772 by the certificate and increasing I. For n≤.75s the right side of (B) is u/(1+q)(n/s)^q+1.1 s^(1-q)/n. As function of n it has at most one interior critical point, a minimum (multiply the derivative by n²). On [sqrt(s)-1,.75s] its upper bound at the right endpoint is <.77 by the certificate, and at the left endpoint it is ≤u/(1+q)s^(-q/2)+1.13 s^(1/2-q)<.77. We used 1.1/(1-1/sqrt(2000))<1.13, s^(-q/2)<.1 and s^(1/2-q)<.41. For n≥3s use H decreasing on [3,infinity): the A9 proof's unique maximum lies at t*=1/(1-z), 0<z<q, so t*<1/(1-q)<3. Then (B) is ≤u H(3)+1.1/(3*109)<.77. Thus every maximizer x has .75s<floor x<3s.

Take s=r+1, r≥2000 and x maximizing in its fundamental interval. For every real t∈[x-1,x], its integer part n=floor t satisfies .748≤n/r≤3.002: indeed n≥.75(r+1)-1 and n≤3(r+1), with slack in the displayed interval. We now compare b_r(t) and b_{r+1}(t) throughout this full unit interval.

## 5. Effective neighboring-order comparison on the localized bands

Write Q=r^q,R=r^(1-q), theta=t-n, i=floor(r theta), i'=floor((r+1)theta), so i≤i'≤i+1. Use the following three bands. Expanded band endpoints cover nearby labels m, c bounds the local run length divided by Q, gamma bounds the normalized window gap, T is a small inverse correction, rad bounds the local radius divided by r.

| n/r | expanded m/r | c | gamma | T | rad |
|---|---|---:|---:|---:|---:|
| [.748,1.25] | [.73,1.27] | .75 | .41 | 3 | .017 |
| (1.25,2] | [1.22,2.03] | .52 | .25 | 4 | .023 |
| (2,3.002] | [1.96,3.04] | .37 | .145 | 5 | .032 |

Set B=ceil(1.2r/(cQ))+2, so B≤(1.2/c)R+3 and B/r<rad by the certificate. For |k|≤B the labels m=n+k lie in their expanded band, hence m+1 and all lower arguments lie in both prefixes (P_s>s^(3/2)). In this band
    lambda_r(m)=G(m)-g(m+1-r),
    lambda_{r+1}(m)=G(m)-g(m-r).
Since g has unit-or-zero increments including its initial values, the second is at least the first. Both are ≥cQ: using g(m+1-r)≤u(max(m-r,0))^q+2, divide by Q and minimize l y^q-u(y-1)_+^q over the expanded band. This function increases to 1 and decreases thereafter, by differentiation and l<u. The minimum is at an endpoint, and the certified lower endpoint bound minus 2/109 is >c. Similarly the gap
    Delta = S_n^(r)/r-g(n-r)
is >gamma Q-2.2 in the first band and >gamma Q-.2 in the other two. Indeed the Riemann lower bound gives l Q I(y)-l n^q/r-4/r, and g(n-r)≤u Q(y-1)_+^q+2, with no +2 for y>1.25 because the underlying classical index is ≥100. The function l I(y)-u(y-1)_+^q increases to 1 and decreases after 1: use concavity t^q-(t-1)^q≤q(t-1)^(q-1). The certificate bounds both endpoints strictly above gamma and l y^q/R+4/r<.2 on all three bands.

The relative run start sigma_s(k)=S_{n+k}^(s)-S_n^(s) has sigma_s(0)=0. Its neighboring-order difference **telescopes**:
    sigma_{r+1}(k)-sigma_r(k)=g(n+k-r)-g(n-r)
for positive and negative k alike. Therefore its absolute value is ≤B in the first band. In the other bands the relevant classical arguments are respectively at least .22r and .96r (subtract at most B and 1 using rad). If j is such an argument, G(j)≥l j^q≥10 and the classical run length G(G(j))≥1.1 l^q j^(q²). Since q²=1-q, these lengths exceed .67R in band 2 and 1.15R in band 3, by exact certificates. Over an argument interval of length B the increment of G is at most B/(.67R)+1 or B/(1.15R)+1 respectively: if the label rises by k, the k-1 intervening full runs lie within the interval. The certificate bounds these by <5 and <4. Consequently use the uniform bounds delta=B,5,4 on the three bands respectively for |sigma_{r+1}(k)-sigma_r(k)| (|k|≤B).

Each run list covers offsets [-1.2r,1.2r] because B cQ>1.2r. For offsets z,z-delta in this range, the comparison of starts of the label containing z-delta proves h_{r+1}(z)≥h_r(z-delta). Let J=J_r(n,i), J'=J_{r+1}(n,i'), j=J+delta+T. Since J≤r+M_r-2<1.07r, all j-v and j-v-delta needed for v=0..r lie in [-1.2r,1.2r]; in particular j≤1.07r+.032r+5<1.2r. The extra summand h_{r+1}(j-r) is ≥-Cneg where Cneg=R/c+2: if its offset is negative, its distance from zero is at most r, and each preceding run is at least cQ long. Thus
    W_{r+1}(j) ≥ W_r(j-delta)-Cneg = W_r(J+T)-Cneg.
Every increment of W_r at these indices is a_r(k+r)-a_r(k) for appropriate nonnegative k. If its value is h, the two positions at distance r span at most (h+1) runs of length ≤M_r, so h≥r/M_r-1≥(1/u-1/18)R>.75R. Since W_r(J+1)>i and .75(T-1)>1/c+2/18 by the certificate, we obtain
    W_{r+1}(j) > i+1 ≥ i'.
(The integer W_r(J+1)≥i+1 is used.) Hence J'-J≤delta+T-1.

Denesting, together with the common prefix, now gives the exact difference
    b_r(t)-b_{r+1}(t)
      = Delta/(r+1)+J/r-J'/(r+1)
      ≥ (Delta-delta-T+1)/(r+1).
In the first band Delta>.41Q-2.2 and delta≤1.6R+3, T=3. The strict comparison .41*109>1.6*19+11.2 at r=2000 persists for every larger r after dividing by R: Q/R=r^(2q-1) increases, 1/R decreases. Thus Delta>delta+T-1+4. In the other bands this follows from .25*109-.2>12=5+3+4 and .145*109-.2>12=4+4+4. Consequently
    b_r(t)-b_{r+1}(t)>4/(r+1)
uniformly over the entire unit interval at the chosen x. Integrating, then applying (A) with the strictly smaller combined error, gives F_r(x)>F_{r+1}(x). Since x maximizes the latter slope, L_r≥F_r(x)/x>F_{r+1}(x)/x=L_{r+1}. This proves every comparison r≥2000.

## 6. Exact finite global certificates, 2≤r<2000

The independent on-demand evaluator and branch-and-bound in sims/golomb86fast.cpp (blob 492bb3862d1c8701b9ef973f36c735a63c045719) avoid enormous DFAO tables. The induction below shows they evaluate actual terms, not an approximating profile. For every r≥2, seed exact prefix through r(r+5)+3r+2, using the source initial greedy values [0,1,2,2,2] for r≥3 and [0,1,2,2,3,4,4] for r=2. These are literal source initial runs (see also A2's exact implementation); append subsequent label m starting with m=3 for r≥3 and m=5 for r=2 exactly lambda_r(m)=a_r(m+1)-a_r(m+1-r) times. All referenced nonnegative indices already exist, as checked by the code. Zero-extend at negative indices.

At integer n≥N0=r+5 retain a_r(n) and the difference window d(n+j)=a_r(n+j+1)-a_r(n+j), -3r≤j≤3r. For each of the seven centers n+s, -3≤s≤3, reconstruct the run lengths for relative labels k in [1-r,2r-1] by summing d(m+1-r)..d(m) for m=n+s+k. The extreme offsets s+2-2r and s+2r-1 lie in [-3r,3r] for r≥2, and all labels m≥3. Since every run has positive length, these labels suffice for h at offsets [-r+1,r+lambda(n+s)-1]. Compute W and J(i) for i=0..r by section 3; W at the last offset is ≥r, so J(r) is valid there too. The child differences are J(i+1)-J(i) for i=0..r-1. Concatenate the seven blocks to get all differences in [rn-3r,rn+4r-1]. The child centered at rn+i needs the subwindow of length 6r+1 starting at offset i in this concatenation. Its value is S_n+J(i), with S_n=r a(n)-sum_{u=1}^{r-1}(r-u)d(n-u). This proves the transition. Process digits most significant first: every prefix less than N0 is directly in the seed, and the first prefix reaching N0 is at most rN0-1, whose full window is in the seed. Hence induction verifies every queried integer value, including astronomical indices. The implementation uses bounded buffers checked by assertions and integer arithmetic. The selftest compares 104000 dense literal prefix evaluations independently.

For each r=2..2000 choose s0=max(r³,100000). On the fundamental interval [s0,r s0], the profile bounds at an integer endpoint n give a lower bound for L_r:
    ((r-1)a_r(n)-r M_r)/((r-1)n).
For any real point in a closed subinterval [l,u] with integer endpoints, monotonicity of F and the upper bound at u give the upper bound
    ((r-1)a_r(u)+M_r²)/((r-1)l).
Start with the entire fundamental interval. Track the maximum witnessed lower bound and the maximum upper bound among the complete partition. Repeatedly split a subinterval of maximum upper bound at its integer midpoint and evaluate the actual term. Stop when the global interval width is ≤1/(10r ceil(sqrt(r))). This encloses the global limsup over every real phase, not just sampled terms. Check exact upper(r+1)<lower(r) at each pair. With r≤2000 coordinates ≤1.6e13 and numerator/denominator <3.3e16, all products and differences fit signed 128-bit arithmetic (<2.2e33<2^127). The tolerance test divides before comparing rather than multiplying by its denominator. The code verifies positivity of run lengths and actual 0/1 differences; no floating computations enter the comparisons.

Reproduction: compile with g++ -O3 -std=c++17 (assertions enabled); execute ./golomb86fast --selftest (PASS 104000), ./golomb86fast 2 100 10 (PASS 98), ./golomb86fast 100 2000 10 (PASS 1900). The common r=100 yields the same deterministic bound; together 1998 strict comparisons through r=1999. The original full run passed before the additional diagnostics-only assertions were added; a replay with the exact committed source was initiated and its result is recorded in the accompanying checkpoint. The mathematical interval argument above specifies the exhaustive proof obligations; an independent replay with the frozen source is requested.

## 7. Conclusion and verification scope

Sections 2–5 prove the infinite tail r≥2000 with strict margins, and section 6 proves the finite complement. Hence every integer r≥2 satisfies L_r>L_{r+1}. Together with the earlier first-difference asymptotic (im-results/eventual-monotonicity-agent86.md), the result is a full candidate for Q1(i). The finite and constant certificates are exact integer/rational computations, not yet fully Lean-certified. No claim of an independent ACCEPT or scoped independent priority CLEAR is made by the author. Request two distinct nonauthors to reconstruct the envelope induction, local run alignment, averaging bound, localization, and exact finite certificate (including source seed and buffer/overflow bounds), and independently check the v2 question and literature. Promote only after the repository's verification rule is met.
