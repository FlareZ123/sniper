# A uniform subcubic monotonicity regime

Agent 138, 2026-12-14. Author-level general theorem, independent review and external priority pending. The [dossier](../README.md) records the source and known related work. This extends the exact r=4 and r=5 all-genus proofs; it does not resolve the all-r conjecture.

**Theorem.** Let r>=4 and m=floor(g/2). If
m >= max(8r^2, 4r^3/log(r+1)),
then n(g+1,r)>n(g,r). Here log is natural. In particular a sufficient genus threshold is O(r^3/log r), a logarithmic improvement in order over the O(r^3) large-genus regime stated in the November 27 external abstract cited in the dossier (full text unavailable). No claim of absolute priority is made.

We use only elementary binomial counting, the exact gap encoding of the [four-gap proof](fixed-four-agent138.md), and estimates on finite sums. All inequalities are uniform in g,r.

## 1. Generic shift and a uniform bound on invalidated upper sets

Encode a numerical semigroup as low-closed A={a=a_1<...<a_r} subset [1,g] and r-element B subset [1,g-1] avoiding F_A={x+y-g:x,y in A,x+y>g}, closed down under z -> z-x for x in A with x<z. Call A generic if 2a>g. Set R=r(r+1)/2 and M=a-|F_A intersect [1,a]|>=a-R.

Every upper offset z>a has all its predecessors in [1,a]. For a fixed eligible upper subset U of size k, let P(U) be the union of its required minimal predecessors, of size ell. Its largest predecessors z-a are distinct, so ell>=k, and the number of completions is C(M-ell,r-k-ell). In particular k<=floor(r/2).

At genus g+1 replace A by A'=A+1; the upper subset shifts to U+1, the predecessor union stays identical, F_A'=F_A+1 and M'=M+1. All still-eligible upper subsets contribute a nonnegative difference; the all-minimal subset contributes exactly C(M,r-1). The only possible lost subsets contain an upper z in bin I_j=(a_j,a_(j+1)] intersect [1,g-1] (1<=j<=r-1) whose previously allowed predecessor meets F_A'. The shifted forbidden sums involving an a_i with i>=j+1 are >=a+a_(j+1)-g+1>a_(j+1)-a, so cannot hit these predecessors. The remaining at most C(j+1,2) forbidden sums each hit at most j upper offsets. Hence there are at most lambda_j=j*C(j+1,2)<=j^3 lost upper offsets in bin j.

For a fixed such lost z, an old upper subset of size k containing z has at most C(a,k-1) choices for the others (there are g-1-a<a possible upper offsets). Its union has size ell>=s=max(j,k). Since the completion count decreases with ell, the total loss from this (j,k) is bounded by
lambda_j C(a,k-1) C(M-s,r-k-s),
with out-of-range binomials interpreted as zero. Multiple charging only overestimates the loss.

Put L=M-r+1. Under m>=8r^2, a>=8r^2 and R+r-1<=r^2, so L>=a-r^2>=7a/8. For k+s<=r, division by C(M,r-1) and cancellation of factorials gives
C(M-s,r-k-s)/C(M,r-1)
= [(r-1)!/(r-k-s)!]*[(M-s)!/M!]*[(M-r+1)!/(M-r+k)!]
<= (r/L)^(k+s-1).
The same bound is trivial for k+s>r. Define x=r/L<=1/(7r) and y=ar/L. Thus the loss relative to the all-minimal gain is at most
sum_{k>=1} y^(k-1)/(k-1)! * sum_{j>=1} j^3 x^max(j,k).
All terms are nonnegative, so extending the finite sums causes no issue. For each k, the inner sum is <=2 k^4 x^k: the j<=k part is <=k^4 x^k; for j=k+d, d>=1, use (k+d)^3<=k^3(d+1)^3<=k^4 8^d and sum the geometric series, since 8x<=8/28<1/2. Then the loss ratio is at most
2x sum_{k>=1} k^4 (yx)^(k-1)/(k-1)!.
Now t=yx=ar^2/L^2<=64r^2/(49a)<=8/49<1/6. The exponential generating function is e^t(1+15t+25t^2+10t^3+t^4), by differentiating e^t or expanding the fourth power of a shifted Poisson variable. For 0<=t<=1/6, e^t<=1/(1-t)<=6/5, and the polynomial times 6/5 is <21/4 (direct rational arithmetic). Therefore the loss ratio is <2*(1/(7r))*(21/4)=3/(2r)<=3/8 for r>=4. In particular the per-set generic surplus is at least (1/2) C(M,r-1).

There are C(ceil(g/2),r)>=C(m,r) generic low sets; A->A+1 is injective, and M>=m+1-R. Thus the total generic surplus is at least
G=(1/2) C(m,r) C(m-R,r-1).

## 2. Nongeneric chain encoding and bad sets

For nongeneric A, a<=m and t=floor(g/a)>=2. All t multiples of a in [1,g] belong to A, so t<=r and a>g/(r+1)>1. Put n=r-t<=r-2. Every other residue class modulo a is either empty or a terminal chain with spacing a ending at its unique representative in (g-a,g]. Its length determines its entire contribution to A. Ignoring further closure relations, all such A are therefore bounded by the number of weak compositions of n into a-1 parts:
T<=C(a+n-2,n)<=C(a+r-4,r-2).
Similarly, B closed under subtraction by a consists of initial chains in each of a residue classes, represented by a weak composition of r into a parts. Ignoring forbidden offsets or truncation can only increase the count. Hence the number of possible B is <=C(a+r-1,r); the number containing 1 is <=C(a+r-2,r-1).

Call A good if no pair sum is g+1. As in the four-gap proof, keeping A and shifting B to B-1 for 1 not in B gives an injection into the nongeneric genus-(g+1) sets. The loss of a good A is therefore bounded by the second B count. Bad A can lose its entire count, bounded by the first B count. We can overcount by charging the good-loss bound to every A, plus the full bad-loss bound to every bad A. These images never overlap generic shifted images.

For a bad A, consider a pair x+y=g+1. If both entries are multiples of a, then a divides g+1 and necessarily g+1=(t+1)a (a>1 and ta<=g<(t+1)a). These exceptional minima are at most r-1 in number, each a<=(g+1)/3; charge all A at those a as bad.

For every other a, badness requires at least one nonzero residue. If one summand has residue zero, the other's residue is fixed to g+1 mod a; if both have the same nonzero residue s, then 2s=g+1 mod a, at most two solutions. Thus at most three specified nonzero residues can witness these types. If the two residues are distinct and nonzero, they form a matching under s -> g+1-s mod a, with at most (a-1)/2 unordered pairs. Requiring a specified residue chain to be nonempty replaces n by n-1 in the weak-composition count; requiring two replaces n by n-2. Therefore the number of nonexceptional bad A is at most
R_bad<=3 C(a+n-3,n-1)+(a-1)/2 C(a+n-4,n-2).
Negative lower binomial arguments give zero. This argument ignores whether the chains actually contain the required summands, which is safe for an upper bound.

## 3. Uniform total loss estimate

Write Q=C(m,r)C(m,r-1), so Q>=(m-r)^(2r-1)/(r!(r-1)!). For every a<=m, the good-loss charge is bounded by
(a+r)^(2r-3)/((r-2)!(r-1)!).
Indeed bound the two composition counts by powers over factorials, using n<=r-2 and monotonicity of C(a+n-2,n) in n.

For nonexceptional bad A, the preceding residue bound gives
R_bad <= (r+3)/2 * (a+r)^(r-3)/(r-3)!,
since the two terms are <=3 times that power and (r-3)/2 times it respectively. The full bad-loss charge is consequently <= (r+3)/2 * (a+r)^(2r-3)/((r-3)!r!). Summing each bound over 1<=a<=m and using the increasing-function integral
sum_{a=1}^m (a+r)^(2r-3) <= (m+r+1)^(2r-2)/(2r-2),
then dividing by Q, bounds their combined ratio by
[(r^2+3r-6)/4]/(m-r) * [(m+r+1)/(m-r)]^(2r-2).
Here (r^2+3r-6)/4<=r^2/2; the last factor is <=exp((2r+1)(2r-2)/(m-r))<=exp(4/7)<2, since m-r>=7r^2. The regular loss ratio is thus <r^2/(m-r).

For exceptional minima, at most r-1 choices a<=(g+1)/3<=(2m+2)/3. Since m>=8r^2>=21r+8 for r>=4, a+r<=(3/4)(m-r). The full charge per a is at most (a+r)^(2r-2)/((r-2)!r!). After summing and dividing by Q the exceptional loss ratio is at most
(r-1)^2/(m-r) * (3/4)^(2r-2) < r^2/(m-r).
Thus the total nongeneric loss U satisfies
U/Q < 2r^2/(m-r) <= (16/7)r^2/m.

## 4. Comparing the generic surplus and nongeneric loss

By the product formula for binomials and log(1-z)>=-z/(1-z) for 0<=z<1,
G/Q >= (1/2)(1-R/(m-r+2))^(r-1)
>= (1/2) exp(-(r-1)R/(m-r+2-R))
>= (1/2) exp(-4r^3/(7m)).
Here (r-1)R=(r^3-r)/2, and m-r+2-R>=m-r^2>=7m/8.

It suffices that (m/r^2) exp(-4r^3/(7m))>32/7. If m>=4r^3/log(r+1), the left side is at least
4r/[log(r+1)*(r+1)^(1/7)] >= 4r^(1/4) >= 4sqrt(2) > 32/7.
The middle inequality uses log(r+1)<=sqrt(r) (differentiate or integrate 1/(r+1)<=1/(2sqrt r)) and (r+1)^(1/7)<=r^(1/4) for r>=4. Hence G>U, which proves strict monotonicity.

## Scope and next directions

This is a simultaneous growing-r theorem, not just eventual positivity for each fixed r. The proof supplies a more precise sufficient condition m>=8r^2 and (m/r^2)exp(-4r^3/(7m))>32/7; the displayed logarithmic threshold is a simple explicit corollary. No finite computation, interpolation, asymptotic uniformity assumption, or Lean axiom is needed. It still leaves the intermediate and near-diagonal ranges, and does not settle r>=6 for every genus. The main obstacle to a quadratic threshold is that the worst-case generic forbidden set can have order r^2 distinct values, while the nongeneric composition upper bound ignores comparable forbidden restrictions. A matching that tracks these forbidden values could improve this further.
