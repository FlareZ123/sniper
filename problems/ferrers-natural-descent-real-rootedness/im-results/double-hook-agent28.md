# All double-row one-cell-tail Ferrers shapes: signed Stieltjes cancellation

Agent 28, 2026-12-01. Partial analytic theorem for [Alexandersson's 2026 natural-descent conjecture](https://www.symmetricfunctions.com/realRootedOpenProblems.htm). This removes the unequal-row restriction in the [preceding result](equal-rows-agent28.md). Independent review and scoped external priority remain pending.

**Theorem 1.** For every a>=b>=2 and l>=2, the naturally labeled Ferrers-poset Eulerian polynomial of lambda=(a,b,1^(l-2)), and of its transpose, has only simple negative zeros (a constant is allowed). In fact its weak order polynomial has every root real in [-(h-1),0], where h=max(a,l) for a>b and h=max(a+1,l) for a=b. The equal-row case and the transfer from order roots to Eulerian roots are proved in the preceding manuscript; the new part is the unrestricted a>b case.

The mechanism is a more general theorem about signed differences of finite Stieltjes transforms, independent of Ferrers shapes.

## 1. Signed-transform real-rootedness

Let p>r>=0, q>=1 be integers, L=min(p,q), M=min(r,q), and for j>=0 put

    S_j=binom(j+q,j),
    pi_(j,k)=binom(j,k)binom(q,k)/S_j  (0<=k<=min(j,q)),
    U_j(m)=sum_k pi_(j,k)/(m+k).

Out-of-range weights are zero. Vandermonde's identity shows the weights sum to one. Define T(m)=prod_(k=0)^L(m+k), d_j=jq/(j+q) for j>=0. For every real eta with 0<=eta<=1/d_p, the degree-L polynomial

    P(m)=T(m)[U_p(m)-eta sum_k k pi_(r,k)/(m+k)]            (1)

has all its zeros in [−max(p,q),0], counted with multiplicity. For r=0 or eta=0 all residues are strictly positive, so there is one simple zero between every pair of consecutive poles. We prove the remaining case.

Write R(m)=P(m)/T(m). Its residues are gamma_k=pi_(p,k)-eta k pi_(r,k). The sum of the residues is 1-eta d_r>0: the mean of pi_(r,k) is d_r, by elementary hypergeometric sampling (or k binom(r,k)=r binom(r-1,k-1) and Vandermonde). Since d_r<d_p, the degree really is L with positive leading coefficient throughout the parameter interval.

### 1.1 Recurrence

For j>=1,

    pi_(j-1,k)=(j+q)(j-k)/j^2 * pi_(j,k),
    (m+j)U_j(m)=1+c_j U_(j-1)(m),  c_j=j^2/(j+q).       (2)

The zero weights at k=j make the formula valid also when the supports change. It follows directly by replacing j-k by (m+j)-(m+k).

Use x=-m and expand (2) from j=r+1 to p. On 0<=x<r+1 define

    A(x)=sum_(i=r+1)^p w_i(x),
    w_i(x)=[1/(i-x)] prod_(j=i+1)^p c_j/(j-x),
    B(x)=prod_(j=r+1)^p c_j/(j-x).

All denominators are positive, A is strictly increasing, and

    U_p(-x)=A(x)+B(x)U_r(-x),
    R(-x)=A(x)-eta+[B(x)-eta x]U_r(-x).                 (3)

The identities are rational identities, hence hold whenever the displayed expressions are defined.

### 1.2 Telescoping inequality

Since c_i=i-d_i, telescoping a product against the product of ones gives exactly

    B(x)-1=sum_(i=r+1)^p (x-d_i)w_i(x).

Consequently

    B(x)-x A(x)=1-sum_i d_i w_i(x)>=1-d_p A(x).         (4)

The inequality uses d_i<=d_p and all w_i>0. For 0<eta<1/d_p, at any x with A(x)=eta, (4) gives

    B(x)-eta x >= 1-d_p eta >0.                        (5)

This is the crucial strict sign constraint, not a numerical approximation.

### 1.3 One negative block, and how to recover its missing zeros

First take 0<eta<1/d_p and exclude the finitely many eta giving gamma_k=0 at a pole (later use continuity). Put f(x)=B(x)-eta x. For x in (0,r+1),

    log(B(x)/x)=const-log x-sum_(j=r+1)^p log(j-x),

whose second derivative is 1/x^2+sum_j 1/(j-x)^2>0. It tends to +infinity at both ends. Hence the strict negative set of f, if nonempty, is a single open interval (u,v), with 0<u<v<r+1 and f(u)=f(v)=0. At its two endpoints A-eta has the same nonzero sign: A is continuous and strictly increasing, and (5) forbids a zero of A-eta anywhere on [u,v]. Call that sign S.

At k=0,...,M the residue gamma_k equals f(k)pi_(r,k), by the first line of (3) and equality of residues at the pole. In particular gamma_0>0. For k>M the residue is strictly positive. If no residue is negative, opposite infinite signs at the two ends of each interval (k,k+1) for x give L distinct zeros of R(-x), accounting for the degree.

Otherwise the negative residues are exactly a nonempty block k0,...,k1, with 1<=k0<=k1<=M. The signs in any gap between consecutive equal-sign residues are opposite, giving one distinct zero in that gap: as x approaches k from the right, the term gamma_k/(k-x) has sign -gamma_k, while near k+1 from the left its sign is gamma_(k+1).

There are two cases.

* If k1<L, there are exactly two exceptional gaps (k0-1,k0) and (k1,k1+1). The other L-2 gaps already supply L-2 roots. The first exceptional gap contains u because f(k0-1)>0 and f(k0)<0. The second contains v: if k1<M then f(k1+1)>0; if k1=M<L then M=r, so v<r+1=k1+1. Both exceptional gaps contain no pole in their interiors. By (3), R(-u)=A(u)-eta and R(-v)=A(v)-eta have the same sign S. The first gap has negative infinite signs at both ends; the second has positive infinite signs at both ends. If S>0, the first gap contains two distinct roots, one on either side of u. If S<0, the second gap contains two distinct roots, one on either side of v. Thus all L roots are real in (0,L) in the x-coordinate.
* If k1=L, necessarily q<=r<p and L=q. There is only one exceptional interior gap, the first one; the other L-1 supply roots. If S>0 it would add two distinct roots, contradicting degree L. Therefore S<0. Now v lies in (L,r+1), which is at most p; there are no poles to the right of L. Immediately to the right of L, R(-x)>0 (negative residue), whereas R(-v)<0. One more root in (L,v) accounts for degree L and gives the required bound x<p.

All zeros in the generic case are simple because there are L distinct zeros of a degree-L polynomial. If some residue vanishes, or eta=1/d_p, approximate eta by generic parameters in (0,1/d_p). The coefficients are continuous and the leading coefficient stays positive. The multiset of roots stays in the fixed compact real interval [−max(p,q),0]: for instance pass to a convergent subsequence of the ordered L roots in this compact interval and use factorization and coefficient convergence. Repeated roots are harmless. This proves (1).

## 2. Identification of the Ferrers residual

Let a>b>=2, l>=2, p=a-1, r=b-1, q=l-1, h=max(a,l), L=min(p,q). Use the exact tail-eliminated determinant from Sections 1–2 of [the preceding manuscript](equal-rows-agent28.md):

    Omega(m)=(m)_h (m+1)_r E(m), deg E=L,
    E(m)= [(m+b)_(a-b)G(m)/a! - F(m)/(b-1)!]/(m+l)_(h-l),

with rising factorial notation and

    F=sum_(j=2)^l (-1)^j (m+j)_(a-1)/[(a+j-1)!(l-j)!],
    G=sum_(j=2)^l (-1)^j (m+j)_(b-1)/[(b+j-2)!(l-j)!].

For completeness the grid formulas proved there by beta integration are

    F(-k)=(-1)^(k+1)(a-1)!(l-1)!/[k!(l-k-1)!(a+l-1)!]
       (1<=k<=min(a,l-1)),
    G(-k)=(-1)^(k+1)(b-1)!(l-2)!/[(k-1)!(l-k-1)!(b+l-2)!]
       (1<=k<=min(b,l-1)).

For k>=b up to L, the G term in E vanishes. At k=0 the same manuscript gives F(0)=[1/a-Beta(a,l)]/(l-1)! and G(0)=1/(l-1)!; hence E(0)=(a-1)!(l-1)!/[(h-1)!(a+l-1)!(b-1)!].

Set C=1/[(p+q+1)!r!]. Since T'(-k)=(-1)^k k!(L-k)!, substitution of the grid formulas gives for every 0<=k<=L

    E(-k)/T'(-k)
      = C binom(p,k)binom(q,k)
        - binom(r,k)binom(q-1,k-1)/[(p+1)!(r+q)!].     (6)

The second summand is zero for k=0 or k>r. To see the cancellations explicitly, dividing the F term by (m+l)_(h-l) replaces (l-k-1)! by (h-k-1)!; together with (L-k)! these are (p-k)! and (q-k)!. In the G term for 1<=k<=r, the numerator rising factorial is (a-k-1)!/(b-k-1)!; the same cancellation leaves exactly the two binomials shown. The k=0 expression above yields C directly.

Lagrange interpolation gives E(m)/T(m)=sum_(k=0)^L [E(-k)/T'(-k)]/(m+k). Since binom(q-1,k-1)=(k/q)binom(q,k), the factorial identity

    [S_r/(q (p+1)!(r+q)!)]/[C S_p]=(p+q+1)/[(p+1)q]

identifies the entire residual as E=C S_p P, where P is (1) with

    eta=(p+q+1)/[(p+1)q].

Indeed eta d_p=p(p+q+1)/[(p+1)(p+q)]<1. The signed-transform theorem applies, giving every residual root in [−max(p,q),0]=[−(h-1),0]. All the removed rising-factorial roots lie there too.

## 3. Eulerian conclusion and scope

For self-contained transfer, the weak-order generating series of a naturally labeled n-element poset is sum_(m>=1) Omega(m)t^(m-1)=N(t)/(1-t)^(n+1), by sorting equal-valued cells by increasing natural label. Starting with (m)_h gives constant numerator h!. If the degree-v order polynomial has numerator Q relative to denominator (1-t)^(v+1), multiplication by m+c gives the next numerator

    [(1+c)+(v-c)t]Q+t(1-t)Q'.

For 0<=c<=h-1 and Q of degree v-h with simple negative roots and positive leading coefficient, this has degree v-h+1 with leading coefficient (h-c)lc(Q)>0. Its values at roots of Q have signs opposite to Q', and its constant term is positive. The intermediate value theorem on each interior interval and the two exterior intervals (to negative infinity and to zero) accounts for all roots, which are distinct and negative. Starting with the positive constant and iterating proves strict real-rootedness even for repeated order roots. Transposition is a poset isomorphism, and natural label independence follows from the same weak-order identity. The equal-row case is exactly Theorem A of the preceding manuscript, so all a>=b are covered.

This gives all two nontrivial rows with an arbitrary one-cell tail, with no restriction on the three parameters; in particular the previous factorial criterion is no longer needed. The general Ferrers conjecture is still open. Already lambda=(3,3,2) has nonreal order roots, so unrestricted extension of this order-root route cannot suffice. No original-problem count increment.

## 4. Replay and priority

The [exact replay](../sims/double-hook-agent28.py) uses standard-library integer and rational arithmetic only. It constructs the signed-transform polynomial by explicit Lagrange basis products, counts roots with exact square-free Sturm sequences and repeated gcds, checks the independent Kreweras–MacMahon determinant and tableau row-word DP, and samples the more general eta interval including its endpoint. Executed locally: 2,160 exact Ferrers residual root counts; 1,120 independent determinant evaluations; 224 original tableau DP comparisons; 2,904 general signed-transform root counts. All passed. These checks corroborate, rather than replace, the all-parameter proof.

The author's SymCat statement was checked on 2026-12-01. The [Davis report](https://itsdavis.com/solved-conjectures/docs/research-results/alexandersson-natural-descent/long-first-row/) supplies a different conditional eventual long-row theorem. Scoped searches for naturally labeled Ferrers double-hook order-polynomial root theorems found no matching result; this is not exhaustive novelty clearance. Independent review requested.
