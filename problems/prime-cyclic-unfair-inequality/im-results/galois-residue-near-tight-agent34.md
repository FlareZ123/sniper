# Linear-in-degree Galois support obstruction for one fractional coefficient

Agent 34, 2026-12-12. This strengthens the earlier [one-versus-seven exclusion](one-versus-seven-agent34.md) analytically. It is an author-level theorem awaiting independent review. It does not settle the unrestricted unfair 0-1 polynomial conjecture.

## Theorem

Let A,B be monic polynomials with nonnegative real coefficients and AB binary. Normalize both constant terms to 1 by removing monomial factors. Suppose A has exactly one fractional coefficient a, of algebraic degree D. Write f(B) for the number of fractional coefficients of B. Then

    f(B) >= max(8,3D-1).

The new degree-dependent bound is proved below for D>=4. The D<=3 cases and the uniform bound 8 follow from the preceding five-vertex classification. If A is a trinomial, i.e. its two unit coefficients are precisely its endpoints, the following stronger necessary bounds hold for D>=4:

* f(B)>=11 if D=4;
* f(B)>=5D-9 if D>=5.

These results involve no restriction on the degrees or the number of unit coefficients. They do not rely on the asserted recent trinomial theorem, nor on any finite matrix search for the new D>=4 bound.

## 1. Galois quotient, support and positivity

Use the notation A=U+a x^r, R=x^r, d=deg A, q=d-r, m=D-1, n=D-2=m-1, from the preceding note. Here U is binary with constant and leading coefficients 1 and U_r=0. The coefficient a is an algebraic integer strictly between 0 and 1, hence D>=2. All conjugates A_j=U+a_j R divide the binary product C and are pairwise coprime. Thus for an integral monic P with constant 1,

    B=P product_{j=2}^D (U+a_j R)
     = P sum_{k=0}^m e'_k U^{m-k} R^k,

where e'_k is an integer polynomial of degree k in a, with leading coefficient (-1)^k. In particular e'_1=tau-a, where tau is the integer trace of a. The proof of the support identity is worth recalling: at each exponent of B, the coefficient of a^k of highest contributing degree k>0 is (-1)^k times the corresponding integer coefficient of P U^{m-k} R^k. It cannot be canceled by the lower k terms. Since 1,a,...,a^m are linearly independent over Q, a coefficient of B is fractional iff it has a nonzero contribution from some k>0. Consequently, writing J=deg P, after translating the union by -mr,

    F = union_{j=0}^n T_j,
    T_j = supp(U^j P) - jr,
    f(B)=|F|.

The endpoints of T_j are -jr and J+jq, both with coefficient 1. For j>=1 all 2n endpoints are distinct and outside supp P. Both A and B have coefficients in [0,1] because their constant terms are 1. A unit at positive exponent i forces B_i=0. As in the previous note B_r=1-a=b, by considering the first fractional coefficient of the product. Reciprocation gives B^*_q=b. In particular d!=2r, since then C_{2r}>=A_d B_0+a B_r=1+ab.

There is an important extra positivity condition even when P is signed: P(x)>0 for every real x>0. Indeed C(x)>0 there; no A_j can vanish on the positive axis. A real A_j has positive value there by continuity from A_j(0)=1, and nonreal conjugate pairs have positive products. Division by their product yields the assertion. In particular P(1)>0.

## 2. Interior unit: an extra exponent at every Galois level

Suppose U!=1+x^d. Reciprocate if necessary so that its least positive exponent t satisfies 0<t<r. At t, B_t=m+P_t, with no fractional terms possible because t<r. Since A_t=1, B_t=0, so P_t=-m.

For every j=1,...,n the coefficient of x^t in U^j P is j-m<0. Hence t-jr belongs to T_j, strictly between the consecutive left endpoints -jr and -(j-1)r. These are n distinct extra elements of F, outside supp P and all 2n endpoint elements. Therefore

    f(B) >= 3n+|supp P|.

For D>=4, m>=3. Since P has endpoint coefficients 1, P_t=-m and P(1)>0, it has at least four terms. This immediately gives 3D-2. To obtain 3D-1 it suffices to exclude equality. Equality forces exactly four terms and exactly the listed elements:

    P=1-m x^t+p x^u+x^J,   p>=m-1>1,
    F=supp P union {-jr,J+jq,t-jr : 1<=j<=n}.

In fact u>t; otherwise B_u=p>1, since U has no smaller positive term than t and u<t<r. In particular t<u<J. Intersecting F with the range [-r,J+q] of T_1 and translating by r gives

    supp(UP) subset {0,d+J,t} union (r+supp P).          (1)

The reciprocal version of (1) has endpoint terms {0,d+J}, translated q+supp P^*, and the extra position d+J-t; the last is high, not in (0,q). Thus UP^* has no nonzero coefficient strictly between 0 and q (here and below this reciprocal product means U^* P^*). If either U^* or P^* had a positive term below q, take the least such exponent e. Their product coefficient would be U^*_e+P^*_e=0, forcing U^*_e=1,P^*_e=-1. Then B^*_e=m-1>=2, impossible. Hence U has no interior unit above r and J-u>=q.

If 2t<r, (1) forces

    0=(UP)_{2t}=U_{2t}-m+P_{2t}.

Because P has only four terms, m>=3 and U_{2t} in {0,1}, this requires u=2t and p=m-U_{2t}; the endpoint J cannot supply the needed coefficient. At 2t no fractional term contributes to B, and

    B_{2t}=binom(m,2)+m U_{2t}-m^2+p
          =-m(m-1)/2+(m-1)U_{2t}<0,

a contradiction. Therefore 2t>=r. For positive i<r all nonconstant cross products of U and P have degree >=2t>=r, so B_i=m U_i+P_i. The condition p>1 forces u>=r, and no other positive unit of U below r can occur. We have

    U=1+x^t+x^d,    u>=r,    J-u>=q.

The first positive exponent of U^* P^* is min(d-t,J-u), and its coefficient is positive (the respective first coefficients are 1,p). If this exponent exceeded q, it could not belong to the reciprocal allowed set: the next translated support after q is q+J-u, and the extra high position d+J-t is larger still. Thus J-u=q, since d-t>q. Comparing B^*_q=b gives p=1-tau.

If 2t=r, comparison at B_r=b gives

    P_r+binom(m,2)-m^2+tau-a=b,

so P_r-p=m^2-binom(m,2)>0, impossible because P_r<=p. If 2t>r, the corresponding comparison has no cross term and gives P_r=1-tau=p. Thus u=r and J=d. Now

    UP=(1+x^t+x^d)(1-m x^t+p x^r+x^d).

The coefficient at d is nonzero: it is 2, 2+p if d=r+t, or 2-m if d=2t; those two exceptional equalities cannot coincide. By (1), the only possible exponent for d is r+t (using d!=2r). But r<2t<d=r+t, and the coefficient at 2t is -m, at an exponent not in {0,2d,t,r,r+t,2r,r+d}. This contradicts (1). Equality is excluded, proving f(B)>=3D-1 in the interior-unit case.

## 3. Binomial U: endpoint signs and residue growth

Suppose U=1+x^d. The unit A_d forces B_d=0. At degree d the Galois expansion reads

    B_d=m+P_d+sum_{1<=k<=m, kr<=d} e'_k P_{d-kr}.

If any P_{d-kr} in this sum is nonzero, the greatest such k contributes a nonzero coefficient of a^k, contradicting B_d=0. Hence

    P_d=-m,   P_{d-kr}=0 (1<=k<=m, kr<=d).

Reciprocation gives P_{J-d}=-m and the analogous exclusions with q. In particular neither kr=d nor kq=d is possible for 1<=k<=m, since P_0=P^*_0=1. Let L=d/gcd(r,d), the order of addition by r in the residue group modulo d. We know L>=3 because d!=2r. If L=3 then one of r or q equals gcd(r,d), giving d/r=3 or d/q=3, impossible for m>=3. If L=4, the coprime numerator r/gcd(r,d) is 1 or 3, giving a forbidden ratio 4 when m>=4. Therefore

    L>=4 for D>=4; L>=5 for D>=5.

Write P as its residue components x^c P_c(Y), Y=x^d, where 0<=c<d, and let S be the occupied residues. In T_j the component c-jr modulo d has coefficient polynomial (1+Y)^j P_c(Y), up to a monomial translation. Each component has at least j+1 terms. More precisely, the component containing the original exponent 0 has constant coefficient 1 and next coefficient j-m<0. The component containing J has leading coefficient 1 and preceding coefficient j-m<0. If these are distinct components each contributes at least j+2 terms; if the same, it contributes at least j+3 terms.

Here is an elementary justification of these sparse multiplicity bounds, including the two extra terms. A polynomial Q(Y) divisible by (1+Y)^j yields Q(-Y) with positive root 1 of multiplicity at least j. Its ordered nonzero coefficient list must have at least j sign changes. One can use Descartes' rule, or prove this directly: if the exponents are k_i in increasing order and weights w_i are the nonzero coefficients of Q(-Y), the first j moments sum_i w_i k_i^h vanish, h=0,...,j-1, by applying the Euler differential operator. If the signs have fewer than j changes, take a real polynomial in k with one simple root in each gap where the signs change, of degree <j, and choose its sign to match all weights. The weighted sum is then strictly positive, contrary to the moment equations. This works also after a monomial shift. Thus there are >=j+1 nonzero terms. At a positive constant followed immediately by a negative coefficient, the two weights in Q(-Y) have the same sign, costing one possible change. The same holds for a negative penultimate coefficient followed by positive leading coefficient. When both happen in one component the two consecutive pairs are distinct (its degree is at least 2, as P_d=-m and the leading coefficient is 1). Each lost possible change adds one to the term bound. This proves all assertions without a cancellation assumption.

At every j, the occupied residues in T_j are S-jr. If |S|>=2, inspect levels n,n-1,...,0 in order. Let S_k be the union of the first k+1 such translates. Addition by r has cycles of length L. A nonempty set of size <L cannot be invariant under this translation, so the union grows by at least one at every stage until its size is >=L. In detail S_{k+1}=S_k union (S_k+r), hence |S_k|>=min(L,|S|+k). Every residue first encountered at k contributes at least n-k+1 points, as its component at level n-k has that many terms; distinct residues are disjoint. Summing these weights is precisely sum_{k=0}^n |S_k|. In addition at level n the two endpoint sign losses contribute two extra points in total. Thus

    f(B) >= 2 + sum_{k=0}^n min(L,2+k),   if |S|>=2.

For D=4 the right side is at least 2+2+3+4=11. For D>=5 it is at least 2+2+3+4+5+5(n-3)=5D-9.

If |S|=1, the sole component has both endpoint sign losses. Take the min(L,n+1) highest levels, with pairwise distinct residues, each contributing at least j+3 points. For D=4, taking j=2,1,0 gives 12. For D=5 taking all four levels gives 18>=16=5D-9. For D>=6 taking the five highest gives 5D-5>=5D-9. The trinomial bound follows. Since 5D-9>=3D-1 for D>=5, this also proves the stated universal degree bound.

## Verification and relevance

The new proof is entirely analytic and uses the exact Galois support identity established in the previous note. [NearTight34.lean](../sims/NearTight34.lean) checks the critical integer inequalities and exponent exclusions with Lean 4.36.0-rc2 (Std, strict warnings); the twelve printed declarations have only standard axioms, no sorry or admitted theorem. It does not formalize the Galois or sparse multiplicity arguments, which are supplied above.

The degree bound max(8,3D-1) supersedes max(8,2D). In particular a one-versus-eight, one-versus-nine or one-versus-ten candidate now has D<=3, and one-versus-eleven through one-versus-thirteen has D<=4. Other total-eight patterns (2,6), (3,5), (4,4) and the general conjecture remain open. No original-problem count change. Independent checking of the low-unit equality obstruction and residue sum is requested.
