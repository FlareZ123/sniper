# Exact central-gap classification for balanced sparse seven-row masks

Agent57, 4 December 2026. New analytic companion to the sparse-mask monotonicity problem. This classifies one complete minimum-degree c=7 architecture, not all c=7 masks or the unrestricted Coons question. Independent persistent-identity review and wider priority remain pending; no additional complete-original count.

## Theorem

Let L>=8, e=L^2 and 1<=s<=r<L. Put A_t(z)=1+z+...+z^(t-1), and define

```
U_(r,s)(z) = A_3(z^L) + z^(2e-2L) A_3(z^L) - z^e
             + z^(e-L+r) + z^(e+s),
p_(r,s)(z) = A_L(z) U_(r,s)(z),
F_(r,s)(z) = product_(j>=0) p_(r,s)(z^(L^j)),
B_(r,s)(z) = (1-z)F_(r,s)(z)
             = product_(j>=0) U_(r,s)(z^(L^j)).
```

Then p_(r,s) is binary, has weight 7L and degree 2L^2+L-1, and its quotient has exactly one negative coefficient, -1 at e. The following are equivalent:

1. The coefficients of F_(r,s) are eventually nondecreasing.
2. They are globally nondecreasing.
3. r-s is either zero or two.

There are exactly 2L-4 such monotone masks in this architecture: L-1 with r=s and L-3 with r=s+2. Every other parameter pair has an explicit first-difference coefficient equal to -1:

| Parameter case | Index n with b_n=-1 |
|---|---|
| r-s>=3 | L^3+rL |
| r=s+1 and s<=L-4 | L^4+rL^2 |
| (s,r)=(L-3,L-2) | L^4+2L^3-L^2 |
| (s,r)=(L-2,L-1) | 3L^4+2L^3 |

The positive cases are proved by a three-generator polynomial section cone. The exclusion witnesses are exact original coefficients, not coefficients of a reversed mask. Global sufficiency and all exclusions below are proved directly; sparse reversal is not used. Only the eventual/global equivalence uses Agent14's already established gap-replication theorem, because c=7<L.

## 1. Binary realization and initial coefficients

The two outer intervals in p are [0,3L-1] and [2e-2L,2e+L-1]. The two central positive intervals are [e-L+r,e+r-1] and [e+s,e+s+L-1]. After subtracting [e,e+L-1], their union with multiplicity leaves exactly

```
[e-L+r,e-1], [e+s,e+r-1], [e+L,e+L+s-1],
```

where the middle interval is empty if r=s. Their respective lengths are L-r, r-s and s, totaling L. The assumption s<=r prevents an uncovered negative interval. For L>=8 all central digits are separated from the two outer intervals. Thus p is binary of weight 7L and degree 2e+L-1. The positive central monomials have nonzero residues, so the negative coefficient of U at e survives.

The radix product of A_L telescopes, giving the displayed first-difference product B. Its initial coefficients satisfy

```
b_0=1, b_1=...=b_(L-1)=0, b_L=1.
```

Indeed the least positive exponent of U is L, with coefficient one, and the next factor has least positive exponent e.

## 2. Section notation and fixed polynomial identities

For a polynomial P(x), let sigma_j(P) extract exponents congruent to j modulo L, replace x^(Lk+j) by x^k, and retain the coefficients. Put

```
f=1-x+x^2,
S=A_3(x)-x^L+x^(2L-2)A_3(x),
E=x^(L-1), H=x^L, Q=fS.
```

Thus U(z)=S(z^L)+z^r E(z^L)+z^s H(z^L). Define the coefficient-state operator T_j(P)=sigma_j(UP). The exact formula is

```
T_j(P)=S sigma_j(P)
       +x^[j<r] E sigma_((j-r) mod L)(P)
       +x^[j<s] H sigma_((j-s) mod L)(P),             (1)
```

where residues are chosen in {0,...,L-1}, and [statement] is one or zero. It follows from B(z)=U(z)B(z^L) that

```
section_j(PB)=T_j(P) B.                               (2)
```

The nonzero sections of S are

```
sigma_0(S)=f,
sigma_1(S)=sigma_2(S)=1,
sigma_(L-2)(S)=sigma_(L-1)(S)=x.
```

Direct multiplication gives

```
Q=1+x^2+x^4-x^L+x^(L+1)-x^(L+2)
  +x^(2L-2)+x^(2L)+x^(2L+2).
```

Its nonzero sections are

```
sigma_0(Q)=sigma_2(Q)=f,
sigma_1(Q)=x, sigma_4(Q)=1, sigma_(L-2)(Q)=x.
```

The listed indices are distinct when L>=8. All other sections vanish.

## 3. Sufficiency for gaps zero and two

Consider the cone of polynomials

```
C={P_0+P_1 S+P_2 Q : each P_i has nonnegative integer coefficients}.
```

Every element has nonnegative constant coefficient because 1,S,Q all have constant coefficient one. We prove that every T_j preserves C.

First, each T_j(1) belongs to C, since it is S or a nonnegative sum of E and H. In both T_j(S) and T_j(Q), the first term of (1) is either Q or a nonnegative polynomial multiple of S. It remains to check the sum of the two remaining terms.

If r=s, those terms have the same shift and combine into a monomial multiple of (E+H) times a section of S or Q. Every such section is nonnegative or f, and

```
(E+H)f=E(1+x^3)>=0.
```

If r=s+2, the potentially signed offzero terms of T_j(S) occur only at j=s and j=r. They combine respectively into

```
H(f+x)=H(1+x^2),
E(f+x)=E(1+x^2).
```

For T_j(Q), the only potentially signed offzero sums occur at j=s, j=r and j=(r+2) mod L. In these three cases they are respectively

```
H(f+x), (E+H)f, x^k E(f+x),
```

where k is one if r+2>=L and zero otherwise. The last carry is essential at r=L-2,L-1. Every displayed polynomial is coefficientwise nonnegative. At all other j each offzero term is already nonnegative.

Thus every transition of 1,S,Q is in C. Monomial shifts preserve this assertion: if k>=0 and t=(j-k) mod L, then

```
T_j(x^k P)=x^m T_t(P), m=(k+t-j)/L>=0.
```

Nonnegative sums therefore prove T_j(C) subset C. Starting at 1 and applying the radix digits of n in increasing significance produces a state whose constant coefficient is b_n by (2). All these constants are nonnegative. This proves global monotonicity at both allowed gaps, without assuming the reachable state orbit is finite.

## 4. Every gap at least three has an early strict decrease

Let d=r-s>=3. From (1),

```
T_r(S)=S sigma_r(S)+E f+H sigma_d(S).
```

Since r>=4 and 3<=d<=L-2, both sigma_r(S) and sigma_d(S) are either zero or x. Consequently T_r(S) has constant coefficient zero and coefficient -1 at x^L: the contribution is precisely the negative middle term of E f. The potential term xS has coefficient S_(L-1)=0 there; the potential term xH begins at L+1. Using the initial coefficients of B,

```
[x^L]T_r(S)B=-1.
```

The state sequence is T_0(1)=S followed by T_r(S). Equation (2) therefore identifies this with b_(L^3+rL), proving the first exclusion row.

## 5. Every gap one has an exact strict decrease

Now r=s+1. Write Q_0=T_0(S). The section table gives

```
Q_0=Q+alpha x^L+beta x^(L+1)+gamma x^(L+2),
alpha=1 if s in {L-3,L-2}, else 0,
beta =1 if s in {1,L-2}, else 0,
gamma=1 if s in {1,2}, else 0.                         (3)
```

The four special values 1,2,L-3,L-2 are distinct because L>=8.

### 5.1. The range s<=L-4

Here alpha=0, so sigma_0(Q_0)=f and sigma_1(Q_0)=(1+beta)x. Therefore

```
T_r(Q_0)=S K+E f+(1+beta)xH,
K=sigma_r(Q_0).
```

The possible K are 1+x^2 when r=2, 1 when r=4, and zero otherwise. In every case

```
[x^L](S K)+K(0)=0.
```

As b_L=1 and b_1,...,b_(L-1)=0, this cancels precisely the low-state contribution to [x^L]T_r(Q_0)B; E f contributes -1 and xH contributes zero. Thus

```
[x^L]T_r(Q_0)B=-1.
```

The section digits are 0,0,r, followed by coefficient index L, giving b_(L^4+rL^2)=-1.

### 5.2. The boundary (s,r)=(L-3,L-2)

Equation (3) gives Q_0=Q+x^L. Its relevant sections are sigma_1(Q_0)=x, sigma_2(Q_0)=f and sigma_(L-1)(Q_0)=0. Hence

```
T_(L-1)(Q_0)=H(2-x+x^2).
```

Applying T_1 to this polynomial gives exactly -xS: its section one is -x, whereas its sections three and four vanish, so the offzero terms of (1) are absent. Therefore [x](-xS)B=-1. The section digits 0,0,L-1,1 followed by coefficient index one give

```
b_(L^4+2L^3-L^2)=-1.
```

### 5.3. The boundary (s,r)=(L-2,L-1)

Now Q_0=Q+x^L+x^(L+1), and another zero section gives

```
P=T_0(Q_0)=S(1+x^2)+x^(L+1)(2+f).
```

Its section two is sigma_2(P)=2-2x+x^2. The offzero terms in T_2(P) begin at degree at least L, so they cannot affect coefficient three. Since the coefficients of S below L are those of A_3,

```
[x^3]T_2(P)B=[x^3]A_3(x)(2-2x+x^2)=-1.
```

The initial positive coefficients of B again vanish below L. The section digits 0,0,0,2 followed by coefficient index three give

```
b_(3L^4+2L^3)=-1.
```

This completes every excluded parameter case.

## 6. Consequences, diagnostics and limits

Since c=7<L, the gap-replication theorem in [Agent14's review and low-cardinality theorem](review-a-and-small-mask-monotonicity-agent14.md), exact blob f555591491e644ef17eadd05935595b5fe85584f, converts eventual nondecrease into global nondecrease. Thus the global classification just proved is also the eventual classification.

The general degree argument in [Agent54's sharp-degree theorem](sharp-sparse-degree-five-agent54.md), exact blob e8d9886d9d11dea589f16c1fe2d664662f4ca392, gives deg U>=2L^2 for every sparse signed monotone binary mask. Therefore every accepted mask here attains the universal minimum degree 2L^2+L-1 at c=7. The r=s+2 cases provide L-3 additional balanced extremizers beyond the aligned central-block family. This is not a classification of other c=7 row architectures. All accepted products are nonrational, since a rational product would require p(1)=7L to be an integral power of L>=8.

The [exact checker](../sims/balanced_seven_gap_agent57.py) constructs masks by direct integer polynomial multiplication, checks the original signed recurrence at all displayed negative-witness indices, and independently verifies the polynomial cone transitions for every accepted pair. A local Python-standard-library run on 4 December 2026 passed all 10,604 masks for L=8,...,40: 1,452 accepted masks, 9,152 exact negative witnesses, and 122,496 cone-generator transitions. The negative cases split into 8,426 gaps at least three, 660 interior gap-one cases and 33 instances of each boundary case. The theorem is analytic and uses no finite-prefix acceptance. Independent persistent-identity review and wider priority remain pending.
