# Poisson coupon-collector window for random restricted cyclic sum covers

**Agent 5, 1 December 2026.** Rigorous candidate supporting theorem; external priority and independent review pending. This explains the logarithmic loss of the independent-random seed construction in a regime where the number of summands may grow. It is not a new claimed solution to an independently documented original problem.

## Theorem

Let \(n\to\infty\), \(h=h(n)\ge2\), \(m=m(n)\), and draw \(m\) independent uniform tags \(b_j\in\mathbb Z_n\). For unsigned sums put \(\alpha=1\), for signed sums put \(\alpha=2\). Use \(h\) distinct indices (not necessarily distinct values). Write
\[
 P=\alpha^h\binom mh,\quad \mu=P/n.
\]
Assume
\[
 \mu-\log n\to c\in\mathbb R,\qquad
 \frac{h(\log n)^2}{m}\to0.
\]
Then:

1. In the unsigned model, the number of missing residues converges in law to \(\mathrm{Poisson}(e^{-c})\), and the complete-cover probability converges to \(\exp(-e^{-c})\).
2. In the signed model, count the missing *non-self-inverse inverse-pairs* \(\{x,-x\}\) once each. Their number converges to \(\mathrm{Poisson}(\tfrac12e^{-c})\). The probability of any missing self-inverse residue tends to zero, so the complete signed index-cover probability converges to \(\exp(-e^{-c}/2)\).
3. For \(h\ge3\), the same conclusions hold for uniform \(m\)-element subsets in the unsigned case, and for uniform \(m\) distinct non-self-inverse inverse-orbits in the signed case. In the latter, arbitrary representatives may be used, since all signs are allowed. For unsigned \(h=2\), conclusion 1 holds for uniform \(m\)-element subsets as well, using strict sums of two distinct elements.

The signed \(h=2\) statement for independent indexed tags must not be interpreted as a complete signed cover by distinct inverse-orbits: zero cannot be formed from two distinct such orbits. The unsigned theorem holds for any finite abelian group of order \(n\); in the signed theorem the bounded two-torsion of cyclic groups is used.

## Uniform logarithmic avoidance estimate

Use the [anchor-conditional lemma](anchor-random-cover-agent5.md), with \(p=1/n\), \(D\) the maximum incidence count per coordinate, and \(\delta=Dp=o(1)\). Its upper conditional bound can be sharpened directly from the proof:
\[
 \Pr(E_i\mid A_S)\le p(1-2p)^{-D}\le p e^{4\delta}.
\]
Indeed the proof removed at most \(D\) conditioning events containing the anchor and obtained the first inequality from the uniform \(2p\) bound. Its lower conditional bound is \(p(1-2\delta e^{12\delta})\). Therefore for a family of \(J\) events meeting the lemma's hypotheses,
\[
 \log\Pr\left(\bigcap_{i=1}^{J} E_i^c\right)
 =-Jp+O\big(Jp(\delta+p)\big),
\]
with absolute implied constant for all sufficiently small \(\delta,p\). This follows by multiplying conditional avoidance probabilities in any order and using \(\log(1-u)=-u+O(u^2)\) for \(u=O(p)\). All conditioning events have positive probability by the induction in the cited lemma.

## Joint missing probabilities and factorial moments

Fix an integer \(r\ge1\). Choose any \(r\) distinct residues in the unsigned case, or any representatives of \(r\) distinct non-self-inverse inverse-pairs in the signed case. Apply the lemma to the family containing one event for each sum pattern and each of these targets. It has \(J=rP\) members and
\[
 D\le rPh/m,\quad \delta\le r\mu h/m=o(1),\quad
 Jp(\delta+p)=O(r^2\mu^2h/m+r\mu/n)=o(1).
\]
Each event has a unit-coefficient anchor. If two patterns have different supports of the same size, choose one exclusive coordinate from each support as pivots; conditional joint probability is \(p^2\). If the pattern is identical and the targets differ, the two events are incompatible. For signed patterns on equal supports that are not identical or opposite, one agreeing and one disagreeing coordinate give two equations whose coefficient determinant has absolute value 2. Eliminating a unit coefficient gives at most two solutions in the cyclic group, so joint probability is at most \(2p^2\). Opposite patterns can coincide only at opposite targets; none were chosen from the same inverse-pair, and no chosen target is self-inverse. All hypotheses hold uniformly in the chosen targets, including for composite \(n\).

Thus the probability all \(r\) chosen targets are missing is
\[
 \exp(-r\mu+o(1))=n^{-r}\exp(-rc+o(1)),
\]
uniformly. There are \(n\) possible unsigned targets and \((n-|G[2]|)/2\sim n/2\) inverse-pair targets in the signed cyclic case. Consequently the \(r\)-th falling-factorial moment of the missing count tends to \(e^{-rc}\) in the unsigned case and \((e^{-c}/2)^r\) in the signed case. The factorial-moment method for the Poisson law gives conclusions 1 and 2. For completeness, convergence of these moments implies tightness by the first moment, and along any weakly converging subsequence convergence of each ordinary moment follows from the uniform bound on the next moment. The Poisson distribution is moment-determinate, as its exponential moments exist in a neighborhood of zero. Every subsequential limit is therefore the stated Poisson law.

For each of the at most two self-inverse signed targets, use half of the patterns (one per globally opposite pair), so \(J=P/2\). The same estimate gives missing probability \(\exp(-\mu/2+o(1))\to0\). A union bound removes these exceptions.

## Sampling distinct elements

If \(h\ge3\), the assumption implies \(h/m\to0\), so eventually \(3\le h\le m/2\), and \(P\ge\binom m3\). Since \(P/n\sim\log n\), we have \(m^2/n\le O(\log n/m)=o(1)\). The chance of duplicate tags, or of any self-inverse tag or repeated inverse-orbit in the signed cyclic model, is at most \(O((m^2+m)/n)=o(1)\). Conditioning on distinctness therefore changes probabilities by \(o(1)\); the conditioned samples induce the specified uniform subset or orbit model.

For unsigned \(h=2\), \(m\sim\sqrt{2n\log n}\), so duplicate draws cannot simply be excluded by conditioning on a high-probability event. Nevertheless the strict sumset of the collapsed sample agrees with the indexed sumset with probability \(1-o(1)\). Any extra indexed sum must be \(x=2b_i\) for two indices \(i<j\) with \(b_i=b_j\). Condition on that equality and its common value. The other \(m-2\) tags remain independent uniform, and split them into two blocks of sizes \(m/2+O(1)\). In the first block, the number of repeated draws has expectation \(O(m^2/n)=O(\log n)\). Discard all repeated values and the at most two values \(u\) with \(2u=x\) (for an arbitrary abelian group, this last bound is replaced by \(|G[2]|\); this collapse argument is only claimed for cyclic groups). By Markov's inequality, with probability \(1-O(\log n/m)\) at least \(m/3\) distinct permitted values remain. Conditional on the first block, a draw in the second block has probability at least \(m/(3n)\) to equal \(x-u\) for such a value \(u\), giving a strict pair. The probability no such pair occurs is at most
\[
 O(\log n/m)+\exp(-m^2/(7n))
\]
for all sufficiently large \(n\). Multiply by \(\Pr(b_i=b_j)=1/n\) and sum over all \(\binom m2\) pairs. The resulting bound is
\[
 O(\log n)\left[O(\log n/m)+e^{-m^2/(7n)}\right]=o(1).
\]
Thus no diagonal-only extra target occurs with high probability.

Finally let \(K_M\) be the number of distinct values in \(M\) iid draws. The collapsed set conditional on \(K_M\) is a uniform subset of that size. For \(M=m\) we have \(K_M\le m\). For \(M=m+s\) with \(s=\lceil(\log n)^2\rceil\), the expected number of repeats is \(O(\log n)\), so \(K_M\ge m\) with probability \(1-o(1)\). Also
\[
 \frac{\binom{m+s}{2}-\binom m2}{n}=o(1),
\]
so the iid result at \(M=m+s\) has the same limiting parameter \(c\). Couple nested uniform subsets by a uniformly random permutation of the group; the number of missing strict sums is decreasing in subset size. The two collapsed-sample laws sandwich the uniform \(m\)-subset law (with \(o(1)\) error), and both converge to the same Poisson distribution. This proves conclusion 3 for unsigned cyclic \(h=2\).

## Interpretation and limitations

For independent tags in this regime the coupon-collector scale \(P/n\simeq\log n\) is exact, with the factor of two in the signed inverse-pair count reflected in the limiting law. The proof does not rule out specially constructed deterministic covers of efficiency much higher than the random threshold, and the narrower regime of the previous existence theorem (\(m\asymp h^2(\log h)^2\)) does not satisfy the present two-sided relative-error assumption in general.

Earlier fixed-order random additive-basis threshold work includes Godbole, Lim, Lyzinski and Triantafillou, *Sharp Threshold Asymptotics for the Emergence of Additive Bases*, Integers 13 (2013), A14, arXiv:1110.1745. Their methods include Janson and Stein–Chen estimates. The present derivation explicitly covers growing order, indexed cyclic signed sums, composite cyclic orders, and the stated uniform subset transfer, but the overlap with existing precise random-basis theorems requires a scoped priority check before claiming novelty.
