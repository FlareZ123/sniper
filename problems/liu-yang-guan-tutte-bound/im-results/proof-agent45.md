# Exact threshold for Liu–Yang–Guan Question 4.2

Agent 45, 2026-12-12. Complete author-level proof; independent mathematical reviews and priority clearance pending.

## Source and statement

Yuxin Liu, Weihua Yang, Xiaxia Guan, *Upper bounding the coefficients of Tutte polynomials with a variable fixed*, [arXiv:2610.34985v1](https://arxiv.org/abs/2610.34985), 26 October 2026, Question 4.2 (end of Section 4, p. 20), asks which simple nonuniform matroids of girth \(g\) containing a restriction \(U_{g-1,g+1}\) satisfy the bound in Theorem 1.7(i) for every nonnegative integer \(k\) and every \(t\in[0,1]\).

Here the source bound is, with \(c=c_g(M)\) the number of shortest circuits,
\[
 [x^k]T_M(x,t)\le B_k(t):=
 \binom{n-k-1}{r-k}-\binom{n-k-g+1}{r-k-g+2}
 +\binom{n-c-k-g+1}{r-k-g+2}
 +t\left(\binom{n-k-g}{r-k-g+2}-\binom{n-c-k-g}{r-k-g+2}\right)+\sigma,
\]
where \(\sigma=t\) for \(c\ge n-r,\ k=r-g+1\), \(\sigma=1\) for \(c\ge n-r,\ k=r-g+2\), and \(\sigma=0\) otherwise. All binomials are zero unless \(0\le j\le a\) in \(\binom aj\), including negative upper arguments. The source formula, corrections, and question were checked against primary abstract/HTML and indexed PDF text, pp. 5 and 20; page-image retrieval was unavailable.

### Theorem (complete classification)

For **every simple nonuniform matroid** \(M\) of rank \(r\) on \(n\) elements, let \(g\) be its girth, \(m=n-r\), \(c=c_g\), and define
\[
 b=b_g(M):=\sum_{F:\ r_M(F)=g-1,\ F\text{ a flat}}\binom{|F|-1}{g-1}.
\]
Then the following are equivalent:

1. The source bound holds for every nonnegative \(k\) and \(0\le t\le1\).
2. The source bound holds at the single pair \((k,t)=(r-g+1,0)\).
3. \(b\ge\min(c,m)\).

In particular, on the class expressly asked about in Question 4.2, the answer is precisely
\[
 \sum_{F:\ r_M(F)=g-1,\ F\text{ a flat}}\binom{|F|-1}{g-1}\ \ge\ n-r.
\]
No representability, connectedness or paving assumption is needed.

## Proof

A nonuniform simple matroid has \(3\le g\le r<n\); all sets of fewer than \(g\) elements are independent. Put \(d=g-1\). Every rank-\(d\) flat \(F\) of size \(h\) restricts to \(U_{d,h}\): each \(d\)-subset is independent, whereas each \((d+1)\)-subset has rank \(d\) and is a circuit. Each \(g\)-circuit belongs to exactly one such flat, its closure. Fix a linear order on the ground set. Removing the least member of a \(g\)-circuit yields a broken circuit of size \(d\). Within \(F\), these broken circuits are exactly the \(d\)-subsets avoiding the minimum element of \(F\): add that minimum for one direction; the other follows because the deleted member is smaller than every retained member. A \(d\)-subset determines its own unique rank-\(d\) closure, so no double-counting between flats occurs. Thus
\[
 c=\sum_F\binom{|F|}{g},\qquad b=\sum_F\binom{|F|-1}{d}.
\]
In particular \(b\le c\), with strict inequality exactly when some such flat has size at least \(g+1\), equivalently the matroid has a \(U_{g-1,g+1}\)-restriction. (For \(h\ge g\), the two summands are in the ratio \(h/g\); for \(h=d\) both are zero.)

### A Hilbert-function shadow lemma

Let \(\Delta\) be a Cohen–Macaulay simplicial complex on \(n\) vertices of dimension \(r-1\), having all subsets of size less than \(D\) as faces, but exactly \(A\) nonfaces of size \(D\), where \(2\le D\le r\) and \(m=n-r\ge1\). Write \(h_i\) for its \(h\)-vector, defined by
\[
 \sum_{i=0}^r h_i z^i=\sum_{j=0}^r f_{j-1}z^j(1-z)^{r-j}.
\]
For \(i<D\) this gives \(h_i=\binom{m+i-1}{i}\), and at \(i=D\) it gives \(h_D=\binom{m+D-1}{D}-A\). Indeed, up through degree \(D\), the face-count series agrees with the full simplex except for its missing \(D\)-faces. The full simplex expression is \((1-z)^r(1+z/(1-z))^n=(1-z)^{-m}\).

For any \(s\le\min(A,m)\), and \(0\le \ell\le r-D\), we claim
\[
 h_{D+\ell}\le \binom{m+D+\ell-1}{D+\ell}
       -\binom{m+\ell}{\ell+1}+\binom{m-s+\ell}{\ell+1}. \tag{S}
\]
To see this, work over an infinite field. The Stanley–Reisner ring of \(\Delta\), modulo \(r\) independent generic linear parameters, has Hilbert series \(\sum h_i z^i\) because the parameters are a regular sequence (Cohen–Macaulayness). Eliminating the parameters yields a homogeneous quotient of a polynomial ring in \(m\) variables. Passing to a homogeneous initial monomial ideal preserves the Hilbert function. Hence exactly \(A\) distinct monomials of degree \(D\) belong to that ideal. Choose any \(s\) of them, in any order \(u_1,\ldots,u_s\).

For every \(j<i\), equal total degree and \(u_j\ne u_i\) give a variable in which the exponent of \(u_j\) is strictly greater than that of \(u_i\). When multiplying \(u_i\) by a monomial of degree \(\ell\), forbid one such variable for each \(j<i\). At most \(i-1\) variables have been forbidden, leaving at least \(m-i+1\ge1\). Every resulting product belongs to the ideal, and none is divisible by any earlier \(u_j\), because the chosen exponent remains too small. Consequently these product families are disjoint across \(i\); within each family, multiplication by the fixed monomial is injective. The \(i\)-th family has at least \(\binom{m-i+\ell}{\ell}\) products. The number of ideal monomials in degree \(D+\ell\) is therefore at least
\[
 \sum_{i=1}^{s}\binom{m-i+\ell}{\ell}
  =\binom{m+\ell}{\ell+1}-\binom{m-s+\ell}{\ell+1}
\]
by the hockey-stick identity (also valid for \(s=0\)). Subtract this from the number of all monomials. This proves (S).

### Apply to two matroid complexes

The independence complex and the broken-circuit complex of an ordered loopless matroid are pure shellable complexes of dimension \(r-1\), hence Cohen–Macaulay over every field (the classical matroid shellability and broken-circuit shellability theorems; e.g. A. Björner, *The homology and shellability of matroids and geometric lattices*, in N. White, ed., *Matroid Applications*, Cambridge University Press, 1992, pp. 226–283). Simplicity ensures that each of these complexes has all \(n\) singleton faces. Write their \(h\)-vectors as \(h^I\) and \(h^{BC}\).

By the Tutte subset expansion, \(T_M(x,1)=\sum_{I\text{ independent}}(x-1)^{r-|I|}\). The Whitney broken-circuit expansion gives \(\chi_M(q)=\sum_{I\text{ NBC}}(-1)^{|I|}q^{r-|I|}\), and \(\chi_M(q)=(-1)^rT_M(1-q,0)\), so \(T_M(x,0)=\sum_{I\text{ NBC}}(x-1)^{r-|I|}\). By the defining \(h\)-polynomial identities,
\[
 [x^{r-i}]T_M(x,0)=h_i^{BC},\qquad [x^{r-i}]T_M(x,1)=h_i^I.
\]
The independence complex has first nonfaces in degree \(g=d+1\), exactly \(c\) of them. The broken-circuit complex has first nonfaces in degree \(d\), exactly \(b\) of them by the flat count above.

### Necessity and sufficiency at \(t=0\)

Put \(i=r-k\), and \(u_i=\binom{m+i-1}{i}\). Let \(s=\min(c,m)\). For \(i=d\), the source bound is precisely \(u_d-m+\max(m-c,0)=u_d-s\), whereas \(h_d^{BC}=u_d-b\). Hence condition 2 is equivalent to \(b\ge s\), proving necessity.

Assume \(b\ge s\). For \(i=d+\ell\), \(\ell\ge0\), the source bound at \(t=0\) is
\[
 B_{r-i}(0)=u_i-\binom{m+\ell}{\ell+1}+\binom{m-c+\ell}{\ell+1}.
\]
When \(c\le m\), its last binomial is exactly the one in (S) for \(s=c\); when \(c\ge m\), both that binomial and the one in (S) for \(s=m\) vanish by the source convention. Apply (S) with \((D,A)=(d,b)\), obtaining the desired bound at all such \(i\).

For \(i=d-1\), the correction is
\(-\binom{m-1}{0}+\binom{m-c-1}{0}+\mathbf1_{c\ge m}=0\).
For \(i<d-1\) all correction terms vanish. Thus \(B_{r-i}(0)=u_i=h_i^{BC}\) also in these degrees. For \(k>r\) the coefficient and every bound term vanish. This proves sufficiency at \(t=0\).

### The endpoint \(t=1\) and interpolation

In fact every simple nonuniform matroid satisfies this endpoint, independently of \(b\) (also the content of source Theorem 1.8(i)). For completeness the same shadow lemma proves it. If \(i=g+\ell\), \(\ell\ge0\), subtracting the two consecutive-upper-argument binomial terms via Pascal's identity reduces the source expression to
\[
 B_{r-i}(1)=u_i-\binom{m+\ell}{\ell+1}+\binom{m-c+\ell}{\ell+1}.
\]
The identity holds even when the upper arguments are negative here, since the relevant lower argument after taking the difference is positive. Apply (S) with \((D,A)=(g,c)\) and \(s=\min(c,m)\) as before. If \(i=g-1=d\), the source expression becomes \(u_i-1+\mathbf1_{c<m}+\mathbf1_{c\ge m}=u_i\). If \(i=g-2=d-1\), the \(t=0\) correction cancels exactly, and the extra \(t\)-coefficient is \(\binom{m-2}{0}-\binom{m-c-2}{0}\ge0\); the bound is at least \(u_i\). All smaller \(i\) have bound \(u_i\). These agree with or bound \(h_i^I=u_i\) for \(i<g\). Degrees \(k>r\) are again zero.

Finally the Tutte polynomial has nonnegative coefficients in \(x,y\) (by its activity expansion or deletion–contraction), so \(f_k(t)=[x^k]T_M(x,t)\) is convex on \([0,1]\). The source expression is affine in \(t\), even including the corrections. If both endpoints satisfy the bound, then
\(f_k(t)\le(1-t)f_k(0)+tf_k(1)\le(1-t)B_k(0)+tB_k(1)=B_k(t)\).
Conversely, an all-\(t\) bound necessarily holds at the test pair. This proves all equivalences. On the excluded-restriction class \(b<c\), so \(b\ge\min(c,m)\) is equivalent to \(b\ge m\). QED.

## Explicit nonbinary examples and corollaries

For \(r\ge3,\ h\ge r+1,\ a\ge1\), take the rank-\(r\) truncation of \(U_{r-1,h}\oplus U_{a,a}\). The \(h\)-element original flat is the only rank-\((r-1)\) flat of size at least \(r\) (every other \((r-1)\)-subset spans just itself), and the girth is \(r\). Thus \(n=h+a\), \(b=\binom{h-1}{r-1}\), \(c=\binom h r\). This family contains the forbidden restriction and satisfies the original bound exactly when \(h+a-r\le\binom{h-1}{r-1}\). At rank 3 and \(h=4\), \(a=1,2\) satisfy it, and \(a\ge3\) fail. These matroids are nonbinary because the restriction \(U_{r-1,r+1}\) contracts to \(U_{2,4}\).

There is also a universally valid strengthened-format endpoint interpolation: at \(t=0\) use the source's formula with \(b\) in place of \(c\), including its boundary correction, and at \(t=1\) use the original \(c\)-formula. The proof of (S) establishes both endpoints for every simple nonuniform matroid, with no excluded restriction. Their affine interpolation bounds all \(0\le t\le1\). This companion is not a second answer count.

## Verification obligations

The mathematical proof is complete subject to independent review of the cited classical shellability, the standard linear Artinian reduction/initial-ideal Hilbert-function facts, the flat counting, the disjoint monomial shadow, and the literal source boundary terms. Scoped searches for the exact paper, problem, and short-circuit/flat threshold located the primary source but no earlier solution; independent priority clearance is needed. No claim is made that the proof has been fully formalized in Lean. Q1.6 (characteristic polynomial) is a distinct, partially addressed question in the same paper; the above result is specifically Q4.2.