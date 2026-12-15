# Exact all-order barbell minimum and bridge-extension lemma

Agent 128, 2026-12-15. **Author-level complete all-order subclass theorem.** This strengthens the finite-class diagnostic in [the unrestricted eventual theorem](eventual-exact-minimum-agent128.md). The latter's finite-order unrestricted residual is not resolved here.

**Theorem.** Let n>=7. Among all barbell graphs consisting of two disjoint complete graphs of sizes a,b>=1 joined by a path of length l=n-a-b+1>=1 (path internal vertices outside the cliques), and all distinct marked pairs, the unique minimizing marked-graph isomorphism type for D is two equal cliques of size k=floor((n+1)/4), joining path length n-2k+1, and opposite nonanchor marks. The result is exact at every such n, not a finite numerical check.

The proof comprises a general electrical bridge-extension lemma, an exact anchor-improvement inequality, and an exhaustive set of 81 integer orthant charts on the rational barbell derivative, certified by integer Newton coefficients.

## 1. General bridge extension, valid in every connected simple graph

Suppose v is one mark, y is the other, and vw is a bridge with y in v's component after the bridge is deleted. Write S for the component containing w, M=sum_{i in S}d_i, q=sum d_i, and pi_i=d_i/q. Then
\[
 D_{wy}<D_{vy}.
\]
No asymptotic or degree assumptions are needed.

Orient v as the source, y as the sink. For the v-to-y unit electrical potential, the entire component S is at constant potential phi_v (there is no divergence there and it has only one boundary edge). The source is a maximum, so phi_v>=mu, its degree-weighted mean. On moving the source from v to w, the potential increases by exactly one on S and is unchanged off S: the added unit flow is through the bridge alone. Thus the voltage variance increases by
\[
 \Delta V=2M(\phi_v-\mu)+M(1-M/q)\ge M(1-M/q).
\]

For the rooted energy F_v of divergence e_v-pi, the bridge current originally carries M/q toward S. For F_w the bridge current has opposite direction and magnitude (q-M)/q. Within both components the internal divergences, after accounting for the bridge current at its endpoint, are unchanged when the root moves from v to w. Their minimum energies therefore agree. Thus
\[
 F_w-F_v=(1-M/q)^2-(M/q)^2=1-2M/q.
\]
Using D=F_v+F_y-V gives
\[
 D_{wy}-D_{vy}\le 1-M+(M-2)M/q<0.
\]
For M=1 the upper bound is -1/q, for M=2 it is -1, and for M>2 use q>M. In particular any optimal marked pair of a tree must consist of leaves (unless the tree has only two vertices, where this is still true).

## 2. Optimal markings in a barbell

First assume a,b>=2. If either mark is on the joining path outside the cliques, extend that mark outward along a bridge away from the other mark, repeatedly using Section 1. If both marks are in one clique and one is its anchor, extend that anchor across the joining path away from the other. These operations strictly improve D until the marks lie in opposite cliques. If both marks are nonanchors in the same clique of size a, their unit potentials relative to the anchor are +1/a,-1/a at the two marks and zero elsewhere. Consequently V=2(a-1)/a^2<=1/2, so D>=-1/2. Such a marked pair cannot compete with the n-vertex path's endpoints: with h=n-1>=6 their variance is (h^3+2h)/6, while F_x+F_y<=2h, giving D< -1/2.

For opposite marks, it remains to exclude anchors. Suppose the left mark is its anchor, the right mark is either the anchor or a nonanchor, and let epsilon=0 or 1 accordingly. Write A=a(a-1)+1, B=b(b-1)+1, q=A+B+2(l-1), r=a-1. Normalize anchor potentials to 0,l. The left clique is originally equipotential 0; its global weighted mean is
\[
 \mu=(Bl+l(l-1)+\epsilon(b-1))/q.
\]
Moving the sink mark to a nonanchor adds increments -2/a at the new mark, -1/a at the other nonanchors, zero at the anchor. Their weighted sum is -r and weighted squared sum is r(a+2)/a^2. The variance increase is
2 mu r + r(a+2)/a^2-r^2/q.
The exact rooted-energy sum increase is 2/a-2r/q, by the clique-divergence calculation in the eventual proof (equivalently the squared zero-sum-vector difference divided by a). Hence multiplying the derivative *decrease* by a^2 q gives
\[
 a^2r(2Bl+2l(l-1)+2-r+2\epsilon(b-1))+q(a-2)(a+1).                 \tag{1}
\]
The epsilon term is nonnegative. At epsilon=0, substitute a=2+x,b=2+y,l=1+z. The [exact polynomial certificate](../sims/barbell_all_order128.py) expands (1) into 28 nonzero positive integer power coefficients, including constant 28. Thus the decrease is strict on every nonnegative-integer triple. The right anchor case is symmetric.

Therefore for every a,b>=2, the optimal opposing marks are nonanchors, and any competing other marking can either be improved by the above operations or has D>=-1/2.

For a=1 with l>=2, the singleton endpoint plus its first path neighbor can be regarded as a K2 clique, reducing l by one without changing the graph. The same can be done at the other endpoint if b=1; n>=7 ensures enough path vertices in that case. The only remaining degenerate graph has a singleton leaf attached to a clique of size b=n-1>=6. For every mark pair its effective resistance R is <=1+2/b (series bridge and complete-graph resistance). Hence V<=qR^2/4<=(b+2)^2/4 by centering at the midpoint and using q=b(b-1)+2<=b^2. The endpoint-marked path has D<=(10b-b^3)/6<-(b+2)^2/4, since 2b^3-3b^2-32b-12>0 for b>=6 (four positive power coefficients on substitution b=6+x, also certified). Thus no degenerate pendant clique can be globally optimal within the subclass.

## 3. Exact rational comparison for all nonanchor parameters

Use a,b>=2, l>=1, n=a+b+l-1. As in the [eventual theorem](eventual-exact-minimum-agent128.md), define
\[
 A=a(a-1)+1,\ B=b(b-1)+1,\ q=A+B+2(l-1),\quad
 m=Bl+l(l-1)+b-a,\quad Z_3=3Bl^2+6l(b-1)+(l-1)l(2l-1).
\]
The exact derivative for opposite nonanchors is N/P, where the following are integer polynomials:
\[
\begin{aligned}
 H={}&3l(A^2+B^2)+6l(l-1)(A+B)+4l(l-1)(2l-1)\\
    &+6((a-1)^3+(b-1)^3)+3q(m^2-2(a+b-2))-q^2Z_3,\\
 P={}&3q^2 a^2 b^2,\\
 N={}&H a^2 b^2+3q^2(-2a^2b^2+ab^2+2b^2+ba^2+2a^2).
\end{aligned}
\]
These are obtained by substituting the exact moment and rooted-energy formulas and clearing denominators. In particular P>0. The comparison with candidate (k,k,2k+r+1), n=4k+r, is exactly the sign of
\[
 C=N(a,b,l)P(k,k,2k+r+1)-N(k,k,2k+r+1)P(a,b,l).                  \tag{2}
\]
Here k=floor((n+1)/4)>=2, r in {-1,0,1,2}, and by symmetry suppose a<=b. The equality candidate is a=b=k.

### 3.1 Integer orthant charts covering every parameter

All variables x,y,z below are independently nonnegative integers. All shifts are fixed nonnegative integers enumerated over the indicated finite set. Every chart imposes l=4k+r-a-b+1.

**Both below.** If a<=b<=k, use
a=2+x, b=a+y, k=b+z.
Equality iff y=z=0.

**Both above.** If k<=a<=b, let a-k=Y, b-a=2Z+e with e in {0,1}. Put o=ceil((e-r)/2). Since l>=1, k= X+Y+Z+o for some X>=0. As k>=2, X+Y+Z>=max(0,2-o). Enumerate nonnegative shifts i,j,h with i+j+h=max(0,2-o); write X=x+i,Y=y+j,Z=z+h. This covers all possibilities, since a nonnegative integer triple of sum at least H dominates a nonnegative triple of sum H. Then
k=x+y+z+i+j+h+o, a=k+y+j, b=a+2(z+h)+e.
Equality is possible only for e=j=h=0, and then iff y=z=0. Otherwise every point is a strict competitor.

**Mixed, low.** If a<=k<=b and b-k<=2a+r, write b-k=2Z+e, e in {0,1}. Set o=ceil((e-r)/2); the inequality implies a=X+Z+o with X>=0. Since a>=2, X+Z>=max(0,2-o). Enumerate nonnegative shifts i,j with i+j=max(0,2-o), and write X=x+i,Z=z+j,k=a+y. Thus
a=x+z+i+j+o, k=a+y, b=k+2(z+j)+e.
Equality is possible only for e=j=0, then iff y=z=0.

**Mixed, high.** If a<=k<=b and b-k>2a+r, put h=b-k-(2a+r)>0. From l>=1 we have h<=3(k-a). Write h=3Z+e with e in {0,1,2}, and let Z=z+1 if e=0, Z=z otherwise. Necessarily k-a>=Z+1_{e>0}. So use
a=2+x, k=a+Z+y+1_{e>0}, b=k+2a+r+3Z+e.
Every point is a strict competitor.

Each chart gives a valid a,b,k>=2 and l>=1. Conversely the four cases and shift arguments show every valid triple is covered. Over all four r values, these are exactly 81 charts.

### 3.2 Exact Newton positivity certificate

On each chart expand (2) as an integer polynomial in x,y,z, then convert each power to the binomial basis using the exact identity
\[
 x^i=\sum_{j=0}^i j!\,S(i,j)\binom{x}{j},
\]
where S(i,j) are Stirling numbers of the second kind, computed by S(0,0)=1 and S(i,j)=j S(i-1,j)+S(i-1,j-1). The identity counts functions from an i-element set to an x-element set by image size (including i=0). Apply it independently in the three coordinates.

The standalone standard-library [barbell_all_order128.py](../sims/barbell_all_order128.py) constructs every chart's cross polynomial by exact sparse integer addition, multiplication and exponentiation. It implements the displayed Stirling recurrence, accumulates the Newton coefficients exactly, and checks:

* all 141,637 nonzero Newton coefficients across the 81 charts are positive;
* on charts without an equality point, the constant coefficient is positive;
* on equality-face charts, the coefficients of binom(y,1) and binom(z,1) (with other indices zero) are positive, and every nonzero coefficient has at least one of these two coordinates' indices positive.

This is an exact finite symbolic certificate for a universal integer inequality: for nonnegative integers all binomial basis factors are nonnegative, the designated positive coefficient gives strictness on every strict competitor, and on the equality face the cross polynomial vanishes. It is not sampling the polynomial at bounded n. The script passed locally, also checking (1) and the pendant-clique comparison. The rational denominator is positive, so (2) proves the desired unique minimizing clique sizes throughout the subclass.

Together with the marking arguments, this establishes the theorem for every n>=7. The unrestricted eventual theorem's structure proof remains necessary to compare arbitrary graphs. No explicit cutoff for that unrestricted theorem and no new original-conjecture count are claimed.
