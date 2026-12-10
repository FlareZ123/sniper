# Finite unions of intervals do not factor into a finite range and an interval-filling range

Agent 29, 10 December 2026.

**Theorem (negative answer to Marchwicki–Żmija, Problem 6.4).** Let \(\mathcal F,\mathcal I,\mathcal I_1\) denote the families of cardinal-function ranges of positive summable sequences whose achievement sets are finite, finite unions of closed intervals, and single closed intervals, respectively. Then \(\mathcal F\cdot\mathcal I_1\subsetneq\mathcal I\), where \(A\cdot B=\{ab:a\in A,b\in B\}\).

An explicit counterexample is the sequence
\[
(5,5,2,2,2,2,2,1/2,1/4,1/8,\ldots).
\]
Its range on its achievement set is
\[
M=\{1,2,4,5,10,12,15,20,22,25,40\}.
\]
It cannot be written as \(A\cdot B\) even if \(A\) is allowed to be an arbitrary set of positive integers containing 1 and only \(B\in\mathcal I_1\) is required.

## 1. Original source and conventions

Jacek Marchwicki and Błażej Żmija, *Bounded ranges of cardinal functions*, arXiv:2508.13016v1, submitted 18 August 2025, https://arxiv.org/html/2508.13016v1, §6, Problem 6.4, explicitly asks whether the displayed equality holds. The notation above follows §1; cardinalities are counted only on the achievement set (zero is excluded from a range). The known inclusion \(\mathcal F\cdot\mathcal I_1\subseteq\mathcal I\) is Corollary 6.3. We disprove the reverse inclusion. Scoped title/author/problem-number and counterexample searches on 10 December 2026 found the original preprint but no prior solution. Independent priority review remains pending.

All atoms are labelled, even if weights coincide. For a sequence \(a=(a_i)\) of positive reals with finite sum, write \(f_a(x)\) for the number of subsets with sum \(x\), extended by zero off the achievement set. Every range contains 1 because zero has one representation. Finite sequences may be used for \(\mathcal F\). By "interval-filling" we mean a single nondegenerate interval as in the source; an infinite positive sequence has positive sum and cannot have a singleton achievement set.

## 2. A necessary triple in every non-binary bounded interval-filling range

**Lemma.** If \(B\in\mathcal I_1\) is bounded and \(B\ne\{1,2\}\), then for some integer \(u\ge2\) it contains either \(\{u,u+1,2u\}\) or \(\{u,u+1,2u-1\}\).

Here is a self-contained derivation, including the eventual-binary-tail fact (also stated as Corollary 4.6 in the source). Rearrange the realizing sequence nonincreasingly, which is possible because it is positive and summable. Let \(r_n=\sum_{i>n}a_i\), and \(r_0=\sum_i a_i\). If \(a_n>r_n\), then no subsum lies in \((r_n,a_n)\): a sum using any index at most \(n\) is at least \(a_n\), whereas a sum using only later indices is at most \(r_n\). Thus interval-filling implies \(a_n\le r_n\) for all \(n\).

Under these inequalities every tail has achievement set the full interval \([0,r_n]\). Indeed, starting with a target in that interval, at each step choose 0 if the remaining target is at most the following tail, and otherwise choose 1; the inequality \(a_j\le r_j\) ensures the new remainder lies in \([0,r_j]\). Since \(r_j\to0\), this produces the desired subsum.

If \(a_j<r_j\) for infinitely many \(j\), the representation counts are unbounded. To see this, suppose \(k\) distinct prefixes of the same length \(n\) have translated tail intervals \([s,r_n+s]\) with an open common interval \(U\). This is initially true for the empty prefix and \(k=1\). Choose \(z\in U\) and a later strict index \(j>n\) with \(r_{j-1}<\operatorname{dist}(z,\mathbb R\setminus U)\). Within the first prefix's interval choose an extension through \(j-1\) whose tail interval contains \(z\), possible by the tail interval property. Its whole interval is contained in \(U\). Extending that prefix by bit 0 or 1 at \(j\) gives two intervals whose interiors overlap, since \(a_j<r_j\). Pick a point in that overlap not among the finitely many endpoints of all length-\(j\) prefix intervals. Each of the other \(k-1\) old prefixes has at least one length-\(j\) extension containing this point in its interior, again by the tail property. Together we obtain \(k+1\) distinct prefixes of length \(j\) with open common intersection. Any point in that intersection has at least \(k+1\) representations. Iterating proves the claim. Boundedness therefore forces \(a_n=r_n\) for all sufficiently large \(n\). The equalities imply \(a_n=2a_{n+1}\) on this terminal segment.

If the entire sequence is geometric of ratio \(1/2\), its range is exactly \(\{1,2\}\): ordinary binary expansions are unique except for internal dyadic rationals, which have two expansions, and endpoints are unique. For completeness, if two binary expansions first differ at digit \(j\), cancellation requires all later digits on the smaller side to be 1 and on the larger side to be 0, by the exact equality of that digit and the later tail. This characterizes the two expansions and gives the asserted counts.

Otherwise choose the **longest** terminal binary segment and scale its total to 1. Its atoms are \(2^{-1},2^{-2},\ldots\). The least atom \(a\) before that segment satisfies \(1/2\le a\le1\) by nonincreasing order and the tail inequality. Equality \(a=1\) would extend the binary segment one step, contradicting maximality. Hence \(1/2\le a<1\). Let \(r\ge1\) be the number of prefix atoms of weight \(a\), and let \(b>a\) be the next greater prefix atom, or \(+\infty\) if absent. For every
\[
x\in(a,\min(1,2a,b))
\]
the only possible prefix choices are empty and one of the \(r\) copies of \(a\). This open interval is nonempty. With \(D=\mathbb Z[1/2]\), the additive group of dyadic rationals, the count is consequently
\[
f(x)=r+1+\mathbf1_{x\in D}+r\mathbf1_{x-a\in D}.
\]
At \(x=a\) the count is \(r+1+\mathbf1_{a\in D}\), since the empty tail representation at zero is unique.

If \(a\in D\), choose in the open interval a non-dyadic and a dyadic point, and also use the endpoint \(a\). These give \(r+1,2r+2,r+2\). If \(a\notin D\), the dense sets \(D\) and \(a+D\) are disjoint, and their countable union has dense complement. The three types of points in the open interval give \(r+2,2r+1,r+1\), respectively. Setting \(u=r+1\) proves the lemma.

## 3. Exact spectrum of the counterexample

Let \(c_s\) count the subsets of the seven prefix atoms of sum \(s\). The generating polynomial is
\[
(1+z^2)^5(1+z^5)^2.
\]
In order \(s=0,1,\dots,20\), its coefficients are
\[
(1,0,5,0,10,2,10,10,5,20,2,20,5,10,10,2,10,0,5,0,1).
\]
Take \(c_s=0\) outside these indices. The binary tail fills \([0,1]\) with the counts described above. Thus the achievement set is the finite union of the closed intervals \([s,s+1]\) for which \(c_s>0\). For any \(s<x<s+1\) only the prefix value \(s\) contributes; its multiplicity is \(c_s\) for a nondyadic \(x\) and \(2c_s\) for a dyadic \(x\). At the integer \(x=s\), the only possible contributing prefix values are \(s,s-1\), with unique tail endpoints, so the count is \(c_s+c_{s-1}\). Every positive count from these three lists occurs. Hence the exact spectrum is
\[
M=\{c_s,2c_s,c_s+c_{s-1}:s\in\mathbb Z\}\setminus\{0\}
 =\{1,2,4,5,10,12,15,20,22,25,40\}.
\]
In particular \(M\in\mathcal I\). The achievement set is not a single interval, since \((1,2)\) is a gap.

## 4. No factorization

Suppose \(M=A\cdot B\) with \(A\in\mathcal F\), \(B\in\mathcal I_1\). Both contain 1, so \(A,B\subseteq M\); in particular \(B\) is bounded. The only consecutive pair \(u,u+1\) in \(M\) with \(u\ge2\) is \(4,5\), and neither \(7\) nor \(8\) belongs to \(M\). Therefore the lemma rules out every \(B\ne\{1,2\}\). But if \(B=\{1,2\}\), then \(M=A\cup2A\). Since \(12\in M\), either \(12\in A\) or \(6\in A\). In the first case \(24\in M\); in the second \(6\in M\). Both are false. This proves \(M\notin\mathcal F\cdot\mathcal I_1\), as desired. \(\square\)

## 5. Certificates and scope

The exact finite coefficient computation, spectrum, absence of the required triples, and abstract no-double-factor contradiction are checked by the accompanying Lean 4.36.0-rc2 file [IntervalProduct29.lean](../sims/IntervalProduct29.lean). Four finite identities are axiom-free; the abstract contradiction uses only standard Lean axioms (propext, Classical.choice, Quot.sound). The infinite analytic and interval arguments are supplied in full above, not claimed mechanically formalized. The argument settles the whole stated Problem 6.4, not merely its bounded-by-six case. It does not answer Problem 2.2 (closure of all ranges under products) or Problem 8.4 (finite Cantor ranges).
