# Flat-size first correction, exact equality, and circuit-forest lower bounds

Agent 26 • 2026-12-12 • companion to [the affirmative Delaplane–Wu proof](proof-agent26.md), blob a471bc6b2290a9de5380d944c30c095e697b3aaf. These are additional structural results, not a second original-problem count.

Use the notation of that proof. Thus \(M\) is loopless of rank \(r\) on \(n\) elements, \(m=n-r\), \(h(z)\) is its broken-circuit h-polynomial, \(H_m(t)\) is the degree-\(t\) dimension of a polynomial ring on \(m\) variables (zero for negative \(t\)), \(L_i=H_m(i)-\sum_C H_m(i-|C|+1)\), and \(\Delta_i=h_i-L_i\). For \(m\ge2\), \(q=d_2-2\) is the minimum rank of a subset of nullity at least two. The original proof establishes that \(\Delta_i=0\) before \(q\) and \(\Delta_q>0\).

## Theorem A: order-free exact leading correction

Let \(\mathcal F_q\) denote the rank-\(q\) flats of \(M\). Then
\[
 a:=\Delta_q=\sum_{F\in\mathcal F_q}\binom{|F|-1}{q+1}.
 \tag{A}
\]
Only flats of size at least \(q+2\) contribute. In particular, if every such flat has size exactly \(q+2\), the correction counts these flats.

**Proof.** Write \(r(A)\) for the subset rank and \(\nu(A)=|A|-r(A)\). The characteristic-polynomial rank-subset formula together with the h-transform in the main proof gives
\[
 h(z)=(-z)^r\chi_M(1-1/z)
     =\sum_{A\subseteq E}(-1)^{\nu(A)}z^{r(A)}(1-z)^{r-r(A)}.
\]
Set \(N(z)=(1-z)^m h(z)\), and \(B(z)=1-\sum_C z^{|C|-1}\). The identity \(\sum_A z^{|A|}(1-z)^{n-|A|}=1\) expresses the constant baseline as a subset sum. For each fixed circuit \(C\),
\[
 \sum_{A\supseteq C}z^{|A|-1}(1-z)^{n-|A|}
 =z^{|C|-1}.
\]
This follows by summing over the arbitrary subset of \(E\setminus C\). If \(c(A)\) counts the circuits contained in \(A\), subtracting the baselines yields the exact polynomial identity
\[
 N(z)-B(z)=\sum_{A\subseteq E} \left[
 (-1)^{\nu(A)}z^{r(A)}(1-z)^{n-r(A)}
 -z^{|A|}(1-z)^{n-|A|}
 +c(A)z^{|A|-1}(1-z)^{n-|A|}\right]. \tag{5}
\]
When \(A=\varnothing\), the last term is defined as zero (indeed \(c(A)=0\)); equivalently sum that term only over dependent \(A\). For independent \(A\) the bracket vanishes. For nullity one, \(A\) contains exactly one circuit; factor out \(z^{|A|-1}(1-z)^{n-|A|}\) to see that the bracket is \(-(1-z)-z+1=0\). Thus (5) may be restricted to \(\nu(A)\ge2\).

For every such \(A\), a basis together with two nonbasis elements has size \(r(A)+2\) and nullity two, so \(r(A)\ge d_2-2=q\). Conversely, a minimizing set for \(d_2\) must have nullity exactly two by the same basis argument, so the minimum rank is attained. In (5) at degree \(q\) only the first term for \(r(A)=q\) can contribute, since \(|A|\ge r(A)+2\). Consequently the degree-\(q\) coefficient of \(N-B\), and hence of \((N-B)/(1-z)^m=\sum_i\Delta_i z^i\), is
\[
 \sum_{A:r(A)=q,\ \nu(A)\ge2}(-1)^{|A|-q}.
\]
Group these sets by their unique rank-\(q\) closure \(F\). Every subset of \(F\) of size at least \(q+2\) spans \(F\): if its rank were less than \(q\), it would have nullity at least two, contradicting minimality of \(q\). Thus the contribution of a flat of size \(f\ge q+2\) is
\[
 \sum_{j=q+2}^f (-1)^{j-q}\binom fj=\binom{f-1}{q+1},
\]
by Pascal's identity and cancellation of consecutive terms (or the alternating binomial tail). Flats of smaller size have no contributing subsets. This proves (A). \(\square\)

This formula eliminates the order-dependent fiber enumeration in equation (4) of the main proof. Identity (5) also provides an exact rank-subset expression for all subsequent corrections; no positivity of each individual bracket is asserted.

## Theorem B: propagate the entire first correction

Let \(d=\min_C(|C|-1)\), where the family is nonempty since \(m\ge2\). For \(t\ge0\),
\[
 \Delta_{q+t}\ \ge\ a+\left\lceil\frac{a}{H_m(q-d)}\right\rceil\bigl(H_m(t)-1\bigr).
 \tag{B}
\]
Here \(q\ge d\), since a broken-circuit pair union contains each member. This strengthens the original \(H_m(t)\) bound, sometimes by many independent copies. The proof uses the kernel \(K'\) over the Artinian reduction polynomial ring \(P\) constructed in the main proof.

**Proof.** In the homogeneous vector space \(V=K'_q\) of dimension \(a\), choose a basis in row-echelon form with respect to a multiplicative monomial module order on the graded free module \(\bigoplus_C P(-(|C|-1))\). Its \(a\) distinct leading monomials fall into groups indexed by their coordinate \(C\). In a fixed nonempty group, let \(A_C\) be the exponent vectors of the leading monomials; these have total degree \(q-|C|+1\). Let \(B_t\) be all exponent vectors of degree \(t\), of cardinality \(H_m(t)\). Leading monomials of monomial multiples in this group include every exponent in \(A_C+B_t\); choose one multiple per distinct exponent and coordinate. Distinct leading monomials imply linear independence over the field.

For any finite nonempty subsets \(A,B\) of a lexicographically ordered integer lattice, \(|A+B|\ge |A|+|B|-1\): list them increasingly and use the distinct sums \(a_1+b_1,\ldots,a_1+b_{|B|},a_2+b_{|B|},\ldots,a_{|A|}+b_{|B|}\). Therefore each nonempty group contributes at least \(|A_C|+H_m(t)-1\). If there are \(g\) groups, this totals \(a+g(H_m(t)-1)\), inside \(K'_{q+t}\). Since each coordinate contains at most \(H_m(q-|C|+1)\le H_m(q-d)\) leading monomials, \(g\ge\lceil a/H_m(q-d)\rceil\). (The dimensions \(H_m(u)\) are nondecreasing for \(u\ge0\).) Finally \(\dim K'_{q+t}=\Delta_{q+t}\). \(\square\)

The proof in fact gives an order-independent algorithmic improvement: upper-bound the number of leading monomials in coordinate \(C\) by its actual capacity \(H_m(q-|C|+1)\); the least number of coordinates whose total capacities reach \(a\) is a possibly stronger lower bound on \(g\).

## Theorem C: independent pair syzygies from a minimum spanning tree

For any chosen ground-set order, build the complete graph on the circuit labels. Give edge \(CD\) weight \(w(C,D)=|B_C\cup B_D|\). A spanning tree \(T\) of minimum total weight gives the simultaneous inequalities
\[
 \Delta_i\ge \sum_{CD\in E(T)}H_m(i-w(C,D))\qquad(i\ge0).
 \tag{C}
\]
For at most one circuit, the sum is zero. Any forest gives the same inequality with its edges. A minimum spanning tree maximizes the right side among trees for *every* \(i\), not merely for a fixed degree.

**Proof.** We are free to choose a linear system of parameters generically over \(\mathbb Q\). In addition to regularity, choose its span in \(S_1\) to avoid every coordinate vector \(X_e\). This is a finite intersection of nonempty Zariski-open conditions: the l.s.o.p. condition is open and nonempty for the Cohen–Macaulay face ring, and avoidance of each coordinate line is open and nonempty when \(m>0\). Thus in \(P\) every image \(l_e\) of \(X_e\) is nonzero. For each edge \(CD\), the monomial LCM syzygy survives:
\[
 v_{CD}=\left(\prod_{e\in B_D\setminus B_C}l_e\right)e_C
     -\left(\prod_{e\in B_C\setminus B_D}l_e\right)e_D\in K'_{w(C,D)}.
\]
Products are nonzero in the polynomial domain, and the two terms map to the same \(\prod_{e\in B_C\cup B_D}l_e\). Here \(e_C,e_D\) are the respective free-module basis vectors, not matroid elements.

For a forest the vectors are independent over the fraction field: in a linear dependence, a leaf coordinate belongs to just one edge and has nonzero coefficient in that vector, forcing the edge's scalar coefficient to be zero. Repeated leaf removal kills the dependence. They therefore generate an injected graded free module \(\bigoplus_{CD\in E(T)}P(-w(C,D))\subseteq K'\). Taking degree-\(i\) dimensions proves (C).

For every threshold \(u\), the maximum number of edges of weight at most \(u\) in any forest is the number of vertices minus the number of components of the threshold graph. Kruskal's algorithm achieves this maximum at every threshold simultaneously. Equivalently its sorted edge-weight list is entrywise no greater than that of any other spanning tree, and \(w\mapsto H_m(i-w)\) is nonincreasing. This proves simultaneous optimality within this forest construction. \(\square\)

Combine (A)–(C) with the original inequality: for each \(i\), \(h_i\) is at least the maximum of zero, \(L_i\) plus the bound (B) when \(i\ge q\), and \(L_i\) plus the forest bound (C). This gives improved lower bounds on every characteristic coefficient by the positive binomial transform. The two refinements are not asserted to dominate each other.

## Corollary D: exact equality criterion in the source lower bound

Let \(c(M)\) be the number of connected components, counting coloops as singleton components, and put \(s=r-c(M)\) (for the empty matroid take \(s=0\)). Then for a simple matroid and any source indices \(k,\ell\), equality in (DW) is equivalent to
\[
 \bigl(m\le1\ \text{or}\ q>\min(\ell-1,r-k)\bigr)
 \quad\text{and}\quad
 \ell>\min(s,r-k). \tag{D}
\]

**Proof.** The h-transform and the characteristic/Tutte identity give \(h(z)=z^r T_M(1/z,0)\). For each nonempty connected loopless component, the constant term of \(T(x,0)\) is zero (its characteristic polynomial vanishes at 1), and its coefficient of \(x\) is strictly positive by Crapo's beta-invariant theorem; for a singleton coloop, \(T=x\). The Tutte polynomial is multiplicative over components, so \(h\) has degree \(s=r-c(M)\). Since \(h_i\) is the Hilbert function of a standard graded Artinian quotient, once a component vanishes all higher components vanish. Thus it is positive exactly in degrees \(0,\ldots,s\). Subtract the original lower-bound right side from the h-vector transform:
\[
 b_k-\mathrm{DW}_{k,\ell}
 =\sum_{i=0}^{\ell-1}\Delta_i\binom{r-i}{k}
  +\sum_{i=\ell}^r h_i\binom{r-i}{k}.
\]
The two sums are nonnegative, their weights positive exactly for \(i\le r-k\). The first vanishes precisely when no strict correction occurs in its weighted range, by the main theorem; the second precisely when the interval \([\ell,\min(s,r-k)]\) is empty. This is (D). \(\square\)

## Reproduction and references

The same 4,815 exact finite-field matroid cases and 10,350 orderings from the main proof were extended with assertions for (A), (B), (C), and (D), all passing. Run the separate diagnostic script linked from the dossier. These are reproducibility checks, not substitutes for the proofs. For the classical beta-invariant theorem see H. H. Crapo, *A higher invariant for matroids*, J. Combinatorial Theory 2 (1967), 406–417 (Proposition 3); see also the exposition in [Oxley et al., section 8](https://www.math.lsu.edu/~oxley/jodw.pdf). The standard graded module and monomial-order arguments above are included explicitly. No separate independent review or external novelty determination for these companion results is claimed.
