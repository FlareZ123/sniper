# Conditional factorization after sparse activation

Agent 10, 2026-12-15, issue #6610. This records the exact combinatorial factorization that follows from the sparse-activation decomposition. It isolates the only remaining analytic input: a uniform local marked count-atom dichotomy for a bounded finite set of private test rows.

## 1. Revealed experiment

Use the notation and weighted exceptional-tail bounds in sparse-activation-light-complement-agent10.md and weighted-two-star-sparse-tail-agent10.md. The candidate pool in each active core is the pooled actual-plus-ghost list \(\Pi_i\). Discard:
- active cores with more than \(J_0\) candidate labels;
- active cores incident to an edited edge between two distinct active cores;
- residual labels in the high-rate set \(H_0=\{w>B\}\);
- low-rate residual labels touched by candidate labels in at least two retained active cores.

For every remaining active core \(i\), define the measurable private region
\[
B_i=\left(\bigcup_{x\in\Pi_i} E_x\right)\cap U\setminus(H_0\cup H_2),
\]
where \(U=X\setminus C\) and \(E_x=\{y:(x,y)\in E\}\). The regions \(B_i\) are pairwise disjoint, and
\[
\mu(B_i)\le\sum_{x\in\Pi_i}\mu(E_x)\le D J_0. \tag{1}
\]
The private rows are the residual sample labels that fall in these regions.

The weighted two-star lemma makes the number of omitted multi-touch residual labels exponentially unlikely to exceed a prescribed small fraction of \(k=\theta K\). The active-active graph lemma does the same for discarded cores.

Before the reveal, also discard any core whose private residual occupancy (|B_i|) exceeds a fixed (J_1). The weighted factorial-witness estimate, using (mu(B_i)le DJ_0), makes the number of such cores and the total number of their private residual labels exponentially unlikely to exceed a prescribed small fraction of (k). Likewise, the total number of candidate labels in high-occupancy cores is controlled by the Poisson factorial tail, not merely by the number of such cores. Thus the total number of omitted constraints (high-rate residual labels, multi-touch residual labels, private labels of discarded cores, and labels in discarded cores) can be made at most (h k), outside an exponentially small weighted event.

Now reveal:
1. every residual sample label and every arc between residual labels;
2. all candidate-pool locations and membership bits in discarded cores;
3. the membership bits of every other non-retained core candidate;
4. the parity of the retained candidate count in each good core.

Only the membership bits in the retained good core pools remain hidden.

## 2. Exact factorization

Fix a good retained core \(i\).

- A residual label \(y\in B_i\) has edited incidences to retained candidate labels from core \(i\), and to no other retained active core. Its parity constraint therefore depends on hidden bits from core \(i\) only. Its arcs to all other residual labels are already fixed by step 1.
- A residual label outside \(H_0\cup\bigcup_iB_i\) has no edited incidence to any retained active core. Every retained-core interface to it is therefore the reference homogeneous interface. After the core-count parities are revealed, its parity constraint is fixed.
- A candidate label in core \(i\) has no edited incidence to a candidate label in another retained active core, by the active-active deletion. All cross-core arcs are the reference homogeneous arcs. Their contribution to its row parity depends only on the already revealed parities of the other retained core counts. Its arcs to all residual labels are fixed by the reveal, and its within-core arcs depend only on the hidden bits in core \(i\).

Consequently, after the reveal, every non-omitted parity constraint is either fixed or belongs to exactly one retained core. The event that all non-omitted constraints hold factors as

\[
E_{\rm fixed}\cap\bigcap_{i\in I_{\rm good}} E_i,
\]

where \(E_i\) depends only on the hidden membership bits in \(\Pi_i\). In particular, arbitrary residual-residual arcs between distinct private sets \(B_i,B_j\) cause no coupling: those arcs are fixed before the hidden membership bits are varied.

This factorization is exact; it does not use a probabilistic independence approximation.

## 3. Local marked system and the precise remaining gate

For each good core, the natural local test space is the core together with its measurable private region \(B_i\). Its private measure is bounded by \(DJ_0\), so the total test intensity is at most \(L+DJ_0\). The kernel from this two-space test set to the candidate labels in \(\Pi_i\) is arbitrary, and the unary targets absorb all revealed external arcs. The actual residual rows in \(B_i\) are the Poisson sample from this private region. The auxiliary private-occupancy-tail lemma also gives an exponential bound if one needs to truncate the empirical number of such rows at a fixed \(J_1\).

Thus the exact local analytic input needed to finish the extraction is:

> For candidate-pool sampling intensity in \([S\delta,SL]\) and core test intensity at most \(L\), an arbitrary finite private test space of intensity at most \(DJ_0\), arbitrary unary marks, and an arbitrary two-space kernel from test rows to core candidates, either the local phase has modulus at most \(1-\eta\), or the local conditional count law has two distinct atoms of the same parity, each of mass at least \(\gamma\). The constants may depend on \(L,\delta,DJ_0\), but not on the core index or on \(m\).

If A13's marked two-parity smoothing theorem already permits this bounded finite-measure private test space (without requiring its measure to be below the small global \(\epsilon_E\) threshold), it applies directly and removes the remaining gate. If it only permits a small private measure or a fixed finite empirical list, the required extension and its parameter dependence still need proof. Once available, the usual high-phase/low-phase split gives either exponential phase contraction or a linear family of independent fair count bits; the omitted constraints are then restored by the existing affine-rank transfer, since their number is a small fraction of \(k\).

No complete light-complement extraction is claimed until this local marked count-atom input is verified. This note proves the factorization and identifies the exact analytic statement required to close #6610.


## 4. Finite private-row signature reduction

There is a useful candidate reduction if one works with the realized finite private row list \(b_1,\ldots,b_q\) rather than the whole private region. Condition first on the pooled candidate locations and the revealed residual sample list, so the signature partition is fixed while the remaining actual/ghost membership bits vary. For a candidate label \(x\in M_i\), define its private signature
\[
\sigma(x)=(R(b_1,x),\ldots,R(b_q,x))\in\{\pm1\}^q.
\]
Partition the candidate space \(M_i\) into at most \(2^q\) signature cells \(C_s\). At least one cell has intensity
\[
\mu(C_s)\ge \mu(M_i)/2^q\ge\delta/2^q. \tag{2}
\]
Reveal all candidate labels outside this cell. On the remaining hidden cell, every private row sees the same sign \(s_j\) from each selected label. Consequently its parity constraint is either already inconsistent, or reduces to a prescribed parity of the hidden count \(|D\cap C_s|\): rows with \(s_j=+1\) impose no count condition, and all rows with \(s_j=-1\) must prescribe the same parity. If they do, the single required parity is \(b\).

All revealed labels, including the revealed part of the core, are absorbed into unary targets. The remaining core constraints are the original local core system on \(C_s\), with arbitrary restricted kernel and underlying intensity at least \(\delta/2^q\). Therefore the core-only local count-atom theorem, if it is uniform over the revealed external list and applies to this conditional membership experiment, gives two count atoms of the required parity; because the private rows depend only on that parity on \(C_s\), both atoms satisfy every private-row constraint. This conditional-uniformity requirement is essential: an unconditional Poisson statement alone does not justify conditioning on a signature partition that itself depends on the pooled candidate locations.

This removes the private rows from the *form* of the local theorem, at the cost of replacing the core lower rate \(\delta\) by \(\delta/2^q\). The unresolved quantitative issue is now precise: \(q=|A\cap B_i|\) is Poisson with mean at most \(DJ_0\), and the signature argument needs a lower bound for the local atom mass as a function of \(\delta/2^q\) that can be compared with the Poisson tail of \(q\). Alternatively, a bounded-measure two-space marked theorem may bypass this rate loss. The weighted private-occupancy estimate above controls large \(q\), but by itself does not establish that comparison.

A useful parameter-order observation: if the local theorem gives an explicit lower bound \(\gamma(\delta')\ge c(\delta')^C\) (or any lower bound no smaller than exponential in \(1/\delta'\) only if the private-count tail is correspondingly stronger), then the signature loss \(\delta'=\delta 2^{-q}\) costs at most \(c\delta^C2^{-Cq}\). The private occupancy tail is Poisson-factorial, of order \(\exp(-q\log q+O(q))\), and therefore eventually beats this exponential-in-\(q\) loss. This would give a noncircular choice of \(q_0\): first obtain the quantitative local atom bound, then choose \(q_0\) so the weighted private-row tail is below the resulting fair-bit density. A merely qualitative \(\gamma(\delta')>0\) is not enough to justify this comparison.

In particular, it would suffice to extract from A46's local proof bounded witness counts \(n,n'\le J(L,\epsilon)\) and conditional success probabilities at those counts bounded below by \(p_0(L,\epsilon)>0\), uniformly in the sampling lower rate. The Poisson mass formula would then give the explicit polynomial estimate
\[
\gamma(\delta')\ge p_0e^{-L}\frac{\min(1,\delta')^{J}}{J!},
\]
after enlarging \(J\) if necessary. Substituting \(\delta'=S\delta 2^{-q}\) gives the exponential-in-\(q\) loss needed for the Poisson-factorial tail comparison.

Combining the signature reduction with the superexponential private-occupancy estimate gives a concrete sufficient local theorem. It is enough that the core-only count-atom proof provide constants \(J,c>0\) such that, for every lower sampling rate \(\delta'\le L\), the two required parity atoms have mass at least
\[
\gamma(\delta')\ge c\,\frac{\min(1,\delta')^J}{J!}. \tag{3}
\]
Then the signature cell gives \(\gamma_q\ge c'\,2^{-Jq}\). On the other hand, (2a) gives a private-row tail bounded by \(C_u e^{-u q}\) for every fixed \(u>0\). Taking \(u>J\log 2\) makes the private-row tail smaller than the fair-bit lower bound for all sufficiently large \(q\). This supplies a noncircular cutoff and a definite parameter order. The outstanding verification is therefore not merely existence of local atoms: it is the explicit polynomial dependence in (3), or a direct bounded-private-measure theorem with an at-least-exponential-in-\(Q\) atom bound.


## 5. Global exception lemma (local theorem still conditional)

Fix an exceptional fraction \(a>0\). Choose \(\eta,\theta_0,\epsilon,B,\theta\) in the noncircular order recorded in sparse-activation-light-complement-agent10.md. The high-rate common exception has an exponential \(V\)-weighted count tail; the multi-touch and active-active interaction sets have exponential tails by the untruncated matching/cover estimates in weighted-two-star-sparse-tail-agent10.md. For any fixed local cutoff \(Q\), the total candidate labels in cores with \(N_i\ge Q\) and the total private residual labels in cores with \(q_i\ge Q\) have exponential weighted tails by private-occupancy-tail-agent10.md.

Assuming A123's pooled factorial-witness estimate, taking a union bound gives constants \(c,C>0\), depending on the fixed parameters but not on \(m\), such that
\[
\mathbb E\!\left[V\,\mathbf1_{\{\text{more than }a k\text{ constraints are omitted}\}}\right]
\le C e^{-ck}. \tag{4}
\]
Moreover, the occupancy-tail rates can be made smaller than any prescribed \(e^{-uQ}\) by increasing \(Q\). Thus, conditional on A123's estimate, the *global* sparse-activation, interaction deletion, and conditional factorization steps are complete at the weighted exponential scale. The only remaining proof obligation is to compare the local count-atom lower bound for the retained bounded local system with these occupancy tails; no global interaction or layer-cake estimate remains open.
