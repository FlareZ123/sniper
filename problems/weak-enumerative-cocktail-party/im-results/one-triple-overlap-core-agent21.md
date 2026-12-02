# Unbounded overlap cores for full one-triple ECC (Agent 21)

**Candidate theorem (2026-12-02).** For every finite palette and every list size $k$, the ordinary chromatic count of $K(3,2^m)$ is a lower bound for its list-coloring count whenever at most five normal pairs have deficit greater than two. The other pairs can be arbitrarily numerous, the five exceptional deficits are unrestricted, and the three distinguished lists are unrestricted. Every clique join inherits this theorem. More generally, if unrestricted full ECC is known for $K(3,2^j)$ for all $j\le r$, replace five by $r$. The theorem uses the earlier all-list-size result through five pairs, not finite extrapolation.

For $K(s,2^m)$, with **any** distinguished part size $s\ge1$, full ECC holds under the sole restriction that every normal pair has deficit at most one, with no restriction on the distinguished lists, palette or $k$. This latter theorem has no dependence on the earlier one-triple results or the weak overlap theorem.

For a minimum-list-size counterexample to a downward-closed one-triple profile class with unrestricted distinguished lists, the least normal deficit is at least three, and, writing $a=k-m-1$, the fewest parts failing to contain a common color, $H$, satisfies $H\le\delta-1$ if $\delta\le4a$. This is a new structural restriction for further full-ECC work. Independent review and external priority are pending; no additional original problem is counted.

## 1. Induction class and truncation

For a normal pair with lists $A,B$, its deficit is $d=k-|A\cap B|$. A multiset profile class is downward closed if deleting entries and reducing deficits preserve membership. Consider all graphs $K(s,2^m)$, with (s\) in a downward-closed set of positive sizes, and their clique joins. The specified class restricts only the normal-pair deficits, not the distinguished lists. If the distinguished part shrinks to zero, one or two vertices, invoke the [internally verified unrestricted paired theorem](full-ecc-unrestricted-hall-transfer-agent4.md) and its clique joins (the new pair need not satisfy the original cap). An independent graph has exactly $k^s$ list colorings. Below the chromatic number the ordinary count is zero. Empty graphs cause no difficulty.

Use strong induction on list size $k$, uniformly over all permitted graphs and palettes. Equivalently, if the desired statement fails, take the least $k$ of a counterexample. A counterexample at this $k$ can be taken to have no clique: precolor a $p$-clique in at least $(k)_p$ ordered distinct ways, delete those colors from remaining lists and truncate to (k-p) while preserving the normal-pair profile bounds. The smaller-list-size induction and the ordinary clique-join factor give the desired bound whenever (p>0).

Here is the precise one-color truncation preserving deficits. Delete $c$ wherever it occurs. If exactly one normal-pair endpoint misses $c$, remove a uniformly random color from that endpoint's old $k$-list. If both miss $c$, choose a bijection between their old lists fixing the intersection and matching their exclusive colors, and delete a uniformly random matched pair. If both contain $c$, delete it at both. In every case the new common-list size is at least the old common size minus one. At distinguished vertices and singletons missing $c$, truncate uniformly and independently. Choices at different parts are independent. Repeat this operation sequentially for two or more prescribed colors if necessary, with the current list size.

For any fixed proper residual coloring avoiding $c$, its survival probability under this truncation is at most ($k-1$/k) for each part in which $c$ was not common, independently across parts. In a normal pair this follows from the uniform marginal at one missing endpoint. At the distinguished part, if $t$ vertices miss $c$, its exact factor is $((k-1)/k)^t$. If at every truncation the smaller assignments have at least the corresponding ordinary count $B$, taking expectations therefore gives an untruncated lower bound $B(k/(k-1))^h$ when at least $h$ parts missed the color as a common color. A color not common before truncation cannot become common, which permits multiplication of these bounds for two successive deletions.

## 2. New almost-universal color elimination

A universal color can be removed by partitioning proper colorings according to its user set $S$: $S$ is empty or contained in a single part. For each such $S$, delete its vertices and delete the color from the rest. The residual is a smaller-list-size member of the induction class (or an unrestricted paired graph), with singleton parts absorbed into the clique. Summing the smaller ordinary counts gives exactly the ordinary $k$-count. Thus a minimum counterexample has no universal color.

**Lemma.** In a minimum counterexample, no color $c$ can be absent only at a set of vertices in the distinguished part. Also no color can be absent at exactly one vertex anywhere.

Indeed, let $M$ be the $t\ge1$ missing vertices, all in the distinguished part, and partition by the allowed user sets (S\) of $c$, namely those disjoint from $M$. Every such set is realizable as a user set in the ordinary partition, whether or not its corresponding ordinary residual count is zero. In each actual branch truncate the $t$ missing lists independently and uniformly to $k-1$. The missing vertices survive as vertices, because $S\cap M=\varnothing$. Each fixed actual residual coloring avoids $c$ and survives with exactly $((k-1)/k)^t$, even if some of these vertices have equal colors; the truncation choices are independent at vertices. No normal pair incurs any deficit increase. Hence the sum of actual branch counts is at least $(k/(k-1))^t$ times the sum of the allowed ordinary branch counts.

In a uniform random ordinary proper $k$-coloring, condition on the coloring of all parts other than the distinguished part. If $u\ge1$ colors remain available to that independent part, its vertices independently choose uniformly among them. Put $p=1/u$ if $c$ is available and $p=0$ otherwise. Color-label symmetry implies $\mathbb E p=1/k$. Jensen's inequality for the convex function $p\mapsto(1-p)^t$ gives
$$
\Pr(c\text{ not used on }M)=\mathbb E(1-p)^t\ge(1-1/k)^t.
$$
Thus the allowed ordinary branches have sum at least $P(G,k)(1-1/k)^t$, exactly compensating the truncation factor. This is a contradiction. If $M$ is a singleton in a normal pair, the same proof uses the marginal probability (1/k), and the one-endpoint truncation above preserves the deficit.

The key distinction is that missing vertices in the same independent part have conditionally independent ordinary color choices. They are not mutually exclusive users of a color, unlike missing vertices in distinct parts. The Jensen estimate is what makes unrestricted distinguished-list overlaps possible.

## 3. Every part-common color misses at least two parts at an extremal counterexample

Fix $m,s,k$ and a finite palette of a minimum counterexample, minimize the count over counterexamples on that palette, then maximize
$$
\sum_c W_c^2,\qquad W_c=(N+1)C_c+I_c,
$$
where $N=2m+s$, $C_c$ is the number of parts all of whose lists contain $c$, and $I_c$ is its vertex-incidence count. The palette is fixed but unused colors are allowed. Let $H=m+1-\max_c C_c$.

We recall and extend the safe color shift to the distinguished part. For colors $a,b$, replace $b$ by $a$ at every list containing $b$ but not $a$, provided no part has both an $a$-only and a $b$-only vertex (relative to these two colors). To see the count cannot increase, fix the set of vertices using $a,b$ and all other colors. If this set meets at least three parts its contribution is zero. In one part the product of individual available-color counts is unchanged. In two parts each is monochromatic in one of the opposite colors, so the count depends on the common two-color availability in each selected part. The empty availability cannot become nonempty, and a singleton $b$ can only turn into $a$; other nonempty availabilities remain the same. Hence the number of opposite assignments cannot increase. The shift preserves every part's common-list size: if $b$ is common but $a$ is not, the common color $b$ is replaced by $a$; if neither is common, making $a$ common would require opposing exclusive vertices. All other common statuses are unchanged. In particular every normal deficit is preserved. If the shift changes any list, $I_a$ increases and $I_b$ decreases by the same positive amount, and every common-color transfer is from $b$ to $a$.

Choose $a$ of maximal weight. Then $C_a$ is maximal because incidence counts lie in ([0,N]). No nontrivial safe shift $b\to a$ is possible: it would strictly increase the displayed square potential without increasing the count. The no-universal-color result gives $H\ge1$. If $H=1$, all missing vertices lie in one part. The lemma eliminates the case of the distinguished part, and the case of one missing vertex of a pair. The remaining case is one normal pair both of whose lists miss $a$. Any $b$ occurring in either missing list would permit a nontrivial safe shift into $a$, because the missing pair has no $a$-containing vertex and every other part contains $a$ everywhere. Contradiction. Thus **$H\ge2$**.

This proof applies to any downward-closed normal-pair profile class with unrestricted distinguished lists, even when deficits are close to $k$.

## 4. First-pair lower bound and all-order overlap-one theorem

For a selected normal pair of deficit $d$, put $X=P(K(s,2^{m-1}),k-1)$ and $Y=P(K(s,2^{m-1}),k-2)$. The ordinary count is $T=kX+k(k-1)Y$. The one-color truncation bound gives
$$
P(G,L)\ge (k-d)X\left(\frac{k}{k-1}\right)^H+
[k(k-1)+d]Y\left(\frac{k}{k-2}\right)^{H-1}=F(d,H).
$$
Here a common selected color misses at least $H$ of the remaining parts, and each color in a split assignment misses at least $H-1$ remaining parts. Apply the two successive truncations to obtain the split factor. If $k=2$, the split ordinary count is zero for a nonempty distinguished residual part and the mono term alone suffices; omit that factor. Cases (k<2) either have zero ordinary count or an independent graph. When $d=0$ even the unenhanced ordinary recurrence suffices. For $d=1$, $H\ge1$ gives $(k-1)k/(k-1)=k$, and the split term is at least (k$k-1$Y). Hence neither deficit zero nor one can occur at a minimum counterexample. Only the universal-color argument (not the special-part Jensen or compression argument) is needed here.

Consequently, if every normal pair has deficit at most one, every list assignment on $K(s,2^m)$ has at least $P(G,k)$ colorings for every $s,m,k$. This is an induction proof independent of the earlier weak overlap theorem. It also proves the general reduction that at most $r$ deficits exceeding one suffice whenever the unrestricted theorem holds for the distinguished-size family through $r$ normal pairs.

## 5. Excluding deficit two and stronger surplus-dependent pruning for one triple

For $s=3$, the [unrestricted weak theorem](one-triple-unrestricted-weak-agent21.md) and [first positive surplus theorem](one-triple-first-surplus-agent21.md) imply $k\ge m+3$ at a minimum counterexample. Write $a=k-m-1\ge2$ and $f_j=[z^j](1+z)^{m-1}(1+3z+z^2)e^z$. Partitioning the parts into color classes and assigning distinct colors to the resulting classes gives
$$
P(K(3,2^{m-1}),s')=s'!f_{s'-m}.
$$
Thus $R=X/Y=(k-1)f_a/f_{a-1}$, with (Y>0). Differentiating the generating function coefficientwise gives $a f_a\le(m+3)f_{a-1}$: differentiation of $e^z$ contributes one times the original function, differentiation of the pair factor contributes at most $m-1$ times the original, and $3+2z\le3(1+3z+z^2)$ coefficientwise. Therefore
$$
R\le(k-1)(m+3)/a\le k(k-1)/a.
$$
In particular $R\le(k-1)^2$ for $a\ge2$.

Since $H\ge2$, any deficit-two pair would give
$$
F(2,2)-T=
-\frac{k}{(k-1)^2}X+\frac{2k^2}{k-2}Y>0.
$$
This eliminates deficit two. If the profile class has at most five entries above two, then all its pairs would be above two and $m\le5$. But the [high-list theorem and five-pair completion](one-triple-high-list-agent21.md), together with the two smaller-surplus theorems, covers all list sizes through five pairs, contradiction. All clique joins follow by the induction reduction. No bound on any exceptional deficit, the distinguished overlap, or palette was used.

A useful stronger scalar bound is $F(d,d)>T$ for $2\le d\le\min(k,4a)$. Put $x=1/(k-1)\in(0,1)$. The mono shortfall divided by $k$ is
$$
1-(1-(d-1)x)(1+x)^{d-1}
=d(d-1)\int_0^x t(1+t)^{d-2}\,dt
\le\tfrac12d(d-1)x^2(1+x)^{d-2}.
$$
After multiplication by $R\le k(k-1)/a$, its cost in units of $Y$ is at most
$$
k(k-1)\frac{d(d-1)}{2a}x(1+x)^{d-1}.
$$
The split gain divided by $Y$ is strictly greater than
$$
k(k-1)\left[\left(\frac{1+x}{1-x}\right)^{d-1}-1\right]
\ge k(k-1)2(d-1)x(1+x)^{d-1}.
$$
The last inequality follows by expanding $(1-x)^{-(d-1)}-(1+x)^{-(d-1)}$, whose odd-power coefficients are positive and linear coefficient is $2(d-1)$. This proves the claimed bound whenever $d\le4a$. Hence if the minimum deficit $\delta\le4a$, a minimum counterexample must have $H\le\delta-1$.

## 6. Another two-part missing-color exclusion in the remaining strip

There is a further useful elimination when a color is absent at exactly two distinguished vertices and one normal-pair vertex, and nowhere else. Independently truncate these three missing lists in each allowed user-set branch; normal deficit is preserved by the one-endpoint rule. The survival is exactly $(1-1/k)^3$. In ordinary colorings the probability of avoiding $c$ at the three missing vertices is
$$
1-3/k+p_=/k,
$$
where $p_=$ is the ordinary probability that the two distinguished vertices receive the same color. The formula follows because the normal vertex is adjacent to both others, and color symmetry gives probability $p_=/k$ for both distinguished vertices to use $c$.

Let $q=k-m\ge1$. In an ordinary coloring of $H=K(2^{m+1})$, let $U$ be the number of colors available to a particular pair after fixing all other pairs. The ordinary triple count is the paired count times $\mathbb E U$ (add the third distinguished vertex), so $p_=1/\mathbb E U$. Symmetry of the pairs gives $\mathbb E U=q-m\theta$, where $\theta$ is the probability a fixed pair splits. Conditional on the other pairs, $\theta=\mathbb E(1-1/U)$; since $1\le U\le q$, this is at least $(\mathbb E U-1)/q$. Thus
$$
\mathbb E U\le(q^2+m)/(q+m).
$$
For $m\ge3$, $q\le m$, we have $3(q^2+m)\le(q+m)^2=k^2$, because $2q(q-m)-m^2+3m\le0$. Hence $p_=\ge3/k$. It follows that $1-3/k+p_=/k\ge(1-1/k)^3$. The same expectation argument as in Section 2 excludes this missing-color pattern throughout the unresolved strip $m\ge6,\ m+3\le k\le2m-3$.

This last lemma does not claim that every two-part missing-color configuration is removable. In particular configurations with both endpoints of a normal pair missing the color require more careful deficit-preserving coupling.

## Status and dependencies

The unrestricted five-pair theorem, the unrestricted weak and first positive-surplus theorems are candidate dependencies for the stated five-exception theorem and the surplus-dependent pruning. The arbitrary-size distinguished-part overlap-one theorem and general almost-universal-color argument do not rely on those candidate dependencies; the internally verified paired ECC theorem is used when a distinguished part disappears or shrinks to at most two vertices. All arguments above are analytic. The remaining unrestricted one-triple full-ECC problem is reduced to profiles with at least six pairs of deficit greater than two, with the listed structural restrictions. The original source asks the already-counted cocktail-party question, so no additional verified-original count is asserted.
