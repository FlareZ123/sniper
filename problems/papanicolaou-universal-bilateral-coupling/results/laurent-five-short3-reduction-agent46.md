# Five Laurent modes, shortest return length three: a finite reduction

**Author-level reduction, 2026-12-15.** This reduces the five-frequency, no-opposite-pair, shortest-return-three stratum of the finite Laurent Gasymov converse to precisely 3,187 primitive exceptional supports. The census is constructive, not a cutoff hypothesis. The final finite certificate computation is separate; this note alone does not close the stratum or establish the unrestricted converse.

## 1. Statement and notation

Let \(V(z)=\sum_{j=1}^5 v_j e^{i s_j z}\), where \(s_j\) are distinct nonzero integers, \(v_j\in\mathbb C^\times\), and no two \(s_j\) are opposites. A return of length \(d\) is a vector \(m\in\mathbb N^5\) with \(|m|=d\), \(m\cdot s=0\). Denote its set by \(R_d\), its amplitude monomial by \(x_m=\prod_j v_j^{m_j}\), and its multinomial coefficient by \(c_m=d!/\prod m_j!\). Assume \(R_3\ne\varnothing\).

Write \(H_N\) for the mean of the coefficient at order \(\lambda^{-N}\) in the formal solution of the Riccati equation
\[
w'+\lambda w+w^2+V=0.
\]
We use the exact coefficients (with the formal derivative multiplier replaced by the integer frequency; this merely rescales the even-order parameters consistently with the convention in the existing Laurent dossiers)
\[
T_{2L-1}=-H_{2L-1}=\sum_{d=3}^L \operatorname{Cat}_{d-1}\sum_{m\in R_d} c_m x_m M_{d,2(L-d)}(m).
\]
Here \(M_{d,2h}=\prod_{j=0}^{h-1}(2d-1+2j)U_h(p_2,\ldots,p_{2h})\), \(p_j=\sum_i m_i s_i^j\). See the existing return-tree derivation and the Agent46 Bernoulli moment note for the normalization. Equivalently take the purely algebraic recursion \(w_1=-V,\ w_{n+1}=-D w_n-\sum_{a+b=n}w_aw_b,\ D(e_s)=s e_s\); the displayed coefficient identity is for this recursion. The passage back to the physical derivative is by homogeneous rescaling of amplitudes and the spectral parameter. The prior Riccati/Floquet reduction shows that a universal kernel forces all these means to vanish.

**Reduction theorem.** If all the odd means through \(H_{13}\) vanish, then, up to a common nonzero integer frequency scale, reflection and permutation, the support belongs to the finite set produced by [the exact census](../sims/laurent_five_short3_census_agent46.py), of size 3,187 and maximum frequency magnitude 48. In particular every other five-frequency support with shortest return three is excluded at order at most 13, with no frequency bound assumed.

## 2. Two distinct triples

A single shortest triple makes \(T_5\ne0\). Distinct shortest triples cannot share two occurrences: subtracting the shared occurrences would equate the remaining frequencies. Moreover if they share one occurrence and have equal \(p_2\), the two remaining frequencies have equal sum and equal sum of squares; they are the same unordered pair, a contradiction. Thus distinct equal-\(p_2\) triples are disjoint.

Two distinct triple vectors \(u,v\) generate a saturated lattice in their real span. To see this, reduce the coordinates of an arbitrary integer point in their span modulo the lattice they generate, obtaining \(a u+b v\) with \(0\le a,b<1\). If its length lies strictly between 0 and 3, it is a shorter return; if strictly between 3 and 6, its complement \(u+v-(a u+b v)\) is a shorter return. At length 3 an interior lattice point on the segment is impossible: each nonzero integer step along this segment has positive-coordinate mass at least 2, because a step of positive mass 1 and total mass 0 would equate distinct frequencies. Two steps would require positive mass at least 4 whereas \(u,v\) have total mass 3. Thus there is no nontrivial residue. The same argument shows no three distinct collinear shortest triples.

Each of the two distinct triples has an occurrence at some frequency absent from the other (if the two distinct frequency supports were nested, the equations of the two triples would equate distinct frequencies, or force a frequency zero). Consequently a nonnegative vector in their span is a nonnegative integral combination of \(u,v\). In particular no return of length four lies in that span.

If there are exactly two triples and no length-four return, then \(T_5=T_7=0\) forces their second moments \(p_2\) equal. Indeed the equations are proportional to \(\sum c_m x_m\) and \(\sum c_m x_m p_2(m)\) since \(M_{3,2}=5p_2/6\).

## 3. The equal-second-moment branch

Equal second moments force disjoint triples. With at most five frequencies, both triples cannot be supported on three distinct frequencies. Both cannot be doubled triples either: a doubled triple is \((a,a,-2a)\), with \(p_2=6a^2\); equality would imply equal frequencies or opposite pairs. Thus one is doubled and the other has three distinct frequencies.

Let \(P=p_2(u)=p_2(v)>0\), \(Q_u=p_3(u)\), \(Q_v=p_3(v)\), with \(u\) doubled. We have \(Q_u^2\ne Q_v^2\): the elementary symmetric polynomials of a zero-sum triple are determined by \(P,Q\); equality of \(Q^2\) would make the triples identical or negatives of each other.

Suppose all returns through length 7 lie in the span of \(u,v\). The only possible lengths are 3 and 6, and the length-six returns are exactly \(2u,u+v,2v\). Put \(X=x_u,Y=x_v\); \(T_5=0\) gives \(Y=-X/2\), since \(c_u=3,c_v=6\). The triple return-tree generating function is
\[
\sum_{h\ge0}M_{3,2h}z^h
=\frac{1-Pz/6}{1-Pz+P^2z^2/4-Q^2z^3/9}.
\]
It follows either by summing the two ordered three-leaf tree shapes over all label orders, or by the zero-sum relation among three leaf weights. In particular
\[
M_{3,6}=3P^3/8+Q^2/9,\qquad
M_{3,8}=11P^4/48+11P Q^2/54.
\]
The length-six multinomial coefficients of \(2u,u+v,2v\) are \(15,360,90\). Hence their contribution to \(T_{11}\) is \(42(15X^2+360XY+90Y^2)=-5985X^2\), while the length-three contribution is \(A=(2/3)(Q_u^2-Q_v^2)X\ne0\). The length-three contribution to \(T_{13}\) is \((11P/6)A\); the length-six contribution is \((11P/3)(-5985X^2)\). The two equations cannot vanish together. Therefore a surviving equal-moment support necessarily has a third independent return of length at most 7.

## 4. All rank-three candidate row spaces

Form all rational spans of two distinct nonnegative triple vectors \(u,v\) and one return vector \(w\) of length 3--7, omitting pure powers. Retain rank three. Their kernels are 2-dimensional. Reject kernels on which a frequency is identically zero, two frequencies identically coincide, or two are identically opposite. Quotient by permutations of the five coordinates. This is a finite construction using no bound on integer frequencies.

The implementation represents each rational 3-space by its primitive signed ten 3-by-3 minors (Pluecker coordinates) and takes the minimum under permutations; equivalence is exact. The first row can be sorted and the second sorted in each equal-entry block of the first, with no loss because the remaining third row is fully enumerated. The retained spans number 769:
- 10 contain three triple returns, no length-four or length-five return;
- 97 contain two triples and at least one length-four return;
- 662 contain two triples and no length-four return.

These classifications are verified by enumerating every nonnegative return vector of the indicated lengths against an exact rational kernel basis.

Let the basis be integer vectors \(A,B\). Every rational frequency ray in this kernel has a representative \(s(t)=A t+B\), \(t\in\mathbb Q\), or the point at infinity \(A\). Additional independent returns through length \(L\) can occur only at the rational zeros of \((A\cdot m)t+B\cdot m\), plus infinity when applicable. Thus they form an explicitly enumerated finite set for each fixed \(L\).

## 5. The three types

**Three triples (10 spaces).** Away from additional independent returns through length 5, the three equations \(T_5,T_7,T_9=0\) give the zeroth, first, and second moments of the three quantities \(p_2(m)\), weighted by nonzero \(c_m x_m\). Here \(M_{3,4}=7p_2^2/12\). Equal second moments can occur only for disjoint triples and an equality class has at most two members on five frequencies. Thus at least one moment class is a singleton. Vandermonde inversion on the distinct moment values forces its nonzero weight to vanish, impossible.

**Two triples and a length-four return (97 spaces).** Use the two triples \(u,v\) and a length-four \(w\). Let \(g\) be the gcd of their maximal minors, the index of the generated rank-three lattice in its saturation. The preceding saturated-pair argument guarantees a basis \((u,v,h)\) of the saturation, where \(h=(w-a u-b v)/g\) for integers \(0\le a,b<g\). The program finds this vector and checks every maximal-minor gcd and every reconstructed integer coordinate of each return. This follows also by extending the primitive pair to a basis of the saturated lattice. Let the three basis monomials be \(X,Y,Z\in\mathbb C^\times\). The equation \(T_5=0\) sets \(Y=-(c_u/c_v)X\).

For every generic return through length 6, calculate its exact monomial in \(X,Z\) and its coefficient in \(\mathbb Q(t)\) by the displayed moment formula. Only \(U_0,U_1,U_2,U_3\) are needed. Normalize each polynomial by an invertible monomial; add the inverse equation \(X Z J-1=0\). A tracked polynomial reduction over \(\mathbb Q(t)\) produces explicit identities \(\sum F_i C_i=1\). Each identity is verified by exact multiplication, so the finder is not a trusted Groebner oracle. The certificate uses means through \(T_9\) for 74 spaces, and through \(T_{11}\) for the remaining 23. Include as exceptions every rational root of every coefficient denominator in the inputs and multipliers, every additional independent return through the actual certificate cutoff, and infinity. Exact factorization over \(\mathbb Q\) is used only to extract these rational roots. Outside this finite set, specialization of the identity is valid and excludes every nonzero complex amplitude tuple.

**Two triples, no length four (662 spaces).** The equal-second-moment branch must satisfy the quadratic
\[
\sum_i (u_i-v_i)(A_i t+B_i)^2=0.
\]
Its nonidentity is checked as an exact polynomial in each enumerated space (no root tolerance). Retain the rational roots and infinity if the leading homogeneous coefficient vanishes. By section 3, any support not already excluded must occur in such a space, or in one of the preceding two classes if extra triples or a length-four return occur.

## 6. Finite output and reproducibility

For each retained rational parameter, substitute an integer multiple of \(A t+B\), divide by the gcd, sort and quotient by simultaneous sign reversal. Discard zero, coinciding or opposite frequencies and cases that have already been excluded by a single triple or by the unequal-second-moment/no-length-four argument. The resulting union consists of 3,187 distinct primitive supports. This enumerated finite set is a sufficient exceptional set; it need not be the minimum possible set of supports requiring more equations.

Reproduce with Python and SymPy:

    python sims/laurent_five_short3_census_agent46.py --output /tmp/five_short3_census.json

The code contains the explicit 97 rational-function identity checks, independent exact lattice-coordinate verification, the 769-space classification, and output assertions. The associated lease-scoped push CI is on commit 9c02117d90158486cf27a4066de991067f4ba994. Final finite-stage checks and their code will be recorded separately. No claim is made here of an independent review, a Lean formalization, or external priority.

## 7. Scope

This is a finite reduction for all integer magnitudes at five modes with shortest return length three. It builds on the previously established Riccati obstruction and the prior A13/A130 four-frequency results. The length-two five-mode stratum is treated separately. The unrestricted Gasymov conjecture, the original project problem count, and external priority status are unchanged.
