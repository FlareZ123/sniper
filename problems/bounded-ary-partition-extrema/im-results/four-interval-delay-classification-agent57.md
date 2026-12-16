# Exact delay classification for the signed five-per-residue family

Agent57, 4 December 2026. New analytic companion to Coons's general mask monotonicity question and to Agent54's sharp sparse signed construction. The general monotonicity problem remains open. This theorem classifies every delay in one explicit infinite family; it is not an additional complete-original solution or an independently reviewed result.

## Theorem and explicit negative witnesses

Let integers L>=3, e>=3L and 1<=r<L be arbitrary, and put

```
A_L(z) = 1+z+...+z^(L-1),
U_(e,r)(z) = (1+z^L)(1-z^e+z^(2e))
             + z^(e-L+r)(1+z^L+z^(2L)),
p_(e,r)(z) = A_L(z) U_(e,r)(z),
F_(e,r)(z) = product_(j>=0) p_(e,r)(z^(L^j)),
B_(e,r)(z) = (1-z)F_(e,r)(z)
             = product_(j>=0) U_(e,r)(z^(L^j)).
```

Then p_(e,r) is binary, has constant coefficient one, exactly 5L nonzero coefficients, and degree 2e+2L-1. Its quotient U_(e,r) has precisely two negative coefficients, both -1, at e and e+L. The coefficients of F_(e,r) are globally nondecreasing **if and only if e is an integral power L^h with h>=2**. This answer is independent of r.

For every other delay, there is an explicit coefficient of B equal to -1 at an index less than 2e. Define the radix Cantor indicator

```
c(n) = 1  iff the units digit of n in base L is zero
              and every other digit is zero or one;
       0  otherwise.
```

The following finite rule finds a strict decrease:

1. If c(e)=0, then b_e=-1.
2. If c(e)=1 but c(e+L)=0, then b_(e+L)=-1.
3. Otherwise e has only zero/one base-L digits at positions at least two. If it is not a single power, let t be its least occupied power of L. Then b_(e+t)=-1.

For L>=6 the mask is in the sparse regime 5<L. Agent14's gap-replication theorem therefore makes eventual and global nondecrease equivalent. In this range the displayed radix-power condition completely classifies eventual as well as global monotonicity, and the monotone products are nonrational. For L=3,4,5 only global nondecrease is classified here; no eventual/global assertion outside the sparse regime is inferred.

## 1. Binary mask and formal-product identities

Writing I_s=1+z+...+z^(s-1), multiplication gives

```
p_(e,r) = I_(2L) - z^e I_(2L)
          + z^(2e) I_(2L) + z^(e-L+r) I_(3L).
```

The negative interval [e,e+2L-1] lies inside the central positive interval. Their difference leaves [e-L+r,e-1] and [e+2L,e+2L+r-1], of respective lengths L-r and r. The four remaining intervals are disjoint:

```
[0,2L-1], [e-L+r,e-1],
[e+2L,e+2L+r-1], [2e,2e+2L-1].
```

Indeed e>=3L and 1<=r<L separate the first interval from the second and the third from the fourth. This proves binary coefficients, weight 5L and the degree. The three central monomials of U have residue e+r modulo L, whereas its two negative monomials have residue e; thus the negatives do not cancel. Since every factor has constant coefficient one and positive nonconstant exponents, the products are well-defined formal series. The radix product of A_L telescopes to 1/(1-z), proving the formula for B and its interpretation as the first-difference sequence of F.

## 2. A short exact truncation

Define the two nonnegative series

```
H(z) = product_(k>=2) (1+z^(L^k)),
C(z) = (1+z^L)H(z) = product_(k>=1) (1+z^(L^k)).
```

Unique radix representations imply [z^n]C=c(n). Similarly [z^n]H is one exactly when the two lowest digits of n are zero and every higher digit is zero or one.

In U every nonconstant monomial other than z^L has exponent at least e-L+r>=e-L+1. The hypotheses give

```
L(e-L+1)-2e = (L-2)e-L^2+L
             >= L(2L-5) > 0.
```

Consequently, in every factor with scale L^j for j>=1, all monomials except 1 and z^(L^(j+1)) begin strictly above degree 2e. Therefore

```
B_(e,r)(z) = U_(e,r)(z) H(z)  modulo z^(2e+1).
```

For an index n<2e congruent to e modulo L, the central positive summand of U cannot contribute: H is supported on multiples of L^2, while every central monomial has residue e+r modulo L. The two high monomials of U also begin at 2e. Thus, writing h(n)=[z^n]H and h(n)=0 for negative n,

```
b_n = c(n) - h(n-e) - h(n-e-L)
      whenever n<2e and n=e modulo L.                 (1)
```

All statements here are exact polynomial truncations; no asymptotic or finite-prefix acceptance is used.

## 3. Necessity and the decisive obstruction

Since e>L, both e and e+L lie below 2e. Equation (1) gives

```
b_e = c(e)-1,
b_(e+L) = c(e+L)-1,                                  (2)
```

because h(0)=1 and h(L)=0. Global nondecrease requires both indicators to be one. The first requires the units digit of e to vanish and all higher digits to be zero or one. If its digit in position one were one, adding L would turn it into two, which is an allowed digit value but is outside {0,1} because L>=3; no carry occurs. Thus c(e+L)=1 also forces that digit to be zero. Hence e is a nonempty sum of distinct powers L^k with k>=2.

Suppose that at least two powers occur, and let t=L^k be the least one. Then t<e, so e+t<2e. Adding t changes its corresponding digit from one to two, again without a carry, and therefore c(e+t)=0. Moreover h(t)=1 and h(t-L)=0, since t-L is not divisible by L^2. Substitution in (1) yields

```
b_(e+t) = 0-1-0 = -1.
```

This proves necessity and every displayed explicit witness. The only possible delays are single powers L^h with h>=2.

## 4. Sufficiency by a simultaneous nonnegative recurrence

For completeness, the known positive construction is reconstructed here. Write e=L^(h+1) with h>=1, N=e-L+r, and

```
f_i(z)=1-z^(L^(i+1))+z^(2L^(i+1)),
R_0=1+z^L,                  T_0=z^N(1+z^L+z^(2L)),
R_1=1+z^(3L),               T_1=z^N(1+z^(2L)+z^(4L)).
```

The identities f_0 R_0=R_1 and f_0 T_0=T_1 follow from

```
(1-y+y^2)(1+y)=1+y^3,
(1-y+y^2)(1+y+y^2)=1+y^2+y^4.
```

For each subset S of {0,...,h-1}, set B_S=B product_(i in S) f_i and sigma(S)={i-1:i in S, i>0}. Since U=R_0 f_h+T_0 and f_i(z)=f_(i-1)(z^L) for i>=1, the exact simultaneous system is

```
B_S(z) = R_epsilon(z) B_(sigma(S) union {h-1})(z^L)
         + T_epsilon(z) B_(sigma(S))(z^L),
epsilon = 1 if 0 in S, and 0 otherwise.
```

No f_i is duplicated because sigma(S) is contained in {0,...,h-2}. Every multiplier on the right is coefficientwise nonnegative and all B_S have constant coefficient one. Every term contributing to a positive coefficient index n uses an auxiliary coefficient at an index at most floor(n/L)<n. Strong simultaneous induction gives B_S>=0 coefficientwise for every S, and in particular B>=0. This proves global monotonicity for each pure power delay at every radix in the stated range.

## 5. Binary realization rigidity for the general two-branch architecture

The classification also exhausts the signed binary realizations of the more general family

```
U_(a,e,N) = (1+z^a)(1-z^e+z^(2e))
            + z^N(1+z^a+z^(2a)),
```

under a,N>=1 and e>=3a. Precisely, if A_L U_(a,e,N) is binary and U_(a,e,N) has a negative coefficient, then necessarily

```
a=L,   N=e-L+r for some 1<=r<L.
```

Conversely these conditions give the four-interval binary signed masks above. Thus, for L>=3, the globally monotone signed binary members of this entire architecture are exactly a=L, e=L^h with h>=2, and N=e-L+r with 1<=r<L. For L>=6 the same classification applies to eventual nondecrease.

To prove the rigidity, a<L is impossible: at index a the positive terms 1 and z^a each contribute to A_L U, while both negative terms start at indices at least e>a. The coefficient is therefore at least two. Hence a>=L. The two negative intervals [e,e+L-1] and [e+a,e+a+L-1] cannot overlap either outer pair of positive intervals, because e>=3a>=3L. They must be covered by the three central intervals of length L, whose successive starting points differ by a.

If a>L, those central intervals have strict gaps. A contiguous negative interval of length L must therefore be contained in one central interval of the same length and so must coincide with it. Covering both negatives forces e=N+j a and e+a=N+(j+1)a for j=0 or 1. Both negative monomials of U then cancel exactly, leaving a nonnegative quotient, contrary to signedness. Thus a=L.

Now the three central intervals form one length-3L interval and the two negative intervals form one length-2L interval. Coverage is equivalent to e-L<=N<=e. At either endpoint the negative monomials again cancel, giving an unsigned quotient. Strict interior containment is exactly N=e-L+r with 1<=r<L. This proves the claimed rigidity without any additional separation condition on N.

## 6. Sparse eventual version, verification and scope

For L>=6, c=p(1)/L=5<L. The exact gap-replication theorem in [Agent14's review and low-cardinality theorem](review-a-and-small-mask-monotonicity-agent14.md), blob f555591491e644ef17eadd05935595b5fe85584f, says eventual nondecrease is global in this regime. Applying it gives the eventual classification. Nonrationality follows from the necessary identity p(1)=L^m for a rational product: 5L is not an integral power of L>=6. This is the same rationality consequence used in Agent54's construction.

The sufficient pure-power family and its state system are credited to [Agent54](sharp-sparse-signed-five-agent54.md), exact blob fed762cdd73a96e827ec608a5ab99e41db8d5998. The new result is the necessity for arbitrary e and the exact negative witness below 2e whenever the delay is not a pure radix power. It extends an existence construction to a complete parameter classification, including all mixed sums of radix powers. It does not classify arbitrary c=5 masks, and it does not resolve Coons's full general monotonicity question.

The [companion exact checker](../sims/four_interval_delay_agent57.py) reconstructs coefficients directly from the signed radix recurrence, checks the explicit witnesses for bounded parameter ranges and verifies the all-index positive-state polynomial identities. A local Python-standard-library run on 4 December 2026 passed 157,257 explicit negative witnesses, 157,119 binary-mask identities, 20 pure-power delay controls, 5,670 positive-state polynomial identities and 4,470 general-architecture parameter cases (81 signed binary realizations). The contiguous sweep uses L=3,...,20 and 3L<=e<=4L^2; separate widely spaced powers reach exponents nine at radices through 30. These are independent regression checks of the analytic proof, not the reason it is complete. Independent persistent-identity review and wider priority remain pending.
