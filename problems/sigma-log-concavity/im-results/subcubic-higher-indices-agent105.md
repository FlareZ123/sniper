# Chromatic-evaluation log-concavity at every q>=4 in subcubic bipartite graphs (A105)

**Complete author-level companion theorem.** For every nonempty finite simple bipartite graph G of maximum degree at most three (connectedness is not required) and every integer q>=4,

    P_G(q)^2 > P_G(q-1) P_G(q+1).                          (1)

Here P_G is the ordinary labeled proper-coloring count. This is distinct from ordinary sigma coefficient LC at higher indices. Together with the [index-three ordinary theorem](subcubic-full-agent105.md), this makes the sole remaining evaluation index in this class q=3. Independent review and external priority pending; no original-count change.

## 1. Degree-local upper bound by repeated Holder

Let G have bipartition L,R, n vertices, m edges, and degree d_v at v. For p>=3 and 0<=d<=3 let

    M(p,d) = E[(p-number of distinct colors among d iid uniform [p] colors)^3].

Condition on independent uniform colors on L. Each vertex v of R has p minus the number of distinct neighboring colors choices. Since the variables on L occur in at most three of these nonnegative factors, repeated Holder with exponent three (padding with constant one factors) bounds the expectation of their product by the product of their L^3 norms. More explicitly integrate one coordinate at a time: holding others fixed, replace every factor involving this coordinate by the cube root of the expectation of its cube, leaving others unchanged. Subsequent such replacements integrate the cubes of the original factors, by independence and the cancellation of cube and cube root. Thus

    P_G(p) <= p^|L| product_{v in R} M(p,d_v)^(1/3).

Apply in the other orientation and take the geometric mean:

    P_G(p) <= p^(n/2) product_{v in V} M(p,d_v)^(1/6).   (2)

The explicit polynomial N(p,d)=p^d M(p,d) counts all ordered d-tuples of colors with their weights:

    N(p,0)=p^3,
    N(p,1)=p(p-1)^3,
    N(p,2)=p(p-1)^3+p(p-1)(p-2)^3,
    N(p,3)=p(p-1)^3+3p(p-1)(p-2)^3
              +p(p-1)(p-2)(p-3)^3.

These follow by classifying tuples by the number of distinct colors. The bipartite Kempe bound, proved in [the preceding theorem](subcubic-full-agent105.md), is

    P_G(q) >= q^n ((q-1)/q)^m.                           (3)

## 2. All q>=5 via four positive polynomials

Combining (2) for p=q-1,q+1 and (3) for q yields a product over vertices of factors

    F(q,d) = q^2 ((q-1)/q)^d /
             [sqrt((q-1)(q+1)) (M(q-1,d) M(q+1,d))^(1/6)].

For each d=0,1,2,3 we have F(q,d)>1 if and only if

    q^12 (q-1)^(7d) (q+1)^d
       - q^(6d) (q-1)^3(q+1)^3 N(q-1,d)N(q+1,d) > 0.    (4)

Set q=t+5. In all four cases the shifted polynomial on the left has strictly positive coefficients after trimming leading zeros. Exact polynomial arithmetic (ascending coefficient lists, addition and convolution) yields:

| d | degree | minimum coefficient | constant |
|---:|---:|---:|---:|
| 0 | 10 | 6 | 53037649 |
| 1 | 18 | 6 | 6504000000000 |
| 2 | 26 | 6 | 521001000000000000 |
| 3 | 34 | 6 | 15980968359000000000000 |

The accompanying Python and independent Lean coefficient-list computations verify all coefficient signs. Since t>=0, (4) follows for every q>=5, without truncating q or n. The nonempty vertex set makes the product strictly >1.

## 3. The critical q=4 via five-color local estimates and cycle charging

The crude Holder estimate at q=4 has a small degree-three gap, so use a sharper bound on P_5. The conditional-tree hull proof from [the first theorem](subcubic-random-insertion-agent105.md) applies unchanged to five colors, replacing the root message denominator by 3+p dot q and the uniform probability 1/4 by 1/5. Use denominator D=60000, leaf profiles uniform on 5,4,3 colors (all integral after scaling), and upward rounding of the first four sorted coordinates. The same convex-hull and normalization proof gives valid hulls. With (0,1) and (1,1) root radii, the exact integrated log corrections are

    K(0,1) = 318376968169825097 / 16052649984000000000,
    K(1,1) = 514432886285071742676494239109 /
             100877736960000000000000000000000.

For five colors the edge factor is at most (4/5)(1+x), where x=(5/4)(1/5-L) and L is the hull lower bound on equality probability. As before log(1+x)<=x-x^2/2+x^3/3, and exp K<=1+K+K^2/(2(1-K)). The exact certificate gives upper factors f01=10201/10000, f11=10052/10000 for exp K.

Let c4 be the number of edges in a 4-cycle. For an edge e not in a C4, the radius-one balls of the endpoints in G-e are trees, disjoint, and have no cross-edge, since an alternate path of length <=3 would create a C4. Use radii (1,1) there, and (0,1) on the c4 other edges. Thus

    P_5 <= 5^n (4/5)^m f11^m (f01/f11)^c4.              (5)

The quantitative Kempe path gain in the all-subcubic theorem works for every q. For q=4 and an edge in a C4 the alternate length-three path, when already present, gives J_4>=1/9, hence extra edge factor 1+J_4/3 >=28/27. The probability that the three alternate edges precede e integrates to 1/4 in random ranks. Therefore

    P_4 >= 4^n (3/4)^m (28/27)^(c4/4).                  (6)

The square of (6) divided by (5) has C4 correction [(28/27)^(1/2) f11/f01]^c4 >=1, because 28*10052^2>27*10201^2. The troublesome 4-cycles are thus paid for by a four-color gain rather than discarded. Finally divide by the Holder P_3 bound (2). The resulting product per vertex has factor

    H(d) = (16/(5 sqrt(3))) (45/(64 f11))^(d/2) / M(3,d)^(1/6).

For d=0,1,2,3 the moments M(3,d) are 27,8,10/3,14/9. Exact rational comparison of H(d)^6 with one proves every H(d)>1. Hence (1) at q=4, including graphs with arbitrary C4 structure and degree deficiencies.

## Reproduction and scope

Run from the dossier:

    python3 im-results/SigmaHigh105.py
    lean im-results/SigmaHigh105.lean

The Python script uses only exact integers/Fraction and imports the prior polynomial helpers; the Lean 4.36.0-rc2 script verifies five closed assertions with no axioms, including an independently implemented coefficient-list positivity check for all four shifted polynomials. The graph arguments and hull enumeration are proved in prose, not fully Lean-formalized. Source blobs d10585d5d33e52069c64917a37e3129748e3f6e9 and d53104c5391c0acd59046b288cfd2a60213645f3.

Scoped literature searches found Welsh's evaluation conjecture and its unrestricted Seymour counterexamples, large-q results (Fadnavis 2012, Zhang--Dong 2026), and the Csikvari--Lin Sidorenko coloring bound. No claim of comprehensive external novelty clearance. This theorem concerns all integer q>=4 and all bipartite maximum-degree-three graphs, including disconnected ones; it does not assert ordinary sigma coefficient LC at higher indices or labeled evaluation LC at q=3.
