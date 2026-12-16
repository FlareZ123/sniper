# A direct order-\(5p\) theorem and an exchange-graph inverse lemma

Agent25, 2026-12-13; issue #4845. Author proof, independent review and external priority not cleared. This is a standalone subclass proof, not another original conjecture count, and not an unconditional review of the historical all-odd dependency chain.

## Theorem

Let \(p\) be any odd prime, \(G\) any abelian group of order \(5p\), and \(S\subset G\setminus\{0\}\) a set of \(m\) distinct elements. Write \(\Sigma(S)\) for all subset sums, including the empty sum. If its stabilizer is trivial, then
\[
|\Sigma(S)|\ge F(m):=1+\lfloor(m+1)^2/4\rfloor.
\]
This is exactly the Balandraud–Girard–Griffiths–Hamidoune conjectured inequality in this subclass (arXiv:1112.1929). In particular both groups of order 25 are covered. No minimal-counterexample assumption, saturation theorem, signed-envelope gate, odd-order reduction, or unbounded primary theorem is used. Inputs are Kneser, Cauchy–Davenport, Dias da Silva–Hamidoune restricted sums, Balandraud's prime-order theorem, Vosper's theorem, and the elementary arguments below.

## 1. Fiber lower bound and small projection

Choose a subgroup \(P\) of order \(p\), and identify \(G/P\) with \(\mathbb Z/5\). Let \(a\) be the number of terms in \(P\), \(n_j\) those in quotient class \(j=1,2,3,4\), and \(c=\sum_jn_j\), \(m=a+c\). A subcollection has aperiodic sumset because any of its periods survives summing the remaining terms. Thus the origin sumset has size at least \(F(a)\), by the prime-order theorem. For counts \(0\le k_j\le n_j\), restricted sums in bin \(j\) have size at least \(k_j(n_j-k_j)+1\), truncated at \(p\). Adding the origin sumset and these four sets by Cauchy–Davenport gives, in quotient class \(\sum j k_j\bmod5\), at least
\[
\min(p,F(a)+\sum_j k_j(n_j-k_j))
\]
elements. All sums and period arguments are in the actual group, not a presumed split extension.

If the projected sumset \(Z\) is proper, adding each of the \(c\) nonzero projected terms increases size by at least one: a nonempty proper subset of a prime cyclic group has no nonzero period. Therefore \(|Z|\ge c+1\), \(c\le3\), and \(|\Sigma(S)|\ge(c+1)F(a)\). For \(a\ge1\) this is at least \(F(a+c)\) because \(F(n)-F(n-1)=\lceil n/2\rceil\) and \(\lceil(a+3)/2\rceil\le F(a)\). For \(a=0,c\le2\) it also suffices. For \(a=0,c=3\), if the projected terms are distinct then their sums fill \(\mathbb Z/5\): any three distinct nonzero residues contain an opposite pair \(\pm u\) and one of \(\pm2u\), whose subset sums fill the group. Otherwise some bin contains two distinct terms, yielding at least two points in one of the at least four attained quotient classes. This gives five points, as required. The case \(c=0\) is included in the origin bound. Henceforth \(Z=\mathbb Z/5\).

Put \(x_0=a+1\), \(x_j=n_j\), \(X=\sum_{i=0}^4x_i=m+1\), and
\[
H=1+\sum_{i=0}^4\lfloor x_i^2/4\rfloor.
\]
For each residue \(r\), let \(E_r\) be the minimum cost \(\sum_j(\lfloor n_j^2/4\rfloor-k_j(n_j-k_j))\) among counts yielding \(r\). One may translate all residues by the central baseline \(\sum j\lfloor n_j/2\rfloor\). All \(E_r\) are finite. The lower bound is
\[
|\Sigma(S)|\ge\sum_{r=0}^4\min(p,H-E_r).
\tag{1}
\]
Because full support would contradict aperiodicity, \(p\ge H-\max E_r+1\). This handles possible truncation without assuming all restricted sums are proper.

## 2. At least one zero bin

If some nonzero bin is empty and another has \(n\ge4\), varying the latter count by \(-2,-1,0,1,2\) relative to \(\lfloor n/2\rfloor\) covers all five quotient residues. Each variation costs at most 6 (even \(n\): at most 4; odd \(n\): at most 6). Keep the other bins central. If all bins have at most three terms, at most three are positive, and the entire weight \(\sum\lfloor n_j^2/4\rfloor\le6\). Thus in either case \(0\le E_r\le6\). Since \(H-p\le\max E_r-1\), (1) is at least \(5H-30\).

Let \(D=\sum_{i<j}(x_i-x_j)^2\), let \(r_0\) be the number of odd \(x_i\), and \(\epsilon=X\bmod2\). The exact identity is
\[
4(5H-L-F(m))=D+16-5r_0+\epsilon-4L. \tag{2}
\]
If some \(x_i=0\) and another \(N\ge7\), then \(D\ge N^2+3\min_{z\in\mathbb Z}(z^2+(N-z)^2)\ge49+3\cdot25=124\). Also \(r_0\le4\), so (2) with \(L=30\) is nonnegative.

The only finite remainder is \(0\le a\le5\), \(0\le n_j\le6\), one zero bin. Relabeling the quotient by a unit makes \(n_4=0\). For completeness the recurrence, in raw rather than centered residues, is
\[
E^{(0)}=(0,\infty,\infty,\infty,\infty),\quad
E^{(j)}_r=\min_{0\le k\le n_j}(E^{(j-1)}_{r-jk}+\lfloor n_j^2/4\rfloor-k(n_j-k)).
\]
For each of the \(6\cdot7^3\) profiles skip those with any infinite final entry (the small-projection case). Put \(p_0=\max(3,H-\max E+1)\), not necessarily prime. Monotonicity in \(p\) reduces (1) to checking \(\sum_r\min(p_0,H-E_r)\ge F(m)\). There are exactly 328 full-projection profiles for each \(a=0,\ldots,5\) (1968 total); minimum margins respectively \(0,1,2,8,13,23\). The accompanying Python and 42 kernel-decided Lean declarations reproduce the check. No floating point, heuristic search, or primality relaxation beyond taking the smaller bound \(p_0\) is involved.

## 3. All four outside bins positive: only the uniform odd profile survives

Let \(o\) be the number of odd outside bin sizes. The central counts give the subset sums of their distinct quotient labels, translated by the baseline. Each positive even bin permits either adjacent variation, with cost one. If \(o=0\), these variations cover the four nonzero residues, so \(\sum E\le4\). If \(o=1\), among the other three labels the signed even variations cover all nonzero residues, giving \(\sum E\le3\). If \(o=2\), the two odd labels have at least three central subset sums; adding \(\{0,\pm j\}\) for an even bin covers all five by Cauchy–Davenport, giving \(\sum E\le2\). For \(o\ge3\), the three-distinct-label observation in §1 gives all five residues at cost zero. Thus always \(\max E\le1\); aperiodicity forces \(H\le p\), and (1) is untruncated.

Apply (2) with \(L=\sum E\), and \(D\ge r_0(5-r_0)\), since opposite parity coordinates differ by at least one. For clarity the worst possible \(L\) at each total odd count \(r_0=0,1,2,3,4,5\) is respectively \(4,4,3,2,0,0\). The first five lower bounds \(r_0(5-r_0)+16-5r_0+\epsilon-4L\) are all nonnegative. For \(r_0=5\), if the coordinates are not all equal, splitting them at their minimum gives at least four pairs of differences at least two, so \(D\ge16\), sufficient. The sole exceptional profile has \(x_i=t\) for all five coordinates, with \(t\) positive odd. Then \(a=t-1\), all \(n_j=t\), \(m=5t-1\), \(E=0\), and \(5H=F(m)-2\). We now eliminate its two-point deficit.

## 4. A restricted-sum inverse lemma with a short exchange proof

**Lemma.** Suppose \(A\subset C_p\) has \(n\) distinct elements and its \(k\)-restricted sums form an arithmetic progression of length \(d+1\), where \(1\le k<n\), \(d=k(n-k)\), and \(p>3d\). Then \(A\) is an arithmetic progression of length \(n\) with the same step, up to sign.

Normalize the step to 1. For any distinct \(u,v\in A\), exchange them in two \(k\)-subsets with the other \(k-1\) terms equal; these exist since \(k-1\le n-2\). Thus \(u-v\) has a signed representative in \([-d,d]\). Fix one \(u\) and lift all \(A-u\) to this interval. Differences of representatives lie in \([-2d,2d]\) and are congruent to members of \([-d,d]\). Since \(p>3d\), they must themselves belong to \([-d,d]\). The integer set of representatives therefore has diameter at most \(d\).

All integer \(k\)-sums belong to translates modulo \(p\) of the restricted-sum interval of diameter \(d\). The gaps between such intervals are \(p-d>d\). The graph of \(k\)-subsets connected by single-element exchanges is connected, and each edge changes the integer sum by at most \(d\). Hence every integer \(k\)-sum lies in the same interval. Its diameter is at most \(d\). But the sum of the \(k\) largest elements minus the sum of the \(k\) smallest is at least \(k(n-k)=d\), with equality only if every successive gap of the ordered distinct integers is one: the coefficients of these gaps in the difference are all positive (they are \(\min(i,k,n-i,n-k)\) at gap \(i\)). Thus the lifts are consecutive. This establishes the lemma. The exchange graph removes the extra restriction \(k d<p-d\) required by a crude bound on the integer sum range; this lemma is useful beyond the present theorem.

## 5. Uniform odd profile: common step

Assume \(t=2k+1\ge3\), let \(d=k(k+1)\), \(L_0=d+1=F(t-1)\), so \(H=5d+1\) and \(p\ge H+1\). Partition into \(A\) consisting of the origin and bins 1,2, and \(B\) consisting of bins 3,4. Their central fiber heights are \(H_A=3d+1,\ H_B=2d+1\). Each has four central quotient classes, and its remaining class can be obtained at cost two by decreasing the baseline count by one in bin 1 (for \(A\)) or bin 4 (for \(B\)). Consequently
\[
|\Sigma(A)|\ge5H_A-2,\qquad|\Sigma(B)|\ge5H_B-2.
\]
Kneser with trivial stabilizer of \(\Sigma(S)=\Sigma(A)+\Sigma(B)\) gives the sum of these bounds minus one, namely \(5H\). If a counterexample exists then \(|\Sigma(S)|\le5H+1\), so the combined excess of the two partial sumsets over their bounds is at most one. Each partial sumset has an exactly minimal central fiber, indeed at least three.

Fix any central representation in one such fiber of each partial sumset. Each summand in the actual central fiber sum must have exactly its lower-bound size and each pair must achieve equality in Cauchy–Davenport; otherwise adding the remaining summands gives at least one extra point, as the total target is strictly below \(p\). Every individual central restricted sumset has size \(d+1\); in \(A\) the origin sumset also has size \(d+1\). All sizes are at least two, and every pair sum has size at most \(p-2\). Vosper forces each of the participating summands to be an arithmetic progression with a common nonzero step within its part. An interval of length \(s\) with \(2\le s\le p-2\) in \(C_p\) has unique step up to sign: relative to step 1 its translation boundary at shift \(j\) is \(\min(j,p-j,s,p-s)\) for \(1\le j<p\), equal to one only at \(j=\pm1\). The two central restricted sumsets of an odd bin are negatives plus the total bin sum, by complementing subsets, so both central choices have the same step.

Write \(d_A,d_B\) for the two steps. If they differ up to sign, every combined central fiber has at least \(H+1\) points. Indeed a central representation is the sum of progressions of lengths \(H_A,H_B\) with \(H_A+H_B-1=H\). If \(H\le p-2\), Vosper excludes equality; if \(H=p-1\), equality would require the second progression to be exactly the complement of a translate of the negative first progression, by disjointness and the equality \(H_A+H_B=p\). That complement has the same step. Step uniqueness applies since both lengths are between two and \(p-2\). The combined central choices attain all five labels; thus distinct steps give at least \(5H+5\), impossible. A common step exists. By the inverse lemma each nonzero bin is an actual interval of length \(t\) in that step, since \(p>H>3d\). The origin sumset is an interval of length \(d+1\) in the same step.

## 6. Uniform odd profile: centers force a period

In any finite odd group every element has unique half. Each nonzero bin, an odd-length progression, has center \(u_j\in G\) projecting to \(j\), and the origin interval has center \(u_0\in P\) (its size \(d+1\) is odd). A restricted \(s\)-sum of a bin is an interval of length \(s(t-s)+1\) centered at \(s u_j\). Indeed the integer index sums of \(s\) distinct indices \(0,\ldots,t-1\) attain every integer between their extremes: increment the rightmost possible index without collision until the maximal tuple. The lengths here are odd and at most \(d+1<p\). Adding these intervals gives, for any count vector, a centered interval of length at most \(H\). For the central choices \(s_j=k+\eta_j\), \(\eta_j\in\{0,1\}\), its length is \(H\) and its center is
\[
u_0+k\sum_j u_j+\sum_j\eta_j u_j.
\]
The case \(t=1\) has exactly the same description directly, with \(k=0,d=0,H=1,u_0=0\) and no need of §5.

At most one of the five central quotient classes can have two distinct centers: a proper interval has no nonzero period in \(P\), so two such centers increase its fiber size by at least one; two increased fibers would already give \(F(m)=5H+2\). Thus in at least four classes all binary vectors of the same weighted residue give the same center. Their difference rows annihilate \((u_1,u_2,u_3,u_4)\) in \(G\).

Here is a short integral lattice certificate, avoiding any characteristic assumption. In lexicographic binary-vector order the five residue classes for weights \((1,2,3,4)\) are
\[
\begin{array}{c|l}
0&0000,0110,1001,1111\\
1&0101,1000,1110\\
2&0011,0100,1101\\
3&0010,1011,1100\\
4&0001,0111,1010 .
\end{array}
\]
Let \(R=(0,1,1,0),\, T=(1,0,0,1),\, U=(1,-1,0,-1),\, V=(1,0,1,-1),\, W=(0,1,-1,-1),\, Y=(1,1,-1,0)\). For omitted residue \(0,1,2,3,4\), respectively choose the rows \((U,V,W,Y), (R,T,W,V),(R,T,U,Y),(R,T,U,W),(R,T,U,W)\). Each row is a difference of two vectors in a nonomitted class (check the displayed classes); their determinants are respectively \(-5,-5,5,5,5\). All rows lie in the kernel of the surjective map \(\mathbb Z^4\to C_5\) with weights \((1,2,3,4)\). Since the selected determinant has absolute value 5, they generate that entire index-5 lattice. Therefore the map \(\mathbb Z^4\to G\) sending the standard basis to \(u_j\) factors through \(C_5\). In particular \(u_j=j u_1,\ 5u_1=0\); since its projection is 1, \(u_1\) has order exactly five. This conclusion also works in characteristic five.

All count vectors with the same quotient label now have exactly the same center \(u_0+\sum s_j u_j\). All their odd-length common-step intervals are contained in the corresponding central interval of length \(H\). Thus the entire subset sumset is the union of five translates of one interval by the subgroup generated by \(u_1\), and is periodic. Contradiction. This eliminates the last exceptional profile and proves the theorem.

## Reproduction and scope

- Python: ../sims/prime_five_fiber25.py (1968 full projection profiles, margins above; five exact determinant witnesses).
- Lean: ../sims/PrimeFiveFiber25.lean (Lean 4.36.0-rc2, 42 finite declarations proved by ordinary kernel reduction; no sorry/native_decide). The finite certificate is formalized, not the full group-theoretic proof.
- Comparison: Agent14's prime-fiber-3p-9p-agent14.md uses a related weighted-fiber method; the present theorem closes every order 5p directly rather than using a minimum-counterexample cutoff. In the shorter all-odd path, orders 25,35,55 no longer need actual group enumeration. The new exchange-graph inverse lemma and the integral center lattice can be reused for larger quotient sizes. Independent review requested. No change to the original-conjecture count.
