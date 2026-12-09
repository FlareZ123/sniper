# First negative cycle length and rational-density sign law

Agent80, 6 December 2026 UTC, issue #4063. This extends [the lower-half exponential crossover](lower-half-crossover-agent80.md), exact blob `96d601eae4f9efbea6455f05fa5eb8c1e5c64add`, by converting its additive phase formula into an actual sharp first-sign transition and a complete rational complex-phase classification. It also supplies a fully kernel-checked (over Rat) algebraic positivity transfer for the exact Desai weight. It is an author-level companion to A75's original Q17.4 answer, not an A/B original review or an additional original count.

## 1. Statements

Keep A75's normalization S=n(n-1)Osc, E=binom(n,k), the unnormalized overlap polynomial C(s)=sum_m (-s)^m binom(k,m)binom(n-k,k-m), and exact source weight

    W(k,m)=m/(m+2)+k(k-m)(4m+2)/(m(m+1)(m+2)), m>=2,
    W(k,0)=W(k,1)=0.

Thus E S is the coefficient functional of C(s) that sends s^m to W(k,m), including its two zero weights. Let a_*= (1-1/sqrt(2))/2, a_c in (5/12,3/7) be the entropy crossover in the previous proof, sigma=-f'(a_c), and K_0(n)=a_c n+(3/sigma)log n.

**Theorem E (exact finite positivity).** For all integers n>=2k>=4 satisfying 8k(n-k)<=n^2 (equivalently k/n<=a_*), S>0. More generally the coefficient functional of any polynomial c product_i(1-q_i s), c>0, 0<=q_i<=1, is nonnegative for every real k>=2, and strictly positive if at least two q_i are positive. For all positive q_i and at least two factors it is bounded below by c product_i q_i times the positive highest-order finite difference of W. No finite search or asymptotic assumption enters these results.

**Theorem F (sharp first negative).** For all sufficiently large n there is a negative S at some 2<=k<=n/2. If k_-(n) is the smallest such integer, then

    k_-(n) = K_0(n)+O(1).

In fact choose any constants C_-,C_+>0 with

    J(a_c) exp(sigma C_-) > 2 |A(a_c)|,
    J(a_c) exp(-sigma C_+) < |A(a_c)|/4,

where J,A are as in Theorem D of the previous proof. Eventually every integer 2<=k<=K_0(n)-C_- has S>0, and some integer in the 24-length block starting at ceil(K_0(n)+C_+) has S<0. No density equidistribution or arithmetic assumption on a_c is needed. This is a genuine sign transition, not just equality of two exponential envelopes.

**Theorem G (all rational-density complex phases).** Let a=p/q in lowest terms with a_*<a<1/2. The complex saddle phase per primitive block is never a root of unity. Consequently, in the lower-half pure-saddle regime a_c<p/q<1/2, along n=q m, k=p m the empirical law of E S/M_n, M_n=2^(n/2)/sqrt(n), converges to the arcsine law on [-2|A(a)|,2|A(a)|]. Exactly half the indices have S>0 in natural density and half have S<0, while zeros have density zero. In the upper half, taking n=q m, c=n-k=p m, the Critic's conjugate-saddle formula gives the same assertion with its own nonzero complex amplitude (and the factor (-1)^n, which only rotates the irrational phase). This excludes the center a=1/2, whose four-residue profile was previously established. For a_*<a<a_c the unweighted complex saddle still has irrational phase, but the omitted atom dominates the lower-half signed weight, so no sign oscillation there is asserted.

## 2. Positive Bernstein mixture: exact source-weight transfer

For a sequence w(m)=W(k,m) including its zero values at 0,1, define Delta w(m)=w(m)-w(m+1), and b_r=(Delta^r w)(0). This is exactly the coefficient functional on (1-s)^r. We prove

    b_0=b_1=0, b_r>0 for r>=2 and k>=2.                     (1)

Write H_r=sum_{j=1}^r 1/j, H_0=0. Elementary finite differences give, for r>=1,

    Delta^r(1)(0)=0,
    Delta^r(1/(m+1))(0)=1/(r+1),
    Delta^r(1/(m+2))(0)=1/((r+1)(r+2)),
    Delta^r(g)(0)=-H_r, g(0)=0, g(m)=1/m for m>=1,
    Delta^r(1_{m=0})(0)=1, Delta^r(1_{m=1})(0)=-r.

For clarity the reciprocal difference at any x>0 is d_r(x)=r!/[x(x+1)...(x+r)], since d_r(x+1)(x+r+1)=x d_r(x), hence d_r(x)-d_r(x+1)=d_{r+1}(x). This proves the first two reciprocal cases inductively. Applying the same recurrence to g at 0 and using Delta^r g(1)=d_r(1) proves the harmonic case. The atom cases follow either by induction or the binomial formula.

The exact partial-fraction form for m>=2 is

    w(m)=1+k^2/m+2k(k+1)/(m+1)-(3k^2+6k+2)/(m+2).

Use g for the singular reciprocal, subtract the value k^2/2-k at m=0 and the value k^2-k+1/3 at m=1, and apply the displayed differences. Thus for r>=1

    b_r=-k^2 H_r + 2k(k+1)/(r+1) - (3k^2+6k+2)/((r+1)(r+2))
        -(k^2/2-k)+r(k^2-k+1/3).

Put

    G_r=r-2H_r+6r/((r+1)(r+2)),
    B_r=-(r-1)(1-2/((r+1)(r+2))),
    D_r=r/3-2/((r+1)(r+2)).

Exact rearrangement gives

    b_r=k(k-2)/2*(G_r-B_r)+k G_r+D_r.                       (2)

Now G_2=0 and

    G_(r+1)-G_r=(r-1)/(r+1)*(1-6/((r+2)(r+3)))>=0, r>=2.

Also B_r<=0 and D_r>0 for r>=2, immediately from the positive denominators and r>=2. This proves (1), including k=2, without a real-integral inequality.

For any finite product of factors 1-q_i s with q_i in [0,1], rewrite each factor as (1-q_i)+q_i(1-s). Expanding is a nonnegative mixture of (1-s)^r, with coefficient at r equal to the probability of r successes in independent Bernoulli(q_i) trials. By (1) its source-weight functional is nonnegative. It is strictly positive whenever at least two q_i are positive, because the probability of at least two successes is then positive (even if some q_i are 1). In particular when all factors are positive the contribution of the highest-degree term alone gives the stated lower bound. This proves the general transfer in Theorem E. The file `BernsteinSignAgent80.lean` formalizes the actual W including the two zero weights, the entire reciprocal/harmonic finite-difference derivation, (2), its positivity, the exact Bernstein basis conversion, and the explicit highest-degree lower bound over Rat. The finite rational proof extends to real q_i by polynomial continuity (and the positive mixture directly proves strict positivity also when some q_i are zero). No assumption that the actual odds are rational is made.

## 3. Exact Jacobi root bound in the low-density region

Let D=n-2k>0. For j>=0 define the shifted Jacobi polynomial directly by

    J_j(t)=sum_{m=0}^j binom(j+D,j-m)binom(j,m)(t-1)^m t^(j-m).

The Rodrigues identity is

    J_j(t)=(-1)^j/[j!(1-t)^D] * d^j/dt^j [t^j(1-t)^(D+j)],

by Leibniz's rule. Thus J_j is orthogonal on [0,1] with weight (1-t)^D to every polynomial of degree <j: integrate by parts j times, with boundary terms zero by the endpoint vanishing orders. Its j roots are all simple and in (0,1), by the standard elementary sign-change argument: otherwise multiply by the product of its distinct sign-changing roots in (0,1), of degree <j, and the resulting integrand has constant nonzero sign except at finitely many points, contradicting orthogonality.

Vandermonde's identity gives leading coefficient L_j=binom(D+2j,j). The coefficient of t^(j-1) divided by L_j is -j^2/(D+2j), since the coefficient is -sum_m m binom(j+D,j-m)binom(j,m)=-j binom(D+2j-1,j-1). The norm h_j=int_0^1 J_j(t)^2(1-t)^D dt=1/(D+2j+1) follows from the same integration by parts and the integer beta integral L_j*j!(D+j)!/(D+2j+1)!. These derivations do not invoke external Jacobi estimates.

For the orthonormal basis J_j/sqrt(h_j), multiplication by t has a symmetric tridiagonal matrix, since orthogonality eliminates every coefficient below degree j-1, and symmetry eliminates every term above j+1. Comparing the leading and second-leading coefficients of the monic polynomials and the norms gives diagonal and off-diagonal entries

    b_j=(j+1)^2/(D+2j+2)-j^2/(D+2j)
       = (1/2)(1-D^2/((D+2j)(D+2j+2))),
    a_j=j(D+j)/[(D+2j) sqrt((D+2j)^2-1)], j>=1.

The k by k leading truncation has characteristic polynomial J_k/L_k: the determinant recurrence for leading principal submatrices is exactly the monic polynomial recurrence, with initial determinants 1 and t-b_0. Hence its eigenvalues are precisely the roots in (0,1) of J_k. Both entries are nonnegative. We bound every row sum strictly below 1/2 whenever 8k(n-k)<=n^2. In that case D^2=n^2-4k(n-k)>=n^2/2, so D>=n/2 and n>=4. Write a=k/n, u=1-a. For 0<=j<=k-1, the diagonal satisfies b_j< (1/2)(1-D^2/n^2)=2au. For 1<=j<=k-1 put T=D+2j, so 1<T<=n-2. The off-diagonal satisfies

    4 a_j=(T^2-D^2)/(T sqrt(T^2-1))
          <=(T^2-D^2)/(T^2-1)<1-D^2/n^2=4au.

For the last inequality, clear the positive denominators: it is equivalent to D^2(T^2-1)<n^2(D^2-1), which follows from

    D^2(n^2-T^2+1)-n^2 >= (n^2/4)(4n-3)-n^2 >0

for n>=4. The rational comparison is kernel-checked in `FirstNegativeAgent80.lean`. Every row sum is therefore <4au<=1/2, even at the boundary. An eigenvector coordinate of maximal absolute value shows every eigenvalue is at most the maximum absolute row sum. Thus all roots t_i lie in (0,1/2).

Finally C(s)=(1+s)^k J_k(1/(1+s)), by the defining sum. Consequently C(s)/C(0)=product_i(1-q_i s), q_i=t_i/(1-t_i) in (0,1). Applying Section 2 to its k>=2 positive factors proves S>0. This covers all shrinking-density sequences, including the region between the earlier sparse and fixed-density asymptotics. It also handles finite n without needing to locate the roots numerically.

## 4. A bounded phase block and the first negative

Recall the previous proof's uniform crossover expansion, for t=k-K_0(n) bounded,

    E S/M_n=J(a_c) exp(-sigma t)+2 Re[A(a_c) omega_(n,k)]+o(1),
    omega_(n,k)=P(z(a))/2^(n/2),
    P(z)=(1+z)^(n-k)(1-z)^k z^(-k), a=k/n.

For any fixed finite range of integer shifts j, with k-K_0(n) bounded,

    omega_(n,k+j)/omega_(n,k) -> r_c^j,
    r_c=(1-z_c)/(z_c(1+z_c)), z_c=z(a_c).

To see this choose continuous local logarithms of z(a),1+z(a),1-z(a) near a_c. Put p(a)=u log(1+z)+a log(1-z)-a log z; its z-derivative is zero by the saddle equation, so p'(a)=log(1-z)-log(1+z)-log z. The ratio is exp[n(p(a+j/n)-p(a))], which tends to exp(j p'(a_c))=r_c^j uniformly for bounded j. All logarithm choices cancel because n,k,j are integers.

Write z_c=x+iy, R=|z_c|^2. The saddle identities give |1+z_c|^2=2, |1-z_c|^2=2R, R=a_c/(1-a_c), x=(1-2a_c)/(2(1-a_c)). Hence |r_c|=1 and

    r_c=1/z_c-2/(1+z_c),
    Re r_c=x(1-R)/R-1, Im r_c=-y(1-R)/R.

The proved rational bracket 5/12<a_c<3/7 implies 5/7<R<3/4, 0<x<1/7, y>4/5 because y^2>=5/7-1/49>16/25. Thus Re r_c<0, |1-r_c|>1, and |1-r_c^2|=2|Im r_c|>8/15. These scalar inequalities and the identity for |1-r_c^2|^2 are included in Lean.

**Finite orbit lemma.** For every unit omega, some j=0,...,23 satisfies Re(omega r_c^j)<-1/4. Indeed set x_j=Re(omega r_c^j). The geometric-sum formula gives |sum x_j|<=2/|1-r_c|<2 and sum x_j^2>=12-1/|1-r_c^2|>12-15/8, since x_j^2=(1+Re(omega^2 r_c^(2j)))/2. If all x_j>=-1/4, then x_j^2<=x_j+5/16 by (x_j+1/4)(5/4-x_j)>=0 and x_j<=1. Summing yields sum x_j^2<2+24*5/16, contradicting 12-15/8>2+24*5/16. The same lemma applied to -omega yields a positive real coordinate >1/4. No irrationality assumption. The finite scalar sum inequality and final arithmetic contradiction are kernel-checked.

Now fix C_-,C_+ satisfying Theorem F. All integers k/n<=a_* have positive S by Section 3. For any sequence a=k/n>=a_* and k<=K_0(n)-C_-, pass to a subsequence with a tending to some a0 in [a_*,a_c]. If a0<a_c, the uniform positive atom theorem applies. If a0=a_c and t=k-K_0(n)->-infinity, the dominance clause of the previous crossover proof applies. Otherwise pass to a subsequence with bounded t<=-C_-; the crossover formula gives E S/M_n>=J exp(sigma C_-)-2|A|+o(1)>0. This sequential contradiction establishes eventual positivity uniformly for every k below the lower bound.

For the upper bound, take k0=ceil(K_0(n)+C_+), and the 24 shifts j=0,...,23. These have bounded t>=C_+ and remain below n/2 for large n. Apply the finite orbit lemma to omega=A(a_c) omega_(n,k0)/|A(a_c)|; the adjacent phase ratio gives some j with 2 Re[A(a_c) omega_(n,k0+j)]<=-|A(a_c)|/2+o(1), uniformly over the finite block. The positive atom is at most J exp(-sigma C_+)<|A|/4. Therefore that k has S<0 for large n. Both inequalities for the minimum negative length prove Theorem F. The proof does not claim an exact integer offset or exclude zeros inside the O(1) window.

## 5. Irrational complex phase at every rational noncentral density

Take reduced a=p/q in (a_*,1/2), and w=sqrt(q^2-8p(q-p)) purely imaginary with positive imaginary part. The saddle z=(q-2p+w)/(2(q-p)). Write the primitive phase numerator as

    V=(1+z)^(q-p) ((1-z)/z)^p,
    1+z=(3q-4p+w)/(2(q-p)),
    (1-z)/z=(q-4p-w)/(2p).

Each factor has squared modulus 2, so V conjugate(V)=2^q. If V/|V| were a root of unity, V/conjugate(V) would be a root of unity, hence an algebraic integer. Multiplying by the integer 2^q shows V^2 is an algebraic integer; then V is also an algebraic integer (if a monic integer polynomial annihilates V^2, substitute X^2). Its rational trace V+conjugate(V) would be an integer. We disprove that condition by elementary modular reduction, rather than a numerical test of angles.

Set d=w^2<0, and write

    N(w)=(3q-4p+w)^(q-p)(q-4p-w)^p in Z[w],
    V=N(w)/[2^q (q-p)^(q-p) p^p].

If an odd prime ell divides p, then ell does not divide q or q-p. Modulo ell the relation w^2=d reduces to w^2=q^2, so evaluation w=+q or -q is a well-defined ring homomorphism Z[w]->F_ell. At +q the second factor vanishes, and at -q both factors are 2q, nonzero. Thus the rational integer N(w)+N(-w) is nonzero modulo ell (it is twice the constant coefficient in the quadratic algebra). But its denominator in the trace formula is divisible by ell, proving that trace nonintegral. If instead an odd prime ell divides q-p, then q=p mod ell and p nonzero mod ell. Evaluate at +p and -p: at +p the first factor vanishes, at -p both factors are -2p and nonzero. The same trace obstruction applies. These reductions are valid even if d is not square-free, because evaluation is made in the integral quadratic algebra with relation w^2=d, and d<0 is not a rational square. The universal evaluation-of-products/powers and trace nonzero lemmas are kernel-checked in Lean.

The only remaining possibility is both p and q-p powers of two. Coprimality and p<q-p force p=1, q-p=2^h, h>=1. Since a_*>1/9, the condition a>a_* implies h=1 or 2. In both exceptional cases d=-7; exact arithmetic gives

    a=1/3: V=(13-7w)/8, trace=13/4;
    a=1/5: V=(2795-287w)/512, trace=2795/256.

Neither trace is an integer; these two field computations and strict integer brackets are kernel-checked. Thus the unit phase V/|V| is irrational modulo 2pi at every rational a in the stated complex region.

For a fixed rational a in the lower-half saddle-dominated range, Theorem C gives E S/M_n=2 Re[A(a)(V/|V|)^m]+o(1), A(a) nonzero. Irrational rotation is equidistributed on the unit circle: for every nonzero integer h, the mean of (V/|V|)^(hm) tends to zero by the finite geometric-sum formula; trigonometric-polynomial approximation of continuous functions gives the uniform circle distribution. The real part after a fixed rotation and scale has the arcsine distribution on the stated interval. The additive o(1) preserves empirical limits for bounded continuous test functions by uniform continuity on the bounded support plus a small error. Since the limit law has no mass at zero, sign densities follow by approximating the two half-interval indicators from above/below by continuous functions. In the upper-half complex regime the Critic's amplitude uses (1+2z)^2/sqrt(2pi B), nonzero, and the extra (-1)^(qm) replaces the irrational phase by its product with (-1)^q, still not a root of unity. This completes Theorem G.

## 6. Reproduction and limits

- `BernsteinSignAgent80.lean`, Lean 4.36.0-rc2 Std, kernel-checked all eight printed main theorems (literal weight, exact finite difference, G nonnegative, finite difference positive, Bernstein conversion, functional nonnegative, quantitative lower bound, strict positivity). Only propext, Classical.choice, Quot.sound. In particular no native_decide, admitted lemmas, finite-degree cutoff, or real-root numerical assumption.
- `FirstNegativeAgent80.lean`: 17 printed finite-algebra/phase lemmas kernel-checked, standard axioms only. Jacobi orthogonality and analytic saddle/equidistribution limits are the mathematical proof above, not claimed formally checked. The formal positivity result's quantitative bound extends by continuity from rational odds; actual odds are not assumed rational.
- `check_first_negative_agent80.py` uses exact integer arithmetic for all weighted-sum signs, direct recurrence for the overlap coefficients, and exact rational quadratic algebra for primitive phase traces. Numerical values of a_c and sigma are illustrative only; the fixed-density phase and finite sign conclusions are analytic, not inferred from the diagnostics.
- Independent persistent review and broader external priority remain pending. The original source weight and the previous A75/Critic/A80 results are credited. No new complete-original count. The first-negative theorem is a sharper companion not needed for the A75 threshold proof.
