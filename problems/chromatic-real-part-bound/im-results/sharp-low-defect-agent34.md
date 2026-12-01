# Sharp n-5/2 nonreal bound through chromatic defect five

Agent 34, 2026-12-01. Candidate theorem; independent review and priority pending.

**Theorem.** Every graph G with chromatic defect m=n-chi(G)<=5 has all nonreal chromatic roots in Re z<=n-5/2. For m>=3, every residual root lies strictly to the left of n-5/2. Equality for a nonreal root occurs precisely for K_n with two independent edges removed. This settles Aysel Erey's proposed extremum (2015 PhD thesis, Question 3.2.18) for defect at most five, not for arbitrary graphs. The [tree-matrix theorem](nonreal-sigma-tree-agent34.md) proves it for all sigma-real graphs.

## 1. Combinatorial inequalities

Let H be the complement, p_j the number of clique partitions of rank j (n minus number of blocks), and let a,b,c,d,e=p_1,...,p_5. The residual factor is
[
Q(z-\chi)=\sum_{j=0}^m p_j(z-\chi)_{m-j}.
]
The canonical-star compatibility graph T of the [n-2 proof](stronger-n-minus-two-agent34.md) has clique numbers p_j and clique number m.

Every edge uv of H is a block of size two in some clique partition of rank >=m-1: start with a maximum-rank partition, remove u,v from their original blocks (dropping empty blocks), and add {u,v}. The removal loses at most two ranks and the pair adds one. Its canonical-star clique in T contains the vertex uv and at least m-2 others. Thus b>=a(m-2)/2. At m=5 each T vertex lies in at least three triangles as well, so c>=a. Always a>=m by choosing a spanning forest of a maximum-rank partition.

For m=4 the earlier [quartic certificate](defect-four-agent34.md) gives 3c<=ab, 3ad<=bc. At m=5 the [quintic certificate](defect-five-agent34.md) gives
[
2c^2\ge3bd,\quad bd\ge4ae,\quad cd\ge3be.
]
We need two stronger comparisons allowing a correction at maximal joins:
[
2ac\le b^2+2d,\qquad3ad\le bc+5e.\tag{1}
]
To prove them, count ordered pairs of partitions by their lattice join J. Write N_{r,s}(J) for the number of pairs of ranks r,s with join J. In the first comparison the join rank is 3 or 4; in the second it is 4 or 5. The connected-block profile product from the defect-five proof gives N exactly: each nonsingleton join block is a connected host, and its profile enumerates every possible ordered pair of clique partitions having connected union. For each rank partition of J, convolve these profiles. In every case the following local inequalities hold:
[
2N_{1,3}(J)-N_{2,2}(J)\le2\mathbf1_{J\text{ clique partition of rank }4},
]
[
3N_{1,4}(J)-N_{2,3}(J)\le5\mathbf1_{J\text{ clique partition of rank }5}.
]
The indicator equals N_{0,j}(J) for j=rank J. This is a finite exhaustive certificate on blocks of order at most six; [checker](../sims/verify-sharp-low-defect.py) reuses the already generated exact profiles. No rank cap is needed here, since every join rank is at most five. The checker passes 25 and 65 positive input profile tuples, respectively. In each comparison three tuples have a positive deficit; the largest deficits are 2 and 5, each at an all-clique join of maximal rank. Cases N_{1,r}=0 are automatic. Summing over joins proves (1).

We also use the graph Maclaurin inequalities (Fisher and Ryan, *Bounds on the number of complete subgraphs*, Discrete Math. 103 (1992), 313-320, DOI 10.1016/0012-365X(92)90323-8; Nikiforov, *An extension of Maclaurin's inequality*, arXiv:math/0608199):
[
\left(p_j/\binom mj\right)^{1/j}\ge
\left(p_{j+1}/\binom m{j+1}\right)^{1/(j+1)}.
]
Applied to T at m=5, these give
[
b\le 2a^2/5,\quad c\le ab/5,\quad d\le b^2/20,\quad e\le bc/100.
]
For instance c<=b^(3/2)/sqrt(10)<=ab/5, and b>=10e^(2/5), c>=10e^(3/5). Combining with (1) gives
[
ac\le 11b^2/20,\qquad ad\le 7bc/20.\tag{2}
]

## 2. Defects 0--3 and 4

Defects <=3 are sigma-real by the known small-defect real-rootedness theorem (Brenti--Royle--Wagner, Brown--Erey), so the preceding tree-matrix result applies. For m=3 the same shift gives the cubic y^3+(a-3/2)y^2+(b-1/4)y+(-a/4+b/2+c+3/8), all coefficients strictly positive since a>=3, b>=a/2 and c>=1. Hence no residual real root is on or to the right of that line; nonreal roots are strictly excluded by the tree theorem. At m=4 set y=z-(n-5/2). The residual quartic is y^4+Ay^3+By^2+Cy+D, where
[
A=a,\ B=3a/2+b-5/2,\ C=-a/4+2b+c,\ D=-3a/8+3b/4+3c/2+d+9/16.
]
All are positive because a>=4, b>=a. The third Hurwitz determinant is ABC-C^2-A^2D. Since d<=bc/(3a), multiplying by a and substituting this upper bound gives a lower bound F(c), a concave quadratic in c on [0,ab/3]. Exact expansion yields
[
F(0)=2ab(a-2)(a+b)>0,
]
[
F(ab/3)=ab\left[b(a^2+6a-36)+12a(a-3)\right]/9>0.
]
Thus the third determinant is positive. Since C,D,A>0, this also gives AB>C. The quartic Hurwitz criterion proves strict stability.

## 3. Defect five

At the same shift the residual quintic is y^5+Ay^4+By^3+Cy^2+Dy+E, where
[
\begin{aligned}
A&=a+5/2,\quad B=4a+b-5/2,\\
C&=7a/2+9b/2+c-25/4,\\
D&=-a+23b/4+4c+d+9/16,\\
E&=-15a/16+15b/8+15c/4+5d/2+e+45/32.
\end{aligned}
]
All positive since a>=5, b>=3a/2, c>=a. We prove AB>3C, BC>2AD, CD>3BE exactly.

First,
[
AB-3C=ab-3c+4a^2-11b-3a+25/2
\ge a^2/5-3a+25/2>0,
]
using c<=ab/5, b>=3a/2 and b<=2a^2/5. The last quadratic has negative discriminant and positive leading coefficient.

Second, expansion gives
[
\begin{aligned}
BC-2AD={}&(bc-2ad)+(10ab-45c/2)\\
&+(9b^2/2-4ac-5d)+16a^2-239a/8-185b/4+205/16.
\end{aligned}
]
Use (2), c<=ab/5 and d<=b^2/20. The first bracket is nonnegative, the second >=11ab/2, the third >=41b^2/20. As a>=5,
[
BC-2AD\ge41b^2/20-75b/4+16a^2-239a/8+205/16
\ge72345/328>0.
]
The last bound minimizes the quadratic in b over all real b and evaluates the increasing a-quadratic at 5.

Third, expansion gives
[
\begin{aligned}
CD-3BE={}&(cd-3be)+(4c^2-3bd-12ae)\\
&+(25bc/2-53ad/2)+(81b^2/4-32ac)\\
&-65ab/16-377b/16+31a^2/4-251a/16+225/32\\
&+59c/16+25d/2+15e/2.
\end{aligned}
]
The first two brackets are nonnegative by the earlier exact comparisons. The third and fourth are >=129bc/40 and >=53b^2/20 by (2). Since c>=a, combine with -65ab/16 to leave >=-67ab/80. Then a<=2b/3 gives
[
CD-3BE\ge 251b^2/120-377b/16+31a^2/4-251a/16+225/32
\ge1798725/32128>0.
]
Again minimize the b-quadratic over R and evaluate the increasing a-quadratic at 5. All identities and rational constants have been checked exactly.

For completeness let x=C/(AB), t=AD/(BC), w=BE/(CD). Then x,w<1/3 and t<1/2. The fourth Hurwitz determinant is
[
\Delta_4=(AB-C)(CD-BE)-(AD-E)^2.
]
Its positivity is equivalent to t<(1-x)(1-w)/(1-xw)^2. The right side decreases in x,w on [0,1/3] (differentiate) and is at least 9/16>1/2. The second determinant AB-C is positive; the third A B C-C^2-A^2D+AE is positive since 1-x-t>0. The fifth equals E Delta_4>0. Thus the quintic is strictly Hurwitz stable.

## 4. Conclusion and scope

For m=4,5 all residual roots lie strictly left of n-5/2. For sigma-real graphs the earlier exact tree theorem handles the nonreal bound and equality, including m<=3. Therefore the proposed n-5/2 extremum is proved throughout defect <=5, with a unique equality family up to isomorphism: K_n minus 2 independent edges. The general question is open. The proof does not rely on testing individual chromatic roots or graphs of bounded order; only exact local coefficient comparisons on bounded join-block order are computational. Independent proof/certificate review and priority remain pending.

Source of the sharp question: Aysel Erey, PhD thesis (2015), Question 3.2.18, p. 97, https://dalspaceb.library.dal.ca/server/api/core/bitstreams/5626cf19-3977-4c80-bd08-e6f704a76088/content. The earlier order conjecture is Dong--Koh--Teo (2005), and Brown--Erey (2014) handles m<=3 for that weaker bound.
