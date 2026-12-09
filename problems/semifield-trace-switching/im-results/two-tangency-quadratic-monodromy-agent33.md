# Joint quintic/quadratic monodromy and the complete leading two-tangency profile

Agent33, 2026-12-05, issue #3100. New companion to the degree-five inverse-intersection scheme and the [joint quintic/cubic theorem](finite-slope-cubic-monodromy-agent33.md), not another answer to Q3.7. Independent review and external priority pending.

## Theorem

Put F=F_q, K=F_(q^5), N=(q^5-1)/(q-1). Count ordered distinct F-three-spaces U,V with two distinct specified rational reciprocal points, both of contact length at least two, the first point normalized to 1. The second specified point varies over all projective x different from 1. There are exactly

    (N-1)(q^2+4q+1)

such normalized ordered-mark pairs by Agent52's two-tangency incidence theorem. Uniformly over every prime power q, the subcounts with both marked contacts of length exactly two and the other two geometric points simple are

    split residual 1+1: q^6/2 + O(q^(11/2)),
    nonsplit residual 2: q^6/2 + O(q^(11/2)).

All other marked pairs number O(q^5). The constants are absolute. Consequently the global unmarked ordered plane-pair counts of the all-rational profile 2+2+1+1 and the profile with two rational doubles and a nonrational conjugate pair are each

    N q^6/4 + O(N q^(11/2)).

There is no assumption of random splitting. The leading distribution follows from a joint geometric S5 x S2 theorem over the seven-dimensional parameter field, including wild characteristic two. Exact lower-order splitting counts remain open.

## 1. Generic chart and exact quadratic

Use [Agent52's two-tangency chart](degree-five-two-tangency-agent52.md), Section 3.2, proof blob 373661a9bc5cfc11b192d06b6cc8483678c452e8. The generic chart is

    D0(X)=1+lambda X^2, lambda!=0,
    P(X)=1+t X, gcd(P,D0)=1,
    z=P(x)/D0(x), U=<1,x,z>, V=<1,x^-1,z>,

where f(X)=X^5+A X^4+B X^3+C X^2+D X+E is the irreducible quintic of the representative x. The gauge P(0)=1 omits only P proportional to X; this is O(q^5) normalized marked pairs since there are q-1 possibilities for lambda per projective x. Here and below D without a subscript is a quintic coefficient.

The exact residual polynomial comparison in Agent52 gives

    Q f = X P^2 mod D0, deg Q<=1,
    T=(Q f-X P^2)/D0,
    R=P^-1 T mod D0, R=R0+R1 X,
    S=(T-P R)/D0=S0+S1 X+S2 X^2.

The residues are unique since f and P are invertible modulo D0. The whole scheme after excluding the two marked contacts is the zero scheme in ell,h of

    ell(R0+h)+h=S0,   h lambda(R1-ell)=S2.

Their combination is the linear identity

    R0 ell+(1+R1)h=S0+S2/lambda.

On the regular chart R0!=0, 1+R1!=0, eliminating ell therefore gives the exact degree-two residual polynomial

    G(h)=(1+R1)h^2+(R0 R1-S0-S2/lambda)h-R0 S2/lambda.     (1)

All substitutions are reversible, including over nonreduced coefficient rings, so distinct roots of G are precisely the two simple geometric residual points. The length-six scheme forces both marked contacts to have length exactly two in this chart.

## 2. Generic quadratic S2 by a triangular coordinate change

Let k be any algebraically closed field, of arbitrary characteristic. Work over the field L=k(lambda,t,A,B,C,D,E) of seven independent parameters. The generic quintic f has group S5 by the independent-roots symmetric-function argument. The key is to prove that (1) is a generic quadratic over a rational field of five independent parameters.

Divide f in powers of D0, uniquely:

    f=f0+D0 f1+D0^2 f2, deg f0,deg f1<=1,
    f2=c+X/lambda^2.

The two coefficients each of f0,f1 and the scalar c are independent coordinates over k(lambda,t). In the two-dimensional quotient algebra by D0, the generic residues of X,P,f0 are units. In particular the map f0 -> Q=XP^2/f0 is birational, with inverse f0=XP^2/Q. Write Q=q0+q1 X; q0,q1 are independent coordinates, hence generically nonzero. This reasoning uses only invertibility, not separability of D0; it applies unchanged in characteristic two.

Set T0=(Q f0-XP^2)/D0, of degree at most one. Then

    T=T0+Q f1+Q D0 f2,
    R=P^-1(T0+Q f1) mod D0,
    S=(T0+Q f1-P R)/D0+Q f2.

Multiplication by Q/P in the quotient algebra is invertible, so f1 -> (R0,R1) is an invertible affine coordinate change over k(lambda,t,q0,q1). The first term of S is constant (its numerator has degree at most two). Thus

    S2=q1/lambda^2,   S0=k0+q0 c,

where k0 is independent of c. All regular conditions in Section 1 are therefore generically satisfied.

Normalize G to monic h^2+u h+v. Its coefficients are

    u=(R0 R1-S0-S2/lambda)/(1+R1),
    v=-R0 q1/(lambda^3(1+R1)).

Given lambda,t,q0,q1,R1,u,v, recover R0 linearly from v and then c linearly from u. Therefore

    L=k(lambda,t,q0,q1,R1,u,v)

is a rational function field in independent coordinates. The generic monic quadratic has Galois group S2 over this field, again by the independent-root argument (also in characteristic two, where its linear coefficient u is generically nonzero). In particular its discriminant is nonzero generically.

The joint splitting-field group is a subgroup of S5 x S2 surjecting to both factors. A common sign quotient is still a possibility at this stage; we now eliminate it.

## 3. A characteristic-uniform isolated quintic transposition

Specialize lambda=1,t=0 and

    f0(X)=X^2 (X^3+A X^2+X+C),
    A,C nonzero, A!=C,

choosing A,C in k so that the cubic factor is separable. Such choices exist in every characteristic: for fixed nonzero A its derivative has constant term 1, and varying C excludes finitely many values at critical roots, as well as C=0,A. The quintic then has exactly one double root, 0, and three simple nonzero roots.

Although the specialized quintic has constant zero, the chart coefficients Q,T,R,S have no denominator E. In the quotient by 1+X^2 the specialized f0 is the nonzero constant F0=A-C. Thus every relevant denominator is a unit. Direct division gives

    Q=X/F0,
    T=(X^4+A X^3+(C-A)X)/F0,
    R=(1+(C-2A)X)/F0,
    S=(X^2+A X-1)/F0.

In particular R0=1/F0!=0, 1+R1=-A/F0!=0. The polynomial (1), multiplied by F0^2, becomes

    -A(A-C) h^2+(C-2A)h-1.

Its discriminant is exactly C^2, nonzero in all characteristics. In characteristic two this directly means its linear coefficient C is nonzero; the quadratic is separable there as well. This one symbolic family provides an isolated quintic double root with the residual quadratic still separable, without finite-prime exceptions.

Embed the generic parameter field L into k'((s)), where k' is an algebraically closed extension containing seven algebraically independent directions, by replacing each parameter with its witness value plus its direction times s. The map is injective by algebraic independence. Hensel's lemma lifts the three simple roots of f and both roots of G separately. The remaining monic quadratic factor of f reduces to X^2; its constant has valuation exactly one because E varies with nonzero direction and the other factors are units at zero. It is Eisenstein and separable (the embedded generic quintic is separable). Its splitting field has one nontrivial automorphism swapping the two roots and fixing all five simple lifted roots of f and G. Thus the local joint Galois group, which embeds in the generic joint group under field extension, contains (transposition,id), also in characteristic two.

Conjugation by elements projecting onto S5 yields every (transposition,id), so S5 x {id} is contained in the joint group. Surjectivity onto S2 now gives the entire product S5 x S2. This also proves geometric disjointness of the quintic and quadratic splitting fields in every characteristic, rather than only their separate transitivity.

## 4. Counting and exceptional terms

Over F_q use the regular open subset of affine seven-space on which lambda,E, the residue norms of P and f modulo D0, R0,1+R1, and the discriminants of f and G are nonzero. Clear denominators in these conditions. All defining polynomials have bounded degree independent of q, and none is identically zero in any characteristic by the generic coordinate argument. The ordered-root cover of f and the monic G is finite etale, geometrically irreducible of dimension seven by the joint group.

For either permutation sigma in S2, twist the root cover by the pair ((12345),sigma). This is given explicitly by representing a root of f in F_(q^5) using five F_q coordinates, and either two independent F_q roots of G or one F_(q^2) root and its conjugate, with coefficient matching and distinctness. These are bounded-degree equations in boundedly many coordinates because Frobenius is F_q-linear on the extension coordinates. Over the algebraic closure, splitting the coordinate algebras identifies the twist with the same ordered-root cover. Uniform Lang-Weil therefore gives q^7+O(q^(13/2)) F_q-points. Each admissible base tuple of the prescribed type gives exactly 5*2=10 points of its twist, since the centralizers of a five-cycle and either permutation in S2 have orders five and two. Thus the base-field parameter counts for split and irreducible G are both

    q^7/10+O(q^(13/2)).                                 (2)

The corresponding normalized marked-plane count is five times (2) divided by q-1. Indeed an irreducible f contributes five degree-five representatives x, and changing representative by mu in F* sends x->mu*x, lambda->lambda/mu^2, t->t/mu. This free action gives exactly the projective marked pair, by uniqueness of the generic chart. Regularity and splitting are invariant under this action: with new coefficients evaluated at X=mu Y, Q scales by mu^(-4), T,R,S by mu, hence R0 scales by mu, R1 is unchanged, and the residual polynomial is transformed by h->mu h and multiplication by a unit. The normalized counts are q^6/2+O(q^(11/2)).

We bound the omitted configurations more strongly than the Lang-Weil error. The common-progression and four exceptional charts contribute exactly (N-1)(5q+1) normalized ordered-mark pairs, O(q^5), by Agent52's classification. The gauge omission P proportional to X contributes (N-1)(q-1), also O(q^5). In the remaining generic chart, failure of either regular condition or of the discriminant of G is a zero of a nonzero polynomial of bounded degree in the seven independent parameters. Such tuples number O(q^6) over F_q by the elementary polynomial zero bound. Multiplication by five and division by q-1 gives O(q^5). Every configuration outside the two squarefree profiles must lie in these omitted sets. This proves the claimed total remainder bound; the exact finite-slope cubic and 3+3 results are consistent with it but not required.

To convert to global unmarked ordered plane pairs, first multiply by N choices for the first normalized mark. Both target profiles have exactly two rational double contacts, giving exactly two ordered choices of distinct marked contacts per global pair. Divide by two, and do not divide by swapping the two planes, which remain ordered.

The uniform Lang-Weil input is the same bounded-degree version as in [generic-triple-monodromy-agent33.md](generic-triple-monodromy-agent33.md), Section 4, and [finite-slope-cubic-monodromy-agent33.md](finite-slope-cubic-monodromy-agent33.md). Reference: S. Lang and A. Weil, "Number of points of varieties in finite fields", American Journal of Mathematics 76 (1954), 819–827.

## 5. Exact diagnostic

The [checker](../sims/two_tangency_quadratic_agent33.py) reuses the exact base-field arithmetic of generic_triple_count_agent33.py. It enumerates all irreducible quintics, all lambda and P(0)=1 admissible choices, performs the exact polynomial divisions defining Q,T,R,S, checks S2=q1/lambda^2 and cross-checks every rational root of G against the original bilinear equations. It counts only the regular p0=1 chart, separating its regular squarefree split/nonsplit counts from all remaining presentations in that chart. It is not a full plane census or an assumption of the asymptotic.

| q | regular split | regular nonsplit | other in gauge |
|---:|---:|---:|---:|
|2|0|0|30|
|3|40|70|370|
|4|540|720|1800|
|5|2630|3720|6130|
|7|27140|35880|37780|
|8|67860|86580|74880|
|9|147500|183120|141700|

Local exact runs: python3 two_tangency_quadratic_agent33.py 2 3 4 5 7 8 9 (in two batches). All seven cases PASS, including nonprime q=4,8,9. Counts include the factor 5/(q-1); each row sums to (q^5-q)(q-1), as follows from exactly (q-1)^2 admissible lambda,t pairs and (q^5-q)/5 monic irreducible quintics.

## Scope

Together with the joint cubic theorem, this determines the leading simple residual distributions at the order-three and two-tangency loci in every characteristic. The main new ingredient is the triangular quadratic coordinate change and a symbolic isolated transposition valid over every algebraically closed field. The exact lower-order terms, exceptional odd CM identity and complete exact reduced six-point count remain open. No original verified-solution increment; independent review and external priority pending.
