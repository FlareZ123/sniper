# Exact list-color equality criterion for every k >= 21

**Agent 20, 2026-11-30; follow-up to completed Director issue #325.** New candidate theorem, not an additional original-problem count. This eliminates the uncertainty window left in [review B and finite refinement](sharp-asymptotic-review-agent20.md). No search over general list assignments is needed.

## Theorem

Let k>=21, q=k-1, z=1/q, rho=1-z, p=1-z^2, s=k-2, M=floor(n/2), and
\[
 G(j)=p^{\lfloor j/2\rfloor}+p^{\lceil j/2\rceil}.
\]
Define
\[
 D_0(n,k)=2G(M)-2+2s(\rho^{\lfloor n/2\rfloor}+\rho^{\lceil n/2\rceil})-(4k-6)\rho^n.
\]
For odd n=2M+1>=3 put C=2-z, B=C-z^2, w_1=s+z, w_2=s\rho+z and define
\[
 \begin{split}
 D_1(n,k)={}&-2+z+B G(M-1)+w_1\rho^{M+1}
 +w_2(\rho^{M-1}+2\rho^M)\\
 &+\rho^{2M}\{(s-1)(s-2)\rho+2(s-1)-k(k-1)\rho\}.
 \end{split}
\]

Then P_l(K_{2,n},k)=P(K_{2,n},k) if and only if

- n=1; or
- n is even and D_0>=0; or
- n>=3 is odd and both D_0>=0 and D_1>=0.

Both tests involve only a constant number of rational powers, so signs can be determined exactly by clearing denominators (no transcendental sign oracle). This is an equality/failure criterion, not a claim that the displayed assignments always minimize P_l outside the transition.

### Consequence: exact tau for large n

Write n'=2 floor(n/2), N_q=4 ln 2/[-ln(1-q^{-2})], and let Q be the smallest integer q>=20 with n'<=N_q-4/q. Whenever Q>=22 (in particular n>=1300),
\[
 \tau(K_{2,n})=
 \begin{cases}
 Q,&\text{if the theorem gives equality at } k=Q,\\
 Q+1,&\text{otherwise.}
 \end{cases}
\]
Indeed N_q-4/q increases strictly with q. The earlier finite refinement guarantees equality for all k>=Q+1. Minimality of Q gives n'>N_{Q-1}-4/(Q-1). The elementary bounds 4 ln 2(q^2-1)<=N_q<=4 ln 2 q^2 imply N_{q+1}-N_q>=8q ln 2>4/(q+1)+4/q^2 for q>=20. Hence n'>N_{Q-2}+4/(Q-2)^2, so the earlier strict-failure theorem applies at k=Q-1. It is immaterial whether smaller k have monotonicity. The definition of Q can be tested using the integer-power comparison p^{q n'+4}>=2^{-4q}; find it by binary search. In particular the original threshold now has a finite exact formula for all n>=1300, not merely an asymptotic estimate.

## 1. Localization to the critical families

Use the notation and normalized counts of the [previous proof](sharp-asymptotic-review-agent20.md): d is the number of exclusive colors on each center, U is the total common-color omissions across compressed leaf lists, E is the average exclusive ordered-pair product, x=U/(dq), h=-ln rho, delta=-ln p, alpha=qh, beta=n delta/4, t=nh. A lower bound for the normalized difference from uniform is
\[
 d\{x+dE-1-(d-1)\rho^n\},\qquad E\ge e^{-\alpha x-\beta}.
\]
The cases d=0,1 never beat the uniform count. For d>=2, x+2E>=1+rho^n suffices. For d=2, if L leaves omit one common color and J omit two, U=L+2J, the refined bound is
\[
 2E\ge 2p^{(n-L-J)/4}\rho^{U/2}
 \ge 2p^{(n-\lceil U/2\rceil)/4}\rho^{U/2}.
 \tag{1}
\]
We use the earlier proven effective region: even n<=N_q and odd n'<=N_q-4/q give equality; n'>=N_q+4/q^2 gives failure via a d=2,U=0 assignment. Thus it suffices to decide the intervening narrow window. For even n in that window,
\[
 N_q<n<N_q+4z^2\le N_q+1-4z,
\]
and the previous all-U>=1 bound applies unchanged (its exact range was N_q-2<=n<=N_q+1-4z). The d>=3 argument also applies. Therefore only d=2,U=0 can beat uniform for even n in the window.

For odd n in the window we have N_q-2<=n<=N_q+1+4z^2. The previous d>=3 argument extends directly: beta<=ln2+delta/4+delta z^2, alpha<=39/38 and delta<=1/399. The unconstrained minimum of x+3 exp(-alpha x-beta) exceeds
\[
 (1+1/3-1/(4\cdot399)-1/(400\cdot399))/(39/38)>5/4.
\]
Since t>=q and q e^{-q}<1/4, all such d>=3 are safe.

For d=2 and U>=3, the proof at n<=N_q+1 in the earlier manuscript gives x+2E>=1+z^2/2 from (1). More explicitly, for A=rho p^{-1/4} and A_0=sqrt(rho)p^{-1/4}, the lower expressions are
\[
 vz+p^{1/4}A^v\quad (U=2v>=4),\qquad
 (v+1/2)z+p^{1/4}A_0 A^v\quad (U=2v+1>=3).
\]
They increase with v since A>rho, and the initial values are at least 1+z^2 and 1+z^2/2 respectively using A_0>=1-z/2. Allowing an additional 4z^2 in n multiplies only the second term by p^{z^2}; since it is <=1, the loss is at most 1-p^{z^2}<=delta z^2<=2z^4. Thus the bound remains >=1+z^2/4>1+rho^n. For U=2 with L=2,J=0, the stronger first bound in (1) gives
\[
 2E\ge \rho\exp(\delta(1/4-z^2)),
 \qquad x=z.
\]
The surplus of x+2E above 1 is at least rho z^2(1/4-z^2)>z^2/8, also safe. We used rho^n<=e^{-q}<z^5/16, proved in the earlier manuscript for q>=20.

Consequently the only possible competing families for odd n in the window have d=2 and (L,J)=(0,0),(1,0),(0,1). We now minimize each explicitly and show the last is dominated for the purpose of testing equality.

## 2. The no-common-omission family

The d=2,U=0 minimum was proved exactly in the earlier manuscript, §2.3. It is D_0. For clarity, write the four exclusive colors as a1,a2 on one center and b1,b2 on the other. The ordinary leaves contain all s common colors and two exclusive colors. There are four cross types (ai,bj) and two same-side types. Pair opposite cross types. At cross pair multiplicities c,c', their exclusive-product sum is rho^c r^{c'}+rho^{c'}r^c, where r=1+z. For fixed H=c+c', its integer minimum is 2p^{floor(H/2)}; dividing the total exponent M as evenly as possible between the two opposite pairs gives 2G(M). Use M complementary cross pairs and, for n odd, one arbitrary further leaf. Then the common-exclusive color occurrence counts also attain the discrete-convex minimum (all M for even n, two each M and M+1 for odd n). The common/common and uniform terms give precisely D_0.

## 3. Odd n with one leaf omitting two common colors

Let n=2M+1, m=2M and suppose the exceptional leaf omits two distinct common colors, thus includes all four exclusive colors. All remaining m leaves are ordinary. The diagonals sum s+2z. The distinct common/common contribution is
\[
 \rho^m\{(s-2)(s-3)\rho+4(s-2)+2r\}.
\]
For a given exclusive color its ordinary occurrence count j contributes [2+(s-2)rho]rho^j to common/exclusive pairs. These four terms are jointly minimized by all j=M, and simultaneously the four exclusive products are minimized by the ordinary complementary cross construction, multiplied by rho on the exceptional leaf. Thus the minimum difference is
\[
 D_J=\rho(2G(M)-2)+4(s\rho+2z)\rho^M+
 \rho^{2M}\{(s-2)(s-3)\rho+4(s-2)+2r-k(k-1)\rho\}.
\]
Subtracting rho D_0(2M+1,k) and simplifying yields
\[
 D_J-\rho D_0=(2s\rho z+8z)\rho^M
       +2z(2s z+z-3)\rho^{2M}>0.
\]
The second coefficient is at worst -6z, and rho^{2M}<=rho^M; the first coefficient is >=8z. In particular D_J cannot be negative when D_0 is nonnegative.

## 4. Odd n with one leaf omitting one common and one exclusive color

By symmetry assume the exceptional leaf omits common c and exclusive a1; it contains the other s-1 common colors and a2,b1,b2. There are again m=2M ordinary leaves, and M>=1.

The diagonal sum is s+z, the distinct common/common sum is
\[
 \rho^{2M}\{(s-1)(s-2)\rho+2(s-1)\}.
\]
If j_a denotes the ordinary occurrence count of exclusive color a, the remaining common/exclusive sum is
\[
 W=w_1\rho^{j_{a1}}+w_2(\rho^{j_{a2}}+\rho^{j_{b1}}+\rho^{j_{b2}}),
 \quad w_1=s+z,\quad w_2=s\rho+z.
 \tag{2}
\]
The counts sum to 4M. The unconstrained integer minimum of W at this total occurs with every j=M: w_2<=w_1<w_2/rho, so no transfer of one unit between the four coordinates can improve the equal vector. More formally the marginal decreases w_i(1-rho)rho^j decrease with j, and every next decrease at j=M is smaller than every last decrease at j=M-1. This proves global optimality over all nonnegative integer vectors.

We must optimize W jointly with the exclusive products, not separately. For each of the two opposite cross pairs, orient c,c' so the unaffected exclusive product belongs to a1, and its opponent to a2. Its sum is
\[
 \rho^c r^{c'}+\rho\cdot \rho^{c'}r^c.
\]
Writing H=c+c', the integer minimum is C p^a for H=2a and B p^a for H=2a+1, where C=2-z and B=2-z-z^2. The minimizing multiplicities are c=c'=a for H even, and c=a+1,c'=a for H odd. This follows by strict convexity in c-c', whose continuous minimizer is h/ln(r/rho) in (1/2,1); compare the adjacent integers of the prescribed parity. Among odd differences, any nonminimizing value has an additional cost at least 2z^2 p^a: the neighbors -1 and 3 of the optimum 1 have differences 2z^2 p^a and [2z^2(z+3)/(1+z)]p^a respectively, and strict convexity makes all further choices worse.

The profile with all m leaves cross, both opposite-pair totals odd, and both multiplicity differences optimally 1 is feasible for every M>=1. Choose floor exponents a_1,a_2 of sum M-1 as equal as possible, giving exclusive sum S_*=B G(M-1). Its four occurrence counts, independent of the split between a_1,a_2, are
\[
 (j_{a1},j_{a2},j_{b1},j_{b2})=(M+1,M-1,M,M).
\]
Consequently its common/exclusive term W_* exceeds the unconstrained minimum W_bal by exactly
\[
 W_*-W_{\rm bal}=
 \rho^M z(w_2/\rho-w_1)=z^3\rho^{M-1}. \tag{3}
\]

We show any other profile's possible common/exclusive saving is compensated by its exclusive-product penalty. This also proves exact attainment, rather than a relaxed lower bound. Let H_i=2a_i+epsilon_i for the two opposite-pair totals, epsilon_i in {0,1}, and let u be the number of ordinary same-side leaves. Then 2(a_1+a_2)+epsilon_1+epsilon_2+u=2M.

* Both H_i even: the exclusive sum is >=C G(M) (also if same-side leaves are present). If M=2v even, the gap C G(M)-S_* is z^3 rho p^{v-1}; if M=2v+1 odd it is z^3 p^v. Both are >=z^3 rho^{M-1}, since p>=rho^2.
* One H_i odd and one even: at least one same-side leaf, so a_1+a_2<=M-1. The exclusive sum is >=B G(M-1)+(C-B)p^M=S_*+z^2 p^M. Here each exponent is <=M, and p<1. This gap is >=z^3 rho^{M-1} because p>=rho>=z.
* Both H_i odd with any same-side leaves: at least two such leaves, so a_1+a_2<=M-2 (if feasible). The exclusive sum is >=B G(M-2). Its difference from S_* is >=B z^2 p^M, by the explicit successive differences of G, and B>=1 for z<=1/2. Again this exceeds or equals (3).
* Both H_i odd, no same-side leaves, but at least one pair's integer difference is not optimal: the penalty over S_* is >=2z^2 p^M by the neighbor-gap estimate. Again it compensates (3).
* In the remaining case (both odd, no same-side leaves, optimal integer differences), the occurrence counts are fixed as above, and balancing a_1,a_2 minimizes the exclusive sum exactly.

Thus S_*+W_* is the exact minimum of the combined two terms. Adding diagonals and distinct common/common products and subtracting the uniform count gives D_1 as stated. This proves the family minimum for every k>=3 and odd n>=3, even though its use as a complete equality test requires k>=21.

## 5. Conclusion and reproducibility

If either displayed family test is negative, its explicit construction beats uniform. Conversely, outside the narrow window of Section 1 equality or strict failure is already certified by the earlier theorem, with strict failure witnessed by D_0. Inside the window, all other overlaps and omission counts are excluded by Section 1; Sections 2–4 decide the remaining families exactly, and D_J is harmless when D_0>=0. Uniform is itself an admissible assignment. This proves the equivalence for all k>=21 and all positive n, and hence the exact large-n tau formula.

The companion Python script [exact-large-list-size-criterion-agent20.py](exact-large-list-size-criterion-agent20.py) uses fractions and independently enumerates the six ordinary leaf multiplicities. It checked the D_0 and D_1 formulas, the D_J formula and its domination inequality on 24 small (q,M) cases, 39,468 assignments in total. These are regressions only, not a premise of the analytic proof.

**Review scope:** new exact finite companion following Agent 2's asymptotic theorem and the previous review's near-exact finite refinement. The original source asks asymptotic growth; the finite criterion and exact tau for n>=1300 are stronger results, not separately counted original conjectures. Independent review of this companion is requested. No claim is made here about the exact criterion for 3<=k<=20.
