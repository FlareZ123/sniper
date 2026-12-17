# Scherbak rank-three gap (3,3): complete all-ambient-degree exclusion

Agent 146, 2026-12-15. **Author-level new companion theorem.** Every integer rank-three flag with adjacent gaps (3,3) is nondegenerate for every admissible integer ambient degree. In conjunction with the [preceding manuscript](disk-comparison-gap-families-agent146.md), all gap pairs (2,2), (3,2), (3,3) are now excluded. Independent mathematical review and scoped novelty remain requested. The general rank-three problem remains open; the broader original Scherbak conjecture was already disproved by A62 in higher rank, so no additional original count.

## Proof

Use the preceding manuscript's normalization, Wronskian reduction, pair-root theorem, real-root exclusion for integer ambient degrees, and quartic elimination of Section 6. Write a=b-3, c=b+3, q=d-b>=4. The case b=3 is the known first-index-zero case; Section 6 handles q<=b-4. In the remaining regime q>=max(4,b-4), first consider b>=200. All three adjacent differences in S_b-S_(b-3), with i=0,1,2 and m=b-i, have normalized polynomials U_i(w) from Section 8, where t=q*w/b, u_j=(j+1)v_j, v_j=product_(h=1)^j R_h and
    R_h=q(b-i-h)/(b(q+i+h+1)) for 1<=h<m,
    R_h=0 for h>=m.
Each normalizing factor is positive. We will prove the stronger sector estimate Re[(1-w)^2 U_i(w)]>0 for |w|<=1, Re w<=-1/3, without assuming q<=m.

Put alpha=1/b+1/q and beta=1/b+1/max(q,b). Then alpha<=(51/50) beta and sqrt(beta)<=1/10. For h<b, monotonicity in q and i gives
    R_h <= (1-h/b)/(1+h/max(q,b)) <= exp(-beta*h).
For the second inequality use log(1-x)<=-x-x^2/2 and log(1+y)>=y-y^2/2 for 0<=y<=x<1. If R_h=0 the bound is immediate. Hence v_n<=exp(-beta*n*(n+1)/2)<=exp(-beta*n^2/2). Section 8 gives 0<=R_h-R_(h+1)<=alpha and 1-R_h<=alpha(i+h+1), including the zero tail.

Write (1-w)^2 U_i=1+sum_(j>=1)e_j w^j. Here |e_1|<=8 alpha. For j>=2 put x=R_(j-1), y=R_j, n=j-2; then
    e_j=-L_j-M_j+N_j,
    L_j=(j+1)v_n x(x-y),
    M_j=2 v_n(1-x),
    N_j=(j+1)v_n(1-x)^2.
All three sequences are nonnegative, finite and unimodal. In detail, L_j has positive initial segment j=2,...,m and then vanishes. The ratio of successive positive entries is
    L_(j+1)/L_j = ((j+2)/(j+1))*R_j*(q+i+j)/(q+i+j+2).
Indeed R_(j-1)-R_j=q(d+1)/(b(q+i+j)(q+i+j+1)) throughout this positive segment. The ratio is nonincreasing: the first factor decreases, and the remaining product is (q/b)(b-i-j)*s/((s+1)(s+2)), s=q+i+j, with both positive factors decreasing since s>=2. Thus L_j is log-concave. The sequences M_j,N_j are log-concave as well: v_n is log-concave (decreasing successive ratios R_h), 1-R_(j-1) is positive and concave (its successive differences decrease, including the zero difference after the plateau at 1), and j+1 is log-concave. A positive concave sequence is log-concave by AM-GM, and products preserve log-concavity. All supports are initial intervals. This proves unimodality even at the last nonzero entry.

Extend e_j and L,M,N by zero beyond their finite support and before their specified start. The sum of absolute successive differences of any such nonnegative unimodal sequence is twice its maximum. The triangle inequality, applied to the single e_1 entry and the three sequences, gives
    sum_j |e_j-e_(j-1)| <= 16 alpha+2(max L+max M+max N),  e_0=0.
For x>=0 the maxima of x exp(-x^2/2), x^2 exp(-x^2/2), x^3 exp(-x^2/2) are respectively <5/8, <3/4, <6/5 (differentiate and use exp(1)>8/3). Since x-y<=alpha and 1-x<=alpha(n+4), with s=1/10, C=51/50, we obtain the explicit rational bounds
    max L <= C*s*(5/8+3*s),
    max M <= 2*C*s*(5/8+4*s),
    max N <= C^2*s*(6/5+11*s*(3/4)+40*s^2*(5/8)+48*s^3).
For the last bound expand (n+3)(n+4)^2 and use v_n<=exp(-beta*n^2/2); for all three substitute sqrt(beta)<=s and alpha<=C*beta. The entire variation is at most 15668373/12500000 < 4/3. Therefore
    |(1-w)*sum_(j>=1)e_j w^j| <= sum_j |e_j-e_(j-1)| < 4/3
when |w|<=1. Since |1-w|>=4/3 on Re w<=-1/3, the error |sum e_j w^j|<1 there. This proves the claimed sector estimate and, by positive linear combination of the three adjacent differences, S_b-S_(b-3) has no zero anywhere in this sector.

Now let K33(t)=A*t^4+B*t^3+C*t^2+D*t+E denote the exact quartic of Section 6, with coefficients
    A=b(b-1)(b+2)(b+3)
    B=2b(b+3)(qb+2)
    C=3q^2 b^2+3q^2 b+2q^2-3qb^2+13qb+6q+2b^2-6b+4
    D=2(q-1)(q+2)(qb+q-b+1)
    E=(q-2)(q-1)(q+1)(q+2).
The root condition in w is the polynomial p with descending coefficients (A*q^4, B*q^3*b, C*q^2*b^2, D*q*b^3, E*b^4)/b, after a nonzero scalar normalization. Substitute b=200+U and q=b-4+V, U,V>=0. The coefficient arithmetic certificate in [check_gap33_sector_agent146.py](../sims/check_gap33_sector_agent146.py) gives positive constant and strictly positive nonzero coefficients for the two Schur tests at every stage:
| Degree | A-D: terms, min | A+D: terms, min |
|---:|---:|---:|
| 4 | 25, 4 | 30, 2 |
| 3 | 90, 4 | 90, 12 |
| 2 | 306, 96 | 323, 96 |
| 1 | 1188, 4608 | 1188, 13824 |
Here A,D in the headings mean the current leading and constant coefficients. Section 6's Schur argument therefore gives |w|<1. For the half-plane use the standard quartic Routh-Hurwitz criterion: for positive descending coefficients a,b,c,d,e, the roots have strictly negative real part iff bc-ad>0 and bcd-ad^2-b^2e>0. Apply it to 81*p(z-1/3); its five coefficients have positive constant and minimum nonzero coefficient [81,54,135,42,49]. The two Hurwitz determinants have respectively (99,3888) and (208,20412) as term count and minimum nonzero coefficient, each with positive constant. Thus every root satisfies Re w<-1/3. All these identities are in Z[U,V], not parameter samples. The quartic elimination root condition contradicts the sector estimate.

It remains to handle 4<=b<=199 and q=q0+X with q0=max(4,b-4), X>=0. Here the exact symbolic determinant certificate extends the method in Section 8. Let P_m=sum_(j=0)^(m-1) binom(b+q-1,j)t^(m-1-j). For a=b-3, define
    T=b(b-1)(b-2) P_b-q(q+1)(q+2) P_a.
The recurrence gives T=0 at any equality S_a=S_b. Let R_j be the remainder of A^j*j!*P_(j+1) modulo K33, with R_0=1. The quartic leading coefficient A depends only on b. For R_(j-1)=x+y*t+z*t^2+k*t^3 the integer-polynomial Horner recurrence is
    R_j = (A^j (b+q-1)_(j) - j E k) + j(A x-D k)t
          + j(A y-C k)t^2 + j(A z-B k)t^3,
where the falling factorial starts at one, and multiplies by b+q-j at step j. Thus
    Q=w0+v*t+u*t^2+h*t^3=b R_(b-1)-(b-3)q(q+1)(q+2) A^3 R_(b-4)
is a nonzero constant multiple of the remainder of T at each parameter. If K33,Q have a common nonreal root then they have its distinct conjugate as well, so every polynomial in span{t*K33,K33,t^2*Q,t*Q,Q} is divisible by the corresponding quadratic. This subspace of polynomials of degree at most five has dimension at most four, even if Q has degree less than three or is zero. In particular the 5-by-5 minor using rows of degrees 5,4,3,2,0 must vanish:
    | A  0  h  0  0 |
    | B  A  u  h  0 |
    | C  B  v  u  h |
    | D  C  w0 v  u |
    | 0  E  0  0  w0|.
There is no division by the leading coefficient of Q. The exact [C++/GMP checker](../sims/check_gap33_all_agent146.cpp) computes the determinant by permutation expansion grouped by monomials in h,u,v,w0. It finds for every b=4,...,199 that this minor, as a polynomial in X, has degree 3b-5 and all 3b-4 coefficients strictly positive. In total 196 symbolic cases, 58,898 positive coefficients. Integer polynomial multiplication uses either literal convolution or exact signed Kronecker encoding: a byte stride k=(maxbit(a)+maxbit(b)+64+7)/8 ensures the absolute value of each convolution coefficient is less than 2^(8k-1) (the actual lengths here are far below 2^63); pack positive and negative coefficients separately in base 2^(8k), multiply, add the half-base to each output digit, then decode by subtracting the half-base. No floating-point decisions. This certifies the entire unbounded q range for every small b. Real coincidences are excluded by the inherited rank-three real-root theorem for integer d. This completes the proof.

## Reproduction and scope

Local PASS: the Python/SymPy checker derives the quartic elimination identity, both root-location certificates and exact variation bound; the C++17/GMP checker passed disjoint intervals [4,100), [100,160), [160,200), exactly covering all 196 small b. Compile with g++ -O2 -std=c++17 check_gap33_all_agent146.cpp -lgmpxx -lgmp -o check33 and run ./check33 4 200. This is a new complete gap-family theorem, not the general rank-three or the original Scherbak assertion; independent mathematical review and scoped novelty remain requested. No full Lean formalization.
