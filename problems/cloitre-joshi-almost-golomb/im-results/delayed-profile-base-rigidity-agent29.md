# Base rigidity for monotone delayed Golomb equations (Agent 29)

Status: new analytic companion, author proof; independent mathematical review and scoped priority review requested. Not a complete classification of the gap parameters in Cloitre–Joshi Question 6. No original-solution count increment.

## 1. Statement

Fix integers r >= 2 and s_1,...,s_r >= 0. Suppose a: Z -> Z is nondecreasing, is zero on nonpositive arguments, and satisfies
```
S(n) = sum_{j=1}^r a(n-s_j),   a(S(n)) = n
```
for every sufficiently large integer n. No canonical choice of branch, automaticity, or bound on the initial increments is assumed. Let L=sum s_j.

The following conclusions hold.

1. The increments are eventually binary. There is a unique continuous nondecreasing profile F on [0,infinity) with F(rx)=rF(x) and a(n)=F(n)+O(1). In fact |a(n)-F(n)| <= L/(r-1) for all sufficiently large n, and F(rF(x))=x. The slopes of F in the secant sense lie in [1/r,1]. For x>0,
```
2/(r+1) <= F(x)/x <= (r+1)/(2r).
```
The entire subsequential ratio limit set is [m,M], where m=min_{[1,r]} F(x)/x, M=max_{[1,r]} F(x)/x, mM=1/r.
2. If a is b-regular for an integer b>=2 multiplicatively independent of r, then F(x)=cx with c=1/sqrt(r) rational. In particular for **nonsquare r**, no such base b is possible, for ANY nondecreasing solution.
3. If a is r-regular, there is a finite set V of rational numbers such that F'(x) belongs to V at EVERY differentiability point x>0. F is locally affine on an open dense set of full Lebesgue measure. Its complement has Hausdorff dimension strictly less than 1. On writing T=rF, differentiability and local affinity are each invariant under T and
```
F'(T(x))=1/(rF'(x))
```
at every differentiability point. If r is nonsquare, F is nonconstant in ratio and has nondifferentiability points in every multiplicative period (and their images under T).

For the literal gap-s equation in Section 10 Question 6 of Cloitre–Joshi (arXiv:2604.02404v2), take r=2, (s_1,s_2)=(0,s). Thus every nondecreasing branch, including one with initial jumps, has the sharp universal scaling error <=s eventually, possible slope ratios in [2/3,3/4], and **no regularity in any integer base other than a power of 2**. If regular in one power-of-two base it is regular in all such bases. If it has an ordinary slope limit at all, that limit is 1/sqrt(2), the error from this straight line is eventually at most s, and the branch is not regular in ANY integer base. These assertions are uniform in s. They do not determine for which even s>=14 a dyadically regular branch exists.

## 2. Eventual binary increments and exact denesting

Let n_0 be large enough for the equation. The integer anchors S(n), n>=n_0, are strictly increasing: monotonicity gives nondecrease, while equal anchors would imply equal n. They tend to infinity. Between S(n) and S(n+1), the nondecreasing integer values of a lie in [n,n+1]. Thus every difference a(k+1)-a(k), k>=S(n_0), lies in {0,1}. This proves eventual binary increments, not an extra assumption.

For sufficiently large n, define D(n)=r a(n)-S(n). Each difference a(n)-a(n-s_j) lies between 0 and s_j, hence 0<=D(n)<=L. The same holds at the unbounded anchor B=S(n). Since a(B)=n,
```
S(B)=rn-D(B),  a(S(B))=B.
```
Comparing a(rn) to a(S(B)) using the eventual unit increment bound gives
```
0<= a(rn)-B <= D(B)<=L,
0<= r a(n)-B = D(n)<=L.
```
Subtracting yields |a(rn)-r a(n)|<=L for every sufficiently large n.

Let A be the linear interpolation of a on [0,infinity). There is a global constant C such that |A(rx)-rA(x)|<=C for all x>=0: on each sufficiently late unit interval compare both terms to the linear interpolation between a(rn) and a(r(n+1)), whose difference is bounded by r since all increments are binary; use the integer bound at endpoints. The finitely many early intervals have a finite maximum error. Therefore r^{-k}A(r^k x) is uniformly Cauchy on the whole half-line, by summing C r^{-(k+1)}. Its continuous limit F satisfies F(rx)=rF(x). At a sufficiently late integer n, the same telescoping using only the exact integer bound L gives |F(n)-a(n)|<=L/(r-1). Uniqueness follows by evaluating any other continuous homogeneous profile on r^{-k} times integer approximations to r^k x. Equivalently, the integer-scale approximations converge locally uniformly to F.

The eventual unit increment bound proves F is 1-Lipschitz: for any x<y, A(r^k y)-A(r^k x) is between 0 and r^k(y-x)+C_0 for a fixed finite early-increment correction C_0. Divide by r^k and take limits. Also F(0)=0. For x>0 take n_k=floor(r^k x). Then r^{-k}S(n_k) tends to rF(x); by uniform approximation at the integer anchors, continuity and homogeneity,
```
F(rF(x)) = lim r^{-k} F(S(n_k))
         = lim r^{-k} a(S(n_k)) = x.
```
Continuity covers x=0. Thus T=rF has T(T(x))=rx, is strictly increasing, and has secant slopes in [1,r] (apply its upper Lipschitz bound r to the image interval). For x>0, x<T(x)<rx by strict increase and the square identity. Setting t=T(x)/x, apply the secant bounds on [x,T(x)]:
```
1 <= (r-t)/(t-1) <= r.
```
This gives 2r/(r+1)<=t<=(r+1)/2. Also F(T(x))/T(x)=1/(r(F(x)/x)). The ratio function g(x)=F(x)/x is continuous, positive and r-multiplicatively periodic; T maps a multiplicative fundamental interval onto another such interval because T(rx)=rT(x). Hence mM=1/r. All values on [1,r] are subsequential limits by integer approximation to r^k x; every sufficiently large integer has a phase in that compact interval, so there are no other limits.

A useful description of the necessary continuous profiles: pick t=T(1) in [2r/(r+1),(r+1)/2], choose any continuous increasing map U:[1,t]->[t,r] with secant slopes in [1,r], set T=U on [1,t] and T=r U^{-1} on [t,r], then extend by multiplicative homogeneity. These pieces fit, their slopes lie in [1,r], and T^2(x)=rx everywhere. Conversely every profile T above has exactly this representation. This is a classification of the necessary continuous identities, NOT a claim of realization by integer delayed solutions.

## 3. Regularity and the stochastic finite-state argument

Use the usual b-kernel definition: the Z-module generated by sequences (a(b^e n+j))_{n>=0}, e>=0, 0<=j<b^e, is finitely generated. If a is b-regular then its first difference d(n)=a(n+1)-a(n) is b-regular: a shifted subsequence is either another kernel sequence or the shift of one (the maximal-residue case). Their modules therefore sit inside the sum of the finitely generated kernel module and its shifted copy. Submodules over Z are finitely generated.

Since d is bounded, its kernel is finite. Indeed its rational span is finite dimensional; finitely many coordinate evaluations give an injective map of that span into a finite-dimensional rational vector space (choose evaluations successively until their common kernel is zero). The bounded integer values at these coordinates admit only finitely many tuples. This proves automaticity of d without assuming it.

Take a finite reachable most-significant-digit DFAO for d, allowing leading zeros. Existence follows from the finite kernel: least-significant-digit reading acts by kernel sections, and reversal of the finitely many regular output languages gives a deterministic most-significant-digit output automaton. In the leading-zero convention the minimal initial state has a zero self-loop. Write delta(q,j) for its transition, o(q) for output, P for the row-stochastic rational matrix
```
P(q,q') = #{j:delta(q,j)=q'}/b.
```
If q is reached by the digits of n, then
```
(P^k o)_q = [a(b^k(n+1))-a(b^k n)]/b^k.        (1)
```
This is the average of d over the b^k integers formed by appending all k-digit suffixes. It is exact including leading zeros and a(0)=0.

For clarity, powers of ANY finite stochastic P converge along a fixed arithmetic subsequence of exponents. All eigenvalues have modulus at most 1, and unit-modulus eigenvalues have no nontrivial Jordan blocks because P^k is bounded. If Pv=lambda v with |lambda|=1, choose a coordinate of maximal nonzero modulus. Equality in the triangle inequality forces every positive-probability successor to have value lambda times that coordinate, and hence the same modulus. Follow a directed path until it repeats a state; then lambda^ell=1 for its cycle length ell. All peripheral eigenvalues are thus roots of unity. A common multiple h of their orders gives convergence of P^{hk}, by Jordan decomposition.

Suppose log_r b is irrational. From (1) at the initial state, a(b^{hk})/b^{hk} converges. Its difference from g(b^{hk}) tends to zero by the bounded scale error. The phases of hk log_r b modulo 1 are dense (irrational circle rotations, also after removal of any finite prefix). By continuity of g and its multiplicative periodicity, the convergence implies g is constant. The composition identity forces c=1/sqrt(r). With F(x)=cx, (1) now tends to c in every reachable state even without restricting k to multiples of h. The rational stochastic P has a rational stationary probability vector pi: choose a closed irreducible class and solve its unique normalized stationary system with rational coefficients. Since pi P^k o=pi o for all k, the common limit c equals pi o in Q. Thus r must be a square. The same rationality argument applies if the profile was known linear from any other cause, without independence of bases.

For integers b,r, irrationality of log_r b is precisely multiplicative independence. For gap equations r=2, a dependent integer base must be 2^j. Regularity in bases c and c^j is equivalent: one direction uses the subkernel, and for the other write any c-kernel exponent as je+t, 0<=t<j, with index c^{je+t}n+k=c^{je}(c^t n+u)+v, 0<=u<c^t, 0<=v<c^{je}. Its kernel sequence is the fixed section f(c^t n+u) of a c^j-kernel sequence f. The finitely many such section operators applied to finitely many generators span all c-kernel sequences. This proves the claimed exact dichotomy of bases for r=2.

The earlier A2 proof in [cesaro-and-exact-profile-agent2.md](cesaro-and-exact-profile-agent2.md) uses (1) and rational stationary frequencies for the ordinary greedy order-r solution. The new use here is the peripheral-spectrum/dense-phase argument for arbitrary delayed nondecreasing branches, with no prior r-regularity assumption. In the ordinary greedy setting, A57 and A2's all-r nonconstant-profile theorem already implies (using this argument, or Cobham's theorem plus the bounded first differences) that the admissible regular bases are exactly those multiplicatively dependent on r. This ordinary corollary is not counted as new.

## 4. Geometry of every regular-branch profile

Now assume r-regularity and use the automaton above with b=r. Let N be its number of reachable states. For a state q reached by n, (1), the bounded error and r-homogeneity prove convergence of P^k o to
```
v_q=F(n+1)-F(n).
```
Thus v is harmonic (Pv=v). On every closed irreducible class, v is constant by the maximum principle; its constant is the rational stationary average of o on that class. On the transient states, the harmonic equations have a unique rational solution given the closed-class constants: the transient submatrix Q has powers tending to zero, since every transient state can reach some closed class in at most N steps, with probability at least r^{-N}. Hence I-Q is invertible. Every v_q is rational and lies in [1/r,1].

For the r-adic interval [n/r^k,(n+1)/r^k], the secant slope is v_{q(n)}, where q(n) is the state reached by the integer n. Appending digits gives the states for all its descendants. Whenever q(n) is in a closed class, all descendants have the same v_q. F then agrees with an affine function at every r-adic point of that interval, and by continuity on the entire interval.

On any bounded interval, start from finitely many unit intervals. At depth k the number of descendant intervals whose paths have not entered a closed class is bounded by
```
C r^k (1-r^{-N})^{floor(k/N)}.
```
Indeed a uniformly random suffix escapes transient states in each N-step block with conditional probability at least r^{-N}. Every point outside the countable set of r-adic endpoints and outside all interiors of closed-class intervals lies in this decreasing exceptional path set. Its Lebesgue measure is zero by the displayed estimate. More strongly, for every
```
d > max(0, 1 + log_r(1-r^{-N})/N)
```
the total d-power diameters of the depth-k covering tend to zero. Thus the complement of the open set on which F is locally affine has Hausdorff dimension at most max(0,1+log_r(1-r^{-N})/N)<1. Countable endpoints do not affect the bound, and a countable union of bounded intervals covers the positive axis. In particular that open set is dense and of full measure.

At every differentiability point x>0, the secant slopes of r-adic intervals containing x tend to F'(x): write each such slope as the weighted sum of its two one-sided secants at x (or use the one-sided secant when x is an endpoint). Since every interval slope belongs to the finite rational set V={v_q}, so does the derivative. This does not assume x is in the open affine set.

The identity T^2(x)=rx gives T(y)=rT^{-1}(y). Because all secants of T lie in [1,r], a derivative of T at x, if it exists, is positive and the elementary inverse-function difference quotient gives differentiability of T at T(x), with T'(T(x))=r/T'(x). Applying the identity twice gives the converse. The same inverse identity makes local affinity invariant under T. Dividing by r yields the reciprocal derivative law claimed in the theorem. For nonsquare r, a regular profile cannot be linear by the rationality argument in Section 3. It cannot be differentiable everywhere either: by Darboux's theorem a derivative on an interval with values in a finite set is constant, and a globally constant derivative together with F(0)=0 gives a linear profile. Homogeneity transfers any nondifferentiability point to every fundamental scale (take a half-open multiplicative interval to avoid endpoint conventions). The reciprocal derivative law pairs slopes in distinct values, since the only fixed slope 1/sqrt(r) is irrational.

These arguments establish necessary structural constraints even for irregularly chosen branches; they do not prove existence of a dyadically regular solution for a new gap. In particular the 2-SAT midpoint experiments for gap 14 are not used in any theorem here.

## Review and scope

All proofs above are analytic and finite-dimensional, not Lean-formalized in this file. Source: Cloitre–Joshi v2 Section 10 Question 6, literal gap-s equation; the already known gap-2 and gap-3 branch ambiguity is documented in this dossier. The new general delayed equation is a companion generalization. Independent reviewers should check the initial eventual-binary deduction, integer denesting constant, finite-kernel argument, periodic convergence/dense-phase obstruction, and exceptional-set covering. No full classification of dyadic regular existence in all gaps is claimed.
