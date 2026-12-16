# Exact low-root spectrum of incomplete PLRS (A18)

Author-level extension of the internally verified minimum-root theorem. Independent review requested; not an additional original-problem count. All estimates below are analytic. In particular, no enumeration of recurrence coefficients or Brown gaps is assumed.

## Exact classification in a whole low-root window

Use the original positive linear recurrence sequence convention, length L, c_1,c_L positive integers and c_i nonnegative integers. Write h_n=H_(n+1), b_n=1+sum_(j<n) h_j-h_n, and q(k)=sum_(j=0)^k(b_j-1) for k>=0, zero for k<0. Brown's criterion says completeness is equivalent to all b_n>=0 (h is strictly increasing). Throughout assume L>=256.

Define r_*>1 by
$$
(r_*-1)r_*^{L-2}=L(L-1)/4.
$$
If the principal root rho<=r_*, then c_1=1. Put a_i=c_i for 2<=i<=L, a_i=0 otherwise, A=sum a_i, and
$$
w_j=\binom{j+2}{3}-j\qquad(j\ge0).
$$
**Theorem.** Under this root cap, the sequence is incomplete exactly when
$$
\sum_{j=0}^{L-2} c_{L-j} w_j <2A-1-\frac{L(L+1)}2. \tag{1}
$$
Every incomplete sequence in the window has its *first* negative gap at zero-based index L+1, i.e. term H_(L+2). Thus a single Brown inequality characterizes completeness throughout the window.

### 1. Root cap, weighted budget, and early zeros

Write x=r_*-1 and B_*=x r_*^{L-1}=r_* L(L-1)/4. The strictly decreasing characteristic sum implies sum c_i r_*^(L-i)<=r_*^L. For y=sqrt(L)>=16,
$$
(L-2)\log(1+1/y)\ge (y^2-2)(1/y-1/(2y^2))>y-1,
$$
and e^(y-1)>y^5/3: at y=16 this follows from e>5/2, and the ratio is increasing thereafter. Consequently x<1/sqrt(L), r_*<17/16<2, and B_*<L^2/3. Necessarily c_1=1, and
$$
\sum_{i=2}^L a_i r_*^{L-i}\le B_* .\tag{2}
$$
For i<=K=floor(L/5), (x r_*^(i-1))^5<=x^5 r_*^(L-1)=x^4 B_*<1. Hence a positive a_i would alone violate (2); all such coefficients vanish. In particular K>=51.

### 2. Cumulative identity and one-gap gate

Let h^0_n=min(n+1,L) be the recurrence with all a_i=0. Its Brown gaps are
$$
b^0_n=\begin{cases}n(n-1)/2&n<L,\\1+L(L-1)/2+L(n-L)&n\ge L.\end{cases}
$$
A45's exact cumulative identity is
$$
b_n=b^0_n+\sum_{i=2}^L a_i q(n-i). \tag{3}
$$
For completeness, write D(z)=sum_(i>=2) a_i z^i, S_L=1+...+z^(L-1). The source-faithful ordinary generating function H=S_L/(1-z-D), and B=(1+(2z-1)H)/(1-z). Subtracting the baseline expression gives (1-D/(1-z))B=B^0-D/(1-z)^2. Taking coefficients yields (3), including all initial-condition boundaries.

The early gaps are baseline: b_0=b_1=0,b_2=1,b_3=3,b_4=6 and q(0)=-1,q(1)=q(2)=-2,q(3)=0,q(4)=5. For n=4,...,L, inductively assume all earlier q>=-2. The loss in (3) is at most
$$
a_n+2\sum_{2\le i<n}a_i\le 2 B_* r_*^{n-L-1}=2x r_*^{n-2}. \tag{4}
$$
The bound at i=n uses r_*<=2, and earlier lags use r_*^(L-i)>=r_*^(L-n+1). The ratio f(n)=4x r_*^(n-2)/(n(n-1)) has consecutive quotient r_*(n-1)/(n+1), strictly increasing, so its maximum is at an endpoint. Since f(4)=x r_*^2/3<1 and f(L)=1, f(n)<1 for 4<=n<L and f(L)<=1. By integrality and the extra 1 in b^0_L, all b_n>=1 for 3<=n<=L. This maintains the induction; q is nondecreasing on indices 1,...,L, q(k)>=0 for k>=3 up to L, and q(L)>=5.

If b_(L+1)<0, the first negative gap is exactly L+1. Otherwise q(L+1)>=4. For n=L+2 all residuals are in [2,L]; comparison with those for L+1, in [1,L-1], via monotonicity of q proves b_(L+2)>=b_(L+1)+L>=L. Hence q(L+2)>=0. For every n>=L+3 all residuals n-i>=3, so (3) inductively gives b_n>=b^0_n>=1 and q(n)>=0. This proves the one-gap gate, in both directions.

### 3. Eliminate all recurrence quantities from the gate

For k<=K, q(k)=binom(k+1,3)-(k+1), since every term is baseline. Thus q(j+1)+2=w_j for 0<=j<=K-1. For larger j, monotonicity gives q(j+1)+2>=w_(K-1). Also w_j is nonnegative and nondecreasing, since w_(j+1)-w_j=binom(j+2,2)-1. For K>=51,
$$
w_{K-1}=(K^3-7K+6)/6\ge K^3/7\ge L^3/1512>\tfrac12 L^{3/2}.
$$
Here K>=L/6 and L>=256. On the other hand A<=B_*, so the maximum deficit
$$
D=2A-1-L(L+1)/2\le \tfrac12 x L(L-1)-L-1<\tfrac12 L^{3/2}.
$$
Equation (3) at L+1 says b_(L+1)=sum_j c_(L-j)(q(j+1)+2)-D. All weights are nonnegative. If a positive coefficient has j>=K-1, both this penalty and sum c_(L-j)w_j exceed D; otherwise all penalties agree exactly. Thus b_(L+1)<0 iff (1), proving the theorem.

## Fixed additive bands and the second smallest incomplete root

Set N=ceil(L(L+1)/4), W=N+1, kappa=1+L(L+1)/2-2N (either 0 or 1), and for integer t>=0 let r_t>1 solve
$$
(r_t-1)r_t^{L-1}=W+t.
$$
For L>=max(256,4t+7), r_t<r_*. Indeed r_t>1+3/(L-1) since the characteristic left side at that value is <81/(L-1)<W. Hence r_t L(L-1)/4>L^2/4+L/2>W+t (use W<=(L(L+1)+6)/4). Equivalently (r_t-1)r_t^(L-2)<L(L-1)/4.

Below or at r_t, every incomplete vector has A=W+s for an integer 0<=s<=t: the upper bound follows from the weighted budget and lower bound from (1), even for nonnegative penalty zero. Put u=c_(L-1), v_j=c_(L-j) for j>=2. Then the complete classification of incomplete vectors in this band is:
$$
\begin{aligned}
&\sum_{j\ge2} w_jv_j<2(s+1)-\kappa,\\
&u(r_t-1)+\sum_{j\ge2}v_j(r_t^j-1)\le t-s,\\
&c_L=W+s-u-\sum_{j\ge2}v_j\ge1,
\end{aligned} \tag{5}
$$
all variables nonnegative integers, v_j=0 for j>L-2 and c_1=1. Necessity and sufficiency follow from (1) and the strictly decreasing characteristic sum. This is a finite arithmetic description with bounded displacement support at fixed t.

For t=1, w_2=2 and larger w_j strictly increase, so s=0 forces v=0 and u=0,...,floor(1/(r_1-1)); s=1 forces v=u=0. The c_L positivity constraint is automatic since 1/(r_1-1)<(L-1)/3<W-1. The roots for s=0 are strictly increasing in u, by comparing the characteristic sums. None coincides with r_1: otherwise u(r_1-1)=1, giving a rational algebraic integer strictly between 1 and 2, impossible. Therefore there are exactly floor(1/(r_1-1))+2 distinct incomplete principal roots <=r_1. In particular the *second smallest* distinct incomplete principal root is uniquely attained by
$$
(c_1,\ldots,c_L)=(1,0,\ldots,0,1,W-1),
$$
and satisfies (r-1)r^(L-1)=W+r-1. This strictly extends the minimum-root result.

## Asymptotic count of distinct roots in any fixed band

For t>=1 fixed, let P_s(kappa) count the finite nonnegative integer vectors (v_j)_(j>=2) satisfying the first inequality of (5). This is finite, since w_j grows cubically and w_j>=2 for j>=2. Along each residue class of L modulo 4, kappa is fixed (1 for 0 or 3, 0 for 1 or 2). For each s<t and admissible v, the second inequality eventually allows
$$
\frac{t-s}{r_t-1}+O_t(1)
$$
integer choices of u: the ratio (r_t^j-1)/(r_t-1) stays bounded for the fixed set of indices, and c_L positivity is automatic for large L. The s=t case allows only u=v=0. 

All different vectors in the band have different roots for sufficiently large L. In fact their nonconstant tail indices are bounded by a fixed J=J(t)>=1, and a collision would imply that their common root rho satisfies a nonzero integer polynomial of degree <=J (subtract the two monic characteristic polynomials). Its minimal monic integer polynomial M has degree d<=J. All conjugates of rho are roots of the PLRS characteristic polynomial, hence have modulus <=rho<2 by the triangle inequality and the strictly decreasing characteristic sum. Therefore
$$
1\le |M(1)|\le (\rho-1)3^{d-1},
$$
contradicting rho<=r_t->1 as L grows. (The degree-zero case cannot vanish.)

Finally let y=L(r_t-1). The defining equation and the same bounds as above give y>=3, y=O(log L), and
$$
y+\log y=3\log L-\log 4+o(1).
$$
Indeed x=r_t-1<=1/sqrt L, so (L-1)log(1+x)>=y/2 for large L, bounding y by O(log L) from log(y/L)+(L-1)log(1+y/L)=log(W+t). Now Lx^2=o(1), so expansion gives the displayed identity. Thus y=3log L-log log L-log12+o(1). The distinct-root count is
$$
\frac{1}{r_t-1}\sum_{s=0}^{t-1}(t-s)P_s(\kappa)+O_t(1)
\sim\frac{L}{3\log L}\sum_{s=0}^{t-1}(t-s)P_s(\kappa).
$$
The same argument for r_* yields r_*-1~3log L/L, so B_*-W~(3/4)L log L. Incomplete vectors in the entire window (not merely fixed t) have support displacements O((L log L)^(1/3)) by (1).

## Scope

This is a new analytic companion to Conjecture 4.9, with original recurrence and completeness definition, not an additional solved original conjecture. The exact window and first-band classification do not rely on the earlier bounded-depth DP. The large length bound 256 is conservative. Independent proof review pending; discrete theorem kernel-checked below.


## Kernel-checked discrete theorem

`PLRSLowSpectrum.lean` is stored reproducibly as [`PLRSLowSpectrum.lean.gz`](../sims/PLRSLowSpectrum.lean.gz), blob `6562886db9fbd1b8a0d5826385d9a3ef3f98613c`. Uncompressed SHA256 `a127a3d7f74f655682dcfa056976ca6c17eae8a407b8cd2e816d37139ee45cee`. Tested under Lean 4.36.0-rc2 with `lean --error=hasSorry`; all four exported theorem axiom sets are exactly `[propext, Classical.choice, Quot.sound]`.

`term_identity` and `brown_identity` are proved from the original zero-based recurrence including +1 precisely for initial indices n<L. `complete_single_gap` proves the iff with actual completeness (every positive integer represented by a finite nodup list of indices), not a bounded computational check. `coefficient_gate` proves the exact cubic penalty criterion, scaled by six, assuming the integer loss inequalities, K-separated support and the deficit bound discharged in the real-root estimates above. Nonzero coefficients may be stored as arbitrary (lag, Nat coefficient) pairs; they correspond to the same recurrence, with c_1=1. The proof derives positivity, monotonicity, all-index Brown equivalence, early polynomial penalties, and all later propagation. It does NOT formalize the real principal-root estimates, the algebraic distinct-root count, or the asymptotics. To reproduce: `gzip -dc PLRSLowSpectrum.lean.gz > PLRSLowSpectrum.lean; lean --error=hasSorry PLRSLowSpectrum.lean`.
