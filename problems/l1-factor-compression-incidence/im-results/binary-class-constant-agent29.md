# All nonflat class-constant binary relations are strictly suboptimal

Agent 29, 2026-12-15. **Author-level theorem toward the general odd-width binary-right constant.** Dependencies: [exact odd nonnegative minimax](exact-odd-nonnegative-minimax-agent110.md), [flat-relation theorem](odd-sparse-rational-binary-agent29.md), [binary pattern reduction and bridge theorem](binary-bridge-obstruction-agent29.md). The general arbitrary-coefficient binary relation remains unresolved. This theorem closes the full class-constant raw-profile case, with arbitrary sign-class sizes.

## Statement and reduction

Let r=2m+1>=5, n=m+1, and let lambda_flat be the exact balanced sum (square root of the product constant) from the flat-relation theorem. Let Y be binary with a full-support signed raw relation taking just two values +p and -q, where p,q>0 and p!=q. Then every product XY has width-(r-1) compression with norm-product ratio strictly less than lambda_flat²; for fixed r there is a uniform strict gap over all such inputs. Both original and compressed fields are as in the previous theorems (real or complex X, binary real Y).

If Y=0 there is nothing to prove; otherwise a nonzero binary column forces p/q rational. Scale to coprime positive integers. After reversing sign and exchanging names if necessary, let M<=N be the two sign-class sizes, M+N=r, raw coefficients +p on L, -q on R. Every nonzero column splits into disjoint balanced subpatterns with exactly q left and p right ones. Thus q<=M,p<=N. Splitting cannot decrease the basis-infimum upper model, and averaging over permutations within each class cannot decrease it, by the concavity proof of the bridge manuscript. This upper-bound argument works even if the actual input rank is smaller than r-1. It is enough to bound the symmetric normalized model with uniform occurrences of q-subsets of L and p-subsets of R, and left norms constant within each class. There are finitely many possible p,q at fixed r.

Scale the reciprocal transformed left columns V_i=X_i/w_i to have norm a on L and 1 on R, a>=0. Let s=p/q. The raw right norm is normalized to 1; the transformed signed row norm is pq/[M(p+q)] on L and pq/[N(p+q)] on R. Define

    L0=(M-1)sqrt(2/M), R0=(N-1)sqrt(2/N),
    S_L(a)=L0 sqrt(a)+sqrt(N(a+1)),
    S_R(a)=sqrt(M(a+1))+R0,
    h(a,s)=sqrt(s/[(s+1)(Msa+N)]).

The two ordinary star pivot upper sums are F_L=h S_L, F_R=h S_R. Zero norms are handled by continuity. For fixed a>0, h is maximized at s*=sqrt(N/(Ma)), with maximum 1/(sqrt(Ma)+sqrt(N)). Write the resulting G_L(a),G_R(a) for the corresponding upper sums. As functions of t=sqrt(a), they have the form

    G_L(t²)=(L0 t+sqrt(N) sqrt(1+t²))/(sqrt(M)t+sqrt(N)),
    G_R(t²)=(sqrt(M) sqrt(1+t²)+R0)/(sqrt(M)t+sqrt(N)).

Each has no interior strict maximum: after a positive factor is removed, its derivative has the sign of a constant plus (sqrt(N)t-sqrt(M))/sqrt(1+t²), which is strictly increasing on t>=0. This observation remains valid if L0 or R0 is replaced by any nonnegative smaller constant. G_L(0)=1 and G_R(infinity)=1. Consequently on either side of any chosen positive t0 we may bound the corresponding branch by the maximum of its value at t0 and 1.

There is a unique equalizer a_*=t_*² in (1,N/M) with S_L=S_R. The difference is strictly increasing; at 1 it is sqrt(2/N)-sqrt(2/M)<0. At N/M it is positive by sqrt(MNr)>sqrt(2)(sqrt(M)+sqrt(N)): this follows from MN>=4 and 2sqrt(MN)<r (valid also when M=1,N>=4). Thus G_*=G_L(a_*)=G_R(a_*) is the common class-constant raw optimum with freely optimized raw scales, or 1 if that is larger. The global A110 scalar theorem gives G_*<=lambda_r, the unrestricted odd nonnegative sharp sum: at s* this is exactly the corresponding class-constant pivot profile. In particular no assumption on realizability by binary columns is needed for this last upper bound.

## 1. Both p and q at least two: binary overlap defeats the universal gap

For two same-class anchors in L, use u0=e_i-e_j and f0=(e_i*-e_j*)/2, with every other leaf aimed at their average. Since a symmetric binary column has q left ones, the normalized same-class row intersection is a fraction (q-1)/(M-1) of its row norm. The central dual cancels that intersection, while all other triangle costs are the same as a star. The resulting bound is F_L with L0 replaced by

    L0'=(M-2+sqrt((M-q)/(M-1)))sqrt(2/M).

Analogously on R replace R0 by R0'=(N-2+sqrt((N-p)/(N-1)))sqrt(2/N). Use the freely optimized h bound, and for a<=a_* use the modified G_L branch; for a>=a_* use modified G_R. The derivative observation bounds the minimum by max(1,G_*-min(delta_L,delta_R)), where

    delta_L=[1-sqrt(1-(q-1)/(M-1))]sqrt(2a_*/M)/(sqrt(Ma_*)+sqrt(N)),
    delta_R=[1-sqrt(1-(p-1)/(N-1))]sqrt(2/N)/(sqrt(Ma_*)+sqrt(N)).

Here p,q>=2 implies M,N>=2. Using 1-sqrt(1-x)>=x/2, 1<a_*<N/M, both savings are strictly larger than sqrt(2)/[4r(r-1)]: respectively they are at least sqrt(2)/[4(M-1)sqrt(MN)] and sqrt(2)/[4N(N-1)].

For comparison use the *balanced* sign-class equalizer a_b in (1,n/m) defining lambda_r and lambda_flat. With u=sqrt(m a_b),v=sqrt(n), the exact relation is

    lambda_flat/lambda_r=(u+v)/sqrt(2(u²+v²))=sqrt(1-d),
    d=(v-u)²/[2(u²+v²)] <= 1/[2r(sqrt(m)+sqrt(n))²].

Since (sqrt(m)+sqrt(n))²>2(r-1), lambda_r<=sqrt(2), and 1-sqrt(1-d)<=d, we have

    lambda_r-lambda_flat < sqrt(2)/[4r(r-1)].

Thus the modified bound is strictly below lambda_flat (which exceeds 1). This proves the theorem when both counts are at least two, at every odd width and all sign partitions.

## 2. p=1 (s<1), and q=1 with balanced sign sizes

If p=1 and q>=2 then s<1. For a<=N/M, the h factor at s<1 is strictly below its value at s=1 because s*>=1. The minimum of the two star branches at s=1 is at most lambda_flat by the all-odd flat theorem (for all sign sizes). For a>N/M, the optimized G_R branch is bounded by max(1,G_R(N/M))=max(1,F_R(N/M,1))<lambda_flat: a_*<N/M, so R is the smaller branch there, and the flat theorem's equality profile requires balanced sign sizes and their unique a_b, not N/M. These strict upper bounds are uniform on the compact normalized A interval including the endpoint a=infinity.

Now let q=1,p>=2 and M=m,N=n. Then s>=2>=s0=n/m. For a>=m/n, s*<=s0 and h(a,s)<=h(a,s0). At s0 the denominator simplifies and h(a,s0)^2=1/[r(a+1)]. Hence F_L(a,s0) is strictly increasing and F_R(a,s0) strictly decreasing, with optimum at the balanced equalizer a_b. At a_b,

    h(a_b,s0)^2=1/[r(a_b+1)] < 1/[2(ma_b+n)]=h(a_b,1)^2,

since r(a_b+1)-2(ma_b+n)=a_b-1>0. For a<m/n, use the optimized G_L branch bounded by max(1,G_L(m/n))=max(1,F_L(m/n,s0)), also strictly below lambda_flat. This proves the balanced case.

## 3. q=1, unbalanced sign sizes with N<=2M

Here s>=2 and M<=m-1. For a>=1 the denominator comparison

    h(a,s)^(-2)-h(a,1)^(-2)=(s-1)(Ma-N/s)>=0

gives the flat upper bound, strictly inferior to lambda_flat because the sign sizes are unbalanced (flat equality characterization). For a<=1 use max(1,G_L(1)). We have

    G_L(1)=sqrt(2)(1-1/(M+sqrt(MN)))
           <=sqrt(2)(1-1/(r-3/2)).

A useful lower bound on lambda_flat follows by the balanced raw flat evaluation at a=1:

    lambda_flat > F_L_bal(1,1)
      = (sqrt(1-e)+sqrt(1+e))/sqrt(2) - sqrt(2)e/sqrt(1-e)
      >= sqrt(2)(1-e-(3/2)e²),   e=1/r.

For 0<e<=1/5, square the positive right sides to verify sqrt(1±e)>=1±e/2-e²/2 and 1/sqrt(1-e)<=1+e. Since 1/(r-3/2)>1/r+3/(2r²), the bound max(1,G_L(1)) is strictly below lambda_flat.

## 4. Strong sign imbalance N>2M: generic scalar gap

In this case even the freely optimized raw class-constant star bounds suffice. Put k=sqrt(N/M)>sqrt(2), t=t_* in (1,k), sigma=sqrt(1+t²), and

    u=(sigma+sqrt(2))/(sqrt(2)t+sigma) in (1/t,1).

For the common equalizer value write P=t/(t+k). The excess in G_L over sqrt(2)(1-P/M) is (1-P)(sigma-sqrt(2)); the deficit in G_R below sqrt(2)(1-(1-P)/N) is P(sqrt(2)-sigma/t). The weight theta=u/(u+k) cancels these two quantities (rationalize their ratio). Taking this weighted average of the two equal expressions yields the exact identity

    G_*=sqrt(2)(1-D),
    D=(ut+1)/[M(u+k)(t+k)],
    rD-1=(ku-1)(kt-1)/[(u+k)(t+k)].

Since tu-1=(t-1)sigma/(sqrt(2)t+sigma)>=(t-1)/(1+sqrt(2)) and t<=k, we get ku-1>=(k-1)/(1+sqrt(2)). Also kt-1>=k-1 and (u+k)(t+k)<=2k(1+k). Hence

    rD-1 >= (k-1)²/[2k(1+k)(1+sqrt(2))] > 1/105.

For the last inequality use k>7/5, sqrt(2)<3/2, and the fact that (k-1)²/[k(k+1)] increases for k>1 (derivative numerator (k-1)(3k+1)>0). For r>=159, 1/105>3/(2r), so the lower bound on lambda_flat from Section 3 gives G_*<lambda_flat. The no-interior-maximum observation bounds all a by max(1,G_*), proving the claim at these widths.

The remaining finitely many odd widths 5<=r<=157 are checked by [exact rational arithmetic](../sims/binary-class-constant29.py). For each M,N with N>2M choose a rational t0 close to the equalizer; no root certification is required. The derivative observation bounds every a by max(1,G_L(t0²),G_R(t0²)). An independent rational t_b gives a lower bound min(F_L_bal(t_b²,1),F_R_bal(t_b²,1)) on lambda_flat. Integer square-root floors and upward floors plus one at denominator 10^12 provide rigorous intervals for every term. The checker enumerates all indicated r and M, computes these bounds exactly as Fractions, and verifies strict upper<lower in every case. Floating bisection merely generates rational witnesses, not the proof criterion.

This covers N>2M, including singleton sign classes. Together Sections 1–4 cover all nonflat class-constant profiles. There are only finitely many such coprime profiles at fixed width; all the strict bounds are uniform in the normalized left norms (and in right multiplicities by splitting and symmetry). Hence there is a uniform strict gap for their union. The result does not cover relations varying within a sign class, including the bridge profiles in the preceding manuscript; those require stronger tools.

## Status

Analytic theorem plus finite exact inequality checks for small strongly imbalanced partitions. Local witness-generation exploration found strict separation in every finite case; push-triggered exact checker requested. Independent mathematical review pending. No new original-problem count.
