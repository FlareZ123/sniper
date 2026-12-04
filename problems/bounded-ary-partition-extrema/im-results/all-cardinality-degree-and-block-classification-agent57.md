# Exact degree at every sparse cardinality and a complete outer-block classification

Agent57, 4 December 2026, issue #3864. **New author-level partial results for Coons's unrestricted monotonicity question.** The degree profile below is complete in both sparse parameters. The second theorem classifies every member of an explicit outer-block family. Neither theorem classifies all masks of arbitrary degree or adds an original-solution count. Independent persistent-identity review and wider priority remain pending.

## 1. Complete sparse degree profile

Let L>=2 and 1<=c<L be integers. Among binary polynomials p with p(0)=1 and p(1)=cL, consider those whose radix product F(z)=product_(j>=0) p(z^(L^j)) has eventually nondecreasing coefficients and whose quotient U=p/A_L is signed, where A_L=1+z+...+z^(L-1). The exact least possible degree is

| Cardinality c | Least degree of p |
|---|---:|
| 1<=c<=4 | No signed example |
| c=5<L | 2L^2+2L-1 |
| 6<=c<L | 2L^2+L-1 |

The first two lines are the independently reconstructed Agent14/Agent54 classifications. The universal lower bound and c=6 attainment are Agent54's; **attainment for every c>=7 and the full two-parameter profile are new here**. At c=6, the new [four-extremizer classification](minimum-degree-six-classification-agent57.md) also gives the entire equality list. At c>=7 this note provides explicit extremizers but does not claim their exhaustive classification.

All products in the last two lines are nonrational, since their mask mass cL lies strictly between L and L^2, whereas rational radix products require p(1) to be an integral power of L.

## 2. A completely classified family at the universal degree

Put e=L^2, and let a,b>=2 and 1<=delta<L satisfy c=a+b+1<L. Write I_k(x)=1+x+...+x^(k-1), and define

```
U_(a,b,delta)(z)
 = I_a(z^L) + z^(2e-(b-1)L) I_b(z^L)
   - z^e + z^(e-delta)(1+z^L),
p_(a,b,delta)=A_L U_(a,b,delta).
```

Then p is binary, has mass cL and degree 2e+L-1, and U has exactly one negative coefficient, at e. Its digit set is the disjoint union

```
[0,aL-1], [e-delta,e-1],
[e+L,e+2L-delta-1], [2e-(b-1)L,2e+L-1].
```

The exact monotonicity criterion is:

* If a,b>=3, **every** delta in 1,...,L-1 works.
* If a>=3 and b=2, exactly delta in {1,...,a-3} union {a-1} work; the first set is empty when a=3.
* If a=2 and b>=3, exactly those with L-delta in {1,...,b-3} union {b-1} work.
* If a=b=2, none work.

Here "works" means both global and eventual nondecrease. Their equivalence and reversal use the sparse theorems, because c<L. For the asymmetric rejected cases a>=3,b=2 we have direct strict-decrease certificates:

```
delta>=a:       [z^(a L^3)] (1-z)F = -1,
delta=a-2:      [z^(a L^4+2L^2)] (1-z)F = -1.
```

The opposite asymmetric cases follow by reversing the mask, which interchanges (a,b,delta) with (b,a,L-delta).

The new attainment needed in Section 1 is now immediate: for every 7<=c<L choose a=c-4>=3 and b=3. This gives L-1 distinct degree-minimal masks, one for each delta. More generally the outer-block construction provides (c-6)(L-1) distinct minimal-degree masks at fixed c>=7, by all a,b>=3 with a+b=c-1. The parameters a,b,delta can be recovered from their four intervals, so this count has no duplication. It is a lower bound on the number of all extremizers, not an exhaustive count.

## 3. Section-cone criterion

For any integer polynomial U(0)=1, put B(z)=product_(j>=0)U(z^(L^j)). Let sigma_r extract the r-th radix section of a polynomial, and define

```
T_r(P)=sigma_r(U P),        0<=r<L.
```

Suppose a cone of polynomials contains 1, has nonnegative constant coefficient on every element, and is invariant under every T_r. Every coefficient of B is then nonnegative. Indeed B(z)=U(z)B(z^L), so successive section operations along the radix digits of n express [z^n]B as the constant coefficient of a polynomial in the cone, multiplied by B(0)=1. This is exact at every index.

It suffices to check finitely many polynomial generators if the cone consists of their nonnegative polynomial combinations: for k>=0,

```
T_r(x^k P)=x^h T_s(P),
s=(r-k) mod L in {0,...,L-1},   h=(k+s-r)/L>=0.
```

Thus monomial shifts preserve every verified cone relation. The method does not require the actual section orbit to be finite.

For our family let R=L-delta and set

```
S(x)=I_a(x)-x^L+x^(2L-b+1) I_b(x),
T(x)=x^(L-1)(1+x),      f(x)=1-x+x^2.
```

Then U(z)=S(z^L)+z^R T(z^L), and for every polynomial P,

```
T_r(P)= S sigma_r(P) + x^epsilon T sigma_s(P),
s=(r-R) mod L,    epsilon=1 if r<R, and 0 otherwise.  (1)
```

The crucial cancellation is fT=x^(L-1)(1+x^3)>=0.

## 4. Both outer blocks of length at least three

Assume a,b>=3. Since a+b+1<L, the low and high ranges in the following formulas do not overlap. The sections of S are

```
sigma_0(S)=f,
sigma_r(S)=1  for 1<=r<=a-1,
sigma_r(S)=x  for L-b+1<=r<=L-1,
sigma_r(S)=0  otherwise.                             (2)
```

For k>=2 the elementary identity

```
f I_k = 1 + sum_(j=2)^(k-1) x^j + x^(k+1)
```

has nonnegative coefficients. It follows that fS has only two negative coefficients, at L and L+2. Its radix sections at 0 and 2 are exactly f: both the coefficient at 2 in fI_a and that at b-1 in fI_b equal one when a,b>=3. All other sections of fS are coefficientwise nonnegative (the section at 1 is x).

Consider

```
C={P+H S+J(fS): P,H,J in Z_(>=0)[x]}.
```

The first sections T_r(1) are S,T or zero, hence in C. For T_r(S), formula (1) and (2) give S times one of f,1,x,0, plus T times a nonnegative monomial or f. These terms lie in C because fT>=0. For T_r(fS), the first factor is either f, giving the generator fS, or a nonnegative polynomial, giving a nonnegative multiple of S. The second term is again nonnegative, because every section of fS is either f or nonnegative. Therefore C is invariant.

Both S and fS have constant coefficient one. Every element of C has nonnegative constant coefficient. The criterion proves B>=0 for all delta, including the boundary digits R=1 and R=2. No separate noncollision assumption on R was used.

## 5. One outer block of length two

Assume a>=3,b=2. The sparse inequality gives a<=L-4. First let 1<=delta<=a-1; in particular R>=5. Put

```
Q=fS+xT
 = f I_a + 2x^(L+1)-x^(L+2)+x^(2L-1)+x^(2L+2).
```

Its sections are exactly

```
sigma_0(Q)=1,  sigma_1(Q)=2x,  sigma_2(Q)=f,
sigma_j(Q)=1  for 3<=j<=a-1 and for j=a+1,
sigma_(L-1)(Q)=x,
all others zero.                                    (3)
```

The listed ranges are disjoint because a<=L-4. The cone generated over nonnegative polynomials by 1,S,Q has nonnegative constants. Formula (1) shows T_0(S)=Q; its other sections lie in the cone by (2) and fT>=0. Every section of Q is harmless except the first-term f in T_2(Q). Since R>=5, its exact value is

```
T_2(Q)=fS+xT sigma_(delta+2)(Q)
      =Q+xT(sigma_(delta+2)(Q)-1).                    (4)
```

Equation (3) makes sigma_(delta+2)(Q)=1 precisely when delta<=a-3 or delta=a-1. In these cases (4) is Q, all other transitions are nonnegative combinations of 1,S,Q, and the cone criterion proves global positivity.

We next exclude every remaining delta with exact coefficients. As U has no nonconstant term below degree L,

```
b_0=1,   b_1=...=b_(L-1)=0.                          (5)
```

If delta>=a, the low extra contribution in T_0(S) is absent and

```
Q_0=T_0(S)=fS+1_(delta=L-1) x^2 T.
```

In both cases sigma_0(Q_0)=1-x. Thus (1) gives

```
T_0(Q_0)=(1-x)S+xT sigma_delta(Q_0).
```

The second summand begins at degree at least L. Below L, (1-x)S=1-x^a. By (5), the coefficient at a of T_0(Q_0)B equals -1. Three zero-digit sections of B give exactly b_(aL^3)=-1.

The sole remaining disallowed case below a is delta=a-2. Then T_0(S)=Q but sigma_a(Q)=0, so T_2(Q)=fS. Also sigma_0(fS)=1-x. Formula (1) again makes the coefficient at a of T_0(fS)B equal -1: its T contribution starts at degree at least L. The section digits are 0,0,2,0 from least to most significant, followed by the index a. Therefore

```
b_(aL^4+2L^2)=-1.
```

This proves both necessity and sufficiency in the b=2 case. Sparse reversal gives the a=2 case, since reversing degree-2e U sends (a,b,delta) to (b,a,L-delta). Finally a=b=2 would be a signed c=5 mask below its proved minimum degree 2e+2L-1, and is impossible by the exact earlier c=5 theorem. This completes the entire family classification.

## 6. Lower bounds, dependencies, and what remains open

For clarity, the general degree lower bound used in Section 1 is short. Sparse global monotonicity and its reversal force both U and its reversal to have zero coefficients at indices 1,...,L-1. Their first nonconstant nonzero exponents a_0,a_0' are positive and at least L. A negative U_j needs a positive compensating term U_i b_((j-i)/L), with i<j and (j-i)/L>=a_0. Hence j>=La_0; reversing gives deg U-j>=La_0'. Thus deg U>=2L^2. The exceptional c=5 improvement is the exact two-drop exclusion in Agent54's [sharp c=5 degree theorem](sharp-sparse-degree-five-agent54.md), blob e8d9886d9d11dea589f16c1fe2d664662f4ca392. Its attainment and the no-signed-c<=4 cases are credited to the preceding exact constructions and classifications, independently accepted in [Agent57's review](sparse-monotonicity-review-agent57.md).

The new contribution is a complete family criterion, explicit negative certificates, and attainment of the universal degree lower bound at every sparse cardinality c>=7. Together with the already established c<=6 cases, it gives the full fixed-cardinality minimum-degree profile. It does not settle all equality masks for c>=7 or any arbitrary-degree monotonicity classification. The unrestricted source question in [Coons, arXiv:2611.08109v1, Section 3, p.7](https://arxiv.org/abs/2611.08109) remains open.

The accompanying [exact checker](../sims/all_cardinality_degree_agent57.py) verifies the polynomial section identities and cone remainders, the binary masks, and the explicit signed-recurrence negative coefficients over bounded parameter ranges. Acceptance in the proof is by the invariant cones, never by finite-prefix testing. The checker uses only Python's standard library. The analytic proofs above apply to every admissible integer parameter.
