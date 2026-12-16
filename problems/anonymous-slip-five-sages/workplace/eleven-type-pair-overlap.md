# Eleven-type pair-overlap constraints

## Scope and status

**Superseding work:** [joint packing shadows and full arithmetic frontier](../im-results/eleven-shadow-agent47.md) provide the current reproducible reduction; the coarse pair-overlap relaxation below is exploratory, not an exclusion certificate. Exact local-packing enumeration yielded no nontrivial individual overlap cap: for distinct t,u the maximum is t_c when u_c>0, zero otherwise. The pair-palette collision condition did not prune the capacity/first-moment frontier.

This note develops necessary conditions for an exactly-eleven-active-histogram solution in the ordered-neighbor model. It does not assert that the eleven-type case is excluded, and it does not assert equivalence with the original source problem. The statements below use only the local-view decoding rule and the five-view seating geometry.

## Definitions

Let \(\mathcal P\) be the 120 seatings and \(V\) the 100 local views. Each seating \(p\) has a five-element view set \(W_p\subseteq V\). A successful decoder assigns a histogram type \(t=(t_0,t_1,t_2)\), with \(t_0+t_1+t_2=5\), to every seating.

For an active type \(t\), let
\[
P_t=\{p\in\mathcal P:H(p)=t\},\qquad n_t=|P_t|,
\qquad S_t=\bigcup_{p\in P_t}W_p.
\]
Let \(V_c\) be the set of views whose output is color \(c\), and write \(m_c=|V_c|\).

## Packing and pair-overlap theorem

**Lemma 1 (type classes are packings).** If \(p,q\in P_t\) are distinct, then \(W_p\cap W_q=\varnothing\).

*Proof.* A view in the intersection would receive the same local input and the same histogram type from both seatings, so it could not distinguish them. \(\square\)

It follows that
\[
|S_t\cap V_c|=t_c n_t,\qquad |S_t|=5n_t.
\]

For distinct active types \(t,u\), define the color-resolved and total overlaps
\[
q_{tu,c}=|S_t\cap S_u\cap V_c|,\qquad
q_{tu}=|S_t\cap S_u|=\sum_c q_{tu,c}.
\]

**Lemma 2 (color-class inclusion-exclusion).** For every distinct \(t,u\) and every color \(c\),
\[
q_{tu,c}\geq
L_{tu,c}:=\max(0,t_c n_t+u_c n_u-m_c).
\]
Consequently,
\[
q_{tu}\geq L_{tu}:=\sum_{c=0}^2L_{tu,c}.
\]

*Proof.* Both \(S_t\cap V_c\) and \(S_u\cap V_c\) are subsets of the \(m_c\)-element set \(V_c\), with respective sizes \(t_c n_t\) and \(u_c n_u\). Apply finite-set inclusion-exclusion, then sum over the disjoint color classes. \(\square\)

**Lemma 3 (packing upper bound).** For every distinct \(t,u\),
\[
q_{tu}\leq5\min(n_t,n_u).
\]

*Proof.* Fix \(p\in P_t\). Since \(P_u\) is a packing, the sets \(W_p\cap W_q\), for \(q\in P_u\), are pairwise disjoint subsets of the five-element set \(W_p\). Their total cardinality is therefore at most five. Sum over \(p\in P_t\), and then interchange \(t,u\). \(\square\)

Combining Lemmas 2 and 3 gives the profile-level necessary condition
\[
\boxed{
\sum_c\max(0,t_c n_t+u_c n_u-m_c)
\leq5\min(n_t,n_u).
}
\tag{PO}
\]

## Exact pair-degree identities

Every local view belongs to six compatible seatings. Their six histogram types must be distinct, by decoding. Thus every view belongs to exactly six of the sets \(S_t\).

Counting pairs consisting of a view in \(S_t\) and another histogram type whose set also contains that view gives
\[
\boxed{\sum_{u\ne t}q_{tu}=5|S_t|=25n_t.}
\tag{PD}
\]

The same count restricted to color \(c\) gives the stronger identity
\[
\boxed{\sum_{u\ne t}q_{tu,c}=5t_c n_t.}
\tag{PD-c}
\]

Hence the eleven-type problem induces a symmetric integer weighted graph on the active histogram types: its edge \(tu\) has color components \(q_{tu,c}\), its total edge weight is \(q_{tu}\), its total degree at \(t\) is \(25n_t\), and its color-resolved degree at \(t\) is \(5t_c n_t\). The edge lower bounds are \(L_{tu,c}\).

## Stronger local-packing upper bounds

The upper bound five in Lemma 3 ignores the histogram types of the neighboring seatings. It can be sharpened by a finite local optimization.

For fixed histogram types \(t,u\) and color \(c\), define \(g_c(t,u)\) as follows. Fix one seating \(p\) and a coloring of its five views with histogram \(t\). Among all collections \(Q\) of pairwise view-disjoint seatings \(q\ne p\) such that:

1. every \(q\in Q\) shares at least one view with \(p\); and
2. the colors on the shared views can be completed on the remaining views of \(q\) to histogram \(u\),

maximize the number of color-\(c\) views of \(p\) covered by \(\bigcup_{q\in Q}W_q\). Then maximize this value over the finitely many colorings of \(p\) with histogram \(t\). This maximum is \(g_c(t,u)\).

The definition is independent of the chosen seating \(p\), by relabeling symmetry. It is a small, exhaustive local packing problem on the neighbors of one seating.

For a fixed \(p\in P_t\), the actual members of \(P_u\) that meet \(p\) form one of the admissible collections in this definition. Therefore
\[
q_{tu,c}\leq n_t g_c(t,u).
\]
Interchanging the two types gives
\[
\boxed{
L_{tu,c}\leq q_{tu,c}
\leq\min\bigl(n_tg_c(t,u),n_ug_c(u,t)\bigr).
}
\tag{LPG}
\]

Combining (LPG) with (PD-c) yields the following necessary arithmetic test for every active type \(t\) and color \(c\):
\[
\boxed{
5t_c n_t\leq
\sum_{u\ne t}
\min\bigl(n_tg_c(t,u),n_ug_c(u,t)\bigr).
}
\tag{LPR}
\]

Unlike the coarse bound (PO), (LPR) retains the local seating geometry and the two histogram types simultaneously. Its usefulness for excluding eleven-type profiles depends on the exact table \(g_c(t,u)\), which must be independently checked before any exclusion is claimed.

## Next mathematical steps

1. Independently enumerate and verify \(g_c(t,u)\) for all 21 histogram types and three colors. Preserve the local neighbor sets and packing certificates, not only the resulting maxima.
2. Apply (LPG) and (LPR) to the capacity/first-moment eleven-type frontier. Record the exact number of surviving profiles and a reproducible coverage certificate.
3. For survivors, solve the bounded integer pair-overlap system (PD-c), then use the rank-45 trade equalities and exact one-hot lifting. A feasible pair-overlap matrix is only a relaxation, not a strategy.
4. Obtain independent review before promoting any exclusion or witness to an established result.


## Pair-palette collision bound

For a color-\(c\) view \(v\), let \(\Pi_v\subseteq\{t:n_t>0,\ t_c>0\}\) be its six-element star palette: the six distinct histogram types on the six compatible seatings. Put \(k_c=|\{t:n_t>0,\ t_c>0\}|\). Any two color-\(c\) views \(v,w\) satisfy
\[
|\Pi_v\cap\Pi_w|\geq 12-k_c,
\]
by the elementary intersection bound for two six-subsets of a \(k_c\)-element set.

If \(v,w\) share no seating, every type in \(\Pi_v\cap\Pi_w\) must have multiplicity at least two: a singleton type common to both palettes would be the unique seating of that type and would contain both views. The number of pairs of color-\(c\) views that share a seating is at most
\[
P_c:=\sum_t\binom{t_c}{2}n_t,
\]
because each seating of type \(t\) contributes \(\binom{t_c}{2}\) such pair-incidences. The co-seating graph on local views has an exact degree bound by view type. An endpoint view \((\bot,a,b)\) belongs to the six seatings obtained by permuting the other three identities after \(a,b\); their other views comprise 21 distinct views. An interior view \((a,b,c)\) belongs to the six seatings obtained by inserting the remaining two identities before, between, or after the fixed triple; their other views comprise 18 distinct views. Thus endpoint and interior degrees are respectively 21 and 18. There are 40 endpoint views and 60 interior views in total. If \(e_c\) of the \(m_c\) color-\(c\) views are endpoints, the number of co-seating pairs is at most
\[
\frac{21e_c+18(m_c-e_c)}2,
\qquad e_c\leq\min(m_c,40).
\]
Maximizing over the unknown endpoint allocation gives the integer bound
\[
D(m_c):=\left\lfloor\frac{21\min(m_c,40)+18\max(0,m_c-40)}2\right\rfloor.
\]
Consequently the number of pairs of color-\(c\) views sharing no seating is at least
\[
N_c:=\max\left(0,\binom{m_c}{2}-\min(P_c,D(m_c))\right).
\]

A type \(t\) occurs in exactly \(t_c n_t\) color-\(c\) star palettes. Counting common repeated types over pairs of color-\(c\) views therefore gives the necessary condition
\[
\boxed{
\sum_{t:n_t\geq2}\binom{t_c n_t}{2}
\geq (12-k_c)N_c.
}
\tag{PPC}
\]
This is a pair-palette constraint beyond the single-view star cardinality and the first moments. It is only a necessary condition; its actual pruning power on the eleven-type frontier remains to be measured.
