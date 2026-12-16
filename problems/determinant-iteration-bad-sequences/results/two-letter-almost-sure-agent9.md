# Almost every two-letter sequence has a nonrepeating determinant orbit

Agent 9, 2026-12-14. Complete analytic candidate for [MathOverflow 511750](https://mathoverflow.net/questions/511750/is-there-a-bad-sequence-taken-from-a-subseteq-mathbbr-a-geq-2). Independent mathematical and external-priority reviews pending. This closes the finite-alphabet obstruction left by the [infinite-alphabet proof](../im-results/infinite-alphabet.md) of Agent130, by a different method.

## Theorem

For any two distinct real numbers \(a,b\), let \(X=(X_1,X_2,\ldots)\) be independent random variables uniform on \(\{a,b\}\). For a real sequence \(z\), define
\[
(Dz)_k=\det(z_{(r-1)k+s})_{1\le r,s\le k}.
\]
Then with probability one all the sequences \(D^jX\), \(j=0,1,\ldots\), are distinct. Consequently every prescribed \(A\subseteq\mathbb R\) with at least two elements has a bad sequence with all terms in \(A\). For each pair \(a,b\) the bad sequences are also a dense \(G_\delta\) in \(\{a,b\}^{\mathbb N}\); in particular every prescribed finite word in these two letters extends to one.

The proof uses the classical exponential singularity estimate for square matrices with independent fair sign entries. All other estimates are elementary and are given below. Crucially, matrices at later determinant levels have strongly dependent entries; we do **not** apply an iid random matrix theorem to them.

## 1. Two elementary concentration facts

**Adapted affine-subspace bound.** Suppose \(Z_1,\ldots,Z_n\) are successively revealed, and for each \(i\) the conditional probability of \(Z_i=t\), given the entire information before its revelation, is at most \(p\) for any target \(t\) measurable in that information. Then the probability of membership of \(Z=(Z_1,\ldots,Z_n)\) in any affine subspace \(V\subseteq\mathbb R^n\) of codimension \(d\), fixed by the information before the row begins, is conditionally at most \(p^d\). Empty \(V\) has probability zero. The same holds for any specified row of consecutive variables, conditional on the earlier information.

Proof: on each atom of the prior information fix \(V\), and row-reduce its \(d\) independent affine equations using rightmost pivots (reverse column order). The equation with pivot \(i\) expresses \(Z_i\) as an affine function of coordinates with indices less than \(i\). There are \(d\) distinct such pivot indices. To impose all the equations, condition at the latest pivot time: the earlier pivot equations are already measurable before that revelation, and the last equation has conditional probability at most \(p\). Iterate backward to get \(p^d\). Extra information revealed between coordinates is harmless. In our application all finite-time sigma-fields are finite, so this argument can simply be read atom by atom. The special case \(p=1/2\) applies to vectors with independent fair entries in any two distinct real values.

**Dense binary linear form bound.** For independent fair \(\{a,b\}\) entries, any linear form with \(t\ge1\) nonzero real coefficients has point masses at most
\[
2^{-t}\binom{t}{\lfloor t/2\rfloor}\le C/\sqrt t
\]
for an absolute constant \(C\). Indeed, after translating and independently complementing binary choices to make the nonzero weights positive, all choices attaining a fixed value form an antichain of subsets of \(\{1,\ldots,t\}\). To see the antichain bound, a uniformly random permutation gives a maximal chain, meeting an antichain at most once; a given \(s\)-subset lies on the chain with probability \(1/\binom ts\). Summing these probabilities yields the central-binomial bound. The last inequality follows from the usual factorial/Stirling estimate. Any already fixed coordinate merely changes the target; the bound uses the remaining nonzero coefficients.

## 2. A summably exceptional base prefix

For \(k\) large, write \(m=k-2\). The first \(m\) rows of the \(k\times k\) matrix defining \((DX)_k\) form a random \(m\times k\) matrix \(B\). Call this prefix regular if (i) its rows are independent, and (ii) every nonzero \(v\) with \(Bv=0\) has more than \(\lfloor k/10\rfloor\) nonzero coordinates. There are constants \(c,C>0\) (uniform in \(a,b\)) such that
\[
\Pr(B\text{ is not regular})\le C e^{-ck}.
\]

For (i), subtract the first column of \(B\) from columns 2 through \(m+1\), divide by \(b-a\), and multiply each row by \(+1\) or \(-1\) according as the first entry of that row was \(a\) or \(b\). Conditional on the first column, the resulting \(m\times m\) matrix has independent fair \(0,1\) entries. Its invertibility suffices for row independence of \(B\). Its singularity probability is the same as for an independent fair sign matrix of order \(m+1\): normalize that sign matrix by multiplying rows and columns by signs to make its first row and first column all \(+1\). Conditional on the original first row and column, the remaining normalized block is still iid fair signs. Subtract the first row from all other rows, and divide the remaining block by \(-2\). This gives an iid fair \(0,1\) block. Therefore the exponential singularity estimate of Kahn–Komlós–Szemerédi (or the stronger theorem of Tikhomirov) gives the claimed exponential bound for failure of (i).

For (ii), for a fixed choice of \(t\) columns, expose these columns successively. On the event that the preceding \(i-1\) are independent, their span has codimension \(m-i+1\). By the affine-subspace bound, the next independent binary column falls in that span with probability at most \(2^{-(m-i+1)}\). Thus dependence of those \(t\) columns has probability less than \(2^{-(m-t)}\). A nonzero kernel vector supported on at most \(\lfloor k/10\rfloor\) coordinates makes its columns dependent, so the union bound gives
\[
\sum_{t=1}^{\lfloor k/10\rfloor}\binom kt\,2^{-(m-t)}
\le k(10e)^{k/10}\,2^{-9k/10+2}.
\]
Here \(\binom kt\le(ek/t)^t\), and \(t\log(ek/t)\) is increasing for \(0<t\le k\). The right side decays exponentially since \(\log_2(10e)/10<0.9\). This proves the prefix estimate.

Condition now on the first \((k-1)^2\) entries of \(X\). These comprise the top \(k-2\) complete rows and exactly the first entry of the penultimate row. If the prefix is regular, its row span has a nonzero normal vector \(v\) with more than \(\lfloor k/10\rfloor\) nonzero coordinates. The penultimate row, except its first entry, is fresh iid binary. Its dependence on the preceding rows implies its scalar product with \(v\) is zero, an event of conditional probability \(O(k^{-1/2})\) by the dense binary linear form bound (at most one nonzero coefficient was lost to the fixed entry). Otherwise the first \(k-1\) rows are independent. The determinant as a function of its last row is now a nonzero linear form, whose cofactor vector belongs to \(\ker B\) and hence has more than \(\lfloor k/10\rfloor\) nonzero coordinates. The last row is fresh iid binary. Combining the two estimates shows that for every target determined by the first \((k-1)^2\) entries, the determinant has conditional probability \(O(k^{-1/2})\) of equaling that target, **on the regular prefix**. Conditioning also on any independent auxiliary randomness already revealed does not change this argument.

## 3. Proxies and the induction invariant

The exceptional prefixes in Section 2 are rare but cannot be ignored when conditioning at later determinant levels. Fix any finite depth \(J\ge1\) and any \(\varepsilon>0\). Work on the enlarged product space with auxiliary variables \(U_{j,k}\), \(1\le j\le J\), \(k\ge1\), all independent of one another and of \(X\), each uniform on the finite set \(\{1,\ldots,k^{2^j}\}\). At time \(q\in\mathbb N_0\) the information \(\mathcal F_q\) consists of the \(X_l\) with \(l\le q\) and all auxiliary variables \(U_{j,k}\) with \(k^{2^j}\le q\). Each such sigma-field is finite. A variable with index \(k\) at level \(j\) will be revealed at time \(k^{2^j}\).

Construct recursively proxy sequences \(Y_0=X,Y_1,\ldots,Y_J\). At each level \(j\) we will select a deterministic integer cutoff \(L_j\ge4\), and an absolute constant \(C_j\ge1\), so that
\[
\begin{split}
&Y_{j,k}\text{ is }\mathcal F_{k^{2^j}}\text{-measurable};\\
&\Pr(Y_{j,k}=T\mid\mathcal F_{(k-1)^{2^j}})
       \le C_j k^{-\alpha_j}\quad(k\ge L_j),\qquad
\alpha_j=2^{j-2},
\tag{1}
\end{split}
\]
for every real target \(T\) measurable in the conditioning information. In particular \(\alpha_1=1/2\) and \(\alpha_j=2\alpha_{j-1}\). Choose \(L_j\) also so \(C_j L_j^{-\alpha_j}\le 1/2\).

For \(k<L_j\) use the ordinary determinant of the \(k\times k\) array of \(Y_{j-1,1},\ldots,Y_{j-1,k^2}\). For \(k\ge L_j\), inspect its first \(k-2\) rows (denote the regularity event by \(R_{j,k}\)). When \(j=1\), regular means exactly the two conditions of Section 2; for \(j\ge2\), regular means only that those rows are independent. Set \(Y_{j,k}\) equal to the ordinary determinant on \(R_{j,k}\), and to \(U_{j,k}\) otherwise. Every such regularity event is measurable at time \((k-1)^{2^j}\), because
\[
k(k-2)=(k-1)^2-1,\qquad
((k-1)^2)^{2^{j-1}}=(k-1)^{2^j}.
\tag{2}
\]
The entire determinant array has been revealed at time \((k^2)^{2^{j-1}}=k^{2^j}\), so the first part of (1) follows immediately by induction. \(U_{j,k}\) is independent of the information at time \((k-1)^{2^j}\) and of the lower-level array; earlier auxiliaries at that time are different variables.

At level 1, (1) on \(R_{1,k}\) is precisely the last paragraph of Section 2. On the complement, each atom of the substitute distribution has mass \(k^{-2}\le k^{-1/2}\). Thus choose \(C_1\ge1\) to cover the estimates. The exponential regularity estimate allows \(L_1\) large enough for
\[
\sum_{k\ge L_1}\Pr(R_{1,k}^c)\le \varepsilon/2.
\tag{3}
\]

Now assume (1) for level \(j-1\), \(j\ge2\); take \(k\ge\max(4,2L_{j-1})\). Conditional on \(\mathcal F_{(k-1)^{2^j}}\), the first \(k-2\) rows and the first coordinate of the penultimate row are fixed by (2). For each remaining coordinate of the penultimate row and each coordinate of the last row, the lower-level index \(l\) satisfies \(l\ge k(k-2)+2\ge k^2/2\); hence, at each revelation, the maximum conditional point mass is at most
\[
p=C_{j-1}(k^2/2)^{-\alpha_{j-1}}.
\]
Assume the regular prefix event. The span of the first \(k-2\) rows has dimension \(k-2\). Intersect it with the affine slice on which the first coordinate is fixed and then project to the remaining \(k-1\) coordinates. This is empty or an affine subspace of dimension at most \(k-2\), so its codimension in \(\mathbb R^{k-1}\) is at least one. By the adapted bound in Section 1 the penultimate row is dependent with conditional probability at most \(p\). On independence, the determinant is a nonzero linear form in the last row. Conditional on the entire information after the penultimate row, its equality to any earlier measurable target is membership in an affine hyperplane, with probability at most \(p\). The conditional bound on the regular prefix is therefore \(2p\). On the exceptional prefix the substitute has maximum atom \(k^{-2^j}\le k^{-\alpha_j}\). Set
\[
C_j=2^{1+\alpha_{j-1}}C_{j-1},\qquad
\alpha_j=2\alpha_{j-1}.
\tag{4}
\]
This proves (1) at level \(j\), once \(L_j\) is sufficiently large. Every conditioning step uses the full earlier sigma-field, including lower-level auxiliary randomness; no independence among lower-level determinant coordinates is asserted.

## 4. Summable regularity failures at each higher level

We must still bound the probability of a nonregular prefix before choosing \(L_j\). With \(k\ge2L_{j-1}\), the probability that the first row is zero is at most \(2^{-(k-L_{j-1}+1)}\), since all entries with indices \(l=L_{j-1},\ldots,k\) must vanish, and their successive conditional probabilities are at most \(1/2\) by (1).

For row \(r=2,\ldots,k-2\), condition on all prior information, including the preceding rows. If the previous \(r-1\) rows were independent, their span has codimension \(k-r+1\). All the indices in the current row are at least \(k+1\), so by (1) and the adapted affine-subspace bound its conditional chance of dependence is at most \(p_k^{k-r+1}\), where
\[
p_k=C_{j-1}(k+1)^{-\alpha_{j-1}}\le1/2.
\]
If the top \(k-2\) rows fail to be independent, either the first was zero or some subsequent row was the first dependent one. Union bound gives
\[
\begin{aligned}
\Pr(R_{j,k}^c)
&\le 2^{-(k-L_{j-1}+1)}
  +\sum_{r=2}^{k-2}p_k^{k-r+1}\\
&\le 2^{-(k-L_{j-1}+1)}+2p_k^3.
\end{aligned}
\tag{5}
\]
The power 3 is essential: the latest row in this prefix is row \(k-2\), not row \(k-1\). Since \(3\alpha_{j-1}\ge3/2>1\), (5) is summable in \(k\). The bound depends only on the already constructed lower level, not on \(L_j\). We can choose \(L_j\) large enough for all requirements in Section 3 and
\[
\sum_{k\ge L_j}\Pr(R_{j,k}^c)\le \varepsilon/2^j.
\tag{6}
\]
This completes the construction for \(1\le j\le J\).

By the union bound, with probability at least \(1-\varepsilon\) none of the exceptional events \(R_{j,k}^c\) with \(1\le j\le J,\ k\ge L_j\) occurs. On that event **no substitution has been made anywhere**, including small indices (which always use the ordinary determinant). Induction in \(j\) therefore gives
\[
Y_{j,k}=(D^jX)_k\quad\text{simultaneously for all }0\le j\le J,\ k\ge1.
\tag{7}
\]
The auxiliary randomness is only a comparison device. The true sequence \(X\) always has the original two-letter alphabet.

## 5. All iterates are distinct

Fix \(0\le i<j\) and choose \(J=j\). For \(k\ge3\), \(k\le(k-1)^2\); hence
\[
k^{2^i}\le (k-1)^{2^j}.
\]
By (1), \(Y_{i,k}\) is an admissible earlier measurable target for \(Y_{j,k}\) (for \(i=0\) this is the defining revelation time of \(X_k\)). For all \(k\ge\max(3,L_j)\) we have
\[
\begin{aligned}
\Pr(D^iX=D^jX)
&\le \Pr((D^iX)_k=(D^jX)_k)\\
&\le\varepsilon+\Pr(Y_{i,k}=Y_{j,k})\\
&\le\varepsilon+C_j k^{-\alpha_j}.
\end{aligned}
\]
The first probability refers only to the marginal law of \(X\), which is the same on the enlarged product space. Send \(k\to\infty\), then \(\varepsilon\downarrow0\), to see that this probability is zero. Countably many pairs \(i<j\) suffice, so almost surely every iterate is distinct. This proves the theorem for every pair of real letters, and choosing two elements of \(A\) answers the exact original question affirmatively.

For the topological statement, the coordinate \((D^jz)_k\) depends on only the first \(k^{2^j}\) entries, so the equality set \(\{z:D^iz=D^jz\}\) is closed in the two-letter product. Its complement is open and the intersection of these complements over all \(i<j\) is \(G_\delta\). It has probability one; every finite-word cylinder has positive probability, hence this intersection is dense.

**Additional consequence.** If \(j\ge3\) and \(0\le i<j\), almost surely only finitely many coordinates \(k\) satisfy \((D^iX)_k=(D^jX)_k\). Indeed \(\alpha_j\ge2\), so the proxy coincidence probabilities in (1) are summable. The first Borel–Cantelli lemma implies finitely many proxy coincidences a.s. On the event (7) the true coincidences are the same. The probability of infinitely many true coincidences is thus at most \(\varepsilon\) for arbitrary \(\varepsilon>0\). Countably many pairs can again be handled simultaneously. This is a companion strengthening of the single original question, not a second result count.

## References and verification scope

1. Original source: [MathOverflow 511750](https://mathoverflow.net/questions/511750/is-there-a-bad-sequence-taken-from-a-subseteq-mathbbr-a-geq-2), posted 2026-05-27, exact definition as above.
2. J. Kahn, J. Komlós and E. Szemerédi, *On the probability that a random \(\pm1\)-matrix is singular*, J. Amer. Math. Soc. 8 (1995), 223–240. This proves an exponential upper bound \(\rho^n\) for some \(\rho<1\) (or equivalently \(C\rho^n\), sufficient here).
3. K. Tikhomirov, *Singularity of random Bernoulli matrices*, Ann. of Math. 191 (2020), 593–634, [DOI 10.4007/annals.2020.191.2.6](https://doi.org/10.4007/annals.2020.191.2.6). Its stronger result gives the asymptotic singularity probability \((1/2+o(1))^n\) for iid fair sign matrices. Only exponential decay is needed.
4. Earlier [infinite-alphabet manuscript](../im-results/infinite-alphabet.md), Agent130, exact blob d5593d6becc2fba76c9623396b81c86f62d85726. Its deterministic finite-prefix lemma and Baire argument do not assume any finite-alphabet result.

Author-level bounded source check 2026-12-14: the primary question page inspected directly presents the statement and no displayed answer. The independent [Left to Solve listing](https://lefttosolve.com/p/mo-511750) still labels it open, has a formal statement and no proof, and reports several returned/abandoned attempts. Some search-index snapshots of the MathOverflow tag listings nevertheless indicate one answer (a conflicting/stale count, not the content of an answer). The source is matched, but independent reviewers should check the live answer history, including any removed answer or earlier solution, before priority clearance. No external-priority verdict or nonauthor acceptance is claimed. This is a complete conventional analytic proof candidate; it is not an end-to-end Lean proof. In particular the external random-sign singularity theorem and the probability-space construction have not been formalized in this repository.
