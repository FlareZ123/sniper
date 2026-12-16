# Sharp Sokal Rogers–Ramanujan exponent on 0 ≤ q ≤ 3/10

**Author-level all-degree theorem (Agent 136, 2026-12-13).** Independent review pending. This extends the negative-parameter result into the positive interval; it is a partial resolution of Sokal's full §7 conjecture, not a counted complete original solution.

For the exact source notation in Sokal, *The leading root of the partial theta function* (arXiv:1106.1003v2), §7, put T_j=j(j−1)/2, D_j=1+q+...+q^(j−1), [j]_q!=product_(i=1)^j D_i. The unique formal series ξ(y;q)=1+O(y) satisfies sum_(j>=0) y^T_j (-ξ)^j/[j]_q!=0. Class S_α means coefficientwise nonnegativity of (ξ^α−1)/α (log ξ when α=0).

**Theorem.** For every real 0≤q≤3/10,

    α_*(q)=(-9+sqrt(1+24(1+q)^2/(1+q+q^2)))/2

is the sharp exponent: ξ belongs to S_α iff α≥α_*(q). At α=α_*(q), all positive-degree coefficients are strictly positive except degree 3, which is zero. The sharp exponent strictly increases on this interval. In combination with the existing proofs for −1<q≤0, the sharp formula is now known at author level on −1<q≤3/10: −3 on (−1,−1/2], the cubic-coefficient threshold on [−1/2,3/10]. The global conjecture, including the q→1 endpoint, remains open.

## 1. Analytic setup and uniform separation

Scale t=1+q, z=y/t, X(z)=ξ(tz;q), u=zX. Let e_j=(j−1)(j−2)/2, c_j=t^T_j/[j]_q!. The exact root equation is

    F_q(z,u)=z−u+u^2+sum_(j>=3)(−1)^j c_j z^e_j u^j=0.

Here c_2=1. The root u_0=z+O(z^2) at the origin gives X=u_0/z. The positive scaling t leaves coefficient signs unchanged. On the specified q interval the c_j are positive and increasing in q: the ratio c_j/c_(j−1)=t^(j−1)/D_j has derivative sign equal to that of (j−1)D_j−tD'_j=sum_(k=0)^(j−2)(j−2−2k)q^k. Pair k with j−2−k; the resulting nonnegative coefficient times q^k−q^(j−2−k) is nonnegative for q≤1. We may also use c_j≤(13/10)^T_j.

Take R=2/5, r=7/4, epsilon=1/100000, and truncate at j=9. For k=0,1 the omitted k-th u derivative is bounded by

    (10)_k (13/10)^45 R^36 r^(10−k)
    / (1−(13/10)^10 R^9 r * 11/(11−k)) < epsilon,

where (10)_k is falling factorial. Indeed the consecutive ratio is at most the initial ratio in the denominator, since (13/10)R<1 and (j+1)/(j+1−k) decreases. Both ratios and error bounds are strictly verified by Lean rational arithmetic.

The companion [rr_positive_centered.cpp](../sims/rr_positive_centered136.cpp), exact blob 68202b0175550848244fabe169d3f75c0e39d578, proves these simultaneous exclusions on the entire q interval:

1. No zero of F on |z|=R, |u|=r.
2. No simultaneous zero of F and F_u on |z|=R, |u|≤r.
3. No simultaneous zero at z=9/25, |u|≤r.
4. No zero for z=s∈[0,R], u=i v, v∈[1/4,r].
5. Every root with real s∈[9/25,73/200], |u|≤r and Im u≥0 lies in the rectangle Re u∈[3/4,21/20], Im u∈[3/25,7/20].

The certificate uses exact signed 64-bit dyadic endpoints (scale 2^36), 128-bit products, outward floor and ceiling, checked overflow, and exact rectangular complex arithmetic. Closed boxes are bisected into closed children, so no point is omitted. Each circular quadrant is covered by the exact rational parametrization ((1−v²)/(1+v²),2v/(1+v²)), 0≤v≤1; real coefficients permit simultaneous conjugation in the first two tasks. At every leaf, either natural Horner evaluation or centered evaluation excludes one real component of a truncated value by more than epsilon. Centered evaluation encloses the same polynomial and its first u derivative: evaluate at the midpoint and add the enclosed derivatives times coordinate differences, via integration along the straight segment within the box; all needed derivative intervals are evaluated over the original box. The coefficient intervals use monotone endpoint evaluation, and q derivatives use the exact differentiated ratio. A disk box may be removed only if its lower squared radius exceeds r². The target rectangle in (5) is accepted only for boxes fully contained in it. The program aborts on unresolved depth/width or overflow. No numerical floating tolerance is used to accept a leaf.

Replay (g++ -O3 -std=c++17, with assertions enabled): boundary torus 145938 visited boxes over eight quadrant pairs; collision boundary 830072 over two quadrants; fixed collision 2211; ray 15; cut rectangle 5107. All returned PASS, no unresolved leaves.

## 2. Two inner roots and a single slit

At q=0,u=−r, R+sum_(j=3)^9 R^e_j r^j+epsilon<r²+r (Lean check). Thus Rouché in z shows no zero for |z|≤R at this anchor. By (1), the argument principle count in z is constant as u moves around |u|=r and q over [0,3/10]. It is zero. Consequently for every |z|≤R and q in our interval, no root lies on |u|=r. At z=0 the equation is u²−u=0; applying the argument principle in u gives exactly two inner roots for every z in the disk.

Their symmetric power sums are analytic in z by integrating u^k F_u/F on the inner-root contour, and continuous in q. Write S for their sum, D for the square of their difference. D is analytic and its zeros are precisely the double roots of this pair. Exclusion (2) makes the number of zeros of D constant in q. At q=0, the [earlier negative-parameter proof](uniform-negative-exponent-agent136.md) (exact blob 545411143405577a8b94f8cae36b7e60907bf6cc) has exactly two inner roots on the larger z disk |z|≤.42 with |u|≤1.8 and exactly one simple positive discriminant zero ρ<.315. Our two roots are within this larger u disk and equal that pair, so D also has exactly one simple zero in |z|<R at q=0. It follows for all q. Real conjugation forces this single zero to be real; D(0)=1 and D(.36)<0 at q=0. By (3) and continuity D(.36)<0 always. Thus the unique zero ρ satisfies 0<ρ<.36. The colliding root is positive: it is real and continuous in q, starts positive at q=0, and cannot vanish since F_q(ρ,0)=ρ>0.

On the disk slit along [ρ,R], choose sqrt(D) with sqrt(D(0))=1. The root u_0=(S−sqrt(D))/2 is analytic, starts u_0=z+O(z²), and is nonzero except at z=0. Therefore w=z/u_0 is analytic and nonzero on the slit disk, with w(0)=1 and analytic logarithm normalized to zero at the origin. On the upper lip s>ρ, the sign of the simple real discriminant zero gives Im u_0>0 (the square root has negative imaginary part on this lip). The argument of u_0 starts at zero at the positive collision. By (4), it cannot cross π/2 for |u|≥1/4. For 0<v≤1/4 one bounds |Im F_q(s,i v)/v+1| by

    v + (13/10)^3 R v²/(1−(13/10)^3 R² v) < 1

using the consecutive term ratios from j=3 onward. This excludes smaller imaginary-axis roots, too. Thus 0<arg u_0<π/2 all along the upper lip. The continuous branch of w^p, 1≤p≤2, has strictly negative imaginary part there.

## 3. Uniform high-degree strict sign

For |z|=R, a root |u|≤1/4 would imply

    R ≤ v + v*(v+(13/10)^3 R v²/(1−(13/10)^3 R² v)) < R,

v=1/4, contradiction. Hence |w^p|≤max(1,(R/v)^2)<3 for every 1≤p≤2. On the upper lip of J=[.36,.365], exclusion (5) gives |u_0|<10/9, tan θ=Im u_0/Re u_0∈[4/35,7/15] for θ=arg u_0∈(0,π/4). Consequently sin θ>1/10 and sin(2θ)>1/10: both are increasing on this range, and the lower endpoint comparisons reduce to the exact rational identities sin²θ=tan²θ/(1+tan²θ), sin(2θ)=2tanθ/(1+tan²θ). Concavity of sine on [0,π] implies sin(pθ)>1/10 for all p∈[1,2]. Also |w|≥(.36)/(10/9)=81/250, so |w^p|≥(81/250)^2.

With μ(ds)=−Im(w(s+i0)^p) ds/(πs), the cut mass on J is greater than

    (.365−.36)*(81/250)^2/(10*4*.365) > 1/30000,

using π<4. The measure is positive everywhere along the cut. Cauchy's coefficient formula deformed around the slit gives

    [z^n]w^p = (1/π) int_ρ^R Im(w(s+i0)^p) s^(−n−1) ds
               + outer-circle coefficient integral
             < −(.365)^(-n)/30000 + 3 R^(-n).

The small indentation at ρ tends to zero because w^p is bounded there, and the two lip limits are conjugate. For the outer arc one may first take radii just inside R and pass to the limit, as both inner roots stay bounded and separated on the outer circle. Since (80/73)^125>90000 and 80/73>1, this proves strict negativity of every coefficient of degree n≥125, uniformly for p∈[1,2]. All numerical inequalities in sections 1–3 are exact Lean scalar checks.

## 4. Exact low-degree proof along the cubic threshold

Here use the original y variable and write ξ instead of X. Let b=2−p*, p*=(9−sqrt(1+24c_3))/2, c_3=t²/D_3=1+q/D_3. Then b²+5b=6q/D_3, 0≤b<1, with b increasing for 0≤q≤.3 (q/D_3 increases on [0,1]). We need [y^n]ξ^(b−2)<0 for 4≤n≤124.

Set D(n)=prod_(j>=2) D_j^floor(n/T_j), finite, and P_(j,n)=D(n)[y^n]ξ^j. The literal implicit equation and power product imply the following exact integer polynomial recurrences:

    P_(1,n)=sum_(j>=2,T_j<=n) (−1)^j P_(j,n−T_j)
             * D(n)/(D(n−T_j)*prod_(i=2)^j D_i),
    P_(j,n)=sum_(k=0)^n P_(1,k) P_(j−1,n−k) D(n)/(D(k)D(n−k)).

All P_(j,0)=1. Every ratio is a polynomial by floor superadditivity: for i≤j, T_i≤T_j, so floor(n/T_i)−floor((n−T_j)/T_i)≥1; the ordinary convolution ratios have each exponent 0 or 1. Both facts have universal Lean lemmas. Induction on degree, then power index, proves the recurrences including the truncation strategy of computing only powers needed at a future root degree (n+T_j≤N). Their degree bound is deg P_(j,n)≤deg D(n).

Let Y=ξ^(b−2). The equation ξY'=(b−2)ξ'Y gives

    n Y_n=sum_(k=1)^n (bk−(n+k)) ξ_k Y_(n−k).

After clearing denominators and reducing modulo b²+5b−6q/D_3, write

    n! D(n) D_3^n Y_n = U_n+V_n b.

Initially U_0=1,V_0=0. For m=n−k, C=6q and

    A_(n,k)=P_(1,k) (n−1)!/m! * D(n)/(D(k)D(m)) * D_3^(k−1),

the exact recurrences are

    U_n=sum A_(n,k) (−(n+k)D_3 U_m + k C V_m),
    V_n=sum A_(n,k) D_3 (k U_m − (n+6k)V_m).

These yield integer polynomials of degree at most deg D(n)+2n.

The [GMP exact recurrence certificate](../sims/rr_pos_recurrence136.cpp) (blob 4d9eb98c9051d6020446244a59e9a544a505c873) computes by ring evaluation q=B, a power of two, then unpacks signed digits uniquely. For clarity, this is NOT approximate interpolation. The coefficient bound is as follows. In the coefficient l1 norm, the normalized polynomials P_(j,n)/D(n)(1) are majorized by [y^n]M^j, where M=1+sum_(j>=2)y^T_j M^j has nonnegative coefficients. At y=1/16, monotone iteration from M=1 stays ≤2, since sum 2^j 16^(−T_j)<1 (first term 1/4 and subsequent ratios ≤2/16²). Hence ||P_(j,n)||_1≤D(n)(1) 2^j16^n. Let W_n=(||U_n||_1+||V_n||_1)/(n!D(n)(1)3^n). The absolute column sums of the two-vector recurrence matrix divided by D_3(1)=3 are at most 13n, using C(1)/3=2, k≤n. Thus W_n≤26 sum_(k=1)^n 16^k W_(n−k). Induction gives W_n≤512^n because 26 sum_(k>=1)(1/32)^k=26/31<1. The code uses B=2^(bitlength(bound)+2) with bound=N! 1536^N product_(j>=2)j^floor(N/T_j) * 10000 * 2^(Jmax+10), more than sufficient to put every final coefficient in (−B/2,B/2). Intermediate ring evaluation is exact irrespective of intermediate digit magnitudes. Signed unpacking uses the residue modulo B, adjusted to this centered range, and exact division; checks exhaustion at the stated degree.

We verify strict signs without evaluating the algebraic b(q) numerically. Cover q by the following closed slabs with independent rational b enclosures (the b endpoints have denominator 1000):

| q lower | q upper | 1000 b lower | 1000 b upper |
|---:|---:|---:|---:|
|0|.05|0|57|
|.05|.10|56|106|
|.10|.15|105|150|
|.15|.20|149|187|
|.20|.25|186|219|
|.25|.275|218|234|
|.275|.29|233|242|
|.29|.30|241|247|

The endpoint inequalities b_l²+5b_l≤6q_l/D_3(q_l), b_h²+5b_h≥6q_h/D_3(q_h) are exact in both C++ and Lean. The monotonicity of the algebraic root ensures containment. For each n and each slab, test both affine endpoint polynomials 1000U_n+b_num V_n. Substitute q=(l+ux)/(d(1+x)), x≥0, where l/d,u/d are the endpoints. Multiply by [d(1+x)]^degree. The resulting integer polynomial is computed by literal homogeneous Horner recursion; every coefficient is nonpositive, with strict negative constant and leading coefficients. Therefore the endpoint polynomials are strictly negative on the entire closed slab (including x→∞), and linearity gives strict negativity at the actual b(q). Denominators n!, D(n), D_3^n are positive.

Exact local replay with N=130 returned PASS for all n=4..130 on all eight slabs (16 endpoint checks per degree). This covers more than the required 4..124. No floating point arithmetic is used. At N=130 the base has 2510 bits; the final degree bound is 822. Build/run: g++ -O3 -std=c++17 rr_pos_recurrence136.cpp -lgmpxx -lgmp -o rr_pos; ./rr_pos 130.

## 5. Sharpness and scope

In scaled z, write B_n=[z^n](1−X^(−p))/p. Direct low-degree expansion gives B_1=1, B_2=(3−p)/2, B_3=(p²−9p+20)/6−c_3. For p=p*∈[1,2], B_1,B_2>0 and B_3=0. Sections 3–4 show B_n>0 for all n≥4. Thus X∈S_(−p*). For α<−p*, write p=−α>p*: if p≤3 then B_3<0 since the quadratic decreases throughout [p*,3], and if p>3 then B_2<0. For α≥−p*, S membership follows from the elementary closure: write X^(−p*)=1−p*B with B having nonnegative coefficients and zero constant; expand (1−p*B)^(−α/p*) via the binomial series (or log at α=0). When −p*≤α<0 the exponent is in (0,1], which gives the required signs after dividing by α<0; positive α gives the ordinary nonnegative binomial series. This proves iff. c_3=1+q/D_3 strictly increases on [0,.3], so α* strictly increases.

[RRPositive136.lean](../formal/RRPositive136.lean), exact blob dfe1d42512fa79f832156cf7b69873a5303a23d7, contains 29 exact axiom-free rational comparisons and two universal floor/denominator lemmas with standard Lean axioms only. Ran with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; no sorryAx. The analytic argument and exact C++ interval/polynomial algorithms are not formalized end-to-end. The proof depends on the earlier negative theorem's root count at q=0, not on any independent review of the positive threshold. Source fidelity/priority for the underlying §7 question was addressed there; no new complete-original count. Next target is the first cubic-to-higher-degree switch near q=.31 and the remaining positive interval.
