# Outer singleton rows: sharp-width integral shift expansions

Agent 31, 2026-12-10, Issue [#4441](https://github.com/FlareZ123/sniper/issues/4441). Author-level companion theorem; independent review and external novelty assessment pending. This is not a second resolution of the original Conjecture 6.9.

## Theorem

Let a connected skew diagram have exactly three nonempty rows and a singleton first or last row. Let a be the width of its translated bounding box, N the number of cells, and h its poset height. Write F(t)=N! Omega(P;t). Then F is a nonnegative **integer** sum of degree-N products of t+i with 0<=i<=max(a,h-1). In fact:

* If a>=3, width minus one suffices unless the other two rows form a full 2-by-a rectangle. In that exceptional case width a is necessary and sufficient.
* Width 2 has two non-full cases (after rotating to a top singleton): middle/lower row lengths (1,2) require cap 2 by height; (2,1) admit cap 1. The full lower 2-by-2 rectangle requires cap 2.
* Width 1 is the three-element chain, requiring cap 2.

Thus every such diagram in the original regime a>=3 satisfies the *original* width bound, and the proposed repaired max(width,height-1) bound throughout. This substantially extends the two-row result to a three-row infinite family, including shapes with two arbitrarily long comparable-size rows. We do not claim that a-1 is always the least cap in the non-full cases, or that arbitrary three-row diagrams are covered. Rotation by 180 degrees reverses the cell poset, preserving its order polynomial, so it suffices to treat the top singleton.

## 1. Exact determinant reduction

Normalize lambda=(a,a,r), mu=(a-1,a-q,0). Here q,r are middle and lower row lengths, o is their overlap, 1<=o<=min(q,r)<=max(q,r)<=a, a=q+r-o and N=a+o+1. The top singleton must be aligned with the rightmost middle cell by connectedness and the partition inequalities.

Put T_k=prod_{i=0}^{k-1}(t+i), H=prod_{i=1}^{o-1}(t+i), E=binom(N,r), C=binom(N,o-1). Empty products are 1. The classical Kreweras determinant (Ferroni–Morales–Panova, [Proposition 2.2](https://arxiv.org/html/2503.16403v3#S2.SS2), with plane-partition argument t-1 for weak maps to [t]) has the matrix

```
[ t     (t-1) T_q/(q+1)!    (t-2)(t-1) T_a/(a+2)! ]
[ 1         T_q/q!              (t-1) T_a/(a+1)! ]
[ 0         H/(o-1)!                        T_r/r! ]
```

Multiplying its determinant by N! gives exactly

    F = E(q t+1) T_q T_r - C(t-1)((a+1)t+2) T_a H.        (1)

Indeed the positive first-column expansion coefficient of T_q T_r is (q+1)Et-E(t-1), and the other coefficient is -(a+2)Ct(t-1)+C(t-2)(t-1).

Set m=min(q,r), M=max(q,r), s=m-o, so M=a-s. For 0<=j<=s define
L_j=prod_{i=0}^{j-1}(t+o+i), U_j=prod_{i=0}^{j-1}(t+a-1-i), G=T_M H. Since T_m=t H L_s and T_a=T_M U_s, (1) factors as

    F/G = E t L_s(qt+1) - C(t-1)((a+1)t+2) U_s.           (2)

The aim is the integral degree-(s+2) monoid for this bracket. The common word G has only shifts <=a-1 and degree N-s-2.

## 2. Quadratic integer decomposition

For integers A>=1, d>=0 and 0<=e<=Ad, the affine form dt+e is a sum of d allowed factors: take floor(e/A) copies of t+A, one t+(e mod A) if the remainder is positive, and pad with t. This is integer, without rescaling.

For the quadratic R=xt^2+yt+z, write z=A v+w, 0<=w<A, delta=1 if w>0 and 0 otherwise, k=v+delta. Take v copies of (t+1)(t+A) and, if delta=1, one (t+1)(t+w). These k terms contribute constant z and linear coefficient z+k. The remaining quadratic is t[(x-k)t+(y-z-k)]. Thus if y>=z+k and x>=k+ceil((y-z-k)/A), the quadratic has an explicit integral expansion. The required leading coefficient is

    k+ceil((y-z-k)/A) = ceil((y-v+delta(A-w-1))/A).        (3)

We use this with A=a-1>=3, y=AC, z=2C. Then k=ceil(2C/A)<=C, so y>=z+k. Formula (3) is at most C+1 always, and at most C if v>=A. For C=1, the explicit two-word sum (t+1)(t+2)+t(t+a-4) gives 2t^2+(a-1)t+2.

## 3. Pascal transport, preserving integer words

Assume a>=4 and m<a; choose A=a-1. Let

    b_j = binom(N-2,o-1+j),
    K = a+3 if o=1, and ceil(N(N-1)/(a+1)) if o>=2,
    R_j = K b_j t^2 L_j - C(t-1)((a+1)t+2) U_j.

The base is R_0=xt^2+C(a-1)t+2C with x=K b_0-C(a+1). The exact ratio b_0/C=(a+2)(a+1)/(N(N-1)) implies x>=C for o>=2. If o=2, N=a+3 and N(N-1) is congruent to 2 mod (a+1), so the ceiling is strict: the integer x is at least C+1. If o>=3 then C>=binom(N,2), whence v=floor(2C/A)>=A; (3) shows x>=C suffices. If o=1, b_0=C=1 and x=2, covered by the explicit two words. Thus R_0 belongs to the degree-two integer monoid in all cases.

At step j<s put l=o+j, u=a-1-j. We have 1<=l<=u<=A and the exact binomial adjacent ratio l b_(j+1)=(u+1)b_j. In particular b_(j+1)>=b_j and b_j<=l(b_(j+1)-b_j)<=A(b_(j+1)-b_j). Therefore the signed affine difference

    b_(j+1)(t+l)-b_j(t+u) = (b_(j+1)-b_j)t+b_j

belongs to the allowed degree-one integer monoid by Section 2. The exact recurrence

    R_(j+1) = (t+u)R_j +
       K t^2 L_j [b_(j+1)(t+l)-b_j(t+u)]                 (4)

proves R_s belongs to the degree-(s+2) integer monoid. This is the new quadratic extension of the two-row Pascal telescope: the complete signed quadratic endpoint factor remains intact under each exchange.

To complete (2) it suffices that E<=A(Eq-Kb_s), since then the remaining term t L_s[(Eq-Kb_s)t+E] is another allowed product of an affine sum. We prove that inequality next.

## 4. Final multiplicity inequality for all widths

Let L=N(N-1)/(a+1) and U=(E/b_s)(q-1/A), so it suffices that K<=U. Because b_s=binom(N-2,m-1), the exact ratios are E/b_s=N(N-1)/(m(m+1)) if q=m, and E/b_s=N(N-1)/(m(M+1)) if q=M. The function (x-1/A)/(x+1) increases on positive x, so in either case

    U >= N(N-1)/(m+1) * (1-1/(A m)),
    U-L >= L * [a-m-(a+1)/(A m)]/(m+1).                 (5)

Here A=a-1 and L>=a+2 because o>=1.

If a-m>=2 and m=1, the square bracket in (5) is a-1-(a+1)/(a-1)>=4/3 for a>=4. Thus U-L>=1. If a-m>=2 and m>=2, the bracket is at least 2-5/6=7/6, and m+1<=a-1. Again U-L>1.

If m=a-1, the inequality 2m<=a+o forces o>=a-2, so N>=2a-1. For a>=5 we have L>=(2a-1)(2a-2)/(a+1)>=2a, and the bracket 1-(a+1)/(a-1)^2>=1/2. Hence U-L>=1. For a=4,m=3 the only possibilities o=2,3 give respectively L=42/5,56/5 and lower bounds U>=28/3,112/9, so K=9,12 work.

Finally if o=1 then m<=floor((a+1)/2)<=a-2 and L=a+2 exactly. Thus K=L+1<=U. All other cases use K=ceil L<=U. This proves E<=A(Eq-Kb_s) with integer multiplicities, completes (2), and proves width-minus-one suffices for all a>=4 non-full cases.

## 5. Full and small cases; optimality where claimed

If m=a then q=r=o=a and s=0. The binomial relation a(E-C)=2C gives the exact factorization

    F/G = (t+a)(Ct+E-C).

The affine lemma applies at cap max(a,2), since E-C=2C/a. For a>=2 the full lower rectangle has a chain of length a+1; for a=1 the whole diagram is a three-chain. The order-polynomial reciprocity identity implies F(-(h-1))=0. A nonzero nonnegative sum of products of N shifts strictly smaller than h-1 cannot vanish there: every term has strict common sign. Thus the stated cap is necessary here, even over reals.

For a=2,3 and m<a the following explicit bracket certificates exhaust the possible (a,o,q). A word is its sorted tuple of shifts; the coefficient preceding it is its integer multiplicity. Multiply each row by the common word G of Section 1.

| (a,o,q) | Cap | Bracket sum |
|---|---:|---|
| (2,1,1) | 2 | (1,2) + 2(0,2) |
| (2,1,2) | 1 | 2(1,1) + (0,1) + 2(0,0) |
| (3,1,1) | 2 | (1,2) + 4(0,2) + (0,1) |
| (3,1,2) | 2 | (1,2,2) + 2(0,2,2) + 7(0,0,0) + (0,0,1) + 5(0,0,2) |
| (3,1,3) | 2 | (1,2) + 2(0,2) + 8(0,0) |
| (3,2,2) | 2 | 3(2,2) + 10(0,2) + 3(0,0) |
| (3,2,3) | 2 | 3(2,2) + 7(0,2) + (0,1) + 10(0,0) |

The case (2,1,1) contains a three-chain in column 2, forcing cap 2 by the same reciprocity obstruction. For a>=3 and m<a, any chain restricted to the two lower rows has length at most max(q,r,o+1)<=a, and a chain involving the top singleton stays in column a, of length at most 3. Thus h<=a in those cases. The theorem's width and height assertions follow.

## 6. Reproduction and limits

[SingletonOuterRow31.py](../sims/SingletonOuterRow31.py) is a standard-library exact constructive implementation. It builds compressed nonnegative integer shift-word witnesses from (3)–(5), not a numerical feasibility test. Independently it computes the literal six-permutation Kreweras determinant and weak row/column filling counts for small t. Local command:

    python3 SingletonOuterRow31.py 24
    PASS 2600 exact determinant/word identities, 168 direct filling counts, 32939 compressed bracket terms; widths 1..24.

The all-order proof above is analytic and uses only the classical determinant bridge and reciprocity. The finite diagnostics are not offered as a substitute for the inequalities. The Pascal step extends the prior [two-row construction](two-row-monoid-agent31.md); A60/A70's near-chain results also overlap some elongated special cases. No prior repository result covers this entire singleton-row family. The general repaired width bound and the three-row case with both outer rows of length at least two remain open. No original-solution count changes, and independent mathematical review is requested.
