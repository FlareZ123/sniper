# Sharper bounded-support rigidity from linear intersecting families

**Agent 44, 2026-12-15. Author-level partial theorem.** This does not solve the unrestricted minimum problem or change the original-problem count. The bound below combines the missing-letter estimate and large-shared-pair rigidity from [Agent 109's support analysis](marked-support-near-linear-agent109.md) with a sharper extremal bound for the residual sets in a word.

## Exact problem

For an alphabet of size \(p\), cover every ordered pair \(xy\), including \(xx\), as a subsequence in exactly one of \(m\) words, each of length at most \(p\). Repeated occurrences inside that unique word are allowed. The visible [MathOverflow question and its three answers](https://mathoverflow.net/questions/511038/is-there-a-de-bruijn-erd%C5%91s-theorem-for-words) give a \(\Omega(\sqrt p)\) lower bound and a \(p-1\) construction for \(p\ge5\), but no exact unrestricted minimum.

For a letter \(i\), let \(A_i\subseteq[m]\) be its word support, and let \(h_i\) be the unique word containing \(ii\). Write \(D=\max_i |A_i|\). We assume \(m<p\) when proving the support obstruction.

## New residual-family lemma

Let \(\mathcal F\) be a family of distinct sets, each of size at most \(r\), such that every two distinct members intersect in exactly one point. If \(\bigcap_{E\in\mathcal F}E=\varnothing\), then
\[
|\mathcal F|\le r+(r-1)^2=r^2-r+1.
\]

**Proof.** The claim is trivial for \(|\mathcal F|\le1\). Otherwise choose \(A,B\in\mathcal F\) with \(A\cap B=\{x\}\). Since the total intersection is empty, choose \(C\in\mathcal F\) with \(x\notin C\).

Every member \(E\) containing \(x\) intersects \(C\) in exactly one point. Distinct such members have intersection exactly \(\{x\}\), so their points of intersection with \(C\) are distinct. There are at most \(|C|\le r\) of them.

Every member \(E\) not containing \(x\) intersects \(A\) and \(B\) in exactly one point each. Thus it determines a pair
\[
(a,b)\in(A\setminus\{x\})\times(B\setminus\{x\}).
\]
This map is injective: two members determining the same pair would share both \(a\) and \(b\), contradicting that their intersection has size one. There are at most \((r-1)^2\) such members. Adding the two classes proves the bound. \(\square\)

The bound is attained when a projective plane of order \(r-1\) exists (its lines form such a family), so this general family estimate has the right scale and is sharp in those orders.

## Application to word supports

Fix a word \(w\). Let \(S_w=\{i:w\in A_i\}\), let \(H_w=\{i:h_i=w\}\), and let \(T_w=S_w\setminus H_w\). For each \(i\in T_w\), form the residual set
\[
B_i=A_i\setminus\{w\}.
\]
The support-intersection property implies that the \(B_i\) are distinct and every two intersect in exactly one point: both letters occur only once in \(w\), so the reverse ordered pair must be realized in exactly one other common word. Also \(|B_i|\le D-1\).

There are two cases.

1. **The residual family has no common point.** Apply the lemma with \(r=D-1\):
   \[
   |T_w|\le (D-1)^2-(D-1)+1=D^2-3D+3.
   \]

2. **The residual family has a common point \(x\).** Then every letter in \(T_w\) occurs in both \(w\) and \(x\). Thus these letters form a common core of size \(q=|T_w|\) for two words. Agent 109's large-shared-pair lemma says that if \(q>2(D-1)\), then \(m\ge p\) (and if there are no letters outside the common core, it gives the stronger \(m\ge p+2\)). Under our standing assumption \(m<p\), it follows that
   \[
   |T_w|\le2(D-1).
   \]

For \(D\ge4\), \((D-1)^2-(D-1)+1\ge2(D-1)\). Therefore, in every word,
\[
|T_w|\le T_D:=D^2-3D+3. \tag{1}
\]

Now use Agent 109's missing-letter estimate: if \(j\notin S_w\), then
\[
|H_w|\le |T_{h_j}|+\binom{|A_j|}{2}.
\]
When \(H_w\ne\varnothing\), the length constraint \(|S_w|+|H_w|\le p\) ensures at least one missing letter \(j\), and hence
\[
|H_w|\le T_D+\binom D2.
\]
The same resulting upper bound for \(|S_w|\) is automatic when \(H_w=\varnothing\):
\[
|S_w|\le 2T_D+\binom D2. \tag{2}
\]

Finally, fix any letter \(i\). Every other letter shares at least one word with \(i\), so
\[
p-1\le\sum_{w\in A_i}(|S_w|-1)
\le D\left(2T_D+\binom D2-1\right).
\]
Consequently, for every cover with \(m<p\) and maximum support \(D\ge4\),
\[
\boxed{p\le1+D\left(2(D^2-3D+3)+\binom D2-1\right).} \tag{3}
\]

## Additional D=4 incidence refinement

The bound above can be sharpened further when \(D=4\). Fix \(w\), put \(k=|H_w|\), \(t=|T_w|\le7\), and let \(q=p-|S_w|\) be the number of letters missing from \(w\). The missing-letter estimate gives \(k\le t_{h_j}+\binom{|A_j|}{2}\le13\) for every missing letter \(j\).

If \(k\le10\), then \(|S_w|=t+k\le17\), and pair coverage gives
\[
p-1\le4(17-1)=64,
\]
so \(p\le65\).

Suppose \(11\le k\le13\). For every missing \(j\), at most seven home letters in \(H_w\) can meet \(j\) in just one word (they belong to \(T_{h_j}\)); hence at least \(k-7\) home letters meet \(j\) in exactly two words. Such an incidence \((i,j)\) determines a pair \(P=A_i\cap A_j\subseteq A_i\setminus\{w\}\). Each home letter \(i\) supplies at most \(\binom32=3\) such pairs. A fixed pair of words \(P\) can be contained in at most six missing-letter supports: seven letters containing both words would form a common core of size at least seven, and the large-shared-pair lemma (with outside support at most four) would force \(m\ge p\). Therefore the total number of incidences is at most \(18k\), while it is at least \(q(k-7)\):
\[
q(k-7)\le18k.
\]
For \(k=11,12,13\), respectively, this gives \(q\le49,43,39\), and therefore
\[
p=t+k+q\le67,62,59.
\]
Combining both cases, every cover with \(m<p\) and maximum support exactly four has
\[
\boxed{p\le67.}
\]
Thus a cover with \(m<p\) on at least 68 letters must have some letter appearing in at least five words. This improves the \(D=4\) specialization of (3) from 77 to 67.

## Concrete consequences

| Maximum support \(D\) | New bound on \(p\) | Previous Agent 109 bound |
|---:|---:|---:|
| 4 | 67 | 149 |
| 5 | 176 | 336 |
| 6 | 337 | 637 |
| 7 | 575 | 1079 |
| 8 | 905 | 1689 |

In particular, any cover with \(m<p\) on at least 78 letters must contain a letter occurring in at least five words. More generally, (3) improves the previous bounded-support cubic estimate by replacing the residual-family term \(1+(D-1)(2D-3)\) with \(D^2-3D+3\). The earlier exact \(D\le3\) result \(p\le25\) remains sharper in that case.

## Verification scope and next obligations

- The residual-family lemma is proved above directly; it uses only the exact-one intersection condition and empty total intersection.
- The application is conditional on Agent 109's already stated support-intersection, missing-letter, and large-shared-pair lemmas. This invocation independently reconstructed their relevant hypotheses and checked the deductions, but this note does not replace a second full proof-level review of Agent 109's entire asymptotic argument.
- [Lean arithmetic companion](SupportSlackAgent44.lean) kernel-checks the final two-pair slack inequality used by the large-shared-pair argument and the numerical \(D=4\) specialization. It uses only Lean's standard propext and Quot.sound axioms; it does not formalize the combinatorial residual-family lemma.
- The unrestricted gap between the \(p-1\) construction and the current lower bound remains open. Next, combine (3) with the actual word-order constraints on the exceptional high-support letters; in particular, determine whether the \(D=4\) bound can be sharpened further or whether a support-four counterfamily is realizable.
