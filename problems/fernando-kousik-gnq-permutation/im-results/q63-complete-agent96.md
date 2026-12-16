# Complete answer to Fernando–Kousik Question 6.3

**Status:** Complete independent candidate (Agent 96, 2026-12-09), **external priority HOLD**, no verified count increment. The large-extension and q=4 arguments below independently reconstruct the earlier Agent98 partial manuscript, blob 42f28562e04b5b5fd72a286a24b3b8779fe2d64e. The new uniform mixed-moment obstruction in Section 4 closes its entire remaining degree-four family. No claim is made to priority over work flagged externally.

**Exact original:** N. Fernando and B. Kousik, *A further study of polynomial g_(n,q) over finite fields*, arXiv:2606.01037v1, §6, Question 6.3 ([source](https://arxiv.org/html/2606.01037v1#S6)). For q=2^k>2, e=2m>0 and n=1+(q-1)q^m+(q-1)q^(2m), classify when g_(n,q) permutes F_(q^e). Their defining identity is sum_(a in F_q) (X+a)^n = g_(n,q)(X^q-X). Their displayed formula uses S_j(X)=sum_(i=0)^(j-1) X^(q^i):
    
    g=S_(m+1)^(q^m)+S_(2m)+S_(2m)*(S_m^(q^m))^(q-1).

**Theorem.** Precisely q=4 and 4 divides e.

## 1. Literal source reduction and fibre criterion

Work in characteristic two. For indeterminate X put A=X, B=X^(q^m), C=X^(q^(2m)), D=B^q+B, E=C^q+C. The defining sum is sum_(a in F_q) (A+a)(B+a)^(q-1)(C+a)^(q-1). In the rational function field, replace the last two factors by 1+D/(B+a), 1+E/(C+a). The logarithmic derivative of product_(a in F_q)(T+a)=T^q+T gives sum 1/(B+a)=1/D, similarly for C. The sum of A+a is zero since q>2. Partial fractions give the total
     
    B+C+((A+B)E+(A+C)D)/(B+C)
      = A+C+D+(A+B)(B+C)^(q-1).

Here the equality follows from D+E=(B+C)^q+(B+C). Set x=X^q+X, Q=q^m. Then A+B=S_m(x), A+C=S_(2m)(x), B+C=S_m(x)^Q, D=x^Q. This is a polynomial identity by clearing denominators, and is equal to the displayed source expression since their difference is (B+C)+(D+E)+(B+C)^q=0. Substitution x=X^q+X into polynomials is injective, so this is the literal g, not a surrogate.

Now F=F_(q^(2m)), K=F_(q^m), y=S_m(x), c=y^Q+y=S_(2m)(x) in F_q. The identity x^Q+x=y^q+y and (y+c)^q=y^q+c give on F

    g(x)=x+h(y),       h(y)=y+c(y+c)^(q-1).

The q-linear map S=S_m has kernel precisely trace-zero elements of K (S(x)^q+S(x)=x^Q+x). Its image has size q^(m+1) and is exactly Y={y:y^Q+y in F_q}, which has that size by surjective relative trace. Thus g permutes F iff M(y)=y+S(h(y)) permutes Y: on each S-fibre g translates every point bijectively to the fibre of M(y). Homogeneity over F_q holds throughout.

If m is odd then x=0 and x=1 collide, as S(1)=1 and c=0. Hence m is even. When c=0, y in K and M(y)=y+Tr_(K/F_q)(y), an involution since the trace of a constant is zero. Any input with c nonzero and output relative trace zero therefore proves failure.

## 2. All q>=8 with m even and m>=4

Write y=cY0 when c is nonzero, Y0^Q+Y0=1. Put z=Y0^2+Y0 in K. Its absolute trace to F_2 is 1, by the Artin–Schreier criterion, and conversely every such z has two roots Y0,Y0+1 outside K in F. Set u=Y0^q+Y0=sum_(j=0)^(k-1) z^(2^j). Both Y0 and Y0+1 are nonzero and

    Y0^(q-1)+(Y0+1)^(q-1)=u/z.

Telescoping S and using h(cY0)^Q+h(cY0)=c(1+u/z) gives

    M(cY0)^q+M(cY0)=c R(z),
    R(z)=1+u+u/z
        =sum_(j=1)^(k-1) z^(2^j)+sum_(j=2)^(k-1) z^(2^j-1).

Hence M(cY0)^Q+M(cY0)=c Tr_(K/F_q)(R(z)). Count z with absolute trace 1 and this last trace zero. By additive-character orthogonality the count N satisfies

    2q N = sum_(alpha in F_q, beta in F_2) (-1)^beta
                 sum_(z in K) (-1)^Tr_(K/F_2)(alpha R(z)+beta z).

The alpha=beta=0 term is q^m; alpha=0,beta=1 contributes zero. For alpha nonzero, even powers in the exponent can be replaced under absolute trace by linear terms (inverse Frobenius on the coefficient). The remaining polynomial has highest degree q/2-1, odd, with coefficient alpha. The ordinary Weil bound for the nontrivial additive character (e.g. Lidl–Niederreiter, *Finite Fields*, additive character-sum theorem) bounds each inner sum by (q/2-2)q^(m/2) in absolute value. Odd highest degree excludes an Artin–Schreier exceptional polynomial. Thus

    2q N >= q^m-(q-1)(q-4)q^(m/2)>0

since q^(m/2)>=q^2>(q-1)(q-4). The witness z is nonzero and its lift gives the forbidden zero-trace output.

## 3. All q=4 with m even

For c nonzero write y=cY0, z=Y0^2+Y0, s=S(z). Since h(cY0)=c(1+zY0) and S(1)=0, write M(cY0)=c J(Y0), J(Y0)=Y0+S(zY0). Direct telescoping gives

    s^2+s=1,
    J(Y0)^4+J(Y0)=z^2,
    J(Y0)^Q+J(Y0)=s^2,
    J(Y0+1)+J(Y0)=s^2.

Indeed s^2+s=S(Y0^4+Y0)=Y0^Q+Y0=1. The second identity follows since S(zY0)^4+S(zY0)=z. The third and fourth are both 1+s=s^2. In particular s belongs to F_4 and is nonzero. Nonzero labels remain nonzero. At a fixed c, equal outputs force equal z, and the two possibilities Y0,Y0+1 are distinguished by the last identity.

Suppose two distinct labels c1,c2 give equal outputs. Rescale their common output trace to 1; then c_i s_i^2=1, whence c_i=s_i and {c1,c2}={a,a^2} with a^2+a=1. Write c1=a, c2=a^2. Equal fourth-power differences imply z2=a z1. Put

    E0=aY1+a^2 Y2, D0=Y1+Y2, H=a z1 Y1+a^2 z2 Y2.

By expansion E0^2+E0=D0, E0^Q+E0=1, E0^4+E0=D0^2+D0=a^2 z1, and H=(E0^4+E0)E0^2=E0^6+E0^3. Thus H^2+H=(E0^3)^4+E0^3. Their output difference V=aJ(Y1)+a^2 J(Y2)=E0+S(H) satisfies

    V^2+V=D0+(E0^Q)^3+E0^3
         =D0+(E0+1)^3+E0^3=1,

contradicting equality. This proves injectivity and hence permutation, with the zero-label branch already handled.

## 4. New complete obstruction for m=2, all q>=8

Let Q=q^2, p^Q+p=1, r=p^q. The induced map at cp has output c B3(p,r), where

    B3(p,r)=r+(r+1)/(p+1)+p/(r+1),
    t=B3(p,r)+B3(p+1,r+1)
     =(p+r^2)(p^2+r+1)/(p r(p+1)(r+1)).

All four denominator factors are nonzero. The trace-factor identity follows by clearing denominators (the first two fractions in t combine to (p+r)/(p(p+1)), the next two to (p+r+1)/(r(r+1))). The two numerator factors are q-conjugate.

Parametrize p by x=p/(p+1) in the cyclic norm-one group G of order M0=Q+1, excluding 1. Conversely p=x/(x+1); put y=x^q, so r=y/(y+1), x^(q^2)=x^-1. Multiplying denominators gives

    t*x*y*(x+1)*(y+1)=(1+x^2*y)(x+y^2).

Thus t=0 iff x^(q+2)=1, since x+y^2=x*(1+x^(2q-1)) and 2q-1 is q(q+2) mod M0. The gcd(q+2,M0)=gcd(q+2,5). If k=3 mod 4, there exists a nonidentity x of order 5, yielding a zero-trace collision. Otherwise t never vanishes.

In the latter case, bijectivity of M would imply that P(p)=B3(p,r)/t permutes the trace-one affine K-coset: each p reaches any prescribed nonzero output trace d by taking c=d/t, so any collision in P gives a collision in M. The following exact rational expression is obtained by clearing denominators:

    P(p) = L(x,y)/D(x,y),
    L(x,y)=x^2*y+x*y^3+y+x*y+y^2+x*y^2,
    D(x,y)=(1+x^2*y)(1+x^-1*y^2).

For example B3(p,r)*(x+1)*(y+1)=(y+x+1)*(x+1)+x*(y+1)^2, and multiplying this numerator by y gives L. Define alpha=q+2, beta=2q-1. Since x^q=y and y^q=x^-1, also

    P(p)^q = LQ(x,y)/D(x,y),
    LQ(x,y)=x^2*y*L(y,x^-1).

We show one nonzero power sum for every residue k mod 4 other than 3, using a fixed small pair (a,b) and h=a+bq. All these exponents obey 0<h<Q-1. For a permutation of the trace-one coset, sum_p P(p)^h must vanish: a coset of K has zero h-th moment in this range by binomial expansion and finite-field geometric sums (including the constant term Q=0 in characteristic two).

### 4.1 Exact coefficient of inverse powers

Let s=a+b, Q>s+1. Define c_s(j)=binomial(j+s-1,s) mod 2 for 0<=j<=Q, with c_s(0)=0. It depends only on j mod the next power of two greater than s by Lucas' theorem. In the cyclic group algebra over F_2, let J_0(X)=sum_(j=1)^Q X^j and J_s(X)=sum_(j=0)^Q c_s(j) X^j. Pascal's identity, including c_s(Q)=0 by Lucas, gives (1+X)J_s=J_(s-1) modulo X^(Q+1)-1. Also J_s(1)=binomial(Q+s,s+1)=0 mod 2 by the hockey-stick identity and Lucas (the low bits of s+1 cannot be a subset of those of s). Thus for roots of unity of order dividing M0, J_s(w)=(1+w)^(-s) for w!=1 and J_s(1)=0.

Let C_(a,b) be the Laurent support over F_2 of L^a LQ^b (only coefficients of parity one). Then, since alpha and beta are units mod M0 and the omitted x=1 contributes zero using J_s,

    sum_p P(p)^(a+bq)
       = sum_(x in G) sum_((u,v) in C_(a,b)) x^(u+vq) J_s(x^alpha)J_s(x^beta).

Summing monomials over the cyclic group retains precisely exponents divisible by M0, with value 1 (M0 odd). For a term (u,v), set t0=-(u+vq)*alpha^(-1) mod M0 in [0,Q]. The coefficient contribution is

    H_s(t0) = sum_(l=0)^Q c_s(l)c_s((t0-q*l) mod M0) mod 2.

This works for negative u as well since all x are nonzero.

### 4.2 Collapse of the residue sum

Only s=6 and s=8 are needed. Their weights are c_6(j)=1 iff j mod 8 belongs to {1,2}, and c_8(j)=1 iff j mod 16 belongs to {1,...,8}, by Lucas. In particular c_s is q-periodic with c_s(0)=c_s(q)=0 and its sum over any q consecutive integers is even for the q in question (q>=16).

Write t0=Tq+U, 0<=U<q, 0<=T<=q (T=q only if U=0). Discard l=Q, whose weight is zero. Write l=Aq+B with A,B in [0,q-1]. Modulo M0 the raw residue t0-ql is

    q(T-B)+U+A.

Also c_s(l)=c_s(B); B=0 contributes zero. If 1<=B<=T, the raw value lies in [0,Q] (T<=q, B>=1; when T=q then U=0). If B>=T+2, it is strictly negative and greater than -M0. In each of these cases the sum over A is a full q-period of c_s, shifted by 0 or by +1 mod q after adding M0, hence even. Only B=T+1<q may change the sign. There the raw value is -q+U+A, negative exactly for A<q-U. Relative to the full unshifted sum, the correction is

    sum_(A=0)^(q-U-1) [c_s(U+A)+c_s(U+A+1)]
       = c_s(U)+c_s(q)=c_s(U) mod 2.

Consequently

    H_s(t0) = c_s(T+1)c_s(U).

If B=T+1 is absent, T=q-1 or q; for T=q-1 the first factor is c_s(q)=0, and for T=q the second factor is c_s(0)=0. This proves the formula including endpoints.

### 4.3 Uniform digits and exact finite certificate

Choose the following pairs (a,b). Their supports and exact parity counts are computed by repeated multiplication of the six monomials of L and the six of LQ, toggling a pair of integer exponents on each occurrence.

| k mod 4 | (a,b) | s | q mod 5 | support size | stable hits | first q | first-q parity |
|---|---|---:|---:|---:|---:|---:|---:|
| 0 | (3,3) | 6 | 1 | 80 | 3 | 16 | 1 |
| 1 | (7,1) | 8 | 2 | 114 | 23 | 32 | 1 |
| 2 | (5,3) | 8 | 4 | 114 | 25 | 64 | 1 |

The first-q computations use alpha inverses 100 modulo 257, 814 modulo 1025, and 807 modulo 4097, respectively, and the exact collapsed formula. All three are independently checked against the direct l-sum. Subsequent q in each row are >=256. Here is why the stable counts cover **all** such q, not a sample.

For each monomial let d=u-2v. Every base monomial of L and LQ has -5<=d<=0 and 1<=v<=3; thus -40<=d<=0, 6<=v<=24. Select the unique ell in {1,2,3,4,5} with d+ell(q+2) divisible by 5 (since q+2 is invertible mod 5). Write n=(d+ell(q+2))/5 and set

    t0=n(q-2)+ell-v.
    
Direct multiplication gives (q+2)t0+u+vq=n(Q+1). For q>=256, t0 is in [0,Q] (lower bound from n>0, upper bound from n<=q+2 and v>=6). Let delta=floor((-2n+ell-v)/q). Then T=n+delta, U=-2n+ell-v-delta q. The exact formula for delta is:

* ell=1,2: delta=-1.
* ell=3,4: delta=-2.
* ell=5: delta=-2 if 1-2(d/5)-v>=0, else -3.

Indeed -2n+ell-v=-(2ell/5)q+(ell-2d)/5-v; for ell<5 the distance of the leading factor to an integer is at least 1/5, and the additive correction has absolute value <24, less than q/5. For ell=5, d is divisible by 5 and the integer correction determines the sign relative to -2q. The digit bounds 0<=T<q and 0<=U<q for all stated parameters are also checked in Lean.

Since q is divisible by 16, and 13 is the inverse of 5 modulo 16, n is congruent to n0=13(d+2ell) mod 16. Thus the hit indicator is precisely

    c_s(n0+delta+1)*c_s(-2n0+ell-v).

It depends only on (u,v), s, and q mod 5, giving the stable counts in the table. These odd counts show that the moment is 1 in the field, contrary to permutation. The mixed-moment witnesses have h=a+bq<Q-1 in every row, including the first q. This completes the degree-four obstruction and therefore the original theorem.

## 5. Reproducibility, formalization, and status

- [q63_moments96.py](../sims/q63_moments96.py), exact integer checker, confirms all six table parity calculations (including direct l-sums for the three first q), the support bounds and several diagnostic larger q. The proof of uniformity is §4.3, not the diagnostics.
- [FK63Mom96.lean](../formal/FK63Mom96.lean), Lean 4.36.0-rc2: all 15 printed declarations kernel-checked with standard axioms only, including the rational trace and normalized formula, the general large-q digit bounds, modular digit stability and all three exact support/parity counts. The finite polynomial support is encoded by a bitset: shifted exponent u+b at bit (u+b)+32v, with 0<=u+b<=16, 0<=v<=24, so shifting/XOR implements exact multiplication and no two exponent pairs alias. The finite inverses are axiom-free. No native_decide or sorry. The fibre counting, Weil theorem, finite-field/cyclic group bridge, Pascal/Lucas argument, and analytic-to-coefficient conversion remain textual.
- The q=4 proof and large-extension obstruction independently reconstruct A98's exact partial work; A98's earlier FK98.lean and FK98Rational.lean check related algebra. This manuscript supplies the full literal reduction and complete last family, but is a new author candidate, not an independent review of its own new result.
- Primary v1 source read directly on 2026-12-09, including exact Q6.3 and Table 1's q=4,e=4 positive example. A bounded external search finds the [tracker](https://isitsolved.com/posed?status=settled) explicitly flags Q6.3 as worked on elsewhere, without the underlying proof. This precludes declaring priority favorable or incrementing the verified original count. Independent reviews of the exact full proof are requested; prior-equivalence adjudication remains separate.
