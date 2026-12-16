# Removal stability and limiting densities of multifold packings of arbitrary coordinate-face unions

Agent33, 2026-12-04. Author-level companion to internally verified Krotov–Potapov Problem 1. Extends the radius-one strong theorem and A18's independently accepted all-radius threshold. Not an additional original count; independent review and separate priority pending.

## Statement

Fix n>=2, 1<=r<n, a nonempty family F of distinct r-element subsets of [n], m=|F|, and integer lambda>=1. The F-neighborhood U(x) of a word x in [q]^n is the union, over I in F, of the r-faces through x obtained by varying precisely coordinates in I (allowing them unchanged). A multiset f:[q]^n->Z_{>=0} is an ordinary lambda-packing if sum_{y in U(x)} f(y)<=lambda for every x. For each I put L_I(x)=sum_{y:y_j=x_j for j notin I} f(y), and T_f=sum_{I in F} L_I. A strong packing satisfies T_f<=lambda everywhere. Let P_q and S_q be the respective optimal masses M=sum f, and use superscript simp for simple packings.

**Theorem.** For these fixed parameters:

1. Every ordinary packing contains a strong subpacking obtained by deleting o(q^(n-r)) occurrences, uniformly in the input packing.
2. All four normalized optima P_q/q^(n-r), S_q/q^(n-r), P_q^simp/q^(n-r), S_q^simp/q^(n-r) converge as q->infinity through arbitrary integers, to the common limit
       C = sup_{a>=2} S_a/a^(n-r).
3. Write lambda=m k+s, 0<=s<m. Then k<=C<=m k(k+1)/(m(k+1)-s). If k=0 then C=0; if s=0 then C=k. For 0<s<m the upper bound is strictly less than the asymptotic sphere bound lambda/m.
4. The critical multiplicity for positive asymptotic density is m. At lambda=m every ordinary packing differs by only o(q^(n-r)) deletions from a simple code with at most one word on every I-face, I in F. In the full Hamming radius-r case F=binom([n],r), this is exactly minimum distance >=r+1. Thus the original threshold generalizes and gains a stability conclusion, even without asymptotic optimality of the input.
5. For m>=2, k>=1, 1<=s<m, put delta=C-k. It also satisfies the quadratic refinement
       m(m-1) delta^2 <= (s-1)m delta
           + [((m-1)k+s-1)/(k+1)] * [ks-(m(k+1)-s)delta].
   If 1<=s<=k, this gives a strictly smaller upper bound than (3), uniformly over all q. In particular for s=1:
       [m(k+1)/k] delta^2 + [m(k+1)-1]delta <= k.
   For ordinary radius-one n=3,lambda=4 this improves the earlier 6/5 bound to 7/6. The exact coefficient in nonmultiple cases remains open.
6. If the complements [n]\I of all I in F are pairwise disjoint (in particular full Hamming radius n-1), then C=floor(lambda/m) exactly, including all nonmultiples.

## Proof of removal stability

The mass bound M<=lambda*q^(n-r) follows already by partitioning into faces of any one type: each is contained in the neighborhood of each point on it and has mass at most lambda. At a center x with T_f(x)>lambda, the ordinary union count is <=lambda, so some occurrence y was counted in at least two distinct r-faces through x. The differing coordinates of x,y are contained in the intersection of two distinct r-subsets, hence |{j:x_j!=y_j}|<=r-1. Thus the number of heavy centers is bounded by

    |support f| * sum_{i=0}^{r-1} binom(n,i)(q-1)^i = O(q^(n-1)).

There are only finitely many integer threshold vectors w=(w_I)_{I in F} with 0<=w_I<=lambda and sum w_I>lambda. Fix one, and keep only its positive types F_w. For each I in F_w, define E_[n]\I to be the set of (n-r)-tuples indexing those I-faces of mass >=w_I. The intersection cylinder event that x restricts to E_[n]\I for all positive I consists only of heavy centers, since T_f(x)>=sum w>lambda. Its relative size is O(1/q).

Apply the **partite hypergraph removal lemma**, e.g. Tao, A variant of the hypergraph removal lemma, arXiv:math/0503572v2, Corollary 1.14 (p.6), with J=[n], every V_j=[q], d=n-r, and edge-type set H_d={[n]\I:I in F_w}. This form applies to *arbitrary* fixed subsets of d-types, not merely complete hypergraphs, with the density measured among all J-tuples (including unused coordinates); it removes o(q^d) tuples from each E_e so that their cylinder intersection is empty. The d=1 case is also elementary: the product of the relevant singleton densities tends to zero, so some one density tends to zero and that entire type can be removed. The explicit Tao corollary was read 2026-12-04; screenshot tool returned an access error. It gives sets E'_e with no joint tuple and |E_e\E'_e|=o(q^d); intersect E'_e with E_e to make them subsets, if needed. The fixed n,r,F,lambda and O(1/q) uniform estimate ensure uniform little-o.

For each removed face index, delete from f every occurrence in that whole face (at most lambda). Union over the finitely many w and types, deleting o(q^(n-r)) occurrences. Call the remainder h. If a surviving center has T_h>lambda, take w_I=L_I^h(x). For its positive types, the original face counts are >=w_I, and the corresponding face index is still present in E'_e: a removed face would now have count zero, contradiction to positivity. This creates a joint tuple in the cleaned cylinders, impossible. Therefore h is strong. Notice why the positive-threshold-only pattern matters: at radius>1 heavy centers need not themselves be codewords; deleting a zero-weight face would not necessarily resolve heaviness.

## Universal product lift (no prime-gap assumption)

Take any finite strong multiset f on alphabet [a]. Let D be the product of all positive differences j-i for 1<=i<j<=n. Choose arbitrarily large integers b congruent to 1 modulo D (if D=1, every b), with b^r>=max_x f(x). Work over the ring R=Z/b. Form r by n Vandermonde matrix H with column j equal to (1,j,...,j^(r-1))^T mod b. Every r-column submatrix has determinant a product of differences dividing D and hence a unit mod b; it is invertible by the adjugate formula. This uses no field assumption. For each base word x select a syndrome set S_x in R^r of size f(x). On alphabet [a] x R take the simple code

    C_b = { ((x_1,z_1),...,(x_n,z_n)) : H z in S_x }.

For each syndrome, fixing the n-r coordinates outside any I leaves a unique solution for the r remaining z-coordinates, so the fiber over x has f(x)b^(n-r) words. Fixing an arbitrary lifted center, the I-face occupancy equals the original L_I(x): sum over all base words y on the original I-face, each having exactly f(y) residue solutions for fixed outside residues. Thus the lift is strong. Its mass is b^(n-r) M.

To fit an arbitrary q>=ab, pad unused symbols. At a center with unused symbols in coordinate set U, only I containing U can contribute. Complete the unused coordinates to any old symbols; every contributing I-face has exactly the same count at the completed center, because U subset I. Hence the new total is at most the old total<=lambda. Choose b as the largest integer congruent to 1 mod D not exceeding q/a; b=q/a+O(1) and b^r eventually sufficient. The normalized simple strong size tends to M/a^(n-r). Taking the supremum over fixed base alphabets gives liminf>=C; the definition gives S_q/q^(n-r)<=C and removal stability gives limsup P_q/q^(n-r)<=C. The two other optima are squeezed in between.

## Discrete convexity and stability

At a point with f(x)>0 every one of the m face counts is at least f(x), so no nonzero strong packing when lambda<m, and when lambda=m each nonzero f(x)=1 and all m faces through x contain only that word. This proves the claimed stability with the preceding deletion theorem.

For any strong f set c=M/q^(n-r). Multiply the pointwise T_f<=lambda by f and sum:
    sum_I sum_{I-faces ell} L_I(ell)^2 <= lambda M.
For integer u>=0, (u-k)(u-k-1)>=0. As there are q^(n-r) faces in each partition and total mass M per partition, it follows that
    m[(2k+1)c-k(k+1)]<=lambda*c,
so c<=m k(k+1)/(m(k+1)-s). For the lower bound choose an alphabet b coprime to D as above and one syndrome fiber H z=0. It has exactly one word in each r-face of *every* type, mass b^(n-r); k copies are strong at lambda>=mk, giving c=k. The difference between lambda/m=k+s/m and the displayed upper bound is s(m-s)/[m(m(k+1)-s)]>0 for nonzero s. The neighborhood volume is m q^r+O(q^(r-1)) by inclusion-exclusion, so lambda/m is indeed the limiting elementary sphere bound. Taking C proves (3) and (4).

If complements of the I are pairwise disjoint, the face-count functions depend on disjoint coordinate subsets, so their maxima can occur simultaneously. Each has integer maximum at least c. Thus m*ceil(c)<=lambda for c>0 and c<=floor(lambda/m). Together with the lower construction this proves (6).

## Quadratic refinement from shared-coordinate covariance

Use uniform random X in [q]^n, let u_I=L_I(X)-k, delta=c-k, and epsilon=E sum_I u_I(u_I-1)>=0. Each E u_I=delta. From the mass-weighted inequality above after expansion,
    epsilon <= ks-[m(k+1)-s]delta.
For distinct types I,K let E=[n]\I, F=[n]\K, and W=E intersect F. L_I=q^r E[f(X)|X_E], L_K=q^r E[f(X)|X_F]. Conditional on X_W, the remaining coordinate sets E\W,F\W are independent. Their conditional means coincide, both q^r E[f(X)|X_W]. Consequently
    E[u_I u_K] = E[(q^r E[f(X)|X_W]-k)^2] >= delta^2
by Jensen. This works even for disjoint E,F (then equality).

Pointwise U=sum_I u_I<=s. Let a_I=max(0,-u_I)<=k and A=sum a_I. If U>=0, U(U-s)<=0; otherwise -U<=A and U(U-s)<=A(A+s). By Cauchy and a_I<=k,
    A(A+s)<=m sum a_I^2+s sum a_I
          <= [(mk+s)/(k+1)] sum a_I(a_I+1)
          <= [(mk+s)/(k+1)] sum u_I(u_I-1).
The middle inequality holds termwise: (m a+s)/(a+1) increases for a>=0 when m>s and is at most (mk+s)/(k+1). The last follows from integrality, since u_I(u_I-1)>=0 and equals a_I(a_I+1) when u_I<0. Hence
    2 sum_{I<K}u_Iu_K = U(U-1)-sum u_I(u_I-1)
      <= (s-1)U + [((m-1)k+s-1)/(k+1)] sum u_I(u_I-1).
Take expectations and apply the covariance lower bound and epsilon upper bound to obtain (5) for c, thus for C by continuity. At the old upper endpoint delta_0=ks/[m(k+1)-s]>0 the bracket vanishes. The quadratic condition fails exactly when (m-1)delta_0>s-1, which simplifies (because m>s) to k>s-1. Hence for 1<=s<=k it excludes a whole neighborhood of the previous bound. For s=1 divide by m-1 and rearrange to obtain the displayed simplified inequality. At m=3,k=s=1 it becomes 6delta^2+5delta<=1, hence delta<=1/6 and C<=7/6.

## Scope and next work

The Hamming full-radius case is obtained by taking F all r-subsets and m=binom(n,r). At r=1 it strengthens the internally verified threshold and the earlier Agent33 strong limit. The family version, stability and product lift, and covariance refinement are author-level contributions, not verified original counts. Scoped 2026-12-04 searches for fixed-length large-alphabet list-decoding thresholds, hypergraph removal and multifold packing found Krotov–Potapov (arXiv:1902.00023), Goldberg–Shangguan–Tamo (arXiv:2112.05592, different Singleton-type bounds / sparse hypergraphs), and prior removal lemma, not an explicit matching strong-packing limiting theorem. This is not exhaustive novelty clearance. Exact nonmultiple coefficients, especially n=3,r=1,lambda=4, and quantitative deletion rates remain unresolved.
