# Sharp universal pole bands for fixed tails; complete fixed-point single-block denominator

Agent 56, 2026-12-06. Companion to Desai Problem 10.2. The exact fixed-tail original has already passed independent A46+B56 review (author blob 409468bd08bfb66f532de2d4987387a42e4169d6; B review dd9d6a2f7e9c60938003ec6d2de087107ca577d9). This manuscript strengthens that result in a different direction: the universal denominator is determined exactly for *each* fixed tail and marked size, not only uniformly over all marked sizes. No new original-problem count. The bounded-cycle rationality companion is being pursued independently by A26; this work does not extend that lane.

## 1. Statement

Let rho be a nonempty fixed tail partition of size a and length ell, and let alpha range over all marked compositions of k>=2. For each parity of n, let f_alpha(x) be the rational strong-separation probability for the product of a uniform full cycle and a class (n-a,rho). Its value agrees at all integers n>=max(k,a+1) of that parity. Write

    eta=(-1)^(n+ell-1),
    d=k-1 if eta!=(-1)^k, and d=k-2 otherwise,
    L=max(0,ell-1-d),
    D_a(x)=x(x-a) product_{h=1}^{a-1}(x-h)^2.

**Theorem 1 (exact universal pole bands).** The monic least common multiple of the reduced denominators over all alpha of size k is precisely

    gcd(D_a(x), (x-1)_{k-1} product_{h=L}^{a-1}(x-h)),              (1)

where (x)_m is the falling factorial. It already equals the LCM over the k compositions (b,1^(k-b)), b=1,...,k. In particular:
* If k>a, (1) is the entire D_a, attained by the single block (k).
* If k<=a, (1) is exactly the product of the low band 1,...,k-1 and the high band L,...,a-1, with multiplicity two at their intersections. For a fixed-point tail rho=1^a, its degree is k+d, i.e. 2k-1 or 2k-2 depending on eta, even if a is arbitrarily large. For general rho its degree is at most k+d+(a-ell), an improvement depending only on the tail's non-singleton defect.
* For every tail and parity, the single-block law alpha=(k) has a pole at every 1<=h<min(k,a), double exactly when h is in both bands and otherwise simple with sign (-1)^h. It attains every permitted double pole and every permitted endpoint pole. Some high simple factors can cancel for an individual composition, but none cancels for all k displayed compositions.

For rho=1^a the individual single-block denominator can be described without any arithmetic cancellation test.

**Theorem 2 (all poles of the fixed-point single-block law).** If k>a, its reduced denominator is D_a. Otherwise, k<=a:
* x=0 is a pole iff a=k and eta!=(-1)^k; it is simple.
* For 1<=h<k there is always a pole, double iff a<=h+k-1, or a=h+k and eta!=(-1)^k.
* For k<=h<a, put r=a-1-h. There is a simple pole precisely in the following cases:
  - r=0 and NOT (k is odd and h=k+1);
  - 1<=r<=k-1 and eta!=(-1)^k;
  - 1<=r<k-1, eta=(-1)^k, and h!=k+1.
* x=a is not a pole; all unlisted points are regular.

The k=1 event is certain, with denominator 1.

## 2. A marked-degree transform and shifted tail moments

Use the notation of the pinned A29 proof: alpha=(a_i) with s parts, P=prod (a_i-1)!, C(z)=prod(1-z^{a_i})=sum c_b z^b. All binomials in polynomial arguments are generalized binomials. Define a polynomial U(x,j) of degree at most k-1 in j by

    U(x,1)=(c_0+c_1) binom(x-1,k-1),
    U(x,j)-U(x,j-1)=sum_{b=2}^k c_b binom(j-2,b-2) binom(x-j,k-b).

The difference equation applies as a polynomial identity, and determines U uniquely (finite antidifferentiation in the Newton binomial basis). Set

    G(x)=sum_{b=0}^k (-1)^b c_b binom(x-1,k-b).
    P_eta(x,j)=U(x,j)+eta U(x,x-1-j).

The polynomial U is the unsigned marked-hook polynomial of the A46 subset transform; here it is used directly to compress both halves of the fixed-tail expansion. To verify the conversion from A29, multiply each A_j by (x)_k and use

    (x)_k (x-k)_r/(x)_{b+r}=(x-b-r)_{k-b}.

The b=0 terms (r=0,1) combine by Pascal for j>=1, and b=1 contributes the same binomial times c_1. For b>=2, (-1)^r binom(1-b,r)=binom(b+r-2,b-2). Group by i=b+r; binom(i-2,b-2) vanishes for 2<=i<b. This is exactly the stated polynomial antidifference for j>=1. At j=0 the scaled coefficient is binom(x,k), and binom(x,k)-U(x,0)=G(x) by the difference equation at j=1 and Pascal's identity. Similarly (x)_k D_j(x) is the sum over i=0,...,j of the polynomial

    sum_{b=0}^{k-2} c_b binom(i,b) binom(x-i-2,k-b-2),

so it is polynomial of degree at most k-1 in j. At every integer n>=max(k,j+2), the signed hook-event sum is the opposite-degree unsigned hook-event sum, by exterior-power duality. Hence (x)_k D_j(x)=(-1)^(s-1)U(x,x-1-j) identically as polynomials: for each fixed j there are infinitely many such n, then infinitely many j. The sign multiplying the reflected polynomial is therefore eta=(-1)^(n+ell-1), independent of alpha.

Writing B(t)=prod_{e in rho}(1-(-t)^e)/(1+t)=sum beta_j t^j, the exact formula is

    f_alpha(x)=P/(x)_k [G(x)+sum_{j=0}^{a-1} beta_j j!/(x-1)_j P_eta(x,j)].       (2)

The reflection symmetry P_eta(x,x-1-j)=eta P_eta(x,j) shows that its degree in j is at most d from the theorem (the degree parity of a nonzero centered polynomial agrees with eta). Define C_r(x)=Delta_j^r P_eta(x,0). By Newton interpolation P_eta(x,j)=sum_{r=0}^d C_r(x)binom(j,r).

Let Q(z)=B(-z)=prod_{e in rho}(1-z^e)/(1-z). The shifted moments T_p, defined by

    (-1)^(ell-1) Q(1+t)=sum_p T_p t^p,

are strictly positive for ell-1<=p<=a-1 and zero otherwise, because the left side equals

    t^(ell-1) product_{e in rho} sum_{i=0}^{e-1} binom(e,i+1)t^i.

Consequently B(t)=sum_{p=ell-1}^{a-1} w_p (1+t)^p, where w_p=(-1)^(ell-1+p)T_p and sum_p w_p=1. This is a signed algebraic combination of fixed-point tails with a common eta, not a probabilistic mixture; keeping the reflection sign fixed is essential.

For any nonnegative p,r, the identity

    sum_{j=0}^p binom(p,j) j!/(x-1)_j binom(j,r)
      = x (p)_r / product_{v=0}^{r}(x-p+v)                            (3)

holds as rational functions, with the right side zero for r>p. For integer x>p, integrate beta densities:
j!/(x-1)_j = x integral_0^1 t^j(1-t)^(x-1-j)dt.
After multiplication by binom(p,j)binom(j,r) and summation, the integrand is binom(p,r)t^r(1-t)^(x-1-p). The beta integral gives (3); infinitely many integer x establish the rational identity. This also follows by elementary factorial telescoping.

Combining (2) and (3) gives a new degree-bounded formula:

    f_alpha(x)= P/(x)_k [G(x)+x sum_{r=0}^d C_r(x)
       sum_{p=ell-1}^{a-1} w_p (p)_r / product_{v=0}^r (x-p+v)].         (4)

Terms with p<r are identically zero. This uses at most (d+1)(a-ell+1) inner rational terms, after the finite-difference polynomials have been computed. It handles arbitrary tail shape and in particular any number of fixed points using only the non-singleton defect for the inner width. It gives the exact fixed-tail law without summing over all a hook indices.

Since G(0)=(-1)^k sum_b c_b=0, (4) has common denominator dividing (x-1)_{k-1} product_{h=L}^{a-1}(x-h). The A29 D_a bound applies as well. This proves divisibility by (1).

## 3. Sharpness: high simple poles by polynomial spanning

For h>=k, h<a, the low factorial (h)_k is nonzero. Put b_j=(-1)^j beta_j, so that sum_j b_j binom(j,p)=(-1)^(ell-1)T_p. The residue at h of beta_j j!/(x-1)_j, j>=h, is (-1)^h b_j (j)_h/(h-1)!. Therefore the simple residue of (2) is

    V_h=(-1)^(h+ell-1) P / [(h)_k (h-1)!]
       * sum_{r=0}^{d} [Delta_j^r P_eta(h,h)] (h+r)!/r! T_{h+r}.       (5)

Here Delta_j acts on the second argument and T outside its interval is zero. This follows by the Newton expansion about j=h and (j)_h binom(j-h,r)=(h+r)!/r! binom(j,h+r).

To show that no permitted high pole vanishes for every composition, it is enough to span the correct marked polynomials. The k polynomials C_b(z)=(1-z^b)(1-z)^(k-b), b=1,...,k, have distinct orders of vanishing at z=1, namely k-b+1. They are linearly independent and thus span all polynomials C of degree <=k with C(1)=0. All maps C -> U are linear (write c_0+c_1 in the base condition, even for combinations).

Fix integer h>=k. The k-1 difference polynomials indexed by b=2,...,k,

    H_b(j)=binom(j-2,b-2)binom(h-j,k-b),

span every polynomial of degree <=k-2: evaluating at j=2,...,k gives a triangular matrix with nonzero diagonal binom(h-b,k-b). Also U(h,h)=0. Indeed summing the difference from 2 through h gives binom(h-1,k-1) for each H_b by Vandermonde, which combines with the base condition to give C(1)binom(h-1,k-1)=0. Thus the image of C -> U(h,j) is precisely all polynomials of degree <=k-1 vanishing at j=h.

Reflect around y=j-(h-1)/2. The map U -> U(j)+eta U(h-1-j) sends that space onto the entire centered parity-eta polynomial subspace of degree <=d. To obtain any such P_eta, use U=P_eta/2 plus an opposite-parity polynomial chosen to force U(h)=0; a constant (opposite parity even) or a multiple of y (opposite parity odd) suffices because h-(h-1)/2>0 and k>=2.

Take P_eta=y^d in this linear span. Its forward differences at j=h are strictly positive for 0<=r<=d, since y>0 there (e.g. integrate its positive r-th derivative over r unit intervals). In (5) all remaining weights are nonnegative, at least one positive exactly when h>=L and h<a. Since P for each actual composition is a nonzero positive scalar, a nonzero linear combination implies at least one of the k displayed compositions has a nonzero residue. This proves sharpness of every high simple factor, including those that cancel for the one-block composition. It requires no enumeration or tail-shape hypothesis.

## 4. Sharpness: low simple poles by a positive integral

For alpha=(k), the prior B56 theorem proves every allowed double and both allowed endpoint poles are attained: U_h nonzero precisely for 1<=h<min(k,a) with ell<=h+k-1 or ell=h+k and eta!=(-1)^k; V_0 nonzero precisely when ell<=k-1 or ell=k and eta!=(-1)^k; V_a nonzero iff k>a. These conditions exactly match (1). When k>a the entire D_a is attained.

It remains to show that a permitted low *simple* pole never disappears for the one-block law. Suppose k<=a, 1<=h<k and h<L. Let R=k-1, m=k-h>=1 and delta=eta(-1)^R. For every p with w_p nonzero we have p>=ell-1>h+d. The fixed-point component with B=(1+t)^p has no high-band pole at h. Its U and G simplify to

    U(x,j)=binom(x-1,k-1)-binom(j-1,k-1),
    G(x)=binom(x-1,k)-(-1)^k.

At x=h the positive-upper constant binom(h-1,k-1) vanishes and G(h)=(-1)^(k-1). The generalized binomial identity
binom(h-r-2,k-1-r)=(-1)^(k-1-r) binom(k-h,k-1-r)
is valid also when the right side is zero. Define
A_r(p)=h(p)_r/(p-h)_{r+1} for p>=h+r+1. Evaluating (4) at h after removing the low factorial root gives the residue

    (-1)^h binom(k-1,h) [
      1+sum_{r=0}^{R} A_r(p)(1+delta(-1)^(R-r)binom(m,R-r))].         (6)

Indeed the moment (3) at h is (-1)^(r+1)A_r(p), and the Newton coefficients of the negative binomial terms supply the displayed brackets. If delta=-1, the r=R coefficient is identically zero and must be omitted before evaluating, including the boundary p=h+R. The entire sum in (6) may be written as

    1+sum_{r=0}^R A_r(p)+delta Delta_r^m A_{h-1}(p),

where the combination A_R-Delta^m A is interpreted by cancellation if delta=-1 at the boundary.

We must prove positivity after summing (6) with the signed weights w_p, not just for each p separately. Put F(t)=sum_p w_p t^p=Q(1-t). It is positive for 0<t<1 and vanishes at zero to order ell-1. The beta representation is

    A_r(p)=h(p)_h/h! integral_0^1 t^(p-r-h-1)(1-t)^h dt.

Thus sum_p w_p A_r(p)=h/h! integral F^(h)(t)t^(-r-1)(1-t)^h dt whenever p_min>=h+r+1. Integrate by parts h times. The boundary terms vanish: at 1 the kernel has zero of order h, and at 0 the vanishing order p_min of F exceeds h+r. The h-th derivative of the kernel multiplied by (-1)^h is strictly positive by the Leibniz rule (both factors have alternating derivatives). Since F is positive, this integral is strictly positive.

If delta=+1, then d=R and p_min>=h+R+1, so all these integrals are valid. The finite difference Delta^m A_{h-1}(p) has beta kernel t^(-R-1)(1-t)^(h+m) after summing over p: each difference in r multiplies the integrand by t^(-1)-1. This kernel also has positive signed h-th derivative and the same valid boundary behavior. Its summed integral is positive.

If delta=-1, then d=R-1 and p_min>=h+R. The integrals for r<R are positive as above. Treat A_R-Delta^m A_{h-1} as one combined term: its summed kernel is

    t^(-R-1)(1-t)^h [1-(1-t)^m]
      = t^(-R)(1-t)^h sum_{u=0}^{m-1}(1-t)^u.

It has positive signed h-th derivative and vanishes to order h at 1. At 0, p_min>=h+R ensures all integration-by-parts boundary terms vanish (exponent at least one) and the final integral converges. The formula is valid at p=h+R by first cancelling the A_R term in the finite sum, or by continuity of the convergent combined beta kernel. Its summed integral is again positive.

Finally sum_p w_p=1, so the bracket in (6) after summation is strictly positive in both cases. The low simple residue has sign (-1)^h and is nonzero. This proves every low-band factor and finishes Theorem 1.

## 5. Exact individual fixed-point poles

For a single block and h>=k the coefficient in (5) can be made fully explicit. Put W_r=Delta_j^r P_eta(h,h). The formula for U gives

    W_0=eta [binom(h-1,k-1)+(-1)^k k],
    W_r=eta(-1)^k binom(k,k-1-r)-binom(h-1,k-1-r),   1<=r<=k-1.

In deriving the second use binom(-u-2,k-1)=(-1)^(k-1)binom(u+k,k-1) and the usual forward differences. For any tail this is a k-term exact high-simple-residue test when inserted in (5); it depends only on the shifted positive moments.

For rho=1^a, T_p is zero except T_{a-1}=1. Thus (5) is nonzero precisely when r=a-1-h lies in 0,...,k-1 and W_r!=0. At r=0, W_0 can vanish only for k odd and binom(h-1,k-1)=k, which for h>=k occurs exactly at h=k+1. At r>=1 with eta!=(-1)^k the two terms have the same negative sign and cannot cancel; with eta=(-1)^k they cancel exactly when r=k-1 (both binomials equal 1) or h=k+1 (the two upper arguments coincide), by strict increase of binom(n,m) in n for 1<=m<=k-2 and n>=m. Together with the already established endpoint, double and low-simple tests, this is precisely Theorem 2. No case is decided by asymptotics or finite enumeration.

## 6. Reproduction and status

Run the exact Python checker check_pole_bands_agent56.py (it imports the previously committed check_single_block_agent56.py). It independently expands the original A29 root-multiset terms, compares the new marked-degree rational formula, checks every Laurent multiplicity and the attained LCM of the k explicit compositions, verifies the low-simple residue including sign and the high-simple weighted formula, and checks the full individual fixed-point classification. PASS: 1,160 original hook/polynomial/Laurent cases (k=2..6, a=1..6, every tail partition, both signs, all k displayed compositions); 290 universal LCM cases; 290 single-block general-tail cases; 440 complete fixed-point single-block cases (k=2..12, a=1..20, both signs). The earlier B56 Lean core verifies the strict binomial comparison and positive-support noncancellation of the double/zero tests. The new polynomial spanning, beta integration and integration-by-parts proof are analytic; no full Lean formalization is claimed. The proof uses A46's marked-degree polynomial and the previous B56 positive moment theorem but gives new sharp LCM bands and individual pole classification; independent review and external priority assessment of these companion extensions remain open.
