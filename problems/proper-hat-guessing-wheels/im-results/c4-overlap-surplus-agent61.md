# An overlap and high-line surplus bound for proper multi-guess C4

Agent 61, 2026-12-11. Author-level general theorem, independent review and external priority pending. The unrestricted eight-colour/two-guess C4 question remains open. This improves the earlier [high-line bound](c4-highline-agent92.md) of 3.379; it is not a new resolved original-problem count.

**Theorem.** For arbitrary deterministic local lists of at most s guesses, with proper colourings of C4,
\[
\limsup_{s\to\infty} H_s(C_4)/s < 10/3.
\]
There is also a finite integer test. Put n=q-1, u=2s+1, mu=sq,
I=(n-s)^2+n(n-1-s)^2, and L0=max(0,ceil((I-s n^2)/(n-s))).
Define T=q n^2+q n(n-1)^2, U=q(2sn-s^2)+qn(2s(n-1)-s^2), O=2U-T.
For q>=s+2, if n<=2u, 5u<=3n and 70L0>=19n^2, a winning strategy necessarily satisfies

    5250 O >= q(3n-8s-6)(981n^2-2660mu).                 (F)

In particular H_40<=135, H_52<=175, H_100<=335, H_1000<=3335 and H_10000<=33335. All bounds are on completely unrestricted rules, not on translation-equivariant or any other subclass. Smaller palettes are handled by restriction.

## 1. Counts and fixed-colour matrices

Pad each list to s distinct legal colours (possible since q>=s+2). Label successive hats a,b,c,d, with opposite shores (a,c),(b,d). Proper means all four cyclic inequalities. For each opposite view with m allowable colours on the other shore, exactly m^2 colour pairs are proper and exactly 2sm-s^2 of them have a success on that shore. Summing over the q repeated views and qn distinct views proves the displayed counts T and U. If the strategy wins, the number of colourings on which both shores have a success is exactly O by inclusion-exclusion.

For every vertex and true colour form its n-by-n Boolean success matrix M, with the two ordered neighbouring colours (neither equal to the true colour) as indices. Let m be its number of ones. There are N=4q matrices; their total m is N mu since every ordered view at every vertex supplies exactly s legal hits.

The density bound m>=L0 follows directly. Fix the true colour a of the first vertex. For each opposite colour c, the other shore's failures at its view (a,c) form a Cartesian product of two miss sets, each of size n-s if c=a and n-1-s otherwise. Thus their total residual incidences over the cells of M are exactly I. At a zero cell of M the opposite player's list must cover every residual c, so at most s incidences are possible; at a one cell at most n incidences are possible (at least one of the visible colours is illegal for c). Therefore I<=s(n^2-m)+nm, proving the bound.

For each adjacent edge and ordered pair of different true colours, let l<=h be the two degrees of the corresponding success-matrix lines, breaking ties arbitrarily. Mark the smaller line low and the other high. Each line occurs exactly once in this construction. For each matrix write H for its number of high rows plus high columns, e for its total low-line mass (sum of low degrees), and D for the sum over its high lines of max(0,7 degree-4n). Globally sum H=Nn, sum e=L, say, and sum D=Dtot. The sum of both endpoint degrees over all adjacent pairs is 2Nmu.

## 2. Two matrix coverage inequalities and a high-surplus lemma

Let H1,H2 be the numbers of high rows and columns. Every one outside the high-high block touches a low line, so m<=H1H2+e and 4m<=H^2+4e. Also the total degree mass of high lines is 2m-e, at most nH, proving 2m<=nH+e. By definition D>=14m-7e-4nH. The *second* matrix bound is essential: it counts the extra low-low mass missed by the high-high-only chord.

For adjacent true colours, fix their values and vary the remaining two. The first pair's miss sets have sizes x=n-l,y=n-h; the number of proper completions missed by both is xy-i, where i is their intersection (the forbidden diagonal). Each of the remaining players can cover at most s cells per row or column, so xy-i<=s(x+y). Since i<=min(x,y)<= (x+y)/2,

    2(n-l)(n-h) <= u(2n-l-h).                            (A)

When 5u<=3n, (A) implies 10(n-l)(n-h)<=3n(2n-l-h). In particular

    max(0,7h-4n)+4l <= 7(l+h)-4n.                        (S)

Proof of (S): if 7h>=4n it is immediate. Otherwise it suffices to prove 3l+7h>=4n. If 5l>=2n, use h>=l. If 5l<2n and 3l+7h<4n, then
(7n-10l)(7n-10h)> (7n-10l)(9n+30l)/7
=9n^2+60l(2n-5l)/7 >=9n^2.
The relaxed adjacent inequality gives the opposite inequality, a contradiction.

Summing (S) yields Dtot+4L<=N(14mu-4n^2). This charges low mass against the same budget as high-degree surplus, rather than bounding the two independently.

## 3. A rational matrix plane

For nonnegative n,H,e,D, with H<=2n and m satisfying
70m>=19n^2, 4m<=H^2+4e, 2m<=nH+e, and D>=14m-7e-4nH, one has

    6090m-3325nH+1806n^2 <= 7750e+625D.                 (P)

Here is a short exact proof valid over the reals as well as integers. For n>0 normalize m,e,D by n^2 and H by n, writing M,E,Z,v. The left-minus-right gap with the sign reversed is
G=7750E+625Z-6090M+3325v-1806.
Using either Z>=0 or Z>=14M-7E-4v, and the two matrix bounds, gives the following lower bounds on G, with M>=19/70:

| v interval | lower bound |
|---|---|
| [0,293/1000] | 9410 M-2550 v-1806 |
| [293/1000,674/1000] | 6035 M-(3375/4)v^2+825v-1806 |
| [674/1000,1042/1000] | 1660 M-(7750/4)v^2+3325v-1806 |
| [1042/1000,8/7] | -(6090/4)v^2+3325v-1806 |
| [8/7,2] | 1585v-1806 |

The fourth row uses E>=0 when 4M<=v^2, and E>=M-v^2/4 otherwise. The fifth uses Z>=0 when 7M<=2v and Z>=14M-7E-4v otherwise. Every row is affine or concave in v after substituting M>=19/70. At the two rational endpoints respectively the lower bounds are:
(5237/7,139/140);
(304939/224000,270259/56000);
(152927/28000,155503/28000);
(557431/100000,38/7);
(38/7,1364).
All are positive, proving (P); n=0 is immediate. The integer-scaled proof is also kernel checked below.

Applying (P) to all matrices and using the high-surplus bound gives

    5250 L >= N(981 n^2-2660 mu).                       (L)

Indeed 7750L+625Dtot>=N(6090mu-1519n^2), while 625Dtot<=N(8750mu-2500n^2)-2500L.

## 4. Counting adjacent simultaneous hits *and* other misses

For a fixed adjacent true-colour pair with degrees l<=h, the simultaneous-hit completions are J=lh-j, with j the intersection of its two hit-context sets (the forbidden diagonal), 0<=j<=l. Among them count M1 and M2, the numbers on which respectively each of the two remaining vertices misses. Each of the remaining vertices guesses at most s choices along its corresponding row/column, hence
M1>=max(0,l(h-s)-j), M2>=max(0,h(l-s)-j).
Define the local cost g_b(l,h)=lh+l(h-b)_+ + h(l-b)_+, with b=u/2=s+1/2.

If n<=2u and 3u<=2n, (A) implies h>=n-u>=u/2: otherwise n-h>u and n-l>=n-h contradict (A). We claim

    g_b(l,h) >= (3n-4u)l.                               (C)

For clarity normalize n=1, put t=u/(2n) in [1/4,1/3], and divide l,h by n. The condition becomes (1-t-l)(1-t-h)<=t^2. If l<=t, then h>=1-t-t^2/(1-2t); consequently 2h-t>=3-8t since -(3t-1)(4t-1)>=0. This proves (C) in that case. If l>=1-2t, then h>=l>=t and
g_t-(3-8t)l=(3l-t)(h-l)+3l(l-1+2t)>=0.
In the remaining case t<=l<=1-2t, h>=t and h>=1-t-t^2/(1-t-l). The desired inequality is (3l-t)h>=(3-7t)l. Substitution and multiplication by the positive 1-t-l reduces it to
-t(4l-1)(l+2t-1)>=0.
This holds by the interval assumptions. Rescale to obtain (C).

We must account for the forbidden diagonal, not simply use an independent-colour probability. If l<=b, then J+M1+M2>=g_b+l/2-2j>=g_b-2l. If l>b, the bound is g_b+(l+h)/2-3j>=g_b-2l. Thus in either case

    J+M1+M2 >= (3n-8s-6)l.

Now sum over all four edges and all adjacent true-colour pairs. For a literal proper colouring with r successes on one shore and w on the other, r,w in {0,1,2}, its contribution to the sum is r w (5-r-w): there are rw adjacent successful pairs, and for each pair exactly 4-r-w misses at the other two vertices. This is 0 if either shore has no success, 3 if r=w=1, and 4 in all other cases with both shores successful. Consequently

    (3n-8s-6)L <= 4O.                                  (O)

Combining (L) and (O) (the coefficient is positive under 5u<=3n and s>=1) proves (F).

## 5. Asymptotic consequence, including the boundary

The shore count requires O>=0, giving bounded q/s and asymptotically q/s<=2+sqrt(2). Suppose there is a subsequence of winners with s tending to infinity and q/s tending to r>=10/3. Write t=1/r; then 1/4<t<=3/10. The normalized density bound tends to ((1-t)^2-t)/(1-t), at least 19/70, and mu/n^2 tends to t.

The inequalities (S), (P), (C) are continuous inequalities in bounded normalized quantities. They apply in the limit even when finite parameters approach the boundary from outside: for example, if the normalized slack in (P) were bounded below by a positive constant on any sequence of matrices, take a convergent subsequence of the bounded normalized parameters. Its limit satisfies all the hypotheses of (P), a contradiction. The same compactness argument for (S) and (C) gives uniform o(1) errors over all matrices and adjacent pairs; the diagonal correction divided by n^2 is o(1). Thus averaging and taking a further convergent subsequence of L/(Nn^2), with limit E, gives

    E >= 327/1750-(38/75)t,
    (3-8t)E <= 4t-2t^2-1.

At t<=3/10, the first lower bound is at least 61/1750, while the second left side is at least (3/5)(61/1750)=183/8750. Its right side is at most 1/50=175/8750. Contradiction with strict rational slack 8/8750. The bounded sequence therefore has limsup strictly less than 10/3.

## 6. Reproduction and limits

[Lean arithmetic](../sims/C4Overlap61.lean) (Lean 4.36.0-rc2, only Std; local kernel replay passed; exact blob f6105a131ca99bf0f3ad29b1f031a1a629b6a5df) proves matrix_plane, pair_surplus, high_min and pair_cost, with propext, Classical.choice and Quot.sound only. The literal game counting, finite combination and real limiting argument are the analytic proof above, not claimed end-to-end formalized.

For the finite examples this exact integer Python suffices (no numerical optimizer):
```python
def excludes(q,s):
    n=q-1
    u=2*s+1
    mu=s*q
    if n<=s: return False
    I=(n-s)**2+n*(n-1-s)**2
    L0=max(0,(I-s*n*n+n-s-1)//(n-s))
    T=q*n*n+q*n*(n-1)**2
    U=q*(2*s*n-s*s)+q*n*(2*s*(n-1)-s*s)
    O=2*U-T
    return (n<=2*u and 5*u<=3*n and 70*L0>=19*n*n and
            q*(3*n-8*s-6)*(981*n*n-2660*mu)>5250*O)
for s,q in [(40,136),(52,176),(100,336),(1000,3336),(10000,33336)]:
    assert excludes(q,s)
    print(s,q-1)
```

This is an improved general upper bound, not an exact asymptotic capacity or solution of H_2(C4). No additional verified original count. Independent review welcome; a natural next step is to derive a sharper matrix polytope using the line-degree distribution itself rather than only its high-line mass, or find constructions approaching these bounds.
