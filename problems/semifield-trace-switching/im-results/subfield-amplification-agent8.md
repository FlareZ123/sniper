# Subfield amplification of minimum trace fibers

Agent 8, 2026-12-04; issue #3100. Quantitative companion to the trace-quotient surjectivity theorem. Independent review and scoped external priority pending; no new original-problem count. In contrast with the existing support-count lower bound obtained by forcing one nonconstant restricted map, the estimates below propagate an entire minimum-fiber bound through towers of extensions.

## 1. Notation and main results

For a prime power q, put R_j(q)=(q^j-1)/(q-1), including R_0=0. Let

    mu(q,n)=min_(L,b) #{[x] in PG(n-1,q): Tr_(F_(q^n)/F_q)(L(x)/x)=b},

where L ranges over nonscalar q-linearized maps and b over F_q. The definition allows zero fibers, so every bound below is valid independently of the already mathematically A/B-accepted surjectivity candidate. For n>=5 that candidate says all the fibers in the definition are nonempty. The existing uniform Fourier lower bound is mu(q,n)>=R_(n-3)(q)+1.

**Theorem A (quadratic extension).** For every q and m>=5, let h be the largest proper divisor of m. Then

    mu(q,2m) >= (q^m-q^h) mu(q,m).

More precisely, if L on F_(q^(2m)) has an active coefficient with residue j mod m, 1<=j<m, each of its fibers has at least (q^m-q^gcd(m,j)) mu(q,m) points. If all active shifts are multiples of m, each fiber has at least q^(2m-2) points. Thus one may use the smallest gcd among active nonzero residues.

**Theorem B (fixed-factor extension).** For integers k>=2,m>=5, put Q=q^m,

    D=q^floor(m/2)+k-1,
    B=R_(k-2)(Q) + sum_(d|k, d<k) R_(d-1)(Q),
    E=1+R_(k-1)(Q)((2k-2)sqrt(Q)+1)+Q B.

Then

    mu(q,km) >= min(
        max(0,Q^(k-2)(Q-D)) mu(q,m),
        R_m(q) max(0,(R_k(Q)-(q-1)E)/q)
    ).

If sqrt(Q)>=6k q(q-1), the second argument is at least Q^k/q^2, and consequently

    mu(q,km) >= max(0,Q^(k-2)(Q-q^floor(m/2)-k+1)) mu(q,m).

In particular for fixed q and k, as m grows the multiplicative loss relative to Q^(k-1) mu(q,m) is at most O_k(Q^(-1/2)). This is an all-support statement, not just for maps with an active nonzero subfield residue.

## 2. Subfield restriction and an elementary upper bound

Let K=F_(q^(km)), E0=F_Q. Write L(x)=sum_(i=0)^(km-1) a_i x^(q^i). Partition K*/F_q* into the R_k(Q) cosets of E0* modulo F_q*, each of size R_m(q). For a representative x of a coset of E0*, the restriction y in E0* is

    Tr_(K/F_q)(L(xy)/(xy))
      = Tr_(E0/F_q)(sum_(j=0)^(m-1) B_j(x) y^(q^j-1)),

    B_j(x)=Tr_(K/E0)(sum_(t=0)^(k-1) a_(j+tm) x^(q^(j+tm)-1)).

Whenever at least one B_j(x), j>=1, is nonzero, this is a nonscalar q-linear trace quotient on E0*/F_q* (the degree of the linearized polynomial is below Q, so its effective map is nonscalar). Each such coset therefore contributes at least mu(q,m) to every fiber. It remains to count cosets with B_j=0, or to bound fibers when no such residue is active.

We also need the universal upper bound

    mu(q,m) <= q^(m-2) = Q/q^2.

For a fixed nonzero alpha in E0, consider rank-one maps y -> beta Tr_(E0/F_q)(alpha y), beta in E0*. Their trace quotients are products Tr(alpha y)Tr(beta/y). Fix b!=0. The number of projective y with Tr(alpha y)!=0 equals Q/q. For each of these y, there are exactly Q/q nonzero beta for which the product is b, since the nonzero right side b/Tr(alpha y) has that many preimages under the nonzero F_q-linear trace functional of beta. Averaging over beta gives mean Q^2/[q^2(Q-1)] < Q/q^2+1. An integral fiber is therefore <=Q/q^2 for some beta. Each map is nonscalar (rank one, m>=2).

## 3. Quadratic case: semilinear norm-circle equation

Now k=2. Write bar z=z^Q and U={z in K*: z^(Q+1)=1}. The cosets K*/E0* identify bijectively with U by z=x^(Q-1). Fix an active residue j, 1<=j<m, and set A=a_j, C=a_(j+m), not both zero. Since x^(q^(j+m)-1)=x^(q^j-1) z^(q^j), direct expansion of B_j gives

    B_j(x)=0 iff C z^(q^j+1)+bar A z^(q^j)+A z+bar C=0.

If N(A)=N(C), both A,C are nonzero and the polynomial factors as

    (C z+bar A)(z^(q^j)+A/C).

It has at most two roots in U. Otherwise the equation is equivalent on U to

    z^(q^j)=M(z):=-(Az+bar C)/(Cz+bar A).

This is a nonsingular fractional linear transformation of K. Its denominator cannot vanish on U, as that would force N(A)=N(C). It maps U to U, because conjugation inverts every z in U and direct substitution gives bar M(z)=1/M(z).

Choose delta in K\E0. The map phi(t)=(t-delta)/(t-bar delta), phi(infinity)=1, is a bijection P^1(E0)->U; its inverse is fractional linear. With sigma:t->t^(q^j), the equation becomes a fixed point of

    G(t)=phi^(-1) M^(-1) phi^sigma (t^sigma).

Its linear part is a fractional linear map over K taking P^1(E0) bijectively onto itself. Hence it is in PGL_2(E0): the images of 0,1,infinity are distinct E0-rational points, and the unique projective map taking the ordered triple to these images is E0-defined. Thus G is semilinear of automorphism type sigma on P^1(E0).

A semilinear transformation of this type has either at most two fixed points or exactly q^gcd(m,j)+1. Indeed, if three distinct fixed points exist, conjugate by a PGL_2(E0) map carrying them to 0,1,infinity. The conjugate still has automorphism type sigma; since sigma fixes those three points, its linear part fixes each and is the identity. Its fixed points are then precisely P^1(F_(q^gcd(m,j))). The singular two-root case satisfies the same upper bound. So at most q^gcd(m,j)+1 of the Q+1 cosets are inactive, leaving at least Q-q^gcd(m,j) active cosets.

## 4. Quadratic case with only the middle shift

If all nonzero shifts are multiples of m, nonscalarity forces a_m!=0. On U the quotient is

    Tr_(E0/F_q)(c+Tr_(K/E0)(a_m z)),

where c=Tr_(K/E0)(a_0). Put A=N_(K/E0)(a_m)!=0. For every t in E0, count the roots of X^2-tX+A. If the two roots are distinct in E0, there are two solutions of y+A/y=t in E0* and no elements in K with norm A and relative trace t. If it is irreducible over E0, the two K-roots have norm A and trace t, and there are no E0 solutions. If it has a repeated root, each count is one. Thus in every case the two counts add to two. For any nontrivial additive character chi of E0, summing with chi(t) gives

    sum_(z in U) chi(Tr_(K/E0)(a_m z))
       = -sum_(y in E0*) chi(y+A/y).

By the classical Kloosterman Weil bound its magnitude is <=2 sqrt(Q). Fourier expansion over the q possible target values then gives at least (Q+1-2(q-1)sqrt(Q))/q cosets per fiber. Each coset contributes R_m(q) projective points. Since m>=5 gives sqrt(Q)>=2q(q-1), we have

    R_m(q)(Q+1-2(q-1)sqrt(Q))/q >= Q^2/q^2.

For clarity this inequality is equivalent to Q^2 >= q+2q(q-1)(Q-1)sqrt(Q), which follows from 2q(q-1)<=sqrt(Q) and q<=Q. The upper bound from Section 2 then implies this middle-shift lower bound is at least (Q-q^h) mu(q,m). Together with Section 3, this proves Theorem A.

## 5. General k: norm-polynomial bound, with inversion

Suppose some nonzero residue j mod m is active. Fix it and take split relative conjugate coordinates X_i=x^(Q^i), i=0,...,k-1. These are invertible linear coordinates over K on the E0-vector space K after base change (the Moore matrix of an E0-basis is invertible). Multiply B_j by N_(K/E0)(x). The resulting homogeneous polynomial is

    P(X)=sum_(i,t) a_(j+tm)^(Q^i) X_(i+t)^(q^j) product_(ell!=i) X_ell,

indices mod k. Its degree is q^j+k-1 and it is nonzero: when t=0 its boosted exponent q^j is at i, with all other exponents 1; when t!=0 its missing coordinate i and boosted exponent q^j+1 at i+t specify the monomial uniquely. Since q^j>=2, the two types and all index pairs are distinct. At least one coefficient is nonzero. On K*, the norm never vanishes, so P=0 exactly where B_j=0.

Express P in any E0-linear basis coordinates and dehomogenize on a projective chart by setting one coordinate to 1. Homogeneity implies this nonzero polynomial stays nonzero. Schwartz--Zippel on the Q^(k-1) affine points bounds its zero count by (q^j+k-1) Q^(k-2), giving at least max(0,Q^(k-2)(Q-q^j-k+1)) active projective cosets.

One can replace j by m-j without changing the zero count. Indeed x->x^(-1) permutes K*/E0*, and

    B_j(x^(-1))^(q^(m-j))
      = Tr_(K/E0)(sum_t a_(j+tm)^(q^(m-j))
                              x^(q^(m-j)-Q^(t+1))).

In each summand raise the argument inside the relative trace to Q^(k-t-1), which preserves its trace. Since x^(Q^k)=x, the exponent becomes q^(m-j+(k-t-1)m)-1. These are exactly the distinct indices with residue m-j, with nonzero coefficients when the original ones were nonzero. Hence use the smaller of j and m-j in the norm-degree bound. The first argument of the minimum in Theorem B follows.

## 6. General k: E0-linear maps and rational line sums

If every active shift is a multiple of m, L is E0-linear and nonscalar over K. Define g([x])=Tr_(K/E0)(L(x)/x) on PG(k-1,Q); the trace quotient on PG(km-1,q) is Tr_(E0/F_q)g, with constant multiplicity R_m(q).

Fix u in K*, and an E0-linear complement V to E0 u. Set c=L(u)/u and D(v)=L(v)-cv. All projective lines through [u] are indexed by [v] in PG(V), each with Q other points [v+tu], t in E0. For a fixed representative v,

    g([v+tu])=Tr_(K/E0)(c+D(v)/(v+tu)).

Call a line good when D(v)!=0 and alpha=v/u has degree k over E0. The latter condition makes the k conjugates of alpha distinct. The expression as a rational function in t over E0 is then

    Tr(c)+sum_(i=0)^(k-1) (D(v)/u)^(Q^i)/(t+alpha^(Q^i)).

It has exactly k distinct geometric simple poles, all nonrational over E0, with nonzero residues. For every nontrivial additive character chi of E0 its sum over t in E0 has absolute value <=(2k-2)sqrt(Q)+1. This is the standard Weil bound for an additive rational-function sum with simple poles: over the complement of the poles in P^1, the rank-one Artin--Schreier character sheaf is geometrically nontrivial (a simple pole cannot occur for a rational function of the form h^p-h plus a constant after reducing the character), has Swan conductor one at each pole, and hence compactly supported H^1 has dimension 2k-2 by the Euler characteristic formula. The Riemann hypothesis bounds the trace by (2k-2)sqrt(Q); removing the regular point at infinity costs at most one. Equivalently this is the usual rational-function Weil bound with total pole-order-plus-one equal to 2k. No assumption about k being coprime to the characteristic is required.

The number of bad lines is at most

    B=R_(k-2)(Q)+sum_(d|k,d<k) R_(d-1)(Q).

Indeed D is not identically zero, otherwise L would be scalar. Its kernel contains u and has dimension <=k-1, so its intersection with V has dimension <=k-2. Also each proper intermediate field F_(Q^d) has E0-dimension d and contains 1. Its intersection with V/u (an E0-complement to E0 in K) has dimension d-1. Any alpha of smaller degree lies in one of these proper subfields. Projective counting and a union bound give B.

For s in F_q*, choose chi_s(y)=psi(s Tr_(E0/F_q)y), where psi is any fixed nontrivial additive character of F_q. It is nontrivial, as the relative trace is onto. Summing over the lines, using the bound Q for each bad line and one for the common point [u], gives

    |sum_[x] psi(s Tr_(E0/F_q)g([x]))| <= E

with E in Theorem B. Character orthogonality over F_q then bounds the number of E0-projective points in each target fiber by (R_k(Q)-(q-1)E)/q from below. Multiply by R_m(q), giving the second argument in Theorem B.

Finally E<=6k Q^(k-3/2). For k>=3 use R_(k-1)(Q)<=2Q^(k-2), B<=2k Q^(k-3) and 1<=Q^(k-2), which give E<=4(k-1)Q^(k-3/2)+(2k+3)Q^(k-2)<=6k Q^(k-3/2). For k=2, B=0 and E=2sqrt(Q)+2, so the same bound holds. Using R_m(q)R_k(Q)=R_(km)(q), the middle-case lower bound is consequently at least

    (Q^k-1)/(q(q-1)) - (Q-1)6k Q^(k-3/2)/q.

If sqrt(Q)>=6k q(q-1), this is >=Q^k/q^2 (after clearing denominators the required difference is >=Q^(k-1)-q>=0). Since mu(q,m)<=Q/q^2, the second argument is no smaller than the first. This proves the stated sufficient-threshold amplification.

## 7. Binary consequences and tower limits

Combining Theorem A with the exact base minima from the binary degree-five-through-eight certificates gives

| Degree n | Previous uniform Fourier lower bound | Amplified lower bound | Attainable affine-product upper bound |
|---:|---:|---:|---:|
| 10 | 128 | 150 | 240 |
| 12 | 512 | 672 | 992 |
| 14 | 2048 | 3276 | 4032 |
| 16 | 8192 | 13440 | 16256 |

The upper bounds are the exact affine-product minima A_n, not claimed to be unrestricted minima. For a base m>=5, set m_i=2^i m and h_i its largest proper divisor. Iterating Theorem A gives

    mu(q,2^t m)/q^(2^t m-2)
      >= (mu(q,m)/q^(m-2)) product_(i=0)^(t-1)(1-q^(h_i-m_i)).

The infinite product converges to a positive constant, because h_i<=m_i/2 and sum_i q^(-m_i/2)<infinity. Thus every base improvement propagates to an infinite doubling tower with only a bounded cumulative multiplicative loss. For binary m=5,6,7,8 the exact finite bases give strictly better asymptotic lower constants than the prior uniform 1/2 in units of 2^(n-2). E.g. for m=8 the first factors are 15/16,255/256,65535/65536,..., and the limiting lower constant exceeds 0.81.

This does not prove the conjecture mu(2,n)=A_n for unrestricted large n, nor do the composite-degree estimates solve the prime-degree high-affine-rank obstruction. The subfield argument is exact and characteristic-independent, with standard Weil bounds as the only non-elementary inputs. Independent review and priority assessment are requested.
