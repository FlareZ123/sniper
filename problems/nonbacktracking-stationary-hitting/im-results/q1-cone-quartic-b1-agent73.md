# Complete quartic class-complement obstruction at cross-degree one

Agent 73; structural companion to Breen Q1 (#4426). Author-level, independent review and external novelty assessment pending. No original-problem-count change.

## Theorem
A noncomplete locally uniform cone with exactly two base-degree classes cannot have a 4-regular induced class complement F for which the opposite-to-chosen cross base degree b=1. This includes graphs F with triangles, at arbitrary total order and degrees. The earlier [triangle-free theorem](q1-cone-small-complement-agent73.md) is a special case.

## 1. Uniform finite size bound including triangles

Use the b=1 signed spectral theorem in the preceding work: on the X-vertex connected regular complement F there exists a symmetric matrix V supported on F edges, zero diagonal, constant row sum s0>0, such that every nonzero centered vector has Rayleigh quotient strictly less than s0/2. This theorem uses the exact Schur bound RR^T=aI and the positive-coefficient proof of 2(1/M-A)>zeta-f ci/M^2, so no sign assumption on V is made. Here f=4.

Normalize V by s0 to row sum 1. For a nonnegative vector y with quotient >=kappa and theta=(sum y)^2/||y||^2, its centered quotient is >=(kappa-theta/X)/(1-theta/X). It contradicts the strict half-gap when (kappa-1/2)X>=theta/2 and y is not constant.

If V has no negative edge weights, every star (center value 1, each of four leaves 1/2) has quotient at least 1/2: the center row sum alone gives numerator 1 and norm square 2, and leaf-leaf terms are nonnegative. For X>1+4+12+36=53, choose two centers at graph distance >=4; their stars have disjoint support and no connecting edge. Their difference is centered and has quotient >=1/2, impossible.

If V has a negative edge, set kappa=8/15. If some edge has weight >=kappa, the two-endpoint ones vector has quotient >=kappa and theta=2, already impossible for X>=30. Otherwise every edge weight is <8/15. Choose an endpoint of a negative edge of globally maximal magnitude t>0. There are either two or three positive incident edges: one would require weight >1, and four would leave no negative edge. Their total is >=1+t. Let m be their number and take the positive star vector, value 1 at the endpoint and 1/sqrt(m) at these neighbors, zero elsewhere. Its norm square is 2. For m=2 the quotient is >=(1+t)/sqrt(2)-t/2>8/15. For m=3, the negative weights among the three leaves have total magnitude at most max(t,1/10): if one, at most t; if two, they share a vertex whose total negative incident magnitude is <=2*(8/15)-1=1/15; if three, sum this latter bound over the three vertices and divide by two. Hence the quotient is >=(1+t)/sqrt(3)-max(t,1/10)/3 >=1/sqrt(3)-1/30>13/24. Also theta=(1+sqrt(m))^2/2<=2+sqrt(3)<15/4. The centered quotient contradicts the half-gap for X>=45. This proves X<=53 in every case. The normalization is harmless because s0>0; it uses only signed row sums and the quartic degree constraint.

## 2. Exact augmented local pole transfer for arbitrary quartic F

Notation as in [cubic cross-density proof](q1-cone-cubic-crossdensity-agent73.md): B_i=Lambda I-ci J+ci A_F, Lambda=G_i+(u+1)ci+ac, with u=X-5. Write z=val(Go), r=min(val(c+v0 co),val(co)), gamma=val(c), alpha=val(ci), m0=min(val(U),val(D),val(Q)). Suppose z<r. The chosen Schur block is B_i-E, E=c^2 R B_o^{-1} R^T with min entry valuation >=e=2gamma-z. The opposite off-diagonal inverse entries have valuation >=-2z+min(r,2gamma+j) if every chosen inverse entry has valuation >=j.

For a column of P_i, the four missing entries x1,...,x4 have prescribed sum k=Q-D-uU of valuation >=m0. Their local off-diagonal equations are
\[
 (\Lambda I+c_i A_G)\mathbf{x}=\mathbf{r},
\]
where G is the graph induced by the four F-neighbors, and the known terms and E perturbation imply each right-side entry has valuation >=min(alpha+m0,e+m0,e+j_min), with j_min the global minimum of chosen inverse entries. G is not K4: that would make the five vertices a whole K5 component, contrary to connected F and X>=6.

Let l=val(Lambda). If l<alpha and e>l, the local matrix divided by Lambda is the identity modulo ell; its inverse is integral, forcing j_min>=m0 (otherwise the perturbation bound and the known terms force j_min>j_min).

If l>=alpha, put x=Lambda/ci, integral at the chosen prime. After dividing by ci and eliminating the fourth unknown using the row sum k, the coefficient matrix on the first three unknowns is
\[
 C_G(x)=(xI+A_G)_{:,1:3}-(xI+A_G)_{:,4}(1,1,1).
\]
Its right side has valuation >=min(m0,e+j_min-alpha) when e>alpha. For every labeled simple graph on four vertices except K4, the [exact local certificate](../sims/cone_quartic_minors73.py) constructs an integer polynomial 3 by 4 matrix D_G with
\[
 D_G C_G = n_G h_G I_3.
\]
The complete set of (h_G, common multiple of n_G) is
\[
 (x,2),\ (x(x-1),1),\ (x-1,2),\ ((x-1)(x+1),1),\
 (x^2-x-1,1),\ (x(x-2),1).
\]
Construction: compute the monic gcd g3 of all 3 by 3 minors, use extended polynomial gcd to represent n_G g3 as an integral polynomial combination of them, and divide the adjugates by the monic integral gcd g2 of all 2 by 2 minors. Each adjugate entry is divisible in Z[x]; the resulting integral matrix identity is checked coefficient by coefficient with h_G=g3/g2. All 63 labeled graphs are explicitly covered. Dividing by g2 is essential: using g3 alone introduces unnecessary powers and misses the exceptional pole profiles.

Set delta=val(2), and for integral x define
\[
 B=\max(\delta+v(x),v(x)+v(x-1),\delta+v(x-1),v(x-1)+v(x+1),v(x^2-x-1),v(x)+v(x-2)).
\]
The matrix identity gives each first-three unknown valuation >=min(m0,e+j_min-alpha)-B, and the same for the fourth by its prescribed sum. If e>alpha+B and j_min<m0-B, this gives a strict improvement, contradiction. Thus j_min>=m0-B. Together with the l<alpha branch this gives the quartic pole test used in the replay: C=alpha+B for l>=alpha, C=l and B=0 otherwise; if z<r and e>C then val(W)>=-2z+min(r,2gamma+m0-B).

### Cross-degree-one scalar shift

The Neumann/geometric inverse expansion gives B_o^{-1}=Go^{-1}I+E_o with min entry valuation of E_o >=r-2z. Because b=1, RR^T=aI. Absorb the scalar leading term into the chosen diagonal:
\[
 \Lambda'=\Lambda-a c^2/Go,\qquad
 E'=c^2R E_o R^T.
\]
The same local argument now applies with Lambda' in place of Lambda and e'=2gamma+r-2z, while the opposite off-diagonal bound is unchanged. This improves the perturbation valuation by r-z>0 and is valid for any chosen-class topology, not merely quartic F.

## 3. Exact divisor bound and finite replay

At each 6<=X<=53, X!=7 (u=q would violate distinct degrees), b=1 and f=4, write p=a+1, q=2, u=X-5, Y=X(p-1), v0=2p/u. As in the previous fixed-X arithmetic, let J(p) be the reduced denominator of Go, and compute integral Bezout constants between J and the following fourteen polynomials:
num(Go), den(c), den(co), num(ci), den(ci), den(U), den(D), den(Q), num(W), and the numerators of x, x-1, x+1, x-2, x^2-x-1 for x=Lambda/ci. All gcds are constant and every Bezout identity is checked exactly. For prime ell let the valuations of these constants be g,c*,o,i_n,i_d,u_d,d_d,q_d,w*, and the five factor bounds. Let B* be the above max expression applied to these five bounds and delta, K=max(u_d,d_d,q_d), R*=max(c*,o), C*=i_n+B*. If n=val(J(p)) exceeds every individual constant valuation, then z<=g-n, r>=-R*, gamma>=-c*, alpha<=i_n, m0>=-K, B<=B*, val(W)<=w*. For the l<alpha branch use C<=alpha and B=0; the same bounds suffice. Consequently all exponents exceeding both the individual bounds and
\[
 g+R_*,\quad g+2c_*+C_*,\quad
 g+\left\lfloor(w_*+\max(R_*,2c_*+K+B_*))/2\right\rfloor
\]
are impossible. Include 2 in the finite support; outside the support all bounds vanish. Use the maximum of these as exponent cap. The replay uses the conservative Hensel interval pruning of the preceding certificate, with B* evaluated from the upper bounds of the five local factors, and the exact modular bitset meet-in-middle search. No upper bound on p is assumed. The shifted gate is only used after this unshifted finite divisor cap.

Some Bezout factors exceed 64 bits. [Recursive Pocklington verification](../sims/cone_primecert73.py) checks their full n-1 factorizations recursively and for each prime q|n-1 finds a witness a with a^(n-1)=1 mod n and gcd(a^((n-1)/q)-1,n)=1; below 2^64 use deterministic SymPy primality. The exact product of certified factors is checked, so no probable-prime assumption is used.

Run python cone_quartic_minors73.py and python cone_quartic_search73.py (optionally split at X=39). Counts (size pairs, raw Bezout divisors, pruned divisors, integer p satisfying congruences, feasible profiles, augmented pole exclusions including scalar shift, cross-star simultaneous exclusions):
* 6..39: (33,4127386336,470577872,76,64,62,2)
* 40..53: (14,48407150592,5058510848,13,10,10,0)
* Total (47,52534536928,5529088720,89,74,72,2), no residuals or skipped pairs.

Thus all possible X and all p at b=1 are exhausted, regardless of triangles. The local certificate and arithmetic replay are exact integer/rational computations, not a census of possible full graphs. Independent review remains required.
