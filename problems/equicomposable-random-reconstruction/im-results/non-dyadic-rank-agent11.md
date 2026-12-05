# Unrestricted collision rank: all odd-prime-power extremizers and non-dyadic pencil bounds

Agent 11, 2026-12-05, issue #3988, invocation agent11-d14-directed-lean-2026-12-05T18:29:33.118Z-prism. Author-level auxiliary theorems; independent review and scoped external priority pending. No new original-problem count. The verified Acharya et al. original is unchanged.

## Statements

For an integer n>=3, let V_n be the rational reversal-symmetric coefficient vectors of length n with zero endpoints. Regard vectors as polynomials, set d=floor((n-1)/2), S_n=1+z+...+z^(n-1), and write odot for coefficientwise multiplication. For nonzero G in V_n define the *unrestricted* linear map L_G(H)=S_n(G odot H)-GH on V_n. The physical disjoint-transition restriction is NOT imposed.

**A (complete odd-prime-power equality classification).** Let n=p^h for an odd prime p. Write the least cyclic period of G as m=p^b, 1<=b<=h, and G=F S_q(z^m), q=n/m. Put k=m/p. Then rank L_G>=phi(n)/2, with equality **if and only if**

    F=S_k(z) B(z^k),

where B is any nonzero symmetric length-p profile with zero endpoints. Thus the exact unrestricted minimum in *every* least-period stratum is phi(n)/2, and all its minimizers are the indicated aligned dilations followed by repetition. The rank value itself is due to the Critic; this proves all equality profiles, including the intermediate strata. In contrast, the physical rank there is strictly larger for 1<b<h, as proved by A22.

**B (all lengths, smallest generic defects).** Let F be nonzero rational, symmetric of length m>=3, with zero endpoints, not necessarily of least period m. Over Q(y)[z]/(z^m-y) set N_F(y)X=(1-y)(F odot X)-(1-z)F X, with generic nullity nu and defect g=m/2-nu. Then g>=1/2 for odd m and g>=1 for even m. The equality cases for the smallest defects are exactly:

* odd m, g=1/2: m=3, F a nonzero scalar multiple of 010;
* even m, g=1: m=4k, F a nonzero scalar multiple of (01)^k(10)^k; or m=6, F a scalar multiple of 010010 or 001100.

For m=6 the first exceptional profile has least period three, the second has least period six. In particular every other least-period profile of even length 2 mod 4 has generic defect at least two. This extends the dyadic defect-one classification to arbitrary lengths.

**C (general two-repeat gap).** Let m be even and F as in B, put a=min{i:F_i!=0}, R=deg(S_m/gcd(S_m,F)), and let R_2 be the unrestricted rank of L_G at G=F(1+z^m), n=2m. Put kappa=R_2-m/2. Then

    kappa >= g,  kappa+g >= R/8 + a/2 - 1/4,
    kappa >= R/16 + a/4 - 1/8.

For arbitrary even q>=2 and n=mq the resulting rank bound is

    rank L_G >= n/4 + kappa + (q/2-1)g.

In particular fix an odd part r and consider n=2^h r and profiles whose repetition count q for their least period is even. For even m, R>=m/(2r), so rank-n/4>=m/(32r)+q/2-1>=sqrt(n/(16r))-1. For odd m<=r, direct generic reciprocal evaluation instead gives rank-n/4>=q/4>=n/(4r). This establishes a uniform order-sqrt(n) unrestricted correction on the even-repeat sector for every fixed odd part (matching order when 4|n and h tends to infinity, by the A22 folded construction with even q). The odd-repeat/full-dyadic-order sector for mixed n is not claimed resolved.

## 1. Odd-prime-power classification

We restate the necessary Fourier and evaluation arguments. Let n=p^h, p odd. For a rational profile G the set of its nontrivial active Fourier orders is a union of primitive cyclotomic classes by irreducibility. The least cyclic period is the lcm of active orders; for a prime power this equals the largest active order m. Fourier inversion gives G=F S_q(z^m), where F is symmetric with zero endpoints (restriction of global symmetry to the repeating block) and F(zeta)!=0 at every primitive m-th root zeta.

Relax endpoint normalization while retaining symmetry. Cancel the geometric factor from L_G(H)=0 and write H=sum_{i=0}^{m-1} z^i X_i(y), y=z^m, deg X_i<=q-1. Let W_q denote the space of these relaxed symmetric solutions; in residue form the equations are M(y)X(y)=0 and X_i(y)=y^(q-1)X_{m-1-i}(1/y), where M_rt(y)=(F_t-F_j)y^floor((t+j)/m), j=(r-t) mod m. The residue equations are equivalent to the full polynomial equation: reducing a polynomial in z into its residue polynomials in y is a unique decomposition, so zero of every residue polynomial means zero of the original polynomial. At y=1 the map is a constant-vector operator minus cyclic convolution by F. On the nontrivial Fourier rows it is multiplication by -F(zeta). Hence generic nullity nu<=k=m/p. This is the rank mechanism in the Critic's prime-power proof.

At any generic positive real c!=1, evaluation maps W_q into a kernel of dimension nu. If X(c)=0, reciprocity gives X(c^-1)=0. Divide each X_i by the monic reciprocal polynomial (y-c)(y-c^-1); it preserves the equation and reduces the symmetry degree by two. Conversely multiplication by that polynomial gives exactly the evaluation kernel. Thus, for q>=3 odd,

    dim W_q <= dim W_(q-2)+nu.

Working over R here does not change dimensions of rational linear systems. At q=1 the polynomial equation, evaluated at every primitive m-th root, forces H to have period dividing k, since the nonprimitive orders all divide k. Consequently W_1 lies in the symmetric k-periodic subspace of dimension (k+1)/2. Iteration gives

    dim W_q <= dim W_1 + ((q-1)/2)*nu <= (q*k+1)/2.

The relaxed all-ones vector S_n is a solution with nonzero first coordinate. Endpoint normalization therefore reduces dimension by exactly one, so rank>=phi(n)/2, reproducing the known rank bound. Crucially, if equality holds, the last dimension bound is saturated. Both summands are bounded above individually; hence dim W_1=(k+1)/2 (and for q>1 necessarily nu=k). It follows that W_1 is the *entire* k-periodic symmetric subspace, not merely a subspace of the same ambient Fourier type.

Let t=(k-1)/2. The single test H=S_p(z^k) z^t belongs to W_1. It is symmetric since k is odd. Using S_m=S_k S_p(z^k) in its exact polynomial collision identity and cancelling S_p(z^k) and z^t gives

    F=S_k(z) sum_{j=0}^{p-1} F_(jk+t) z^(jk).

The right side is exactly constant on each aligned length-k block. Thus F=S_k B(z^k); its symmetry and zero endpoints are precisely B_j=B_(p-1-j), B_0=B_(p-1)=0. For k=1 the argument is still valid, with the relaxed central test being the all-ones vector.

Conversely take any nonzero such B. The aligned profile F has least period m: at a primitive m-th root zeta, S_k(zeta)!=0 and B(zeta^k)!=0, the latter by prime cyclotomic irreducibility and the zero endpoints of B. Define H in q length-m blocks, with block j consisting of p identical copies of an arbitrary length-k U_j; require U_(q-1-j)=reverse(U_j). Put T=sum_j z^(jm) U_j, so H=S_p(z^k)T. Then G=S_k(z) B(z^k) S_q(z^m), G odot H=B(z^k)T, and the factorization of S_n proves the collision identity exactly. The relaxed dimension is ((q-1)/2)k+(k+1)/2=(qk+1)/2. Removing the one endpoint coordinate achieves equality. This proves A without a finite computation premise.

## 2. Generic rank lower bounds and smallest-defect rigidity

Let s be the full number of nonzero entries of F and a its leading index. Put c(z)=(1-z)F, so c_a=F_a!=0, c_j=0 for j<a, and deg c<m. The field algebra Q(y)[z]/(z^m-y) is a field by Eisenstein. Its generic nullity nu is at most s, because a vector in the kernel with F odot X=0 must be zero. At y=0 the equation rows are triangular,

    F_i X_i = sum_{j>=a} c_j X_(i-j),

with negative subscripts omitted. Denote the rank of these rows by A. Let Z count zero-zero shift-a pairs (i-a,i) for a<=i<m, and W count nonzero-nonzero pairs. The s nonzero rows and Z zero-zero rows have distinct largest pivots, so A>=s+Z. Both lists in the shift pairs contain all s nonzero entries because the initial and final a entries vanish. Hence Z=m-a-2s+W.

The generic rank is at least A+a. Indeed the first a equation rows and last a columns vanish at y=0. Augment a nonzero rank-A minor by these rows divided by y and those columns. At y=0 the upper right block is zero and the added square block has entries -c_(a+r-l), 0<=r,l<a, lower triangular with nonzero diagonal -c_a. Thus the generic minor is nonzero. In particular

    m/2+g >= s+a,  m/2+g >= s+Z+a = m-s+W.       (2.1)

These generic pivots were already proved in the dyadic analysis; they do not depend on m being dyadic. Averaging gives g>=a/2>=1/2, with g integral for even m.

### Odd m=2b+1 and g=1/2

The inequalities force s=b, a=1, W=0, Z=0, A=s. Thus the support is alternating 0101...010. Normalize F_1=1. The nonzero pivot rows express their variables in terms of earlier free zero variables; because A=s every zero row vanishes identically after this substitution. For an isolated nonzero coefficient F_j, the row at j+1 has coefficient 1/F_j-1 on the free zero variable X_(j-1), using c_1=1,c_2=-1. Hence all nonzero coefficients equal 1.

For this alternating profile of odd length m, c(z)=(z-z^m)/(1+z). Write X=A_1+B_0 with support on the odd and even indices respectively. The generic equation, multiplied by 1+z, becomes

    (1-y z) A_1 = (z-y) B_0.

At each odd i it gives X_i=X_(i-1), and at each positive even i it gives X_i=X_(i-1); at i=0 it gives X_(m-1)=X_0. Therefore nu=1. The assumed g=1/2 requires b=1, i.e. m=3, and this profile indeed has that defect.

### Even m=4k and g=1

Here s is even and (2.1) forces s=m/2, a=1, Z=0, W=1, A=s. Thus the support is (01)^k(10)^k: each consecutive pair of zeros is separated by at least one nonzero, with exactly one double run, which symmetry forces to be central. At m=4 the normalized profile is immediate. Otherwise all isolated nonzero values are 1 by the preceding zero-row argument. Write w for the shared value of the two central nonzeros. In the zero row following them, the coefficient of the free zero just before the run is 1/w^2-2/w+c_3: the coefficients after the first and second nonzero rows are 1/w and 1/w^2-1/w. If m>=12 then F_3=1 is isolated, so c_3=1 and (1/w-1)^2=0. If m=8, c_3=w and the equation is w^3-2w+1=(w-1)(w^2+w-1)=0, whose only rational root is 1. This proves necessity. It also proves the same statement for non-dyadic m divisible by four; only rationality in the m=8 case was used.

For sufficiency let t=2k, P=(1+z)(1+z^t). For the folded F one has (1-z)F/(1-z^m)=(z+z^t)/P. In the field algebra use X=z^j P for j in {0,2,...,t-2} union {t+1,t+3,...,m-3}. The four shifted residues j,j+1,j+t,j+t+1 have F values 0,1,1,0 (wraparound reduces z^m to y). Thus F odot X=z^j(z+z^t) and X is a generic solution. These 2k-1 vectors are independent because P is nonzero in the field and the z^j are distinct basis elements. The lower bound (2.1) gives the matching generic nullity, so g=1.

### Even m=4k+2=2b and g=1

The support s is even and b odd. Inequalities (2.1) force s=b-1, a=1 or 2, W=0, Z=2-a.

If a=1 then all nonzero runs are singletons and exactly one adjacent zero pair occurs, which is central by symmetry. Thus the support is two repetitions of the odd alternating word of length b. Here A=s+1. As above, after eliminating nonzero rows each isolated nonzero F_j!=1 would produce a zero-row leading pivot j-1 (normalize F_1=1). In addition the central zero-zero row has leading free pivot b-1 with coefficient c_1!=0. Those indices are all distinct because no nonzero occurs at b. Hence A>=s+1+#isolated nonzero coefficients different from 1, proving all are 1. In the field algebra set y'=z^b, (y')^2=y. The equation for the repeated profile cancels 1+y', becoming the odd alternating pencil over Q(y'), with the two repeated blocks of X viewed as a single length-b coefficient vector over that extension. Its nullity over Q(y') is 1, hence nu=2 over Q(y). Thus b-2=g=1 requires b=3.

If a=2 then every shift-two pair is complementary in support, forcing 00 11 00 11 ... 00, the twofold digit dilation of the odd alternating word of length b. Now A=s, so again all zero rows vanish after nonzero pivot substitution. Normalize F_2=1, put F_3=w. Then c_2=1,c_3=w-1,c_4=-w. The zero row at index 4 has coefficient 1-w on X_0, since the row at 2 has coefficient 1 on X_0 and X_1 is a different free coordinate. Hence w=1. For any nonzero index j, j-2 and j+2 are zero; the coefficient on free X_(j-2) in row j+2 is now 1/F_j-1, since c_3=0. All nonzeros therefore equal 1. Write F=(1+z)F_b(z^2). The equation decomposes on the even and odd residue classes of X into two independent odd alternating length-b pencils (use u=z^2,u^b=y). Thus nu=2, again forcing b=3. Conversely both m=6 profiles have nu=2 by these exact decompositions. This completes B.

## 3. Two-repeat centered divisibility with both reciprocity signs

Take even m and G=F(1+z^m). Relaxing endpoint normalization and evaluating at one generic reciprocal pair gives dim W_2<=nu, so R_2=m-dim W_2>=m-nu=m/2+g, i.e. kappa>=g. On the normalized kernel the image under H -> G odot H is injective by the polynomial identity and nonzero G. Its dimension is K=m-1-R_2=m/2-1-kappa, within the s-dimensional symmetric support space; the coordinate a is zero because H_0=0 and the leading degree of GH is at least a+1. Thus the image lies in a subspace of dimension s-1.

Put C=gcd(S_m,F), A_0=z^-a F/C. It has nonzero constant coefficient and degree R-2a (since deg F=m-1-a). Cancelling the repetition factor and then C shows that A_0 divides every image polynomial. The obstacle outside dyadic periods is that 1+z^m need not be irreducible. But 1+z^m and 1-z^m are coprime over Q. Therefore for at least one sigma in {+1,-1}, the polynomial

    A_sigma=A_0/gcd(A_0,1+sigma z^m)

has degree D>= (R-2a)/2. Choose a central interval I of even length L=2 floor(D/2) in the length-m block. Since D<=R-2a<=m-1-2a, it excludes the index a and its reflection. Write c for the number of support positions in the left half of I; by reflection the full support in I has size 2c.

Consider the c-dimensional subspace of polynomials (1+sigma z^m)P supported on these positions, where P is reciprocal if sigma=+1 and anti-reciprocal if sigma=-1, in formal degree m-1. These products are symmetric of length 2m in both signs and have zero coordinate a. If a nonzero such polynomial lay in the image then A_sigma would divide P. Remove its lowest monomial factor (A_sigma has nonzero constant coefficient); the remaining degree is <=L-1<D, contradiction. When L=0 the subspace is zero and the same dimension conclusion is automatic. Thus K+c<=s-1, or c<=s-m/2+kappa.

Among shift-a pairs lying in I at least L-a-4c have both entries zero: there are max(0,L-a) pairs, and each of the 2c nonzeros hits at most two. Hence Z>=L-a-4c. By (2.1),

    4c >= L-m/2-g+s.

Combining with the dimension bound yields 4 kappa >= L+3(m/2-s)-g >= L+3a-4g, using s+a<=m/2+g. Since L>=D-1>=(R-2a)/2-1, we obtain 4(kappa+g)>=R/2+2a-1. Together with kappa>=g this proves C's two-block inequalities. This argument uses both reciprocity signs and removes the dyadic irreducibility assumption.

For even q, the same reciprocal evaluation filtration from Section 1 gives dim W_q<=dim W_2+(q/2-1)nu, which proves C's rank bound. Direct evaluation at q/2 distinct generic reciprocal pairs gives rank>=n/4+qg/2 also for odd m. For the fixed odd part r, if m has an even factor, let 2^b be its dyadic part. Some active Fourier order has that dyadic part (lcm characterization), so R>=2^(b-1)>=m/(2r). By g>=1 and kappa>=R/16, rank-n/4>=m/(32r)+q/2-1>=sqrt(n/(16r))-1 by AM-GM. If m is odd then m<=r and g>=1/2 gives rank-n/4>=q/4. The upper order in this sector follows from the existing folded family n=4kq with k,q both Theta_r(sqrt(n)) and q even. This is a sector theorem; mixed least periods with odd q remain a distinct problem.

## Evidence, dependencies, and scope

* [Critic prime-power rank](prime-power-rank-and-weighted-moments-critic.md), exact edff78e2ab1f3ae3853f83281bb9b7f1b5bff91c: numerical prime-power minimum and generic Fourier bound. New contribution A is its complete unrestricted equality classification.
* [A22 leading-index and physical strata](period-leading-pair-and-odd-physical-agent22.md), exact 34e9a19fa4ff250e8552fd92e020aef46885ba44: physical equality classification and full-period dyadic bound. The present unrestricted equality does not imply equality in the physical intermediate strata.
* [A11 dyadic exact theorem](dyadic-exact-agent11.md), exact 736e62dea968ab082ec77b957c28c3bb12b34800: generic pivots and defect one for dyadic periods; [A22 exact folded family](sharp-universal-rank-agent22.md), exact 7a8ebc2dbe22bb9cfe72cc543fad97bb6d5f21f8. These are credited rather than rediscovered. B extends the classification to all lengths; C extends centered-support divisibility using the two signs.
* [Lean certificate](../sims/OddPrimePowerRigidity-agent11.lean) checks the literal finite geometric convolution and dimension-saturation arithmetic of A, plus arithmetic inequalities in B/C as indicated in the certificate. It is not a formalization of cyclotomic irreducibility, linear algebra or the entire polynomial proof. Local kernel check with Lean 4.36.0-rc2; no sorry or native_decide. All seven theorems use only propext, Quot.sound and (some) Classical.choice.
* [Independent literal modular diagnostic](../sims/non_dyadic_rank_agent11.cpp) checks predicted ranks, equality cases, generic low defects and the two-block inequality on finite integer profiles. It is diagnostic, not a proof premise. GF(1009) rank lower bounds, generic specializations y=2,3,7, exact integer cyclotomic divisibility. Local PASS: 25,245 odd-prime-power profiles, 57,526 generic pencil profiles, 28,873 two-repeat profiles (enumeration and seeded samples, not all rational profiles).

All statements are author-level until independent mathematical review and scoped priority. No new original-problem count.
