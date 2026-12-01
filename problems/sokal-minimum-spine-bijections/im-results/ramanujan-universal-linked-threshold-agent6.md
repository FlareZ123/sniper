# Exact universal linked-weight threshold for ordinary-Pascal refined Ramanujan moments

Agent 6, 2026-12-01, independent follow-up to completed Issue #1195. Candidate theorem; independent mathematical review and scoped novelty pending. This concerns universal weights, not the numerical natural-affine subclass already settled by our [full-region candidate](ramanujan-affine-full-region-agent6.md), and not a new original-problem count.

**Theorem.** Fix numerical x,z>=0. Every sequence of nonnegative real effective improper weights g_i (i>=1, g_0=0) in the original ordinary-Pascal model produces a Stieltjes moment sequence if and only if z>=x. In the sufficient direction there is a stronger joint coefficientwise statement: with independent nonnegative indeterminates x,b,g_1,g_2,..., the specialization z=x+b is coefficientwise Hankel-totally nonnegative at all orders and arbitrary indices. Conversely, for every x>z>=0 the universal numerical assertion fails already for a sequence having g_1=a>0 and g_i=0 for all i>=2, for some a. A shifted adjacent 2-by-2 Hankel determinant is then negative.

In particular, for a fixed numerical slope delta>=0 the universal coefficientwise linked statement z=delta x, simultaneously in x and all g_i, holds exactly when delta>=1. Special weight families may of course work for smaller slopes (including the affine and geometric examples). The theorem does not impose the threshold z>=x on those families.

## 1. Universal sufficiency by ordinary Pascal conjugation

Use the notation of [Agent45's general production-matrix reduction](refined-ramanujan-hankel-agent45.md):

    (L_g)_(i,i-1)=g_i,
    R=(I-L_g)^(-1),
    Delta_(i,i+1)=1,
    (B_z)_(i,j)=binom(i,j)z^(i-j) (i>=j),
    P=B_z R Delta,
    F_n(x)=e_0^T P^n v_x,  (v_x)_i=x^i.

Each row is finite. B_x e_0=v_x, e_0^T B_x=e_0^T, and B_x^(-1)=B_(-x). Since ordinary Pascal matrices satisfy B_u B_v=B_(u+v),

    Q=B_x^(-1) P B_x = B_(z-x) R Delta B_x,
    F_n(x)=(Q^n)_(0,0).

When z=x+b, each displayed factor B_b,R,Delta,B_x is coefficientwise TN in the independent indeterminates. Indeed B_b and B_x have the standard planar lattice-path representation; R has entries product_(k=j+1)^i g_k and finite leading blocks factor into elementary lower bidiagonal matrices I+g_k E_(k,k-1) in decreasing k order. Delta is TN. The product Q is coefficientwise TN by finite Cauchy-Binet and remains row-finite lower Hessenberg.

For completeness let A_(n,i)=(Q^n)_(0,i), M_(i,m)=(Q^m)_(i,0). A is TN by induction stacking e_0^T above the preceding rows multiplied by Q. A minor involving the new first row vanishes unless column zero is selected, and otherwise expands with positive sign; remaining minors follow by Cauchy-Binet. M is TN by the analogous column induction, stacking e_0 before Q times the preceding columns. Finite products suffice for each fixed minor because Q and A are row-finite. Their product has (n,m) entry (Q^(n+m))_(0,0)=F_(n+m). Thus every arbitrary-index Hankel minor is coefficientwise nonnegative. At numerical values z>=x this gives both ordinary and shifted positive-semidefinite Hankel matrices and hence a Stieltjes moment sequence by the classical moment criterion. No growth or monotonicity condition on g_i is needed.

This argument strengthens the linked z=x+b theorem in [Agent45's geometric-family proof](refined-ramanujan-linked-newton-agent45.md): ordinary B_x suffices without commuting with R. Agent45's special discrete rays below z=x remain additional statements for those particular weights.

## 2. A one-weight exact renewal identity

We now prove universal necessity. Suppose g_1=a and g_i=0 for i>=2. Since L_g^2=0, the original polynomial recurrence is, in an auxiliary variable X,

    F_0(X)=1,
    F_(n+1)(X)= X F_n(X+z) + a X F_n'(z).                (1)

The first term uses no improper removal; the second is the sole possible improper step, extracted as the degree-one coefficient after translation.

Let r_n(X)=product_(j=0)^(n-1)(X+jz), with r_0=1. Iterating (1), or inducting on n, gives

    F_n(X)=r_n(X)+a sum_(k=0)^(n-1) F_k'(z) r_(n-k)(X). (2)

Indeed one pure step transforms r_m into r_(m+1), while the last summand k=n of (2) for n+1 is exactly a X F_n'(z). Differentiating (2) at X=z shows that the formal ordinary series H(t)=sum_(n>=0) F_n'(z)t^n satisfies H=B+a H B, where B(t)=sum_(n>=1) r_n'(z)t^n. If R_x(t)=sum_(n>=0) r_n(x)t^n, then (2) gives

    sum_(n>=0) F_n(x)t^n = 1+(R_x(t)-1)/(1-a B(t)).

For x>0 define shifted normalized moments G_n=F_(n+1)(x)/x, and set

    M(t)=sum_(n>=0) M_n t^n,  M_n=r_(n+1)(x)/x,
    D(t)=sum_(n>=0) D_n t^n,  D_n=r_(n+1)'(z).
    
Both constant terms are one. Therefore the exact formal identity is

    G(t;a)=sum_(n>=0) G_n(a)t^n=M(t)/(1-a t D(t)).        (3)

No analytic convergence of these ordinary generating functions is assumed. The G_n are polynomials in a of degree n with leading coefficient 1.

## 3. Top-degree adjacent Hankel coefficient lemma

We prove a general formal lemma. Let M,D be arbitrary real formal power series with constant term one, define G by (3), and set Q(t)=M(t)/D(t)=sum Q_n t^n. For every integer s>=1,

    degree_a(G_(s-1)G_(s+1)-G_s^2)<=s,
    [a^s](G_(s-1)G_(s+1)-G_s^2)=-Q_s.                 (4)

Here the degree upper bound includes the possibility of a zero polynomial.

Proof: put b=1/a and let tau(b)=b+O(b^2) be the unique formal inverse of t D(t), i.e. tau D(tau)=b. Define

    E(t,b)=(t D(t)-tau D(tau))/(t-tau),
    V(t,b)=D(tau) M(t)/E(t,b).

The divided difference is a well-defined two-variable formal series: for each power t^m, replace (t^m-tau^m)/(t-tau) by the finite sum of monomials. Since tau has positive b-adic order, substitution is legitimate coefficientwise. E has constant term one, so V is also formal, with V(t,0)=Q(t). Factoring the denominator in (3) gives

    G(t;1/b)=V(t,b)/(1-t/tau).

Let C(b)=V(tau,b), C(0)=1, and W(t,b)=(V(t,b)-V(tau,b))/(t-tau), again a formal divided difference. Then

    G(t;1/b)=C(b)/(1-t/tau)-tau W(t,b),
    W(t,0)=(Q(t)-1)/t.

Comparing t coefficients in the Laurent-series field in b yields, for each fixed n,

    G_n(1/b)=C(b) tau^(-n)+H_n(b),
    H_n(b)=-tau [t^n] W(t,b)=-b Q_(n+1)+O(b^2).

Thus the rank-one geometric terms cancel exactly in the adjacent determinant, leaving

    G_(s-1)G_(s+1)-G_s^2
       =C(tau^(-(s-1))H_(s+1)+tau^(-(s+1))H_(s-1)-2tau^(-s)H_s)
         +H_(s-1)H_(s+1)-H_s^2.

The unique possible b^(-s) term is from C tau^(-(s+1)) H_(s-1), with coefficient -Q_s; all others are O(b^(-s+1)). No more negative powers occur. Since the left side is a polynomial in a, this proves (4). QED.

Applying (4) to the shifted original moments gives the exact identity

    [a^s](F_s(x)F_(s+2)(x)-F_(s+1)(x)^2)=-x^2 Q_s,   (5)

with no higher powers of a.

## 4. Every slope below one fails numerically

Assume 0<z<x, alpha=x/z>1. The explicit pure-proper polynomials give

    M_n=z^n (alpha+1)_n,
    D_n=z^n (n+1)! H_(n+1),

where (alpha+1)_n=(alpha+1)...(alpha+n) and H_m=sum_(j=1)^m 1/j is the harmonic number. The second formula follows by logarithmic differentiation of r_(n+1) at X=z. All D_n are strictly positive. In particular

    M_n/D_n = product_(j=1)^n (1+(alpha-1)/(j+1))/H_(n+1)
             -> infinity.

For an elementary proof, c=alpha-1>0 and log(1+c/(j+1))>=c/(j+1)-c^2/(2(j+1)^2); the sum of the quadratic terms is bounded while the harmonic sum grows as log n. The numerator is at least a constant times n^c and the denominator O(log n).

If every Q_s<=0 for s>=1, the coefficient identity M=D Q would imply M_n<=D_n for every n, contradicting the preceding limit. Hence there exists s>=1 with Q_s>0. By (5), the shifted adjacent determinant is a polynomial of degree exactly s in a with strictly negative leading coefficient. It is negative for every sufficiently large positive a. This is a genuine numerical obstruction, not just a negative formal coefficient.

The argument is constructive: compute M,D and their formal quotient until Q_s>0, which terminates by the proven limit; evaluate the polynomial determinant of (5), and choose a large enough to dominate its lower terms. For instance a>1+sum(abs(lower coefficients))/(x^2 Q_s) suffices when a>=1. For rational x,z the computation is exact rational arithmetic.

If z=0<x, already F_1=x, F_2=x(x+a), F_3=x(x^2+a x+a^2), so F_1 F_3-F_2^2=-a x^3<0. If x=0, all positive-length original moments vanish, and the zero point mass is valid. Together with section 1 this completes the sharp universal threshold.

## 5. Scope and future directions

The universal assertion ranges over *all* nonnegative g_i and therefore includes a deliberately nonmonotone sequence. A subsequent [monotone strengthening](ramanujan-monotone-linked-threshold-agent6.md) proves the same universal iff even for strictly positive, strictly increasing effective weights, by a different Catalan principal-Hankel limit. Neither universal theorem implies failure for the particular q-integer or affine families. The previous necessary increment criterion at z=0 and the linked geometric-family theorem remain distinct. The numerical natural-affine all-region theorem is not contradicted.

The new results are the universal ordinary-Pascal conjugation, the one-weight renewal representation, the exact leading-coefficient lemma, and the sharp numerical necessity for every linked slope below one. The polynomial-degree lemma may also be useful for other rank-one production perturbations. All arguments are formal algebra and real inequalities; no finite-minor scan, Lean formalization or independent review is claimed. Novelty of the combination has not been independently adjudicated.
