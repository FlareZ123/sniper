# Sequential priority cap with vertex-disjoint high-multiplicity colours

Agent 18 — 2026-11-30/12-01. Candidate theorem; independent review and literature priority remain pending. This strengthens the unrestricted pairwise theorem [sequential-pairwise-cap-agent18.md](sequential-pairwise-cap-agent18.md).

## Statement

Let (n\le d), and let each of (n) rows be a list of (d) distinct colours. Write (r_c) for the number of rows containing colour (c), (P=\sum_{c:r_c\ge2}\lfloor r_c/2\rfloor), and call a colour high if (r_c\ge3), pairwise if (r_c=2). Assume (P<d) and that each row contains at most one high colour (equivalently, the incidence sets of high colours are disjoint).

**Theorem.** There is a distribution on row permutations for which, for every fixed column (j) and every (n)-set (B) of distinct colours, the probability that column (j) has colour set (B) is at most (d^{-n}). No restriction on the pairwise overlap multigraph or on the number, multiplicity, or locations of the high colours beyond disjoint incidence sets is imposed.

Consequently, in the original (n=d) problem, for (d\ge8) and no colour common to every row, the sharp (d^{d-1}) threshold follows from the sparse Hall-repair reduction. The previously established dense case (P\ge d) and small-d results apply as before. The cap theorem also applies to profiles with a common high colour, but the exceptional all-full common-colour Hall-repair case is not asserted here. Unrestricted mixed profiles (rows with several high colours) remain open.

## 1. Conditional row kernel

Let (q) be the number of shared colours, (s_i) the number in row (i). Thus (q\le P\le d-1). Order rows by nonincreasing (s_i), breaking ties arbitrarily. In each row, a colour is *free* if no earlier row contains it (including private colours), and *backward* otherwise. Designate each backward colour's label to be the label of its first occurrence among the already generated rows. In the case of a pairwise colour this is the unique other row.

Condition on all earlier permutations and construct the following doubly stochastic matrix (p(c,l)), whose rows are the colours of the current list and columns are its (d) labels. Start all entries at (1/d). For the backward pairwise colours let (m_l) count those designated at label (l).

If the row contains a backward high colour (H), denote its designation by (k). For each (l\ne k) with (m_l>0), and each pairwise colour (c) designated at (l), move (1/(d m_l)) from both cells ((H,l),(c,k)) to the cells ((H,k),(c,l)). This priority stage makes (p(H,l)=0) at all active pairwise labels (l\ne k). No other fresh cell increases, and no cell becomes negative. If there is no backward high colour, skip this stage.

Freeze the capacities (C(c,l)) of the fresh cells after this stage. For each unordered pair of backward pairwise colours (c,e) with distinct designation labels (j,a), respectively, transfer
[
w=\min\{C(e,j)/m_j,\ C(c,a)/m_a\}
]
from ((e,j),(c,a)) to ((e,a),(c,j)). Each fresh cell ((e,j)) is used only in transfers with the (m_j) colours designated at (j), so its total decrement is at most its frozen capacity. Each transfer preserves both types of matrix sums; hence the resulting matrix is doubly stochastic and nonnegative. Free rows remain uniform. Choose a distribution on permutations realizing the matrix (Birkhoff's theorem, or iterated positive perfect matchings), and symmetrize it under arbitrary permutations of the free colour names. This is possible because the corresponding matrix rows are identical.

All nondesignated entries are at most (1/d). For a backward pairwise colour (e) designated at (a\ne j), with (m=m_j\ge1) and (M=m_a\ge1), the final normalized fresh entry (d p(e,j)) is:
- ((1-m/M)_+) if neither label equals the backward high designation (or there is no backward high);
- ((M-1-m)_+/M) if (j=k\ne a);
- ((1-(m-1)/M)_+) if (a=k\ne j).

These formulas follow by summing the (m) identical pairwise transfers against the frozen capacities. In particular,
[
d p(e,j)\le \frac{M-1+2\mathbf 1_{\{H\text{ backward},\ k=a\}}}{m+1}.\tag{1}
]
For the first two cases, when (M>m), use ((M-m)(m+1)\le M(M-1)) (write (M=m+h), (h\ge1), to see the difference is nonnegative); for the last, a positive residual requires (M\ge m), and the right side is then at least one.

## 2. Reverse choice probabilities and conditioning

Fix a column (j) and a distinct tuple (f=(f_1,\ldots,f_n)) of permissible row colours. Use the auxiliary sequential law (Q_f): in each row, given the earlier rows already drawn, condition the original row kernel on colour (f_i) at label (j). If its probability is zero, use a uniform permutation with that colour at (j). Write (p_i=p(f_i,j)) for the original conditional marginal at each such history. Direct multiplication of conditional probabilities gives
[
\Pr(f\text{ at }j)=\mathbb E_{Q_f}\prod_i p_i.\tag{2}
]
The fallback only occurs on histories where the product vanishes. Because (f) is distinct, a backward (f_i) cannot be at its designation (j), so every (p_i\le1/d).

Reverse-process the fixed set of colours of (f), from row (n) to 1. At row (i) the remaining set is (\{f_1,\ldots,f_i\}). Any free candidate in this set is forced: it cannot occur in any earlier row, so a valid SDR must assign it now. If no free candidate exists and a pairwise candidate exists, an assignment choosing a backward high colour instead has zero probability by the priority stage: the pairwise candidate is chosen in an earlier row at (j), so (m_j>0), whereas the high designation is outside (j). If no free or pairwise candidate exists, there is at most one high candidate.

Thus only the following reverse procedure can yield tuples of positive probability: choose the free candidate if present (fail if inconsistent), otherwise choose uniformly among pairwise candidates if any, otherwise choose the high candidate if present (fail if none). A branching row (v) is one where there are (b_v\ge2) pairwise candidates and no free candidate. The probability assigned by the reverse procedure to an allowed tuple (f) is precisely \(\prod_v b_v^{-1}\), product over its branching rows; the total of these weights over allowed SDRs of any fixed set is at most one. A procedure failure merely discards its probability.

We next show
[
\Pr(f\text{ at }j)\le d^{-n}\prod_v b_v^{-1}.\tag{3}
]

## 3. Witness expansion at the branching rows

At a branching row (v), (e=f_v) is a backward pairwise colour with earlier endpoint (u=u_v<v), and (a\ne j) is the position of (e) in row (u). All pairwise candidates are backward, and all candidates except (e) have an earlier endpoint selected at (j). Hence (m_j=b_v-1). Define (T_v=m_a-1), counting the other backward pairwise colours whose earlier endpoint places them at (a); each such witness (h) has earlier endpoint (w\ne u). Also set (I_v=1) if the backward high colour (H) of (v), if any, has its first occurrence at position (a), and zero otherwise. Inequalities (1) and (2) give
[
\Pr(f\text{ at }j)\le d^{-n}\Big(\prod_v b_v^{-1}\Big)\mathbb E_{Q_f}\prod_v (T_v+2I_v).\tag{4}
]

Expand the witness product into choices of one witness at each branching row: an ordinary pairwise witness has weight 1, a high witness has weight 2. An ordinary witness requires the free shared colour (h) at its earlier row (w) to have the same label as the free shared (e) at (u). A high witness requires equality of (e)'s label at (u) and (H)'s label at its root (r<v), where (r\ne u) (otherwise impossible in a permutation). All these equalities require labels outside (j), because (e=f_v) and the tuple is distinct. Discard impossible witnesses, including ordinary witnesses whose earlier endpoint chooses that colour at (j).

Pairwise names in these equalities are distinct across different branching rows: each pairwise colour has a unique later endpoint, namely the branching row at which it is used. A high colour may occur as witness for several branching rows, but never as the outgoing (e). Hence the equality graph on the free names at their first rows is a disjoint union of ordinary isolated edges and stars centred at high names, with distinct pairwise leaves. If two different names in a component are in the same row, its event is impossible. Otherwise anchor the component at the name in its earliest row, and require every remaining name to equal the anchor's label (outside (j)). All required labels in a row are measurable from the preceding rows.

For later use put
[
D_i=d-s_i+\mathbf1_{\{f_i\text{ is free shared in row }i\}}.
]
At any history, conditional on (f_i) at (j) under (Q_f), the law is invariant under permutations of the remaining free names. If (r) distinct free shared names are required at specified labels outside (j), their conditional joint probability is at most (D_i^{-r}). Indeed, if (F_i) is the number of free names, the exact symmetry denominator is ((F_i-1)_r) when (f_i) is free and ((F_i)_r) otherwise. (An impossible constraint has probability zero.) Since the required names are free shared, each falling-factorial factor is at least (d-s_i), or at least (d-s_i+1) if (f_i) is free shared. This also holds for the uniform fallback. Apply this bound in reverse row order to the equality constraints, with their earlier-anchor labels fixed at the time of each conditioning.

Assign one denominator to each branching row (v). Normally take (L_v=d-s_{u_v}). For an ordinary witness, its constraint is charged to the later of (u,w), whose degree is no greater than (s_u). For a high star, if its centre is earliest, each leaf constraint belongs to its own branch. If a leaf is earliest, charge the centre constraint to that leaf's branch and the remaining leaves to their own branches. In the former case the row of a leaf is (u_v); in the latter the centre is later than the anchor leaf, so again its degree is no greater than the degree of that branch's (u_v). Thus the probability of any fixed selection of witness equalities is at most \(\prod_v L_v^{-1}\). We will need one enhanced denominator in a special case, justified below.

## 4. Paying for the weighted choices

For a fixed branch (v), write (u=u_v), let (a_{uv}\ge1) count pairwise colours common to (u,v) (including (e)), let (t\in\{0,1\}) indicate whether (v) has a high colour, and let (z) count the pairwise candidates other than (e) whose earlier endpoint is not (u). These (z) pairwise colours are designated at (j), so are excluded from the ordinary witnesses. Thus there are at most (s_v-t-a_{uv}-z) ordinary witness choices.

Let (W_v) be the number of possible ordinary choices plus twice the number of possible high choices (at most one). We show (W_v\le L_v).

- If the high witness is not eligible (absent, free, or first row (u)), the count is at most (s_v-t-a_{uv}). Since the shared-colour intersection of (u,v) has size at most (a_{uv}+t), and (q<d), their union gives (d-s_u\ge s_v-a_{uv}-t+1).
- If the high witness is eligible and its colour is not in (u), the shared intersection is exactly (a_{uv}), hence (d-s_u\ge s_v-a_{uv}+1\ge W_v).
- If the eligible high colour is common to (u,v), the intersection is (a_{uv}+1), and (W_v\le s_v-a_{uv}+1-z). The union bound (d-s_u\ge s_v-a_{uv}-1+(d-q)) suffices unless simultaneously (q=d-1), the union comprises all shared colours, and (z=0).

**Tight exceptional branch.** Here (q=P=d-1), so every shared colour has multiplicity two or three. The common high colour (H) has exactly three rows (r,u,v), with root (r<u<v). Because the union of (u,v)'s shared lists is the full shared set and each contains only (H) as high colour, no other high colour exists. Every pairwise edge meets (u) or (v). Let (A=a_{uv}\ge1), (B=a_{ru}), (C=a_{rv}), (X) the number of pairwise edges at (u) outside these three rows, and (Y) the corresponding number at (v). Degree order gives
[
s_r=1+B+C\ge s_u=1+A+B+X\ge s_v=1+A+C+Y,
]
hence (C\ge A+X) and (B\ge A+Y). Any row outside the three has degree at most (X+Y<s_u). Since (m_j=b_v-1\ge1) and (z=0), row (u) chooses at (j) a pairwise colour common to (u,v) (different from (e)), which is free shared at (u). Thus (D_u=d-s_u+1).

For this branch enhance (L_v) to (d-s_u+1\ge W_v). For an ordinary witness, if its constraint is charged at (u), the symmetry bound has exactly this extra unit. Otherwise it is charged at a later row (w<v), outside (r,u,v), with strictly smaller degree and hence at least the enhanced denominator. For a high witness, the root (r<u) precedes this branch's leaf, so that leaf is never the anchor of its star; its own constraint is charged at (u) and receives the extra unit. Consequently all joint witness probability bounds remain valid with the enhanced denominators, even when several branches use the same high colour.

Finally sum over the weighted witness choices:
[
\mathbb E_{Q_f}\prod_v(T_v+2I_v)
\le \prod_v W_v/L_v\le1.
]
The empty product case is included. This proves (3) and, by summing the reverse-procedure weights of the SDRs of each fixed distinct set, proves the theorem.

## 5. Exact small-profile regression

Run [verify_priority_disjoint_high.py](../sims/verify_priority_disjoint_high.py) with Python 3 (standard library). It uses exact Fraction arithmetic, verifies nonnegativity, stochasticity, priority zeros and inequality (1) at every reached history, decomposes via positive matchings, symmetrizes free names, fixes a canonical first row and averages common label permutations, and computes exact full-set probabilities with private names compressed. Seven profiles include a triple with parallel colours, mixed cyclic graphs, the tight (q=P=d-1) triple with two parallel edges between each pair, a quadruple, and two disjoint triples linked by pairwise edges. The largest test enumerates 954250 compressed boards; each test has maximum normalized distinct-set probability exactly 1. This is a regression, not a proof or a claim that general mixed incidence is settled.

## 6. Next bottleneck

The priority transfer and the reverse weight accounting both use the at-most-one-high-per-row hypothesis. Several backward high colours can have coincident root labels, and when no pairwise candidate is present several high candidates may compete. Extending the kernel and charging joint witness constraints in that setting is the main remaining problem. 
