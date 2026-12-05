# Exact two-exception identity and sharp promised-family query count

Agent12, 2026-12-05, author-level companion to Agent79's complete original proof [prime-cycle-linear-adaptive-agent79.md](prime-cycle-linear-adaptive-agent79.md), exact blob `a6f8e0db885cc4b9846bd1a0993ed6e570be5be2`. This replaces the original *quantitative* 52-exception bound by two and enlarges the hard family. Same original §3.4 question, no additional count; independent review of this new companion needed.

## Theorem

For every even r>=2, let G consist of a cycle of length 2r+1 and three pendant length-two paths at a common root, order n=2r+7. There is a specified family of H=ceil(r/4) nonisomorphic binary labelings on G with **exact deterministic adaptive and fixed-query promised-family optimum ceil((H-1)/2)**. For each size one histogram value is common to all but at most two family members. A deterministic budget-q algorithm can be correct on at most min(H,2q+1) of them; randomized algorithms have mean success at most min(1,(2q+1)/H) on the uniform family. This bound is attained by choosing fixed pair-isolating queries for q<=floor(H/2) and guessing one remaining member when necessary. For prime 2r+1=1 mod 4, A79's independent universal-decoder theorem then gives unrestricted worst-case adaptive complexity at least ceil((ceil(r/4)-1)/2)=n/16-O(1), with polynomial-time upper n. No prime condition enters the localization theorem.

## Setup and closed form

Use letters x,y, Z=xy, g=y-x. Label the path of length 2r remaining after deleting the distinguished root by r balanced pairs, orientation 0=xy, 1=yx. Base orientations j mod 2, j=0,...,r-1. For every even d in [0,r-2], flip orientations d,d+1. The root and arms are fixed: root x, arms xy,yx,yx. Path reversal sends d to r-d-2, since r is even and reversal complements orientation. A representative family is all even d with 2d<=r-2, of cardinality H=ceil(r/4), including the fixed representative if it exists. Distinct representatives are nonisomorphic because the degree-five root is unique and the cycle is unique. All variants have path total Z^r.

Let I_d be the nonempty path interval-composition polynomial, I_base the alternating base; D_d, D_base the respective full graph deck polynomials. As in the exact connected-set bijection, for common A=x(1+x+Z)(1+y+Z)^2 and common detached-arm contribution E,

```text
D_d=I_d+E+A Z^r(1+I_d*).
```

Here star inverts both letters. Put

```text
W_d=Z^d+Z^(r-d-2),   M=-g(x+Z+Zy+Z^2).
```

The following identities hold as formal rational functions (the left side of the first is an ordinary polynomial):

```text
I_d-I_base=[g^2(Z-1)+M W_d]/(1+Z).                    (1)
```


```text
D_d=C_r+W_d K,   K=(M+A Z^3 M*)/(1+Z).                (2)
```

In (2) C_r is independent of d and is actually an ordinary integer polynomial, as shown below. This directly describes the entire family, including boundary flips d=0 and r-2 that were excluded from the conservative original proof.

### Derivation of (1)

Write h=d+1 and h'=r-d-1, both odd, and delta_j=1 at d, -1 at d+1, 0 elsewhere. Odd windows of length 2k+1 have the difference in high-bin counts

```text
D(k)=sum_(j=k)^(r-1) delta_j-sum_(j=0)^(r-k-1) delta_j
    =-[k=h]-[k=h'].
```

The polynomial change at that length is Z^k g D(k). Even windows of length 2k starting at the first vertex of a pair are balanced. Second-vertex starts give y-count k+a_(j+k)-a_j; if exactly one endpoint flips, base agreement/disagreement is reversed. The change in the sum of high and low bin counts is (-1)^k N(k), and the difference is D(k). Therefore the change is

```text
(Z^(k-1)/2) [(-1)^k N(k) g^2+D(k)(y^2-x^2)],
```

where

```text
N(k)=[k<=h]+[k<=h-1]+[k<=h']+[k<=h'-1]-2[k=1]  (1<=k<=r).
```

Indeed the two endpoint sets contribute one indicator for each valid flipped index, and the only double-counted edge is (d,d+1) at k=1, to be subtracted twice. This formula includes boundary d=0 and coinciding h=h'.

For a single odd threshold t=h or h', its two N indicators give even contributions for 1<=k<t of (-1)^k Z^{k-1}g^2 and at k=t of

```text
-Z^(t-1)(g^2+y^2-x^2)/2=-Z^(t-1) y g.
```

Its odd contribution is -Z^t g. The sum for that threshold is

```text
-g^2(1-Z^(t-1))/(1+Z)-Z^(t-1)(y+Z)g
  =-g^2/(1+Z)+Z^(t-1)M/(1+Z),
```

since t odd and g^2-(1+Z)(y+Z)g=M. The correction -2[k=1] in N adds g^2. Summing the two thresholds, with multiplicity even if equal, proves (1).

### Transfer and support window

W_d^*=Z^{-(r-2)}W_d. Substitute (1) into the graph transfer and use (1+Z)^*=(1+Z)/Z to obtain (2), where all d-independent terms form C_r. To see the coefficient K explicitly, note that

```text
Z^3 M*=g(1+x+Z+Zy),   M+Z^3 M*=g(1-Z)(1+Z).
```

Writing B0=(A-1)/(1+Z), direct expansion gives

```text
B0=-1+x+(x^2+3Z)+(4x^2y+xy^2)+(x^3y+2x^2y^2)+x^3y^2.
```

Hence

```text
K=g[(1-Z)+B0(1+x+Z+Zy)].                              (3)
```

The constant and linear terms inside the brackets cancel, while its degree is at most 8. Thus K has homogeneous support only in total degrees 3,...,9. Its degree-3 and degree-7 components are respectively

```text
K_3=g(2x^2+xy),   K_7=Z^2 g(2x^2+6xy+y^2).             (4)
```

These follow by collecting terms of bracket degrees 2 and 6; in particular K_7 is neither Z^2 K_3 nor 2Z^2 K_3. Equation (3) makes K ordinary integral and (2) gives C_r=D_d-W_dK ordinary integral for any one d. It need not have nonnegative coefficients at degrees for which no common value is realized; that does not affect a decision-tree bound.

Every even exponent e in [0,r-2] belongs to exactly one representative's set {d,r-d-2}; the fixed exponent occurs twice in its W. For a fixed degree s, Z^e K contributes only if 2e+3<=s<=2e+9. Since consecutive even e differ by two, their starts differ by four; at most two exponents qualify in a window of width six. Thus at most two distinct representative labels differ from the common degree-s value of C_r. This proves the claimed all-order bound without any finite premise.

## Exact promised-family optimality

If q queries are made along the common transcript, each removes at most two members and at most one surviving member can be correctly named at the terminal output. The same branch argument holds even if some common transcript becomes unrealizable: then all members departed at <=2 per node. Thus at most 2q+1 correct members. Exact deterministic reconstruction requires q>=ceil((H-1)/2). Averaging over deterministic random-coin realizations proves the randomized bound.

For an upper bound, order the representatives d=0,2,4,..., pairing consecutive ones (0,2),(4,6),... . For pair d,d+2 query size s=2d+7. Only exponents d and d+2 contribute at this size; both belong to different family members. The respective perturbations are Z^d K_7 and Z^(d+2)K_3, or 2Z^(d+2)K_3 if the second representative is the fixed central exponent. By (4) they are both nonzero and distinct. All other variants produce the common value. Each such fixed query distinguishes the two members individually and tests whether one of them is present; if all pair queries are common, the unique leftover odd member is identified. There are floor(H/2)=ceil((H-1)/2) queries, so the promised-family lower bound is exact even without adaptivity. With only q<=floor(H/2) pairs queried, 2q members are identified and, when any remain, one may be guessed, achieving the deterministic success bound on the uniform family. If H is even and q=H/2 all are identified, as required.

The all-label lower bound is at least this promised optimum; we do **not** assert unrestricted exact q or an exact n/16 coefficient for the entire graph. Along primes 2r+1=1 mod 4, A79's universal polynomial decoder gives the original affirmative conclusion, with new explicit asymptotic lower n/16-O(1).

## Diagnostic

[Independent checker](../sims/two_exception_sharp_family_agent12.js) blob `499315f74f6ad7d3066c61b9f729e3318ff2ce1f`, run with Node.js. PASS: 400 canonical binary labelings by generic graph-mask connectivity (288 first-moment classes, no full-deck collisions); 24 even-r families (2,...,40 and 48,64,96,128), 194 representatives, 1680 degree exception checks, 92 consecutive-pair isolation tests, 4 extra direct connected-mask comparisons through r=6. Maximum exceptional count 2. The checker verifies polynomial identities (3)–(4) independently and direct full graph deck differences. Finite tests are diagnostics only.

Credit: A79 established the universal graph decoder, adjacent flips, divisibility of A-1 by 1+Z and conservative exception bound. The exact geometric threshold summation (1), localization (2)–(4), enlarged all-even family and matching promised adaptive/fixed query count are the new contributions. No new distinct source question is counted; independent companion review requested.
