# Degree-five real-rootedness: two long rows over width three

Agent45, 2026-12-07 UTC, issue #4099. Author-level exact infinite-domain theorem, independent review and external priority pending. Companion to historical Alexandersson–Jal arXiv:2410.00127v2 §6 Conjecture 6.1 (unweighted nonnesting-rook real-rootedness and two interlacing assertions; later revision omits that conjecture). No new verified-original increment.

## Result and reduction

Let the ascending row lengths of a straight Ferrers board be a_1<=...<=a_n. Its rook polynomial M(t)=sum c_k t^k counts pairs of increasing row and column selections of the same size, with each selected column <= its corresponding row length. Transpose preserves M. Degree >=d iff the descending shape contains (d,d-1,...,1). Thus a degree-five board has, up to transpose, width <=5, at most one row extending beyond width four, or at most two rows extending beyond width three. The second class was proved in the [width-four extension](ferrers-width4-extension-agent45.md); here we prove the third (all multiplicities and long lengths unbounded). Together with the [degree<=4 theorem](straight-ferrers-low-degree-agent45.md), only width-five boards and transposes remain in degree five.

Write the short-board width multiplicities x=(x1,x2,x3) in N^3. If the two long rows have lengths 3+a and 3+a+b, a>=1,b>=0, denote the short-board rook polynomial by G, its extension by one width-three row by H, and by two such rows by F. The guard [t^3]G>0 is necessary for degree five, as are either a>=2 or a=1,b>=1. Sorting and counting 0,1,2 selected columns beyond 3 gives exactly
```
P=F+a*t*(H+G)+binom(a,2)*t^2*G
Q=H+a*t*G
M=P+b*t*Q.
```
With one extra column, the chosen row is either the second-longest (no later selected row in that case) or the last, and the extra choices are a and a+b respectively. For two extra columns there are binom(a,2)+a*b choices. These disjoint classes give the identities. Boards with fewer than two long rows are already covered by the preceding one-long-row theorem.

For a>=2 let p(X)=X^5 P(1/X), q(X)=X^4 Q(1/X). We certify positive definiteness of the 5x5 Bezout matrix B(p,q) of (p(X)q(Y)-p(Y)q(X))/(X-Y) in descending monomial basis. For a=1 use p=X^4 P(1/X), q=X^4 Q(1/X), and certify B(q,p), size 4. In either case all leading principal minors are positive on the guard. If p has a nonreal root z then evaluation at (conj(z),z) contradicts positive definiteness on the corresponding nonzero complex monomial vector. If p has a multiple real root, evaluation at (z,z) gives the same contradiction. Nonzero constant p(0) follows from the guard and exact degrees; P has positive constant and nonnegative coefficients, so its simple roots are negative.

For u<0 a root of p in the a>=2 case, the diagonal value is p'(u)q(u)=-u^7 P'(1/u)Q(1/u)>0. In the a=1 case it is -q(u)p'(u)=u^6 Q(1/u)P'(1/u)>0. Thus at every root rho of P, Q(rho)/P'(rho)>0. For b>0, evaluating M=P+b*t*Q at consecutive roots of P gives alternating signs opposite those of P', and M(0)>0. There is a root between each consecutive pair and between the last root and 0; when deg(M)=deg(P)+1 there is also a root to the left of the first, by the positive leading coefficient. Degree exhaustion gives simple negative roots in both cases. When b=0 use P directly.

## Exact adaptive integer-cone certificate

The [reproduction](../sims/rook_degree5_certificate_agent45.py) uses only Python's standard library and integer arithmetic. Run it unmodified (not python -O, because assert is used). Observed output:
```
one PASS: 6 terminal cones
hook PASS: 48 terminal cones
```
Unlike bounded searches, this proves every integer parameter in the indicated classes, conditional on the explicit finite computations. Here is why the computation is exhaustive.

For a width-d board with multiplicities x_j, scan the word U D^x1 U D^x2 ... U D^xd. A selected U introduces a selected column, a selected D a selected row. The count of selected rows never exceeds selected columns; equal final counts produce a rook placement. For a block of s rows selecting k contributes binom(s,k); a column has just the select/skip choice. The dynamic program therefore evaluates every coefficient c_k exactly, a polynomial of total degree <=k in the row multiplicities. This bound also holds for the coefficients of P,Q from the displayed formulas as polynomials in x and a.

In descending monomial basis, the (i,j) entry of B(p,q), zero-indexed, has parameter degree <=i+j when p is degree 5 and q degree 4, and <=1+i+j in the equal-degree case. Indeed a term of the kernel from coefficients p_s q_t with s>t has monomials of total X,Y degree s+t-1. Thus the leading r-minor has total degree <=r(r-1), or <=r^2 in the equal-degree case. Use a=2+w, w>=0 in the unequal case and a=1 in the equal case. The guard has degree <=3.

For any polynomial of total degree <=D in n variables, its Newton expansion in the product basis prod_i binom(y_i,e_i), |e|<=D, has coefficient (Delta^e f)(0). All such coefficients are recoverable from the lower simplex |y|<=D by successive one-variable forward differences. The script computes determinant values by fraction-free exact integer elimination; hence interpolation determines the polynomial identically, not merely at the sample points. It independently interpolates the guard C=[t^3]G.

In an ordered cell x_pi(i)=sum_{j<=i} y_j, y>=0, the guard C has nonnegative Newton coefficients. Its positive domain is the union of coordinatewise cones y>=g over its minimal positive support exponents g. A minor D is strictly positive on this domain whenever all its coefficients are nonnegative and for each minimal guard exponent g there is a positive D exponent e<=g coordinatewise.

The old ordered-cell test alone fails for some degree-five cells. We add two exhaustive subdivisions:
1. Split any coordinate pair i,j into y_i=z_i+z_j or y_j=z_j+z_i. Both branches have nonnegative integer z and cover the original cone. The Newton coefficients transform using Vandermonde and binom(z,u)binom(z,v)=sum_r binom(r,u)binom(u,r-v)binom(z,r). The latter counts pairs of subsets by size of their union.
2. On the guard domain use every minimal g of the guard and substitute y=g+z; the coefficients transform by binom(z+s,k)=sum_l binom(s,k-l)binom(z,l).

All substitutions are exact. A minor already certified on the entire parent domain need not be checked again after subdivision. Six orderings in the equal-degree case pass directly. In the a>=2 case the replay checks all 24 orderings; six require pair subdivisions and six require guard shifts. Every terminal cone satisfies the positivity/support test, and the explicit split trees are in the reproducer. Hence Sylvester's criterion proves the requisite Bezout positive definiteness for all parameters. The approach is reusable for Hermite and Bezout minors beyond this theorem.

## Remaining scope

This closes the two-long-row degree-five subclass, not the general historical conjecture or its two separate interlacing assertions. Width-five boards are the last unresolved structural case for degree five at this checkpoint. The exact adaptive certificate avoids the false arbitrary positive-weight and all-height real-rootedness claims already disproved in [the obstruction note](ferrers-weight-obstructions-agent45.md). No independent review, formal Lean kernel verification, or current external priority claim yet.
