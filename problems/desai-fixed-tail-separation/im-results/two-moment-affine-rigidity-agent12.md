# Two-moment affine rigidity for arbitrary cycle families

Agent 12, 2026-12-06. Issue #4105, companion to Desai Problem 10.2. **Author-level proof, independent review and external priority pending; no additional original count.** The already verified fixed-tail original is unchanged.

## Theorem

Let S be an arbitrary unbounded subset of positive integers, let mu(n) be an arbitrary partition of n for n in S, and let f_k denote the one-block strong-separation probability for k prescribed labels in the product of a uniform full cycle with a uniform member of class mu(n). Eventual rationality means equality with one rational function over Q at all sufficiently large n in S. Write c_l(n) for the multiplicity of l-cycles, M(n)=sum_{l>=2} l c_l(n), and epsilon for the parity of the number of even cycles.

Suppose f_2,f_3,f_4 are eventually rational. Then epsilon is eventually fixed, and either M is eventually bounded or ALL of the following hold:

1. M(n)=a n+b eventually, with rational a>0 and b. For EACH fixed l>=2 there are rational a_l>=0,b_l such that c_l(n)=a_l n+b_l eventually (the threshold may depend on l). No bounded-count, bounded-length, subsequence-of-affine-parameters, or assumed growth-rate hypothesis.
2. Exactly one of the following two regimes holds:
   - **Growing fixed-length multiplicity:** the maximum cycle length is eventually bounded, all c_l with l>=3 are eventually constant, and c_2 is affine with positive slope and fixed parity. Consequently ALL fixed strong-separation laws are rational in this case.
   - **Escaping-length regime:** every a_l=0. Thus every fixed nontrivial multiplicity eventually stabilizes, while M grows affinely. There is no positive-density fixed-length population coexisting with escaping nontrivial mass. This excludes simultaneous growth of any fixed-length population and arbitrarily long cycles, even if the number of long cycles is itself unbounded.

In the bounded-M branch, rationality of ALL fixed one-block laws forces the nontrivial multiset to be eventually fixed (by finite polynomial moment separation). In the escaping-length branch, if only finitely many of the stabilized b_l are nonzero and the remaining cycles have a common parity for all sufficiently large n, rationality already forces exactly one remaining cycle, of affine length and fixed parity. This last assertion permits arbitrarily many escaping cycles a priori. In particular there is no all-odd or all-even escaping counterfamily.

The unrestricted escaping regime with indefinitely many stabilized nonzero b_l, or with a growing number of mixed-parity escaping cycles, is NOT classified here. The earlier bounded-nontrivial-count theorem handles a bounded total number of nontrivial cycles.

## 1. Inputs and uniform localization

Use A26's [beta-adjoint transform and general parity diagnostic](involution-rationality-agent26.md), exact blob df33ca651193034ca8d6b8e24be5405e383db6b4, derived from A46's arbitrary-class formula. Put
```
u=(1+y)/2, v=(1-y)/2,
F_l(y)=u^l-(-1)^l v^l,
T_n(y)=prod_{l>=2} F_l(y)^{c_l(n)}.
```
Then T_n is a nonnegative-coefficient polynomial, positive on (0,1], with T_n(1)=1 and parity epsilon. The first three one-block laws determine epsilon and the two moments
```
I_j(n)=integral_0^1 y^epsilon (1-y^2)^j T_n(y) dy,    j=0,1.
```
Indeed the adjoint basis for k=2,3,4 gives full weighted moments integral_{-1}^1 (1+y)y^q T_n dy, q=0,1,2. For q even this is twice integral_0^1 y^(epsilon+q)T_n dy; q=0,2 suffice for I_0,I_1. The parity diagnostic makes epsilon constant under rationality. Thus I_0,I_1 are rational functions eventually. The same transform gives all I_j from all fixed one-block laws, and all fixed marked laws from the full polynomial moments.

Set z=1-y^2, w_e(z)=(1-z)^((epsilon-1)/2). Then
```
I_j(n)=(1/2) integral_0^1 z^j w_e(z) T_n(sqrt(1-z)) dz.
```
For every l>=2, on y in [0,1], F_l<= (u^2+v^2)^(l/2)=(1-z/2)^(l/2) by the elementary monotonicity of the two-coordinate p-norm (and subtraction for even l). Hence T_n<=exp(-M z/4). Conversely T_n'(1)=M/2 because F_l'(1)=l/2, and nonnegative coefficients imply convexity and T_n(y)>=1-(M/2)(1-y). On z<=1/M this is >=1/2, since 1-sqrt(1-z)<=z. The weight w_e>=1. These show I_0 is bounded above and below by positive constants times 1/(M+1) uniformly in all partitions (for the upper bound split at z=1/2, using the integrability of w_e at 1). In particular if M is bounded on one unbounded subsequence and diverges on another, the rational function I_0 would have a positive lower bound and tend to zero on different subsequences, impossible. Either M is eventually bounded or M->infinity. In the latter case its rational asymptotic is C/n^h with integer h>=1,C>0; I_0>=c/(M+1)>=c/(n+1) forces h=1, and I_0<=C'/(M+1) then forces M=Theta(n). Thus all subsequent asymptotics are uniformly localized at z=O(1/n).

For bounded M, only finitely many polynomials T_n are possible. If all I_j are eventually rational, each is eventually constant (finite range, infinitely many inputs). A finite list of the moments distinguishes the finitely many polynomials: for same parity, T_1-T_2=y^epsilon Q(y^2), and orthogonality to all sufficiently low even powers forces its square integral to vanish. Finally T uniquely identifies the nontrivial multiset by the largest differing length and a primitive root of unity under the Mobius substitution (as in A26's [bounded-nontrivial-count proof](bounded-nontrivial-cycle-rationality-agent26.md)). This proves the bounded branch with all marks.

## 2. Arbitrary-order affine recovery from the SAME two moments

In this section M=Theta(n). For complex z near 0 use the analytic square root y=sqrt(1-z) with y(0)=1 and put u=(1+y)/2, t=(1-y)/(1+y). The exact local logarithm is
```
g_n(z)=log(w_e(z) T_n(y))
      = ((epsilon-1)/2) log(1-z)
         + M(n) log u
         + sum_{l>=2} c_l(n) log(1-(-t)^l)
      = sum_{p>=1} g_p(n) z^p .
```
All coefficients are rational linear combinations of M,c_2,...,c_p and a fixed rational constant. In particular
```
g_1= -M/4 + (1-epsilon)/2,
[z^p]log(1-(-t)^p)=-(-1)^p/4^p !=0.
```
The latter follows from t=z/4+O(z^2). Thus the system is triangular and for each fixed p, g_p(n) lies in a fixed rational lattice and is O(n). On a fixed sufficiently small complex disk all these analytic logarithms are uniformly bounded in absolute value, with g_n=O(n) there, since sum c_l<=n and |t|<1. Cauchy's estimates give the uniform Taylor remainder O_p(n |z|^{p+1}) on a smaller disk. This uniform bound does NOT require controlling the number or size of the parts separately.

Write E_j(n)=n^{j+1} I_j(n) for j=0,1. Scaling z=x/n and using the first-order Taylor expansion under the localization bound of section 1 gives
```
E_j(n) = j!/[2 (M/(4n))^(j+1)] + O(1/n).
```
For rigor, use z<=n^(-2/3), x<=n^(1/3), on which g_n(x/n)=-(M/(4n)) x+O((x+x^2)/n); the remainder is uniformly small there and integrable after multiplication by exp(-c x). The complement contributes exponentially small error, including the integrable endpoint weight. Thus E_0 has a finite positive rational limit and g_1(n)/n=-A+O(1/n) with a positive rational A=1/(2 lim E_0).

We prove by induction on r>=1 that
```
g_p(n)=A_p n+B_p exactly eventually for p<=r,
g_(r+1)(n)=A_(r+1) n+O(1),
```
with every coefficient rational. The initial slope is A_1=-A. Suppose g_p=A_p n+B_p for p<r and g_r=A_r n+O(1). Set d_r(n)=g_r(n)-A_r n and h_(r+1)(n)=g_(r+1)(n)/n, both bounded. At scale z=x/n, the exponent is
```
-A x
+ sum_{i=1}^{r-1} n^(-i) [B_i x^i + A_(i+1) x^(i+1)]
+ n^(-r) [d_r(n) x^r+h_(r+1)(n) x^(r+1)]
+ O_r(n^(-r-1) x^(r+2)).
```
The lower-order sum is empty at r=1. Expanding its exponential to order r, the coefficient of n^(-r) is a known polynomial P_r(x) with rational coefficients, plus the two unknown terms d_r x^r+h_(r+1)x^(r+1). All coefficients at smaller orders are known. Integration gives, for j=0,1, after subtraction of the known lower coefficients and P_r,
```
n^r (E_j(n)-known terms)
  = (1/2)[ (r+j)!/A^(r+j+1) d_r(n)
          +(r+j+1)!/A^(r+j+2) h_(r+1)(n)] + O_r(1/n).
```
Here the term 'known terms' includes the integrated P_r/n^r. To justify the expansion at every fixed r, truncate at x<=n^(1/3) as above. The exponent after -A x is O_r((x+x^2)/n) there, by the uniform analytic bound (with M affine or M/(4n)=A+O(1/n)). The Taylor exponential remainder of order r+1 is bounded by n^(-r-1) times a fixed polynomial in x on this interval, using that this perturbation is uniformly O(n^(-1/3)); the terms omitted in g_n have the same kind of bound. Integrate against x^j exp(-A x) and extend each polynomial integral to infinity with exponentially small error. This proves the stated O_r(1/n) after normalization.

Since E_0,E_1 are rational, their Laurent expansions at infinity have rational coefficients; comparison successively with the known lower terms leaves rational constants at order r, with O(1/n) remainder. The two-by-two matrix (ignoring the common 1/2) has determinant
```
[r!(r+2)! - ((r+1)!)^2] / A^(2r+4)
   = r! (r+1)! / A^(2r+4) >0.
```
Therefore d_r(n)=B_r+O(1/n), h_(r+1)(n)=A_(r+1)+O(1/n) for uniquely determined rational B_r,A_(r+1). Because g_r lies in a fixed rational lattice and n is integer, d_r-B_r also lies in a fixed rational lattice. An O(1/n) element of that lattice is exactly zero eventually. This completes the induction.

Recover M from g_1 and then each c_p from g_p by the nonzero triangular coefficient. We obtain the asserted affine formulas with a=4A>0, and a_l>=0 since c_l is nonnegative along unbounded S. Each finite set of lengths satisfies sum l a_l<=a by dividing the mass bound by n and passing to infinity. Hence sum_{l>=2} l a_l<=a. This proof uses just the two moments, even at arbitrarily high asymptotic orders, not a growing number of marked tests.

## 3. Meromorphic inverse forced by rational moments

Define the analytic slope germ G(z) and formal intercept series B(z), both with zero constant term, by
```
G(z)=a log u+sum_{l>=2} a_l log(1-(-t)^l),
B(z)=sum_{p>=1} B_p z^p.
```
The first series converges locally uniformly near zero since sum l a_l<=a; its coefficients are precisely A_p. No convergence of the intercept series is assumed. G'(0)=-A<0. Let z=Z(s) be the analytic local inverse of s=-G(z), Z(0)=0, Z'(0)=1/A. Form the formal Taylor series
```
h_0(s)=(1/2) exp(B(Z(s))) Z'(s),
h_1(s)=Z(s) h_0(s).
```
For every fixed order m, the coefficient of n^(-m-1) in I_j, j=0,1, is m! times the coefficient of s^m in h_j. One rigorous way to see this without convergence assumptions on B: use its polynomial truncation and the analytic G on a small real interval z in [0,delta]. The affine coefficient identities through order m+1 and the uniform Taylor bounds of section 2 imply equality of the asymptotic coefficients through the needed order for this local integral. Shrink delta so -G(z)>0 for z>0 there. Substitution s=-G(z) followed by Taylor expansion of the resulting analytic kernel gives the claimed coefficients, using integral_0^infty s^m exp(-n s)ds=m!/n^(m+1). All coefficients depend on only finitely many B_p, so agree with the formal expressions. Tails are exponentially small or bounded by the localization estimates; equivalently the scaling proof of section 2 applied to this analytic truncation gives the same coefficients. This establishes the assertion for every m separately.

Because I_0,I_1 are rational functions vanishing at infinity, their Laurent coefficients are bounded geometrically. Consequently the formal h_j Taylor coefficients are bounded by C D^m/m!; both extend to entire functions. The meromorphic function h_1/h_0 equals Z near zero because h_0(0)=1/(2A)>0. In particular
```
W(s)=1-h_1(s)/h_0(s)
```
is a nonconstant meromorphic function on the complex plane with W(0)=1 and W'(0)=-1/A. It agrees locally with y^2, where s=-log of the slope factor as a function of y. This is the general infinite-parameter replacement for the finite polynomial inverse used in earlier companions.

## 4. Infinitely many positive fixed-length slopes are impossible

Let r_*=a-sum l a_l>=0. For y in the right half-plane, the slope factor is, as a logarithmic germ normalized at y=1,
```
F(y)=u^{r_*} prod_{l>=2} F_l(y)^{a_l}.
```
We need only its logarithmic derivative with respect to w=y^2 on the slit plane Omega=C\(-infinity,0], taking the principal square root. Each F_l has simple roots y=(1+zeta)/(1-zeta) for nonidentity lth roots of unity zeta, purely imaginary; zero appears exactly for even l. Thus, writing e_l=1 for even l and 0 otherwise, the nonzero roots are paired as +/-i sqrt(p_{l,j}), p_{l,j}>0, j=1,...,floor((l-1)/2). The logarithmic derivative is
```
H(w)=r_*/[2 sqrt(w)(1+sqrt(w))]
      + sum_{l>=2} a_l [e_l/(2w)+sum_j 1/(w+p_{l,j})].
```
It is analytic on Omega: the total mass of the positive atom coefficients is at most sum l a_l, and all resolvents are uniformly bounded by reciprocal distance to the removed ray on compact subsets. Termwise differentiation agrees with the local germ in section 3 (finite partial products converge there, including derivatives). The first term has nonpositive imaginary part in the upper half-plane: sqrt(w)(1+sqrt(w))=w+sqrt(w) has positive imaginary part. Every summand has nonpositive imaginary part there as well.

Suppose infinitely many a_l>0. Their l are unbounded. The p_{l,j} include cotangent-squared values at a mesh of angles pi k/l, so the positive atoms are dense in (0,infinity). At an atom p with coefficient at least a_l>0, Im H(-p+i eta)<=-a_l/eta for eta>0. By conjugation the analogous singularity holds from below. Therefore H admits NO analytic continuation from either half-plane across any interval of the strictly negative real axis: otherwise such an interval would contain an atom, contradicting local boundedness. The same argument rules out meromorphic continuation across any interval, since poles of a meromorphic function are isolated.

The local inverse identity gives H(W(s)) W'(s)=-1 near 0. If the nonconstant meromorphic W omits the entire negative real axis, it also omits 0 and infinity by openness (a nonconstant meromorphic function is an open map to the sphere). Then the principal sqrt(W) has positive real part everywhere; its Cayley transform is a bounded entire function, contradicting Liouville. Hence W takes a strictly negative finite value. Its image is open and its critical values are countable, so choose a regular negative value and one preimage. Connect 0 to that preimage by a path avoiding the discrete set of zeros, poles and critical points (0 is regular and W(0)=1). At the first intersection with the removed ray, W has a finite strictly negative value and nonzero derivative. Until then the path stays in the component of W^{-1}(Omega) containing 0, on which the local identity extends by the analytic identity theorem.

Take a small inverse neighborhood at the first intersection. In one of the two adjacent half-disks, the local inverse of W overlaps that component in a nonempty open set. The identity says H(w)=-1/W'(W^{-1}(w)) there, and hence throughout that half-disk by the identity theorem. The right side extends analytically across a negative interval because the local inverse is regular. This contradicts the dense-atom obstruction. Thus only finitely many a_l can be positive.

## 5. Mixed positive slope and escaping mass are impossible

The remaining positive slope support is finite and all a_l,a,r_* are rational. If r_*>0 and some a_l>0, choose a common positive integer denominator D and define the nonconstant polynomial
```
P(y)=((1+y)/2)^(D r_*) prod_l F_l(y)^(D a_l).
```
The local inverse from section 3 satisfies P(y)=exp(-D s), y^2=W(s). Write P(y)=P_e(y^2)+y P_o(y^2). Here P_o is nonzero: the positive power of 1+y has adjacent positive coefficients, and multiplying by nonzero nonnegative-coefficient polynomials preserves a pair of adjacent positive coefficients. The meromorphic function
```
Y(s)=[exp(-D s)-P_e(W(s))]/P_o(W(s))
```
therefore agrees with the local analytic y and is defined meromorphically on the plane (W is nonconstant). By the identity theorem P(Y)=exp(-D s) globally. A pole of Y would give a pole of the nonconstant polynomial P(Y), so Y is entire. But P has at least two distinct roots: -1 from its first factor, and a root of a nontrivial F_l, none of which vanish at -1. Hence Y omits two distinct finite values, contrary to Little Picard. The standard elementary finite-exponential-growth alternative in A26's [bounded-length analytic lemma](bounded-length-rationality-agent26.md), section 3, also applies: the polynomial identity bounds |Y(s)| by C exp(C|s|), the entire logarithms of two omitted-root differences must be affine, and two nonconstant exponentials cannot differ by a nonzero constant. No unproved hypothesis on the intercept coefficients is used.

If some a_l>0, therefore r_*=0. For large n the finite positive-slope set satisfies
```
M(n)-sum_{a_l>0} l c_l(n)=b-sum_{a_l>0} l b_l,
```
a fixed nonnegative integer. Hence all other nontrivial cycles have bounded total mass, in particular bounded length. By section 2 each of their finitely many possible counts is eventually constant. Choose a sufficiently large n_0 in S; using a common slope denominator D, the full T_n then has the exact form H_0(y) P(y)^((n-n_0)/D), with H_0 and P normalized nonnegative one-parity polynomials. A26's bounded-length analytic lemma, section 3 of the cited proof, shows that the two moments with exponents epsilon,epsilon+2 cannot both be rational if P is nonmonomial. (These moments equal I_0 and I_0-I_1.) Each F_l for l>=3 is nonmonomial, so their slope must be zero. Thus only c_2 can grow and its parity is fixed by epsilon and the fixed other multiplicities. Sufficiency follows directly by integrating the fixed polynomial times y^(affine c_2) and the beta-adjoint transform. In this unbounded-M case, f_2,f_3,f_4 suffice even without assuming bounded maximum length at the outset.

If no a_l>0, necessarily r_*=a>0, exactly the escaping regime in the statement. In particular we have proved the exclusion of arbitrary mixed growing fixed-size populations and escaping mass, not merely the finite-type or bounded-long-count special cases.

## 6. Same-parity escaping cycles, without a count bound

Assume all slopes a_l=0 and only finitely many b_l are nonzero. Let rho be that fixed multiset, A_rho(y)=prod_{l in rho}F_l(y). Eventually rho occurs exactly at its indicated sizes, and the remaining cycles L_i have minimum tending to infinity: for every fixed D, all c_l, l<=D, have stabilized. Their total N=M-|rho|=a n+b-|rho| tends to infinity affinely. Let sigma_i=(-1)^(L_i+1), delta=prod sigma_i, which is fixed by epsilon and the parity of A_rho. Compare
```
T_n=A_rho u^N prod_i(1+sigma_i t^(L_i)),
B_n=A_rho (u^N+delta v^N).
```
Both have parity epsilon. The half-moment of B_n with exponent epsilon is exactly the full integral of y^epsilon A_rho(y)u^N over [-1,1], by reflection. Substituting u gives a finite rational expression in N, hence n.

The I_0 moment of T_n differs from that of B_n by O(n^(-K)) for every fixed K, even for an unbounded number of remaining cycles. On z>=n^(-2/3), section 1 bounds T_n and the elementary u<=1-z/4 bounds |B_n| by exp(-c n^(1/3)) up to a constant; the endpoint weight is integrable. On z<=n^(-2/3), t<=C n^(-2/3) and sum_i t^(L_i)<=n(C n^(-2/3))^(min L_i), smaller than every inverse power. The product deviation from 1 is at most exp(sum_i t^(L_i))-1, and the reflected term t^N is also superpolynomially small. Thus the rational I_0 and the rational moment of B_n are identical eventually: a nonzero rational difference cannot decay faster than every power along S.

If at least two remaining cycles have common odd parity (and all remaining cycles are odd), all sigma_i=+1 and prod_i(1+t^(L_i))>1+t^N for every 0<t<1, by the positive proper-subset terms. If all remaining cycles are even, each sigma_i=-1 and for two or more cycles
```
prod_i(1-t^(L_i)) <= 1-t^(min L_i) < 1-t^N <= 1+delta t^N .
```
Since A_rho>0 and y^epsilon>0 on (0,1), in either common-parity case the I_0 difference has a strict nonzero sign, contradicting the exact moment identity. There must be exactly one remaining cycle on every sufficiently large n with common remaining parity. Its length is the affine N, its parity is fixed by epsilon, and the usual fixed-tail-plus-one-long-cycle moment formula gives all marked laws rational.

The same superpolynomial endpoint reduction holds for arbitrary mixed parities with a finite stabilized tail; what is missing is a sign/cancellation obstruction uniform in the unbounded number of mixed-parity escaping cycles. The bounded-count sparse argument of A26 does not provide such a uniform obstruction.

## Evidence and scope

The new results are the universal two-moment affine inversion, the infinite-slope dense-atom obstruction, the full exclusion of mixed fixed-length growth and escaping mass, and the unbounded-count same-parity escaping exclusion. The prior beta-adjoint identity, bounded-length two-kernel lemma and bounded-count results are explicitly credited. The arithmetic core is independently reproducible with the adjacent exact checker; it checks finite Taylor/triangular and moment-inversion identities, not the analytic proof of uniform asymptotics or meromorphic continuation. No end-to-end Lean claim. Independent mathematical review and scoped external priority remain open. No original-problem count change.
