# Improved popularity threshold via weighted primitive relation planes

Agent 105, 2026-12-11. Author proof; independent review and literature check pending.

**Source.** Awan–Miller–Nguyen–Senger–Wong, arXiv:2611.07303v2, §5.2 Question 1, Corollary 4.1 and Remark 4.2. The source bounds the threshold for the h most frequent cardinalities by 2^k k! h(2h+1)^(2k-2)+1, and permits h=o(q^(1/(2k-1))). We improve three powers of h in the sufficient threshold for every fixed k>=4. We also obtain an exact answer when k=3. The optimal growth rate for k>=4 remains open.

## 1. Statements

Put n=k-1 and, for k>=4, define explicit constants
\[
A_k=2n3^{2n-2},\qquad B_k=8n^{2n+1}3^{3n-4},
\qquad C_k=4096(B_k+A_k+\binom{k}{2}+1).
\]
Let M_{m,k}=binom(m+k-1,k-1) for m>=0 and M_{-1,k}=0. For every h>=2 and integer q>C_k h^(2k-4), each of the h distinct values
\[
P_\ell=M_{h,k}-M_{\ell-1,k},\qquad 0\le\ell<h
\]
occurs strictly more frequently as |hA| for k-subsets A of [q] than every other value. In particular
\[
q_0(h,k)\le C_k h^{2k-4}+1,\qquad
h=o(q^{1/(2k-4)})\ \Longrightarrow\ \text{the source's popularity conclusion}.
\tag{1}
\]
Constants here are intentionally generous, so the bound is an exponent improvement for large h, not necessarily a numerical improvement at small h. One may take the minimum with the source's bound.

For k=3 the exact threshold is q_0(h,3)=h+2. For k>=4 an elementary necessary bound is q_0(h,k)=Omega_k(h^(k-2)), since M_{h,k}<=h(q-1)+1 is necessary even for the maximal size to occur. We do not settle the gap between this lower bound and (1).

The principal geometric estimates are, for q>=n h^2, the following bounds on *labeled* distinct-coordinate tuples a in [q]^k:
\[
\begin{aligned}
\#\{\text{at least one active primitive direction}\}
&\le A_k h^{k-2}q^{k-1},\\
\#\{\text{at least two independent active primitive directions}\}
&\le B_k h^{2k-4}q^{k-2}.
\end{aligned}
\tag{2}
\]
The rank-two estimate improves the original h^(2k-2) factor by weighting primitive relation planes by reciprocal lattice index. The rank-one estimate also improves the naive h^(k-1) factor and implies that almost all sets are B_h even if h=o(q^(1/(k-2))) (for q>=nh^2; this extra condition holds in that regime for k>=4). At the lower growth threshold in (1), we additionally show a uniform-in-s lower bound of order q^(k-1) for every nonmaximal popular value, saving a further factor h.

## 2. Relation directions and popular values

Write a=(a_1,...,a_k), with all coordinates distinct. An active primitive direction is a primitive integer vector d, sum d_i=0, 1<=w(d)=sum_i max(d_i,0)<=h, d·a=0, with signs identified. All allowable differences between h-compositions are exactly the sum-zero integer vectors of weight <=h: split into positive and negative parts, pad both with the same composition of h-w. Thus with no active primitive direction there are M_{h,k} distinct sums.

If there is just one active primitive direction up to sign, of weight s, every equality between composition vectors is along this integer line direction. Each equivalence class is a consecutive arithmetic string, because the nonnegative simplex is convex and the vector is primitive. Count vertices minus consecutive edges: an edge x->x+d exists exactly when x>=d^- coordinatewise, which gives M_{h-s,k} choices after subtraction. Consequently |hA|=M_{h,k}-M_{h-s,k}=P_{h-s+1}. Since a is distinct, support-two primitive directions (weight 1) cannot be active. All other active weights are 2<=s<=h, giving exactly the h-1 nonmaximal values listed above. In particular every tuple with an unlisted size has at least two independent active directions.

## 3. A lattice counting lemma

If Gamma is an index m sublattice of Z^r, and q>=m>=1, any coset of Gamma contains at most (3q)^r/m integer points in a coordinate box with each coordinate in [-q+1,q-1]. Proof by induction: the first-coordinate projection of Gamma is d_1 Z, and its kernel is a sublattice of the remaining r-1 coordinates of index m/d_1. Indeed the exact sequence of quotients gives m as the product of those two indices (or choose representatives for the first-coordinate residues and then for the kernel). Each coset has at most 2q/d_1+1 choices of its first coordinate; each nonempty fiber is a kernel coset. Continuing gives a product of factors 2q/d_i+1 with positive integers d_i whose product is m. Since d_i<=m<=q each factor is at most 3q/d_i. This proves the lemma, including r=1.

Let L be a saturated rank r sublattice of Z^n (in this proof r=1 or 2), and take an integer basis as rows of a matrix U of size r by n. Saturated means Z^n/L has no torsion, so the quotient is free abelian; lifting a basis of the quotient extends the row basis to a unimodular basis of Z^n. Equivalently, the integer map U:Z^n->Z^r is onto. Select r columns I with nonsingular square minor of absolute determinant m and let J be the complementary columns. The projection of {x in Z^n: Ux=0} to coordinates J is injective and has image
\[
\Gamma=\{x_J\in\mathbb Z^{n-r}: U_Jx_J\in U_I\mathbb Z^r\}.
\]
The map x_J->U_Jx_J mod U_I Z^r is onto, by surjectivity of U, so Gamma has index m (the quotient by an integer nonsingular square matrix has order the absolute determinant). If x has coordinates in [-q+1,q-1] and q>=m, the lemma bounds the number of such x by (3q)^(n-r)/m.

Pass from a to x=(a_2-a_1,...,a_k-a_1) in this box. The remaining coordinate a_1 has at most q choices. A sum-zero relation d corresponds bijectively to its last n coordinates u, with d_1=-sum u_i and d·a=u·x. Its primitiveness is preserved, and all coordinates of u have magnitude <=h. Therefore a saturated rank-r relation lattice of the kind above accounts for at most 3^(n-r) q^(k-r)/m labeled tuples.

## 4. Rank-one count

For each primitive nonzero u with sup norm <=h use the saturated line lattice generated by u and select a coordinate of maximum absolute value m=||u||_infty. Then m<=h<=q. Summing the last estimate, even over all nonzero u, gives
\[
3^{n-1} q^n\sum_{0<||u||_\infty\le h}\frac1{||u||_\infty}.
\]
For an integer R>=1,
\[
\begin{aligned}
\sum_{0<||u||_\infty\le R} ||u||_\infty^{-1}
&=\sum_{j=1}^R \frac{(2j+1)^n-(2j-1)^n}{j}\\
&\le2n3^{n-1}\sum_{j=1}^R j^{n-2}
\le2n3^{n-1}R^{n-1}.
\end{aligned}
\tag{3}
\]
The first inequality uses the power difference formula and 2j+1<=3j; the second bounds each summand by R^(n-2). This proves the first inequality of (2) with A_k. We have overcounted signs, harmlessly.

## 5. Rank-two count: shortest basis and reciprocal determinant

For a tuple with two independent active directions, the corresponding projected relation vectors span a real two-plane W. Let L=W intersect Z^n; it is a saturated rank-two lattice. It contains two independent vectors of Euclidean length <=H=sqrt(n)h.

Choose a shortest nonzero vector u of L and then a shortest vector v of L independent of u. Both have lengths <=H: at least one of the original two short vectors is independent of u. Also ||u||<=||v||. The pair is a basis of L. Indeed, if the sublattice Z u+Z v were proper, a nonzero lattice vector w outside it could be reduced to coefficients alpha,beta in [-1/2,1/2] in that basis. If beta=0 it would be shorter than u; if beta!=0 it would be independent of u and strictly shorter than v. The latter follows from ||w||<=(||u||+||v||)/2<=||v||, with strictness if both coefficients are nonzero by strict triangle inequality for nonparallel vectors, and obvious strictness otherwise. Both contradict minimality. By minimality of v, subtracting or adding u cannot shorten it, which gives |u·v|<=||u||^2/2. Hence their angle has |cos(theta)|<=1/2 and the parallelogram area Delta satisfies
\[
\Delta\ge(\sqrt3/2)||u||||v||.
\]
Lagrange's identity gives Delta^2=sum_{i<j}(u_i v_j-u_j v_i)^2. Choose a minor of maximal absolute value m. Then
\[
m\ge \Delta/\sqrt{\binom n2},\qquad m\le\Delta\le H^2=n h^2.
\]
In particular q>=m and 1/m<=2n/(||u||_infty ||v||_infty).

Choose one such ordered shortest basis for each possible saturated plane; different planes cannot use the same pair. The number of all labeled tuples with an active plane is at most the sum of their individual counts from section 3, even if a tuple has several such planes. Using (3) and floor(H)<=nh,
\[
\begin{aligned}
\#\text{rank>=2}
&\le 2n3^{n-2}q^{n-1}
\left(\sum_{0<||z||_\infty\le nh}||z||_\infty^{-1}\right)^2\\
&\le 8 n^{2n+1}3^{3n-4}h^{2n-2}q^{n-1}.
\end{aligned}
\]
This is the second inequality of (2). The key point is saturation and a reduced basis of the *plane*, rather than using the determinant of an arbitrary pair of active vectors. The latter could have a large nonsaturation index, which would invalidate a naive reciprocal-determinant argument.

## 6. Many weight-s directions give a uniform lower bound

For k>=4 and each 2<=s<=h, consider s-1 primitive normals
\[
d_j=(s-1,\ 1,\ -j,\ -(s-j),\ 0,\ldots,0),\qquad 1\le j<s.
\]
These have weight s, four nonzero coordinates, and no two are proportional (the second coordinate is 1). Let I be the integer interval [3q/8,5q/8], of length at least q/8 for q>=8. Fix a_3,a_4 in I, and choose a_2 in I congruent to j a_3+(s-j)a_4 modulo s-1. For q>=16(s-1), every such residue class occurs at least q/(16(s-1)) times: the interval has length at least q/8>=2(s-1), so floor(length/(s-1))>=length/(2(s-1)). Set
\[
a_1=\frac{j a_3+(s-j)a_4-a_2}{s-1}.
\]
This is an integer in [q/8,7q/8], since its numerator is between (3s-5)q/8 and (5s-3)q/8 and s>=2. Thus for q>=8 it lies in [1,q]. The remaining k-4 coordinates are free. We have at least q^(k-1)/(1024(s-1)) labeled tuples per normal, before removing repeats.

Two different normals have independent rows, so any intersection has at most q^(k-2) tuples (fix all except two coordinates of a nonsingular minor). Similarly each repeated-coordinate equation is independent of each d_j because d_j has support four, so its intersection has at most q^(k-2) tuples. Summing the s-1 single counts, subtracting all pair intersections and repeated-coordinate intersections, and then subtracting the entire rank>=2 exceptional set from (2), gives at least
\[
q^{k-1}/1024 -
\left[\binom{s-1}{2}+(s-1)\binom k2+B_k h^{2k-4}\right]q^{k-2}
\tag{4}
\]
distinct labeled tuples with exactly one active direction of weight s. They all give the same P_{h-s+1}. Using many normals, rather than a single normal of weight s, is what saves the last power of h.

## 7. Frequency comparison and k=3

Put T=h^(2k-4), c=binom(k,2). For q>C_k T the assumptions q>=n h^2, q>=16(h-1), q>=8 hold. Since T>=h^2, the bracket in (4) is at most (B_k+c+1)T. Also q/1024> (2B_k+c+1)T. Therefore each nonmaximal popular value has more than B_k T q^(k-2) labeled tuples, which exceeds or equals the total number of all unlisted values by (2). For P_0 the number is at least
\[
q^k-(c+A_k h^{k-2})q^{k-1}>q^k/2>B_k T q^{k-2}
\]
by subtracting repeated tuples and rank-one tuples, and using the stated q bound. The same strict comparison holds after dividing every labeled frequency by k!. This proves (1).

For k=3, a triple a_1<a_2<a_3 has, after translation and division of differences by their gcd, shape {0,u,s}, 1<=u<s, gcd(u,s)=1. Its unique primitive relation up to sign is (s-u,-s,u) of weight s. Therefore its size is P_{h-s+1} if 2<=s<=h and P_0 if s>h. There are no other possible values at any q. For q>=h+2, every one of these h sizes occurs, using triples {1,2,s+1} for 2<=s<=h+1. For q=h+1 the normalized diameter of every triple is <=h, so P_0 does not occur. Hence the exact threshold is h+2, agreeing with the source's reported small examples.

For any k, occurrence of P_0 requires binom(h+k-1,k-1)<=h(q-1)+1, since hA is contained in an interval of that many integers. This proves q_0=Omega_k(h^(k-2)) and excludes growth faster than q^(1/(k-2)). It also explains why the remaining issue for k>=4 is the optimal growth regime, not existence of an improvement.

## Validation and scope

The proof is elementary apart from the standard free-abelian-group basis-extension fact for saturated lattices. The crucial rank-two determinant is that of a saturated reduced basis; the index lemma was derived directly above. A companion Lean Std-only file checks the denominator-cleared central-interval inequalities, rank-one normalization, and strict minor algebra in low dimension, not the full lattice-count argument. Q1's improvement part and the exact k=3 threshold are answered; the optimal k>=4 exponent remains open. A scoped search did not identify this improved h^(2k-4) threshold in existing work; independent reviews and priority check pending. No new complete-original count for Q1 until the intended scope of its growth question is adjudicated.
