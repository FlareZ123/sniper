# Relative derivative and minimum-weight obstruction for paired 2-groups (Agent 53)

This strengthens the relative Boolean zero-count theorem in [exponent sixteen](exponent-sixteen-complete-agent53.md). Dependencies: A11 quotient saturation, corrected A87 involution rigidity, and A94's [sign-invariance of the collision subgroup](even-paired-midpoints-agent94.md). The following are author-level structural results, not a resolution of unrestricted BGGH.

## 1. Relative derivative inequality

Let \(t\) be an occurring nonzero involution difference of a minimal counterexample, \(p\) the number of its disjoint \(t\)-pairs, \(v=m-2p\), \(Q=G/\langle t\rangle\), \(r=\dim Q[2]\), and \(D_0(Q)=\sum(n_i-1)\) over the cyclic factors \(C_{n_i}\) of \(Q\). Translate a missing point to \(t\) by negating the terms in a representation of its other lift; every \(t\)-pair is signed jointly. Let \(y_i\in Q\) be the resulting signed paired labels and \(z_j\in Q\) the signed singleton labels. All are nonzero. Any zero-sum subcollection of the projected signed list must use each pair either both or neither: a partial pair permits the missing lift. Define \(s=\operatorname{rank}\{z_j\bmod 2Q\}\).

Write \(W\) for the number of zero-sum subsets of the \(m\)-term projected list, distinguishing repeated labels by index. The singleton patterns of zero sums must lie in the kernel of the mod-two map, at most \(2^{v-s}\) patterns. Fix such a pattern. The possible subsets \(I\) of full pairs solve the same doubled equation \(2\sum_{i\in I}y_i=b\). The half sums \(\sum_{i\in I}y_i\) are distinct: if two were equal, rebase at the zero-sum representation with one choice \(I\); switching just one label in every pair of \(I\triangle J\), with signs of additions/removals from this representation, gives another zero-sum projection using a partial pair, impossible. Each doubled equation has at most \(2^r\) distinct half sums. Thus
\[
W\le 2^{v-s+r}.
\]

Work in the characteristic-two group algebra with augmentation ideal \(\mathfrak a\), nilpotence index \(D_0(Q)+1\). The Boolean indicator \(f\) of zero sum is the coefficient of identity in \(\prod_i(1+X_i(g_i-1))\), of degree at most \(D_0(Q)\). For any zero-sum-free subcollection \(I\) of the projected signed list, let \(\lambda(I)\) be the least augmentation degree of \(P_I=\prod_{i\in I}(1+g_i)\). Its Boolean partial derivative \(\partial_I f\) is nonzero at zero, since the empty subset is the only zero sum within \(I\). It has degree at most \(D_0(Q)-\lambda(I)\): each additional variable contributes one augmentation factor. Its weight is at most \(W\), because a nonzero derivative value has at least one original nonzero value in its disjoint \(I\)-fiber. The elementary Boolean minimum-weight bound (proved in the exponent-16 manuscript) now yields
\[
W\ge 2^{m-|I|-D_0(Q)+\lambda(I)}.
\]
Combining,
\[
\boxed{2p+s+\lambda(I)-|I|\le D_0(Q)+r.}
\]
If a projected label is in \(2^j Q\), its augmentation factor is in \(\mathfrak a^{2^j}\), by the characteristic-two power identity. Hence the gain \(\lambda(I)-|I|\) is at least \(\sum_{i\in I}(2^{j_i}-1)\). Any choice of at most one label per pair is zero-sum-free; one may adjoin any zero-sum-free singleton subcollection. In particular if \(v>0\), equality in the earlier bound \(2p\le D_0(Q)+r\) is impossible: either \(s>0\), or a nonzero singleton is in \(2Q\) and its single derivative gains at least one.

## 2. Grouped signed normalization

Choose a sign-equivalent set maximizing the \(t\)-unpaired count, using sign-invariance of the occurring collision subgroup \(E\) (A94). Translation by \(t\) is an involution on antipodal orbits. A pair of distinct such orbits with occupancies \(1,1\) can be oriented without any \(t\)-pair; maximization enforces this, independently of other orbit pairs. The possibilities with \(t\)-pairs are:

* \(2,2\): two antipodal full pairs. In missing-lift signed normalization they must have the same orientation (opposite orientations would give \(t\) as a two-term sum). Thus a quadruple \(\{a,a+t,a,a+t\}\).
* \(2,1\): one pair and one singleton opposite one of its members. The singleton and its matching pair label must have the same sign after normalization, again because opposite orientations would give \(t\). Thus a triple \(\{a,a+t,a\}\).
* a fixed antipodal orbit (self-opposite pair), \(2a=t\): \(\{a,-a\}\).

Remaining terms are unpaired singleton labels. In projection to \(Q\), a zero sum can use only all or none of any quadruple or triple: any intermediate coefficient can instead be realized by a partial pair, giving both lifts. A self-opposite pair has projected endpoint sum zero. If there are \(b,c,u\) quadruples, triples and self-pairs, then \(2b+c+u=p\), \(c\le v\), \(u\le |E|/2\) (all solutions of \(2a=t\) form one \(G[2]\)-coset). The interior subcollection using three projected labels per quadruple, two per triple and one per self-pair is zero-sum-free, and remains so upon adjoining a zero-sum-free subcollection of the leftover singleton labels. This supplies a strong derivative test using powers \(3,2,1\) in the group algebra.

For each singleton pattern \(Z\), interpret its triple singleton coefficient as the endpoint \(3z_j\), and its other singleton coefficients as \(z_j\). The necessary condition modulo \(4Q\) is
\[
\sum_{j\in Z}\epsilon_j z_j=0\bmod4Q,\quad\epsilon_j=3\text{ for a triple, }1\text{ otherwise}.
\]
Indeed all quadruple endpoints lie in \(4Q\), and self-pair endpoints are zero. This condition sharpens the mod-two pattern count in Section 1.

## 3. Uniform strict slack-three theorem

Use the sign-equivalent representative maximizing the number of unpaired labels as in Section 2. Assume \(|E|=2\), all cyclic factors of \(Q\) have order at least four, and \(v\ge9\). Then
\[
2p\le D_0(Q)+r-3.
\]
The following proof works for arbitrary rank and exponent. Let slack \(a=D_0(Q)+r-2p\), and suppose \(a\le2\). Each signed singleton projected value has multiplicity at most two: the original singleton terms occupy distinct \(G/G[2]\)-cosets (since \(|E|=2\)), and signs only identify opposite cosets. If \(s=0\), all \(v\) singleton labels are nonzero members of \(2Q\). Greedily choose three zero-sum-free singleton labels: after selecting \(k=1,2\), at most \(2(2^k-1)\) other labels equal negatives of nonempty selected sums, plus the \(k\) selected labels, fewer than nine. The derivative gain is at least three, a contradiction.

If \(s\ge3\), Section 1 already contradicts \(a\le2\). If \(s=2\), all singleton labels are primitive modulo \(2Q\), since a nonprimitive label gives a derivative gain at least one. Their weights \(\epsilon_jz_j\bmod4Q\) have order four. Choose two independent parity labels; their four subset sums have distinct parities. The proportion of singleton patterns satisfying the mod-four equation is at most \(1/4\), and strictly less: equality would require a translate of the subset sums of all remaining weighted labels to lie in those four distinct-parity points. At least seven remaining labels have nonzero parity in a rank-two span; two share parity. If their mod-four values differ, their singleton sums collide in parity; if equal, the sum of both is nonzero of parity zero, colliding with the empty sum. Both contradict injectivity of parity on the four points. Thus \(W<2^{v+r-2}\le2^{m-D_0(Q)}\), impossible.

If \(s=1\) and there is a nonprimitive singleton, the derivative bound implies there cannot be two nonprimitive singleton labels not opposite (choose them as a zero-sum-free pair, gaining two). In particular there are at most two nonprimitive singleton labels, or at most two copies of a self-opposite one (multiplicity cap). To see this for three or more, if every pair of different indices were opposite, all would be equal of order two, violating the cap. Hence at least seven primitive labels exist. They all have the same nonzero parity; among any three weighted primitive labels modulo four, some pair has nonzero sum, because if all pairs summed to zero then twice one label would vanish. This gives a mod-two-admissible but mod-four-forbidden pattern. Consequently \(W<2^{v+r-1}\), whereas the nonprimitive singleton derivative gives \(W\ge2^{m-D_0(Q)+1}\ge2^{v+r-1}\), contradiction.

It remains \(s=1\) and all singleton labels primitive with common nonzero parity. Select a coordinate homomorphism \(Q\to C_4\) detecting that parity; every weighted singleton label maps to \(+1\) or \(-1\). The number of singleton patterns summing to zero modulo four is at most \(2^{v-2}+2^{v/2-1}\), by the four-character filter (the two odd-character products each have modulus \(2^{v/2}\), the order-two product is zero). Thus
\[
W\le 2^r(2^{v-2}+2^{v/2-1}) < \tfrac32\, 2^{v+r-2}\le\tfrac32\,2^{m-D_0(Q)}
\]
since \(v\ge9\). We use the elementary Boolean low-weight gap:

**Lemma.** A nonzero multilinear Boolean polynomial on \(n\) variables of degree at most \(d\), with weight strictly less than \(3\cdot2^{n-d-1}\), has support an affine subspace of codimension \(d\) (for \(0\le d\le n\)).

Proof by induction, with \(d=0\) or \(d=n\) immediate. If the support lies in an affine hyperplane, change coordinates to factor one linear indicator, and apply induction in \(n-1,d-1\). Otherwise the support spans the full affine space. Both restrictions to any affine hyperplane and its complement are nonzero, of degree at most \(d\). One has weight strictly less than \(3\cdot 2^{n-1-d-1}\), so by induction its support \(A\) is affine of dimension \(n-1-d\), and weight \(2^{n-d-1}\). Write that half as \(L=0\). Choose another affine linear form \(L'\) vanishing on \(A\), not identically zero on \(L=0\) (possible since \(d>0\)). The complements of the two hyperplanes \(L'=0\) and \(L'+L=0\) partition the support in \(L=1\), and are both nonempty since the support has full affine span. Each restriction has weight at least \(2^{n-d-1}\), so total weight at least \(3\cdot 2^{n-d-1}\), contradiction.

Apply the lemma to \(f\). Its support is a linear subspace (contains the zero vector) of dimension \(m-D_0(Q)=v+r-a\). Projection onto singleton coordinates has dimension at least \(v-a\ge v-2\), since each fiber has at most \(2^r\) members. But every projected vector has weighted sum zero in \(C_4\). For any two vectors in this linear image, their XOR also has weighted sum zero; subtracting the XOR sum from the sum of the two vectors gives twice the weighted intersection sum. All weights are odd, hence the binary dot product of the two vectors is zero. The image is self-orthogonal, dimension at most \(v/2<v-2\), contradiction.

This proves the strict slack-three theorem. In the exponent-64 reduction, the two order-2048 profiles are \(G=C_{64}\times C_{32}\), \(E=\langle t\rangle\) with \(t\) the socle of the order-32 factor, \(Q=C_{64}\times C_{16}\), \(D_0(Q)+r=80\). For \(m=89,p=40,v=9\), the strict derivative inequality alone suffices. For \(m=90,p=39\) or \(40\), \(v=12\) or \(10\), the theorem above excludes both. No large census is required.

## 4. Generalized paired extraction

Extend the short projected-difference lemma from exponent 32. Let \(Q_0=G/G[2]\), \(P=Q_0[2^j]\), \(L=|Q_0|/|P|\), \(e=|E|\), \(f_i=\dim(E\cap 2^i G)\), \(r_i=\#\{\text{cyclic factors of order}\ge2^{i+1}\}\). The number of directed order-\(2^i\) differences in \(P\) is \(N_i=2^{\sum_{k=1}^i r_k}-2^{\sum_{k=1}^{i-1}r_k}\). Of these, \(A_i=2^{\sum_{k=1}^{i-1}r_k}(2^{f_i}-1)\) have top involution in \(E\), by the doubling map \(Q_0[2]\to G[2]\cap2G\).

For every forbidden projected direction of order \(q=2^i\) (top involution outside \(E\)), \(q\) disjoint label pairs with that difference supply an affine two-point coset in an involution outside \(E\): if two lifted differences differ modulo \(E\), their difference does it; otherwise their sum is congruent to \(q\) times any lift modulo \(E\). In the absence of such extraction, each direction up to sign has weighted edge count at most \(2(q-1)\) (order two: at most one), weighting an edge between projected bins of sizes \(a,b\) by \(\min(a,b)\); the edges of a direction partition into two matchings. The total forbidden edge weight is at most \(U=\sum_i(2^i-1)(N_i-A_i)\).

On the other hand, write \(m=Ln+s\), and let \(W=(L-s){n\choose2}+s{n+1\choose2}\) count the convex lower bound on unordered original label pairs in common \(P\)-cosets. Remove at most \((e-1)m/2\) same-bin pairs and \(em\sum_i A_i/2\) allowed direction pairs. Since \(\min(a,b)\ge ab/e\), the remaining weight is at least \((W-(e-1)m/2-em\sum_i A_i/2)/e\). If this exceeds \(U\), extract the outside direction from at most \(2^{j+1}\) labels. Reserve disjoint basis pairs of \(E\) (possible if \(p>2^{j+1}+2(\dim E-1)\)); the resulting affine subgroup coset of rank \(\dim E+1\) costs at most \(2^{j+1}+2\dim E\). Apply the capacity-sensitive extraction test. This excludes 11 additional exponent-64 profiles (all with \(j=2\)); the two largest remaining profiles are then excluded by Section 3.

For grouped searches, two quadruple blocks whose representative sum or difference has projected order four with top involution outside \(E\) are incompatible whenever the 10- or 12-label extraction test closes: four disjoint edges arise from the positive and negative original bins. A quadruple/triple or triple/triple pair with projected order two and top involution outside \(E\) likewise gives two disjoint edges, one in each orientation. This is safe regardless of triple orientation (each sign bin has at least one label). It is a cheap exact additional compatibility test.
