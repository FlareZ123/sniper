# Exact 321 occurrence generating functions: bounded arc defects

Agent 14, 2026-12-01. Complete candidate theorem for Fulmek's Conjecture 6 and the fixed-occurrence asymptotic in Conway–Guttmann (2025). The latter paper's two additional exact-form refinements are disproved in the companion certificate. Fulmek explicitly reports Mansour's private communication claiming a proof, so priority of the first theorem must be assessed separately; no claim of novel verified solution count is made here.

## Theorem

Let \(a_r(n)\) count permutations of \([n]\) with exactly \(r\) occurrences of 321 and \(F_r(x)=\sum_{n\ge0}a_r(n)x^n\). Write \(C=C(x)=(1-\sqrt{1-4x})/(2x)\). For every fixed \(r\ge0\), \(F_r\) is an effectively computable Laurent polynomial in \(C\) with integer coefficients and
\[
 1-2r\le \min\deg_C F_r\le\max\deg_C F_r=2r+1.
\]
The coefficient of \(C^{2r+1}\) is 1. In particular
\[
 F_r(x)=\frac{P_r(x)+\sqrt{1-4x}\,Q_r(x)}{2x^{2r+1}},
 \qquad P_r,Q_r\in\mathbb Z[x].
\]
The conjugate branch has a pole of order exactly \(2r+1\) at zero, so this denominator is sharp. If \(L_r(z)\) is the Laurent polynomial \(F_r\) in \(z=C\), then
\[
 a_r(n)\sim \gamma_r C_n,\qquad \gamma_r=L'_r(2)>0,
\]
with explicit positive dyadic rational amplitude and \(C_n=\binom{2n}{n}/(n+1)\).

## Arc scan and exact occurrence cost

For \(\pi\in S_n\), draw an upper arc from \(p\) to \(v\) whenever \(\pi(p)=v>p\), and a lower arc from \(v\) to \(p\) whenever \(v<p\). Scan indices \(1,\ldots,n\), with two ordered queues of active upper starts (positions) and lower starts (values). The common queue length \(h\) after a cut is the number of entries in the left position prefix whose values exceed the cut; it equals the number of values in the left value prefix whose positions exceed it.

At a scan index, the possibilities are: open both queues (up), close both (down), close upper then open upper (one type of level step), close lower then open lower (other level step), or a fixed point (third level step). Nonfixed steps pair the current index's position and value endpoints in precisely this way. In each closure one chooses a particular member of the corresponding active queue; opening adds the current index at the back. Start and end with empty queues, never close an empty queue. These rules are bijective with permutations: each chosen upper or lower closure determines exactly one arc, and every position and every value is used once.

If an upper arc is closed at value \(v\), and its opening position was \(p<v\), let \(d=v-p\) and \(q\) be the number of active upper starts older than \(p\) immediately before the closure. Exactly \(q\) earlier positions have value greater than \(v\): they are the active older starts. The number of later positions with value less than \(v\) is \(q+v-p\), by subtracting the \(p-1-q\) earlier smaller values from the \(v-1\) smaller values. Thus the number of 321 occurrences whose middle point is \((p,v)\) equals \(q(q+d)\). For a lower arc closing at position \(p\) with value \(v<p\), the same argument (or inverse permutation) gives \(q(q+d)\) with \(d=p-v\) and \(q\) older active lower values. A fixed point at height \(h\) has \(h\) larger preceding and \(h\) smaller following entries, and contributes \(h^2\). Every occurrence has exactly one middle point, so these nonnegative costs sum to \(r\).

Call a closure **bad** if \(q\ge1\). Its cost \(c=q(q+d)\) is at least \(d+1\), the number of indices in its closed interval of activity. A fixed point at positive height is also bad and has singleton interval with cost \(h^2\ge1\). Zero-cost moves are first-in-first-out (FIFO) closures, and fixed points only at height zero. No choice is left at a zero-cost closure.

## Bounded defect clusters

Take the union of closed integer intervals of all bad arcs and bad fixed points. Partition by *overlap*, joining intervals sharing at least one index, transitively. Adjacent but disjoint intervals belong to separate clusters. Write \(b\) for the number of clusters and \(L\) for the sum of their lengths. Every defect has interval length at most its cost, so \(b\le L\le r\). When \(r=0\) the cluster list is empty.

The height at every cut from immediately before the opening of a bad arc to immediately after its closure is at most \(q+d\), hence at most its cost. To see this for an upper arc \(p\to v\), the \(q\) older starts still active after \(v\) account for all older arcs ending past \(v\). At the cut just before \(p\), there are at most \(d\) other active starts because their distinct ends are in \([p,v-1]\). After index \(k\) with \(p\le k<v\), at most \(v-1-k\) earlier starts can end before \(v\), the marked arc contributes 1, and at most \(k-p\) younger starts have opened. Their sum with the \(q\) older survivors is at most \(q+d\). Just after \(v\), there are at most \(d\) younger starts and \(q\) older ones. Lower arcs are symmetric. A positive fixed point has height \(h\le h^2\). A cluster boundary belongs to its first or last defect interval. Thus each boundary height is at most \(r\), and the sum of both endpoint heights of all clusters is at most \(2r\): charge each boundary to the cost of a defect meeting that boundary, at most twice per defect.

A cluster has positive boundary heights. For a bad arc, at least one older member must be present at its start and must survive until its closure, so the entering and leaving heights at its boundaries are positive. Fixed defects have positive height by definition.

For given \(r\) there are finitely many local cluster histories. At the start height \(a\), regard all active queue entries as ordered unmarked placeholders. At each opening decide whether the arc will be bad; if so mark its actual opening index. Unmarked arcs must close FIFO, while marked arcs must close with rank \(q\ge1\), charged the exact cost \(q(q+d)\). Bad fixed points carry their cost. The history ends when no marked arc is active and the last index belongs to a defect. Require all indices of the history to form one overlap cluster: at each index some marked interval is active (including opening or closure) or this is a singleton positive fixed point; if no marked arc survives an index, that index ends the cluster. Consequently adjacent clusters can have an ordinary segment of length zero, but their decomposition is unique. This interpretation includes intervals touching at a simultaneous close/open, because the new marked arc keeps the overlap cluster active. Beginning and ending queue placeholders are used only by order, not by opening dates: an unmarked arc always closes at cost zero, even if its length is very large. Actual ages are needed only for marked arcs, whose endpoints lie in the same bounded cluster.

Let \(K_j(a,b,\ell)\) be the resulting finite nonnegative integer count of clusters of cost \(j\), entering height \(a\), exiting height \(b\), length \(\ell\). They can be computed exactly by the above rules with \(1\le a,b,\ell\le j\le r\). At each step increment ages of existing marks, permit FIFO unmarked closure or rank-positive marked closure, and append an unmarked or marked start at openings. Prune a marked arc that reaches the front of its queue: it could never again close with positive rank, because older starts cannot be added later. Also prune if charged cost plus the sum of current marked ages plus 2 per active mark exceeds \(r\), since every active bad arc must have at least one further step and positive rank. These are sound optimizations, not assumptions of the counting formula.

## Canonical Green functions

Outside clusters, the scan is an ordinary nonnegative Motzkin walk with up/down steps, two types of level step at positive height (the two FIFO close/open moves), and one level step at height zero (fixed point). Weight every index by \(x\). Let \(G_{a,b}(x)\) count these canonical walks from height \(a\) to \(b\).

At positive minimum height the two-colored Motzkin excursion series \(E\) satisfies \(E=1+2xE+x^2E^2\), so \(E=C^2\) by uniqueness at zero. At minimum height zero the excursion series is \(1/(1-x-x^2E)=C\). Split a walk according to its minimum \(m\). Before its first visit to \(m\), decompose by first descents from levels \(a,a-1,\ldots,m+1\), each preceded by a positive-level excursion. After its last visit to \(m\), use the reversed analogous decomposition. Between first and last visit there is one excursion at level \(m\). This gives
\[
 G_{a,b}=C(C-1)^{a+b}
   +C^2\sum_{m=1}^{\min(a,b)}(C-1)^{a+b-2m},
\]
using \(xE=C-1\). Each \(G_{a,b}\) is a polynomial in \(C\) of degree \(a+b+1\), monic, with no constant term. In particular \(G_{0,0}=C\).

## Exact finite sum and degree bounds

Every permutation splits uniquely into canonical segments and ordered defect clusters. The choices in distinct segments are independent once consecutive heights match: actual unmarked start labels are maintained in FIFO order, and any bad closure uses a start created in its own cluster. Conversely any such concatenated history reconstructs one permutation by the arc bijection. Thus
\[
 F_r=\sum_{b\ge0}
 \sum_{\substack{j_1+\cdots+j_b=r\\j_i\ge1}}
 \sum_{a_i,c_i,\ell_i}
 G_{0,a_1}\prod_{i=1}^{b}\big(x^{\ell_i}K_{j_i}(a_i,c_i,\ell_i)
 G_{c_i,a_{i+1}}\big),\quad a_{b+1}=0 .
\]
For \(b=0\) use \(G_{0,0}\) only when \(r=0\).
Equivalently, set \(T_0(a)=G_{a,0}\) and compute
\[
 T_r(a)=\sum_{j=1}^r\sum_{b,c,\ell}G_{a,b}\,x^\ell K_j(b,c,\ell)T_{r-j}(c),\qquad F_r=T_r(0).
\]
This recursion is the exact reproducible algorithm, not a series guess from finite counts.

In the finite sum, a term with total cluster length \(L\) has the form \(x^L\) times a polynomial of degree at most \(\sum_i(a_i+c_i)+b+1\le2r+b+1\) and minimum exponent at least \(b+1\). Substituting \(x=(C-1)/C^2\) gives a Laurent polynomial with maximum exponent at most \(2r+b+1-L\le2r+1\) and minimum exponent at least \(b+1-2L\ge1-2r\). All coefficients are integers. Equality for the highest exponent requires \(L=b\) and endpoint sum \(2r\). Every cluster then has length one and is a positive fixed point of height \(h\); the endpoint contribution is \(2h\) and cost \(h^2\), so equality forces \(h=1\). There is precisely one such ordered cluster specification: \(r\) singleton fixed defects at height one. Its canonical segments have monic top coefficients, as do the factors \((C-1)^L\). The leading coefficient of \(C^{2r+1}\) is therefore one. The case \(r=0\) is direct.

To express the Laurent polynomial in the quadratic field with the stated denominator, put \(s=\sqrt{1-4x}\) and use \(C=(1-s)/(2x)\), \(C^{-1}=(1+s)/2\). More intrinsically, \(2x^k C^k\) lies in \(\mathbb Z[x]+\mathbb Z[x]s\) for \(k\ge1\): the quantities \(u_k=2x^k C^k\) satisfy \(u_0=2,u_1=1-s,u_{k+2}=u_{k+1}-xu_k\). Likewise \(2C^{-k}\) satisfies the same recurrence with initial \(2,1+s\). Hence multiplying each Laurent term by \(2x^{2r+1}\) gives the claimed integer-polynomial pair. Uniqueness follows from \(s\notin\mathbb Q(x)\). On the conjugate branch \(C=(1+s)/(2x)\sim1/x\) at zero, the monic highest Laurent term forces the pole of exact order \(2r+1\).

## Asymptotic amplitude

Every summand in the cluster formula is a nonnegative constant times \(x^L\prod G_{a,b}\). View \(x=(z-1)/z^2\), \(C=z\); at \(z=2\), \(x=1/4>0\) and \(dx/dz=0\). All nonzero Green polynomials written in the basis \(z^i(z-1)^j\) have positive values and strictly positive derivatives at \(z=2\), because \(i\ge1\) and \(j\ge0\). Therefore every nonzero summand has strictly positive derivative at 2; there is at least one summand (the singleton fixed-point sequence). So \(\gamma_r=L'_r(2)>0\). It is dyadic rational by the integer Laurent coefficients.

Near \(x=1/4\), \(C=2/(1+s)=2-2s+O(s^2)\), and \(F_r=L_r(2)-2\gamma_r s+O(s^2)\). The quadratic-field representation has only possible finite branch singularity at \(x=1/4\) and a removable singularity at zero on the generating-function branch. Standard coefficient transfer yields \(a_r(n)\sim\gamma_r4^n/(\sqrt\pi\,n^{3/2})\). Alternatively, the exact expression gives, for sufficiently large \(n\), a finite signed sum of shifted Catalan numbers from the \(Q_r(x)s\) part; the coefficient amplitude is the same \(\gamma_r\). This avoids any uniform-in-\(r\) assertion.

## Provenance and review requirements

Fulmek, *Enumeration of permutations containing a prescribed number of occurrences of a pattern of length 3*, Advances in Applied Mathematics 30 (2003), 607–632, [arXiv:math/0112092v3](https://arxiv.org/abs/math/0112092), §2.3 Conjecture 6 and Remark 7, gives exactly the form above, but also mentions a claimed private proof by Mansour. Conway and Guttmann, *Counting Occurrences of Patterns in Permutations*, Electronic Journal of Combinatorics 32(1) (2025), #P1.3, DOI [10.37236/12963](https://doi.org/10.37236/12963), [arXiv:2306.12682v2](https://arxiv.org/abs/2306.12682), §4, reiterate the form, add parity-dependent degrees and a factorial-polynomial coefficient form, and conjecture the Catalan-order asymptotic. Their two exact refinements are distinct from the original form. Callan, arXiv:math/0211380, covers low fixed occurrence counts; Waite, arXiv:2506.05712v2 (2025), proves two-sided Catalan-order bounds, not the exact amplitude limit in the available text. Search on 2026-12-01 found no published all-\(r\) proof of the particular finite Laurent formula. External priority review is necessary, especially given Remark 7. The source PDF text was accessible but the requested page screenshot returned a cache miss. This is a new candidate proof, not an internally verified or externally published solution.
