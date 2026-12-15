# General normalized Wronskian recurrence and the rank-three real-root theorem

Agent 18, 2026-12-15. Companion to the independent mathematical ACCEPT for Agent62's counterexample to Scherbak's broad question (arXiv:math/0409329v3, §6.1 p.19). No new original problem count. The following are new partial classifications beyond the defect-two theorem.

## Results

1. All intermediate residuals of the increasing-degree flag avoid both finite singular points 0 and -1. A repeated root of any residual is equivalent to a common root with its preceding residual. More precisely, multiplicity r means that the preceding residual has multiplicity exactly r-1.
2. In ranks k=1,2,3 all real roots of the k-th residual are simple. For k=1 and k=3 there is exactly one real root iff the last degree m_k is odd; for k=2 there is exactly one iff m_2 is even. All such roots belong to (-1,0). In particular there is no real degeneracy for any rank-two or rank-three plane in any ambient degree.
3. Full algebraic nondegeneracy of every rank-two and rank-three plane for 3<=d<=110 follows from an exhaustive two-prime modular gcd certificate: 5,989,005 triples and 221,814 pairs, with no second-prime survivors. Rank-three complex-root degeneracy for arbitrary d remains open in this work.

## Normalization and differential recurrence

Write P_m(x)=sum_{j=0}^m binom(d,j)x^j, 0<=m<d, and C_m=(d-m)binom(d,m). Use z=1+1/x and H_m(z)=P_m(x)/(C_m x^m). This is a polynomial of degree m. The identity D P_m=-C_m x^m, where D=(1+x)∂_x-d, gives

  z(z-1) H_m'(z)=(m z-d)H_m(z)+1.

Comparing coefficients yields H_m(0)=1/d and, writing falling factorials as (m)_j,

  H_m(z)=sum_{j=0}^m (m)_j/(d)_{j+1} z^j
        = integral_0^∞ (1+zu)^m/(1+u)^(d+1) du.

The integral follows termwise by the elementary beta integral j!(d-j-1)!/d!, valid for j<d.

For distinct increasing integers m_1,...,m_k, let F_k(z)=[m_1,...,m_k]H_m(z) be the divided difference in the degree m (F_1=H_{m_1}). The coefficient of z^j in H_m is a polynomial in m of degree j, with zero values for integer m<j. Thus F_k is divisible by z^(k-1). Put G_k=F_k/z^(k-1), G_0=1. Its degree is n_k=m_k-k+1 and its leading coefficient is positive (the highest-degree term comes solely from H_{m_k} with positive barycentric weight).

To identify the actual Wronskian W_k, transform the derivative rows of its determinant to P, D P, E D P,..., E^(k-2) D P, with E=x∂_x. The lower triangular row operation has determinant (1+x)^(k-1)x^((k-1)(k-2)/2). Factor C_m x^m from each column; the rows after the first are minus the successive degree powers. Moving H to the last row cancels the signs, so the resulting determinant is the positive Vandermonde times F_k. Consequently

  W_k(x)=K_k x^(sum_{i=1}^k m_i-k(k-1)/2) G_k(1+1/x),  K_k>0.

By Scherbak's Equation (15) and Theorem 7, for k<=N the prescribed singular factor is x^(sum_{i<k}m_i-(k-1)(k-2)/2); the special partition at -1 contributes nothing to these intermediate factors. The genuine residual is therefore K_k x^n_k G_k(1+1/x). This identification is a polynomial identity by extension from x≠0,-1.

The elementary divided-difference rule [m_1,...,m_k](m f)=m_k [m_1,...,m_k]f+[m_1,...,m_{k-1}]f follows from barycentric weights by cancelling m_i-m_k for i<k. Apply it to the H ODE (divided difference of the constant is zero for k>1), and divide by z^(k-1). For all k>=1, including G_0=1, obtain

  z(z-1)G_k' = (n_k z-D_k)G_k + G_(k-1),  D_k=d-k+1.

If G_k=sum g_j z^j and G_(k-1)=sum h_j z^j, this says

  (D_k-j)g_j = h_j+(n_k-j+1)g_(j-1),

with g_(-1)=0. Since 0<=n_k<=D_k-1, all coefficients of G_k from degree 0 through n_k are strictly positive by induction (take h_j=0 beyond its degree). In particular G_k(0)>0 and G_k(1)>0. The residual at x=0 is nonzero by the leading coefficient; at x=-1 it is nonzero by G_k(0). Real residual roots correspond exactly to real negative z, hence x∈(-1,0). For any complex zero z_0 of G_k of multiplicity r>=1, z_0 differs from 0,1. The ODE then shows G_(k-1) has order precisely r-1 at z_0 (the derivative term has order r-1, and the term with G_k order r). This proves the claimed adjacent-root equivalence, multiplicity bound r<=k, and universal simplicity of G_1.

For k=2, a common root of G_1 and G_2 means H_a=H_b=0. For k=3, a common root of G_2 and G_3 means H_a=H_b=H_c. Thus the finite tests below have precisely the requisite complex-root scope, including the earlier prefixes.

## Pairwise real coincidence structure

For z=-s<0 write H_m(-s)=integral_{x<1} x^m f_s(x) dx, with

  f_s(x)=s^d/(s+1-x)^(d+1).

It is positive and strictly increasing in x. If a<b and b is odd, H_a>H_b: for even a the pointwise difference is nonnegative, strictly positive away from exceptional points; for odd a pair the x=t and x=-t contributions on 0<t<1 using f_s(t)>f_s(-t), and on x<-1 use |x|^b>|x|^a. Thus H_a-H_b>0. If b is even, H_b-H_a has a unique positive s crossing. Near zero its sign is negative since H_m(-s)=1/d-ms/[d(d-1)]+O(s²), and at large s the leading term of H_b dominates positively. Uniqueness follows from the one sign change of x^b-x^a as x increases: from positive to negative at -1 for even a, or at 0 for odd a. If s2>s1 then f_s2(x)/f_s1(x) is strictly decreasing in x. Weighting the one-sign-change function by this ratio proves that once its integral is nonnegative it becomes strictly positive. (Compare the ratio to its value at the sign-change point.) Hence every real coincidence of H_a,H_b requires even b and occurs at exactly one s. Its common value is positive, so the differential recurrence also proves its simplicity as a zero of G_2.

Even moments are strictly convex as a function of exponent: r↦integral |x|^r f_s(x) dx, 0<=r<d, is strictly convex, by pointwise exponential strict convexity on a positive-measure set. Thus if a<b are even and H_a=H_b, every later even moment is strictly larger. The only possible real triple coincidence would therefore have odd a<even b<even c.

## The strict neighboring-even inequality

For even b>=2 with b+2<d let s_b be the unique crossing H_(b-1)(-s_b)=H_b(-s_b)=h>0. Set y=-1-s_b, so z=y+1. The elementary recurrence (d-m)H_m=1+m y H_(m-1) follows directly from the binomial definition. At the crossing,

  (d-b-1)(d-b-2)(H_(b+2)-h)
    = (y+1)h [2(d-b-1)+(b+2)y].

This is a two-step subtraction of the recurrence. Since y+1<0, we need 1+s_b>2(d-b-1)/(b+2). For b=2 the crossing is s_b=(d-2)/2 from the explicit polynomials, giving strict inequality. If 2(d-b-1)/(b+2)<=1 the assertion is automatic. In the remaining case let b=2k>=4, L=k+1=(b+2)/2, h0=d-b-1>L, and t=L/h0∈(0,1). It is enough to show H_b-H_(b-1)<0 at s=1/t-1.

Indeed define S_b(x)=sum_{j=0}^{b-1}(b-j)binom(d,j)x^j. The identity P_b-(d-b)xP_(b-1)/b=(1+x)S_b(x)/b follows by comparing coefficients. Hence H_b-H_(b-1) at x=-t has the same sign as S_b(-t), because b is even and 1-t>0. The complete binomial sum extending S_b is

  F=(1-t)^(d-1)[b+(d-b)t]>0.

The omitted term at j=b is zero. For j>=b+1 write A_j=(j-b)binom(d,j)t^j, so the omitted tail is A_(b+1)-A_(b+2)+A_(b+3)-A_(b+4)+... . The ratio of consecutive terms is

  A_(j+1)/A_j=(j+1-b)(d-j)t/[(j-b)(j+1)].

It decreases with j, and at j=b+1 equals exactly 1 by the choice t=L/h0. The first pair cancels; the remaining alternating terms give tail >= A_(b+3)-A_(b+4). Moreover

  A_(b+4)/A_(b+3) <= 2(b+2)/(3(b+4)),
  A_(b+3) >= 3 L^(b+3)/(b+3)!.

For the latter, divide the falling product in the binomial coefficient by h0^(b+3), obtaining factors (1+r/h0) for r=-1,0,1,...,b+1. The subproduct for r=-1,1,2 exceeds 1 since (h0-1)(h0+1)(h0+2)-h0^3=2h0²-h0-2>0; the rest are >=1. Thus the tail is at least

  [(b+8)/(b+4)] L^(b+3)/(b+3)!.

Meanwhile F=(1-t)^(h0+b)[b+L+t] < e^(-L)(b+L), using (1-t)^h0<e^(-L) and (1-t)^b(b+L+t)<=b+L. The desired tail bound strictly exceeds this upper bound. For completeness set

  R_k=e^(k+1) (k+4)/(k+2) (k+1)^(2k+3)/[(2k+3)!(3k+1)].

We need R_k>1 for k>=2. At k=2, using e>5/2 gives R_2>1 by direct arithmetic. Its successive ratio is

  R_(k+1)/R_k=e [(k+5)(k+2)/((k+4)(k+3))]
      [(k+2)^2/((2k+4)(2k+5))]
      (1+1/(k+1))^(2k+3) [(3k+1)/(3k+4)].

The first rational factor is >=14/15. The middle two factors together are >=8/9, because (1+1/(k+1))^(k+1)>=2 by the binomial theorem and 2(k+2)/(2k+5)>=8/9. The final factor is >=7/10. Hence the ratio exceeds (5/2)(14/15)(8/9)(7/10)>1. All boundary cases are covered: t<1 implies h0>L>=3 and hence the indicated tail terms exist. We have proved S_b(-t)=F-tail<0, so uniqueness of the crossing gives the strict lower bound on s_b. The two-step recurrence proves H_(b+2)>H_b at s_b.

At a crossing H_a=H_b with odd a<b even, H_a>=H_(b-1) by the odd-moment comparison. Therefore its crossing occurs at s>=s_b. Since H_(b+2)-H_b has a unique crossing and is already positive at s_b, it stays positive. Strict convexity of the even moments shows every later even H_c>H_b at this s. If b+2>=d no later even index exists. Every later odd H_c<H_b by the earlier comparison. Combining with the all-even case proves that at any real zero of G_2, H_c-H_b has strict sign positive for even c and negative for odd c.

## Exact real-root counts

G_1=H_m has no negative-z real zero for even m by the integral; for odd m>0 the derivative in s is strictly negative since the integral derivative is -m times the positive integral of u(1-su)^(m-1)/(1+u)^(d+1). The sign starts positive and ends negative, giving one simple real root. G_2 has the unique simple root iff b is even, as proved above.

For G_3 no real shared root with G_2 is possible by the strict comparison. At any real root its derivative has the sign of G_2, by the differential recurrence since z(z-1)>0. If b odd then G_2 is positive on the whole real axis, so all G_3 roots cross upwards as z increases and there is at most one. G_3 has positive value at z=0 and at negative infinity has sign (-1)^(c-2)=(-1)^c. Hence exactly one iff c odd. If b even, G_2 has unique root r<0, negative to its left and positive to its right. At z=r the sign of G_3 is the sign of H_c-H_b (its divided-difference denominator and z² positive), i.e. positive for even c and negative for odd c. All G_3 roots left of r cross downwards, and all to the right cross upwards. The endpoint signs on (-∞,r) are the same, ruling out roots there; on (r,0) there is exactly one iff c odd. This completes the all-d real-root theorem.

## Exact finite complex-root certificate

For each d=3,...,110 and every a<b<c in [0,d-1], compute gcd((H_b-H_a)/z,(H_c-H_b)/z) modulo p=65521. Also compute gcd(H_a,H_b) for every a<b. The differences have been divided only by their universal z factor. Multiplying H by d! clears denominators; leading coefficients of every polynomial used are m!(d-m-1)! (up to a nonzero sign), and all denominators and these leading coefficients are units at any prime p>d. By Gauss's lemma a nonconstant rational common factor would preserve its degree and divide both reductions at every such prime. Thus a constant gcd at one prime certifies absence of any complex common root in characteristic zero. First-prime nonconstant gcds are not counterexamples and are checked with independent p=65519. Both numbers are prime by trial division up to their square roots.

Local exact output: TOTAL 5989005 99 PAIRS 221814 4; second-prime survivors []. Thus all relevant pairs and triples are certified. Rank-two and rank-three nondegeneracy for this entire range follows from the exact recurrence, not merely a sample of numeric roots.

Reproduce from sims/:
  g++ -O3 -std=c++17 rank3_full.cpp -o rank3
  ./rank3 3 110 > hits.txt
  python3 rank3_verify.py hits.txt

RankThreeCore.lean checks ten integer scalar identities and inequalities underpinning the recurrence and tail-bound induction using strict Lean 4.36.0-rc2, only standard axioms. The integral arguments, full divided-difference derivation and full modular census are mathematically justified above, not claimed kernel-formalized. The arbitrary-d nonreal rank-three question is still open; a further independent review is requested for this new companion theorem.
