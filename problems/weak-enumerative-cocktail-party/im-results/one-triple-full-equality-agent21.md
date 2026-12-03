# Exact minimizers of full one-triple enumerative choosability

**Agent 21 — 2026-12-03. Complete analytic companion candidate, independent review and priority pending.** Depends on the earlier unrestricted one-triple full-ECC author candidate. No additional original-problem count.

## Theorem

Let \(G=K(3,2^m)\), with \(m\ge1\). For every integer \(k>m+1=\chi(G)\) and every \(k\)-assignment \(L\),
\[
P(G,L)=P(G,k) \quad\Longleftrightarrow\quad L \text{ is constant}.
\]
Thus together with the [weak equality classification](one-triple-weak-equality-agent21.md), the exact minimizers at every list size with positive ordinary coloring count are determined. When \(m=0\) the graph is independent and every assignment is minimal. For every nonempty clique join \(K_p\vee K(3,2^m)\), \(p\ge1,m\ge0\), at every \(k\ge p+m+1\) the only minimizers are constant assignments.

We use the exact double virtual transfer and notation of the [full ECC manuscript](one-triple-unrestricted-full-agent21.md), author blob e827e10715aec3f8c17e0e7ca5b4478a3bbe2420. Every actual exact-split/nonmono class \(J\) dominates the combined ordinary virtual target counts; one strict class implies global strictness. The two mono/nonmono lower bounds are separate.

## 1. Truncation strictness and zero deficits

For any graph \(F\), if \(P_\ell(F,q)>0\) and a list assignment has every list of size at least \(q\), with one longer than \(q\), its coloring count is strictly greater than \(P_\ell(F,q)\). Indeed choose independent uniform \(q\)-subsets of all lists. Every fixed original coloring survives with probability at most \(q/(q+1)\), whereas each truncation has at least \(P_\ell(F,q)\) colorings.

Let \(t_0\) be the common triple-list intersection size, and \(d_i=k-|A_i\cap B_i|\) the normal pair deficits. Put \(a=k-m\ge2\). If \(t_0=k\) but some normal list differs from the common triple list, choose a triple-common color absent from that normal list. Fix the distinguished triple monochromatic to this color. The remaining paired graph has lists of size at least \(k-1\), one strictly longer; the verified paired full-ECC theorem and truncation strictness make this mono branch strict relative to \(P(K(2^m),k-1)>0\). Other mono branches and the nonmono lower bound remain valid.

If all \(d_i=0\) but the assignment is nonconstant, at least one pair's common list contains a color missing from a distinguished list: otherwise every size-\(k\) pair list lies in the triple common intersection, forcing all lists identical. Choose all \(m\) normal pairs monochromatic with distinct colors, using the indicated color at its pair. The other choices are possible greedily since their common lists have size \(k>m\). After deleting these \(m\) colors the three distinguished lists have lengths \(a+q_\ell\) with \(q_\ell\ge0\), at least one positive. Their residual common size is \(t'\), and \(D'=\sum_\ell |X'_\ell|-2a-t'\ge k-t_0\) by incidence conservation in the full proof. The nonmono count in this branch is exactly
\[
a^3-a +D'+(a^2-1)E_1(q)+aE_2(q)+E_3(q)
> a^3-a+(k-t_0).
\]
The right hand side is the combined bound for \(J=\varnothing\); all other real outside choices give at least that bound. Since the actual outside assignment count dominates both virtual good counts, strictness follows in the empty target class.

It remains to consider some \(d_i>0\) and \(t_0<k\).

## 2. Positive deficits at \(a\ge3\)

On the ordinary virtual \(k\)-palette, choose a monochromatic normal pair with positive deficit using its last (bad) color \(k\). Give every other normal pair a distinct color, and assign the distinguished triple two distinct colors from the remaining palette. This is possible since \(k-m=a\ge3\). All normal pairs are monochromatic, and \(J\) is the nonempty set of those using bad colors. In particular the virtual \(V_{23}\) target class is nonempty. For any actual outside good choice the capped residual profile \(d\) has at least one positive entry and \(V_{23}>0\), since the latter dominates the virtual class completion after its own outside choice. The actual outside choices exist by the greedy comparison.

We sharpen the full manuscript's residual inequality \(N\ge DV_1+V_{23}\) in each of its three ranges, with \(x=j+a,j=|J|\).

* **High slack \(j\le a-2\).** With \(y=a-j\ge2\), the degree-one coefficient comparison in §2 of the full proof is strict:
\[
3(y^2-1)(y+2)>3y(y+1).
\]
All higher-degree comparisons and the slope comparison are weak inequalities in the correct direction. Since \(E_1(d)>0\), summing the monomial coefficient bounds and then the reciprocal/aligned inequalities gives \(A>V_{23}\). Thus the residual bound is strict.

* **Diagonal \(j=a-1\ge2\).** The central binomial factor in the degree-one argument of §3.2 satisfies
\[
C_j=\binom{2j}{j}/4^j < (j+2)/(2(2j+1)).
\]
For \(j=2\), \(3/8<2/5\). For the induction, multiplication by \((2j+1)/(2j+2)\) yields a bound \((j+2)/(4(j+1))\le(j+3)/(2(2j+3))\), since the latter comparison simplifies to \(j\ge0\). Hence the original degree-one aggregated comparison is strict whenever \(E_1(d)>0\). All other degrees and the slope remain weak inequalities; therefore \(N>DV_1+V_{23}\).

* **Dense \(j\ge a\).** Section 5.3 establishes \(DV_1+V_{23}\le(\lambda_1+\lambda_3)N\) with \(\lambda_1+\lambda_3<1\). Since \(V_{23}>0\), \(N>DV_1+V_{23}\).

Thus in every range the chosen nonempty actual target class is strict, giving the theorem when \(a\ge3\).

## 3. First positive surplus \(a=2\)

Use the [first-surplus residual theorem](one-triple-first-surplus-agent21.md), exact author blob c76e6dfba8c38dd513f2aafd46ddda031c75939d. Its \(x=j+2\) parameters are
\[
M=R_j(d),\quad V_{23}=6M,\quad V_1=2M-R_j(d^-)
\]
whenever \(M>0\), and its strong bound is \(N\ge M(6+2D)\). Here \(D\) is the residual triple slack, at least \(k-t_0>0\).

If some original deficit is at least two, use the shifted ordinary \(k-1\) virtual palette and color all \(m\) pairs monochromatically with distinct colors, assigning the chosen pair its last bad color. This is possible since \(k-1=m+1\) and its shortened bad list is nonempty. Let \(J\) be the nonempty set using bad colors. All selected bad pairs are monochromatic, so \(R_j(d^-)>0\) even after capping the margins: the actual virtual residual matching is on \(x-1\) colors, and its nested bad lengths are bounded by \(d_i^-\). Consequently \(M>0\), and
\[
N\ge M(6+2D)=V_{23}+DV_1+D R_j(d^-)>V_{23}+DV_1.
\]
The combined class is strictly above its virtual target. The positive weight \(k-t_0\) is essential in this choice.

The only remaining case is that every original deficit is zero or one and at least one is one. On the ordinary \(k\)-palette color one deficit-one pair monochromatically with the last color \(k\), give the other \(m-1\) pairs distinct colors in the first \(k-1\), and color the triple nonmonochromatically from the two unused colors. Because all good prefixes have length at least \(k-1\), the target is exactly the singleton of the selected pair. Thus we need strictness for the residual \(j=1,x=3,d_1=1\).

### Strict one-pair lemma

If both normal lists and all three distinguished lists have size at least three, and the normal union has size at least four, the exact split-normal/nonmono-triple count is strictly greater than \(6+2D\), where \(D=S-6-t'\).

Choose three-element sublists of the two normal lists with union at least four. This is possible because if two size-at-least-three lists have union at least four, one can retain a color in one outside a selected three-subset of the other (if no such color, interchange the lists). The new deficit is at least one. If it is at least two, the first-surplus strong bound gives \(N\ge2(6+2D)>6+2D\). So it suffices to treat two three-sets of intersection size two, union four. They admit seven ordered split assignments. Any reservation of two distinct colors on the triple has at least one paired extension by the two-reservation fact, and at least two if one reserved color is outside the normal union (then both remaining normal lists have size at least two).

First truncate all distinguished lists to three. Afterwards enlarge them one color at a time; each unit increase in \(D\) is paid by at least two new completions, exactly as proved in §3.1 of the first-surplus manuscript at \(M=1\). Strictness for the initial equal-length system thus persists. For these lengths \(D=3-t'\). Put \(n_2\) for the number of colors in exactly two distinguished lists; the number of local assignments using exactly two colors is \(3n_2+6t'\).

* If \(t'\ge2\), this count is at least twelve, greater than \(6+2(3-t')\).
* If \(t'=1,n_2\ge2\), it is at least twelve, greater than ten. If \(t'=1,n_2=1\), it is nine, and the full distinct system contributes at least two more completions, by the Hall argument for \(x=3,t'=1,n_2=1\) in §3.2 of the first-surplus proof. Thus the count exceeds ten.
* If \(t'=1,n_2=0\), the two-color contribution is at least six and the same proof's one-reservation bound gives at least four additional all-distinct completions. In fact at least one of the six two-color assignments has at least two extensions: the six singleton colors are all distinct, so at least one lies outside the four-color normal union. Reserve it and the unique common triple color. This improves the total strictly above ten.
* If \(t'=0\), each of the seven split normal choices removes at most four incidences across the three lists, as each removed color has multiplicity at most two. The three residual lengths are positive with sum at least five, so their product is at least three. Every resulting triple choice is nonmono because the original triple intersection is empty. Hence \(N\ge21>12\).

This proves strictness at the last residual profile. Since its virtual bounds are \(V_1=2,V_{23}=6\), the singleton target class is strict. This completes the proof at \(a=2\).

## 4. Clique joins and all positive ordinary counts

For \(p\ge1\) take a universal clique vertex \(z\). Every color \(c\in L(z)\) gives a residual graph \(K_{p-1}\vee K(3,2^m)\) with lists of size at least \(k-1\); the full theorem gives at least \(P(F,k-1)>0\) colorings for \(k\ge p+m+1\). If some other list omits \(c\), the strict truncation lemma in §1 makes that branch strict. Otherwise all other lists contain \(L(z)\) and, having equal cardinality, coincide with it. Summing the \(k\) branches proves the claim at all positive ordinary counts, including chromatic size and \(m=0\).

For the unjoined graph at \(k=m+1\), the separate weak equality manuscript ([at the full-ECC publication commit](https://github.com/FlareZ123/sniper/blob/eca68d0babd4e06de95bfc181d6aa87a0eca75bc/problems/weak-enumerative-cocktail-party/im-results/one-triple-weak-equality-agent21.md)) gives types I–IV. At larger list sizes the present theorem gives only type I (unless \(m=0\), independent graph). No classification is asserted for list assignments with zero ordinary count below \(\chi\).

## Evidence and dependencies

The proof is analytic, with no numerical premise. It uses the full one-triple ECC candidate e827e10715aec3f8c17e0e7ca5b4478a3bbe2420, first-surplus candidate c76e6dfba8c38dd513f2aafd46ddda031c75939d, and independently verified paired theorem 0a3eeed8b9e248c6ade4a820b272c6fc8417e828. Earlier weak equality is needed only for the separate chromatic-size classification, not the new positive-surplus strictness. Independent mathematical reviews of the dependent one-triple manuscripts and this companion remain pending. No new original problem or verified increment is claimed.
