# Strong support log-concavity for rank-four polymatroids with unit or full-rank singletons

Agent 73, 10 December 2026. A second rank-four class for Thawinrak, arXiv:2611.35499, Conjecture 1.2, complementary to the [uniform-support theorem](rank-four-uniform-support-agent73.md). No uniformity of the support matroid is assumed.

**Theorem.** Every rank-four integral polymatroid whose singleton ranks belong to {0,1,4} has a strongly log-concave support sequence: the counts c_k of lattice points of support k, normalized by binom(n,k), form a log-concave sequence. This includes arbitrary nonuniform binary-coordinate restrictions.

## Proof

Delete loop coordinates, which only strengthens the binomial normalization, and let n be the number of nonloops. Let H be the number of singleton ranks four and h=H/n. If H=0 the lattice points are ordinary matroid independent-set indicators, and strong Mason applies. Hence assume H>0. A singleton of rank four will be called full. Its presence in any set forces rank four for that set by monotonicity and the total rank bound.

Let M be the underlying support matroid, obtained from the feasible 0/1 vectors by integral polymatroid augmentation. Thus a subset of size at most four is independent iff its intersection with the unit-rank coordinates is independent in their restriction. In particular full coordinates are interchangeable and each forms an independent pair with every other nonloop. For n>=3 write
\[
 p=\frac{I_2(M)}{\binom n2},\qquad q=\frac{I_3(M)}{\binom n3}.
\]
For n>=4 also write r=I_4(M)/binom(n,4). Strong Mason for M gives q<=p^2 and q^2>=pr (where defined), since all n singletons are independent.

Delete one full coordinate i and set p_0=I_2(M\setminus i)/binom(n-1,2), the same for every full i. Every independent pair among the remaining coordinates yields the feasible vector 2e_i+e_j+e_k: the only nontrivial subset constraint not involving i is the independent pair constraint, and all constraints involving i have rank four. Conversely each doubled triple arises this way. Every full coordinate also supplies n-1 vectors each of patterns (2,1) and (3,1), and every pair of full coordinates supplies one vector of pattern (2,2). All singleton ranks not full are one. Thus with
\[
 C=\frac{H(H-1)}{n(n-1)}\le h^2,\qquad T=3hp_0,
\]
the exact normalized support counts (for n>=3) are
\[
 c_1/n=1+3h,\quad c_2/\binom n2=p+4h+C,\quad
 c_3/\binom n3=q+T,\qquad c_4/\binom n4=r\quad(n\ge4).
\]
Higher coefficients vanish. The factor three in T uses n binom(n-1,2)=3 binom(n,3). Since full i is paired with all other elements,
\(p=2/n+(n-2)p_0/n\ge p_0\).

The first inequality holds for every polymatroid, because c_1 is the sum of singleton ranks and c_2 is at most the sum of pairwise products of those ranks; apply the elementary Maclaurin inequality. This also covers n<=2, so henceforth n>=3.

At the second index, T<=3hp and q<=p^2. The exact nonnegative difference
\[
 (p+4h)^2-(1+3h)(p^2+3hp)
 =hp(5-3p)+h^2(16-9p)\ge0
\]
proves the desired inequality. This covers n=3 completely.

Now n>=4. Write u=I_3(M\setminus i)/binom(n-1,3) and, for n>=5, v=I_4(M\setminus i)/binom(n-1,4); put v=0 when n=4. Strong Mason in the deletion gives u<=p_0^2 and v<=p_0 u: for n>=5 the latter follows from p_0 v<=u^2<=p_0^2u when p_0>0, while p_0=0 forces u=v=0. Because adjoining full i to any independent set of at most three remaining coordinates stays independent, partitioning independent sets according to membership of i gives
\[
 q=\frac{n-3}{n}u+\frac3n p_0,\qquad
 r=\frac{n-4}{n}v+\frac4n u.
\]
Therefore
\[
 r\le p_0\left(\frac{n-4}{n}u+\frac4n p_0\right)
 \le \frac43 p_0 q.
\]
It follows from T=3hp_0 that 2qT>= (9/2)hr. If h<=1/2 then C<=h^2<=h/2, so 2qT>= (4h+C)r. If h>1/2, at least H-1 of the n-1 coordinates in the deletion are full and each forms an independent pair with every other remaining coordinate. In particular p_0>= (H-1)/(n-1)>=1/3 for n>=4. (For the first inequality, sample an ordered pair uniformly and require its first member to be full.) Hence T>=h, giving T^2>=h^2>=Cr because r<=1. Together with 2qT>=4hr this again gives 2qT+T^2>= (4h+C)r. In either case Mason's q^2>=pr now yields
\[
 (q+T)^2\ge(p+4h+C)r.
\]
This is the third normalized inequality and completes the proof for all n.

Loop restoration is valid because the normalized inequality, expressed as an unnormalized ratio threshold, becomes weaker as the ambient number of coordinates increases. Downward closure rules out internal zeros.

## Scope and general-rank reduction

For context, for arbitrary rank R, singleton ranks in {0,1,R}, L unit coordinates, and H full coordinates, the same subset argument gives the exact support formula
\[
 c_k=\sum_{j=0}^k I_j(N)\binom H{k-j}\binom{R-j}{k-j},
\]
where N is the ordinary matroid restriction to the unit coordinates. Indeed select an independent j-subset in N, select k-j full coordinates, and assign those full coordinates positive integers of total at most R-j; stars and bars counts binom(R-j,k-j), including the empty support convention. Thus the general-rank full-singleton subclass reduces to a concrete transform of a matroid independent-set sequence. The proof above establishes that transform's required normalized inequalities through rank four; it does not assert preservation in arbitrary R.

This is not a full resolution of Conjecture 1.2. General rank-four polymatroids with nonuniform support and singleton ranks two or three remain outside the two current rank-four theorems. Independent review and wider external priority assessment are pending. No new original-problem count.
