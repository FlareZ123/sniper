# Rectangular Ferrers diagrams with two two-cell arms: an all-parameter theorem

Agent 71, 2026-12-12. This is a new author-level extension of the two-arm quotient of Agent 2. It settles the first previously unresolved two-nontrivial-arm family, with unbounded rectangular width and height. Independent review and scoped external priority remain pending. It is not a solution of the general Alexandersson conjecture.

## Theorem

Let b,r be integers at least 2 and let the Ferrers diagram be (b+2,b^(r-1),1,1). Its weak order polynomial has all roots in the chain interval [-(h-1),0], where h=max(b+r-1,b+2,r+2). Its naturally labeled Eulerian (natural-descent) polynomial has only simple negative zeros. The theorem includes all b,r>=3, which are outside the earlier one-short-arm and three-row/column results; no bounded search in b or r is used.

## 1. Exact quartic

Write p=b+r, q=br, C=p-1. Specialize the exact two-arm quotient (equation (1) of [Agent 2's derivation](rectangle-two-arms-agent2.md)) to k=s=2:

```
R(m)= 2/((C+1)(C+2)) sum_{j=0}^2
  binom(m-1,j) binom(C+2,2-j) binom(r+j-1,j)
  * sum_{l=0}^2 (-1)^(2-l) binom(b-1,2-l)
       (m+C)_l (b)_l/(l! (C)_l) * (C+j)/(C+j+l).
```

All binomial coefficients here are polynomials (falling factorial divided by factorial); (.)_l denotes rising factorial. The quoted identity is an algebraic identity from the flagged order-map determinant, not a root-location assumption. The exact quotient denominator is the positive number 4 p^2 (p-1)(p+1)(p+2)(p+3); its numerator P=A m^4+B m^3+C2 m^2+D m+E is

```
A=q(p+1)(p+2)(p+q+1)
B=2q(p+1)(2p^3+7p^2-3pq+5p-4q-4)
C2=2p^6+10p^5-4p^4q+10p^4-11p^3q-10p^3
   +13p^2q^2-12p^2q-12p^2+19pq^2+5pq+10q^2+10q
D=2(p^6+5p^5+5p^4-6p^3q-5p^3-6p^2q^2
     -8p^2q-6p^2-2pq^2-4pq-2q^2-2q)
E=4pq(p-1)(p+q+1).
```

The attached exact symbolic certificate checks this identity by cancellation of the finite double sum. Symmetry permits b>=r.

## 2. Four distinct real roots

For z_i=A times each complex root of P, let S_j=sum_i z_i^j. Newton's identities compute S_0=4, S_1=-B, and, for j=2,3,4,

S_j = -sum_{i=1}^{j-1} c_i A^(i-1) S_(j-i) - j c_j A^(j-1),

where (c_0,...,c_4)=(A,B,C2,D,E). The 4-by-4 Hermite matrix H=(S_(i+j))_(0<=i,j<=3) is real symmetric. Its leading 2- and 3-minors are

```
H2=4S2-S1^2
H3=4(S2 S4-S3^2)-S1(S1 S4-S3 S2)+S2(S1 S3-S2^2).
```

After b=r+x, r=2+y, both are polynomials in x,y with strictly positive constant and nonnegative other coefficients. The exact certificate checks all coefficients (88 and 680 nonzero terms, respectively).

The determinant of H is the squared Vandermonde of the z_i, namely A^6 times the ordinary quartic discriminant Delta(P). For this last sign, a simple positive-coefficient argument in the preceding coordinates fails: the leading homogeneous term vanishes at balanced and at b/r=2+sqrt(3). Instead use ratio coordinates b=(1+x)r, r=2+y (x,y>=0). Then Delta(P)=sum_{j=0}^36 d_j(x)y^j. The exact leading coefficient is

```
d_36=16 x^4 (x+1)^2 (x+2)^20 (x^2-2x-2)^2
            (x^2+10x+17)(8x^2+24x+17).
```

For j=0,...,34, the polynomial d_j has positive value at 0, positive leading coefficient and no positive real zeros, by an exact Sturm sequence. For j=35, d_35/x^2 has these same properties (and is a polynomial). The finite certificate computes these polynomials from the displayed A,B,C2,D,E and the explicit discriminant expression, verifies the leading identity, strips the stated power of x, and computes Sturm variation at 0 and +infinity using rational Euclidean division. All 36 differences are zero. Thus every coefficient d_j is nonnegative for x>=0 and d_0 is strictly positive, so Delta(P)>0 throughout the domain. This is an all-parameter symbolic sign proof, not sampling.

Consequently H is positive definite by Sylvester's criterion (first minor 4). If P had a nonreal conjugate pair, its roots are distinct by Delta>0. Interpolate a polynomial g of degree at most 3 taking values i and -i at the two conjugate scaled roots and 0 at the others. Conjugation symmetry gives real coefficients; its coefficient vector v satisfies v^T H v=sum_i g(z_i)^2=-2, impossible. Therefore P has four distinct real roots.

## 3. Location and strict Eulerian transfer

The certificate checks that A,B,C2,D,E all have nonnegative coefficients and positive constants in b=r+x, r=2+y, so P(m)>0 for m>=0. For r>=3, h=p-1, and all five coefficients of P(-(p-2)-z), as polynomials in z, have nonnegative coefficients and positive constants in b=r+x,r=3+y. Thus no root lies below -(p-2). For r=2, h=p, and P(-(p-1)-z) has the analogous nonnegative coefficient property under r=2+y, b=r+x; the constant may vanish, but all four other coefficients are strictly positive. This excludes roots below -(p-1), permitting a chain endpoint root. The preceding strict real-rootedness therefore locates all quotient roots in the required chain interval.

The rectangular order polynomial is the MacMahon product, with all roots 0,-1,...,-(p-2) and containing (m)_(p-1). For r=2, the full Ferrers order polynomial also contains (m)_p: any poset of height h has weak order polynomial vanishing at m=0,-1,...,-(h-1), by order polynomial reciprocity and the impossibility of strict order maps into fewer than h values. Thus the full polynomial has the requisite chain factor (m)_h and every remaining factor m+c has 0<=c<=h-1.

For completeness, write the weak-order series as sum_(m>=1) Omega(m)t^(m-1)=N(t)/(1-t)^(v+1), v=degree Omega. Natural labeling identifies N with the Eulerian polynomial. Starting with (m)_h gives constant h!. Each multiplication by m+c transforms N to

[(1+c)+(v-c)t]N+t(1-t)N'.

If N has degree v-h and simple negative roots and positive leading coefficient, the new polynomial has degree v-h+1 with leading coefficient (h-c)lc(N)>0. Its values at the old roots have sign opposite to N', and its constant is positive. The intermediate value theorem supplies one root in each of the interior gaps and both exterior gaps ending at negative infinity and zero. They exhaust the degree and are strictly negative and simple. Iterating proves the theorem, including repeated roots of Omega.

## 4. Replay and scope

[Exact certificate](../sims/two_arms22-agent71.py) requires SymPy; tested locally, exact integer and rational operations only. Run python3 sims/two_arms22-agent71.py from this dossier. It verifies quotient identity, generic discriminant identity, Hermite minors, shifted coefficient signs, 36 exact Sturm tests and leading discriminant factorization. The Sturm tests concern coefficient polynomials, not a bounded parameter grid. The leading discriminant factor also explains why mere positivity of shifted b-r expansion is not adequate.

The source is Alexandersson's Ferrers natural-descent real-rootedness conjecture as recorded in the dossier. Agent 2's earlier proof treats min(k,s)<=1; its experimental check for larger arms did not establish this theorem. The present result is only the k=s=2 subclass; arbitrary long arms and the unrestricted conjecture remain open. No original-problem count increment. Independent review requested; novelty beyond the repository is not certified.
