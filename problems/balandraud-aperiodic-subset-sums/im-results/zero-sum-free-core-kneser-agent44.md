# Zero-sum-free core criterion for BGGH

**Status:** rigorous conditional partial theorem; it does not resolve BGGH for arbitrary sets.

Let \(S\) be an \(m\)-element subset of a finite abelian group, with \(\Sigma(S)\) aperiodic. Let \(B\subseteq S\) be zero-sum-free, meaning no nonempty subset of \(B\) sums to zero, and put \(d=|B|\), \(T=S\setminus B\).

Han–Zhong, arXiv:2612.03591 (Theorem 1.1), prove that for all sufficiently large \(d\), the nonempty subset-sum set of any zero-sum-free \(d\)-set satisfies
\[
|\Sigma^*(B)|\ge \left\lfloor d^2/2\right\rfloor+1.
\]
Since \(0\notin\Sigma^*(B)\), adjoining the empty sum gives
\[
|\Sigma(B)|\ge \left\lfloor d^2/2\right\rfloor+2.
\]
The trivial singleton count gives \(|\Sigma(T)|\ge |T|+1=m-d+1\). Since \(\Sigma(S)=\Sigma(B)+\Sigma(T)\) is aperiodic, Kneser's theorem gives
\[
|\Sigma(S)|\ge|\Sigma(B)|+|\Sigma(T)|-1
\ge \left\lfloor d^2/2\right\rfloor+m-d+2.
\]

Write \(K_m=\lfloor(m+1)^2/4\rfloor\), so the BGGH target is \(K_m+1\). Therefore the following is an exact sufficient condition:
\[
\boxed{\left\lfloor d^2/2\right\rfloor+m-d+1\ge K_m.}
\]
For \(m\ge4\), this is equivalent to
\[
(d-1)^2\ge 2K_m-2m-1.
\]
Consequently define
\[
d_*(m)=1+\left\lceil\sqrt{\,2\left\lfloor(m+1)^2/4\right\rfloor-2m-1\,}\right\rceil.
\]
For \(m\ge4\), if \(d\ge d_*(m)\) and \(d\) is large enough for the Han–Zhong theorem, then the BGGH bound follows. As \(m\to\infty\),
\[
d_*(m)=m/\sqrt2+O(1).
\]

Equivalently, for all sufficiently large \(m\), any BGGH counterexample must have zero-sum-free independence number
\[
\alpha_0(S):=\max\{|B|:B\subseteq S,\ B\text{ zero-sum-free}\}
<d_*(m).
\]
This is a new structural restriction on a hypothetical counterexample. It is independent of the minimum-counterexample machinery and uses only the Han–Zhong zero-sum-free lower bound plus Kneser. It does not show that every aperiodic \(S\) has such a large zero-sum-free core, and it leaves the \(\alpha_0(S)<d_*(m)\) regime untouched.

## Proof details for the threshold equivalence

For \(m\ge4\), \(K_m-m+d-1>0\) whenever \(d\ge1\). The sufficient condition is equivalent to
\[
\left\lfloor d^2/2\right\rfloor\ge K_m-m+d-1.
\]
The right side is an integer, so this is equivalent to
\[
d^2/2\ge K_m-m+d-1,
\]
which rearranges to \((d-1)^2\ge2K_m-2m-1\). Thus \(d_*(m)\) is the smallest integer \(d\) for which this particular Kneser-plus-zero-sum-free estimate reaches the BGGH threshold. The threshold is not claimed to be necessary for BGGH itself.

The Han–Zhong input is a recent preprint and remains an external theorem dependency; its hypothesis is zero-sum-freeness, not merely aperiodicity of \(\Sigma(B)\). This criterion is deliberately stated with that exact stronger hypothesis.

## Minimal-counterexample strengthening

For a lexicographic minimum BGGH counterexample, every proper subset \(T\subsetneq S\) already satisfies BGGH: if a nontrivial subgroup H stabilized \(\Sigma(T)\), then \(\Sigma(S)=\Sigma(T)+\Sigma(S\setminus T)\) would also be H-periodic, contrary to aperiodicity. Thus \(\Sigma(T)\) is aperiodic and \(m\)-minimality applies. Thus the complement term can be bounded by \(F(m-d)\), rather than merely \(m-d+1\):
\[
|\Sigma(T)|\ge F(m-d)=\left\lfloor\frac{(m-d+1)^2}{4}\right\rfloor+1.
\]
Kneser now gives
\[
|\Sigma(S)|\ge
\left\lfloor\frac{d^2}{2}\right\rfloor+
\left\lfloor\frac{(m-d+1)^2}{4}\right\rfloor+2.
\]
Hence a minimum counterexample is impossible whenever
\[
\boxed{\left\lfloor\frac{d^2}{2}\right\rfloor+
\left\lfloor\frac{(m-d+1)^2}{4}\right\rfloor+1
\ge \left\lfloor\frac{(m+1)^2}{4}\right\rfloor.}
\]
A convenient explicit sufficient threshold is
\[
d\ge D(m):=\left\lceil\frac{2(m+1)}{3}\right\rceil
\qquad (m\ge4).
\]
To verify it, put \(a=m+1\). If \(3\nmid a\), then \(3d\ge2a+1\), so \(3d^2-2ad-1=d(3d-2a)-1\ge d-1\ge0\). The floor bounds \(\lfloor x/2\rfloor\ge x/2-1/2\), \(\lfloor y/4\rfloor\ge y/4-3/4\), and \(\lfloor z/4\rfloor\le z/4\) show that the difference between the left and right sides of the boxed condition is at least
\[
\frac{3d^2-2ad-1}{4}\ge0.
\]
If \(3\mid a\), write \(a=3q\). For \(d\ge2q+1\), the same floor-bound argument gives a positive difference. The only remaining boundary is \(d=2q\), where the condition is exact:
\[
\left\lfloor\frac{d^2}{2}\right\rfloor+
\left\lfloor\frac{(a-d)^2}{4}\right\rfloor+1
=2q^2+\left\lfloor\frac{q^2}{4}\right\rfloor+1
>\left\lfloor\frac{9q^2}{4}\right\rfloor
=\left\lfloor\frac{a^2}{4}\right\rfloor.
\]
Thus the boxed condition holds for every \(d\ge D(m)\).

Consequently, for all sufficiently large \(m\) (large enough that \(D(m)\) is beyond the Han–Zhong threshold), a lexicographic minimum counterexample must satisfy
\[
\alpha_0(S)<D(m),\qquad
\text{hence }\alpha_0(S)\le \left\lceil\frac{2(m+1)}{3}\right\rceil-1.
\]
This improves the universal \(m/\sqrt2+O(1)\) restriction above to a \(2m/3+O(1)\) restriction by using the already-established BGGH bound on the complement. It is specific to the minimal-counterexample setting.

## Maximal-core representation of the complement

Choose B to have maximum cardinality among zero-sum-free subsets of S. For each \(x\in T=S\setminus B\), the enlarged set \(B\cup\{x\}\) is not zero-sum-free. Any nonempty zero-sum subset must contain x, because B itself is zero-sum-free. Hence there is a nonempty \(U_x\subseteq B\) such that
\[
x=-\sum_{u\in U_x}u.
\]
Thus
\[
T\subseteq-\Sigma^*(B).
\]
If S has no antipodal pair at all, then \(|U_x|\ge2\); without that stronger hypothesis, singleton representations correspond exactly to antipodal pairs and must not be silently excluded. Since the elements x of T are distinct, their represented subset sums are distinct, although the representing subsets \(U_x\) need not be unique.

The defect-budget problem above therefore has an additional incidence constraint: the complement elements are selected negative subset sums of the same zero-sum-free core. This constraint is absent from a generic Kneser pair and is a concrete point where the Han–Zhong structure theorem may interact with the BGGH setting.

The same obstruction persists for odd \(m\) without full symmetry. In \(\mathbf Z/p\mathbf Z\), take
\[
S=\{\pm1,\ldots,\pm k\}\cup\{k+1\},\qquad m=2k+1,
\]
with p prime and larger than the interval of all subset sums. Put \(K=k(k+1)/2\). The subset-sum support of the paired part is \([-K,K]\); adjoining \(k+1\) adds its translate \([k+1-K,k+1+K]\), so
\[
\Sigma(S)=[-K,k+1+K],\qquad
|\Sigma(S)|=2K+k+2=(k+1)^2+1=F(2k+1).
\]
It is aperiodic because it is a proper interval in a prime cyclic group. The maximum zero-sum-free subset has size exactly \(k+1\): at most one element can be chosen from each antipodal pair, and the extra singleton, while \(\{1,\ldots,k,k+1\}\) is zero-sum-free when p is sufficiently large. Thus this is an asymmetric sharp example with \(\alpha_0(S)=k+1\sim m/2\).

Accordingly, the low-core regime contains the known sharp examples for both parities, including an asymmetric one. Any attempt to close it must account for near-antipodal structure, not merely distinguish \(S=-S\) from \(S\ne-S\).

## Near-extremal defect budget forced by a hypothetical counterexample

The same argument gives more than the core-size threshold, provided (d) is in the Han–Zhong range so that (L_X) is a valid lower bound. Let
\[
X=\Sigma(B),\quad Y=\Sigma(T),\quad Z=X+Y=\Sigma(S),
\]
and set
\[
L_X=\left\lfloor d^2/2\right\rfloor+2,\qquad
L_Y=F(m-d).
\]
Define the nonnegative defects
\[
\varepsilon_X=|X|-L_X,\quad
\varepsilon_Y=|Y|-L_Y,\quad
\Delta=|Z|-|X|-|Y|+1.
\]
Here \(\Delta\ge0\) is the Kneser excess, since \(Z\) is aperiodic. If S is a counterexample, then \(|Z|\le F(m)-1\), and the identity
\[
|Z|=L_X+L_Y-1+\varepsilon_X+\varepsilon_Y+\Delta
\]
forces
\[
\boxed{\varepsilon_X+\varepsilon_Y+\Delta
\le F(m)-L_X-L_Y.}
\]
The right side must be nonnegative; this is precisely the obstruction left below the core threshold. In particular, a hypothetical minimum counterexample with a large zero-sum-free core must simultaneously have:
- B's subset-sum support within this small defect budget of the Han–Zhong minimum;
- the complement T's subset-sum support within the same budget of its BGGH minimum;
- the pair \(X,Y\) within the same budget of Kneser equality.

For \(d\) just below \(2m/3\), the budget is only \(O(m)\), whereas \(L_X,L_Y\) are quadratic in \(m\). Thus the unresolved regime is a joint near-extremal problem for the Han–Zhong zero-sum-free bound and Kneser addition, with the extra constraint \(T\subseteq-\Sigma^*(B)\) from maximality of B. A stability theorem or a classification of these near-critical pairs would close this route; exact extremizer classification alone is not yet enough.

## Cyclic-quotient rigidity at the large-core boundary

Let \(S\) be a lexicographically minimum BGGH counterexample of size \(m\), let \(B\subset S\) be a maximum-cardinality zero-sum-free subset with \(d=|B|\), and put \(T=S\setminus B\), \(t=m-d\). Normalize the ambient group to \(G=\langle S\rangle\).

**Claim.** For sufficiently large \(m\), if \(d\ge\lceil2m/3\rceil\), then there are a proper subgroup \(H<G\), an element \(g\in G\), a subset \(C\subset B\) with \(|C|\ge4d/5\), a subset \(R\subset C\), and an integer \(v\) such that
\[
1\le v<|G/H|,\quad (v|H|-|C\setminus H|+1)^4\le d/2^{40},
\qquad C^\#=(C\setminus R)\cup(-R)\subseteq\bigcup_{j=0}^{v}(jg+H).
\]
Moreover, \(G/H\) is cyclic, generated by \(g+H\).

**Proof.** Maximality of \(B\) implies that for every \(x\in T\), \(B\cup\{x\}\) is not zero-sum-free. Thus \(x=-\sigma(U_x)\) for some nonempty \(U_x\subset B\), so \(T\subseteq-\Sigma^*(B)\) and \(\langle B\rangle=\langle S\rangle=G\). Here \(\Sigma^*\) denotes all subset sums including the empty sum, matching Han–Zhong's notation.

Put \(X=\Sigma^*(B)\), \(Y=\Sigma^*(T)\), \(Z=\Sigma^*(S)=X+Y\). Since \(Z\) is aperiodic, both \(X\) and \(Y\) are aperiodic: a nontrivial stabilizer of either summand would stabilize \(X+Y\). Minimality applied to the proper subset \(T\) gives \(|Y|\ge F(t)\), where \(F(n)=\lfloor(n+1)^2/4\rfloor+1\). Kneser and \(|Z|\le F(m)-1\) therefore imply
\[
|X|+F(t)-1\le |Z|\le F(m)-1,\qquad |X|\le F(m)-F(m-d).
\]

The exact arithmetic inequality \(F(m)-F(m-d)\le d(d+1)/2\) holds for \(d\ge\lceil2m/3\rceil\). If \(3d\ge2m+1\), then
\[
4(F(m)-F(t))\le(m+1)^2-(t+1)^2+3
=d(2(t+1)+d)+3\le2d(d+1),
\]
using \(m=t+d\), \(2m+1\le3d\), and \(d\ge3\). The only remaining boundary is \(3d=2m\), so \(m=3t,d=2t\). For \(t=2u\), \(F(6u)-F(2u)=8u^2+2u=2t^2+t\); for \(t=2u+1\), \(F(6u+3)-F(2u+1)=8u^2+10u+3=2t^2+t\). Both equal \(d(d+1)/2\). The strict case is kernel-checked in ZeroSumFreeCore.lean; the divisible-by-three boundary is the displayed parity identity.

Thus \(|\Sigma^*(B)|\le d(d+1)/2\), so Han–Zhong Proposition 4.2 applies to the sufficiently large zero-sum-free set \(B\). It supplies \(H,g,C,R,v\) with the stated progression and fourth-power deficit. Their Lemma 4.3 says every \(C\subset B\) with \(|C|\ge79d/100\) generates \(\langle B\rangle\); since \(4/5>79/100\), \(\langle C\rangle=\langle B\rangle=G\). Sign changes preserve the generated subgroup, so \(\langle C^\#\rangle=G\). But \(C^\#\subset\langle H,g\rangle\), hence \(G=\langle H,g\rangle\) and \(G/H\) is cyclic. Since \(1\le v<|G/H|\), \(H\) is proper. Finally, the sign-change identity \(\Sigma^*(B^\#)=\Sigma^*(B)-\sigma(R)\) yields \(T+\sigma(R)\subseteq-\Sigma^*(B^\#)\). \(\square\)

The previous core-size threshold excludes \(d\ge\lceil2(m+1)/3\rceil\). Thus this result only constrains the boundary families \(m=3t,d=2t\) and \(m=3t+1,d=2t+1\); for \(m\equiv2\pmod3\), the two thresholds coincide. This is **not** a solution: the smaller-core regime \(d<\lceil2m/3\rceil\) remains, and the cyclic-quotient progression still needs to be exploited. The next concrete target is to combine the quotient structure with the pair-witness graph / disjoint zero-sum-triple reduction, not repeat the core-size or Kneser threshold calculation.

Source: Han–Zhong, *Zero-Sum Free Subset Sums and Olson Constants*, arXiv:2612.03591, Proposition 4.2 and Lemma 4.3.

## Boundary example: why the small-core regime matters

For (S={pm1,ldots,pm k}subseteqmathbf Z/pmathbf Z), with (p>k(k+1)+1), one has
[
Sigma(S)=[-k(k+1)/2, k(k+1)/2]
]
as a non-wrapping interval, so it is aperiodic and has size (k(k+1)+1=F(2k)), the sharp BGGH value. A zero-sum-free subset can contain at most one element from each antipodal pair, while ({1,ldots,k}) itself is zero-sum-free; hence (alpha_0(S)=k=m/2). Thus the criterion's (m/sqrt2+O(1)) threshold deliberately misses the sharp symmetric examples. It is a useful restriction on nonsymmetric/high-core counterexamples, not a route that can by itself settle the conjecture.

## Asymmetric low-core model with large subset-sum growth

The \(2m/3\) core threshold is not a universal lower bound on \(\alpha_0(S)\), even for asymmetric aperiodic examples. Let \(p\ge11\) be prime, \(G=(\mathbf Z/p\mathbf Z)^r\), and
\[
S=\{e_i,\,2e_i,\,-3e_i:1\le i\le r\},
\qquad m=3r,
\]
where \(e_i\) are the coordinate vectors. In one coordinate, the triple \(\{1,2,-3\}\) has subset-sum support
\[
A=\{0,\pm1,\pm2,\pm3\}
\]
and its only nonempty zero-sum subset is the full triple. Hence
\[
\Sigma(S)=A^r,\qquad |\Sigma(S)|=7^r,\qquad
\alpha_0(S)=2r=2m/3.
\]
The support is aperiodic: \(A\) is a proper nonempty subset of the prime cyclic group, hence has trivial stabilizer, and the stabilizer of the Cartesian product \(A^r\) is the product of the coordinate stabilizers. The set is asymmetric (no antipodal pair). Thus the minimum-counterexample core restriction permits genuine asymmetric low-core configurations, but in this model their subset-sum support grows exponentially and is far above the quadratic BGGH threshold.

This example isolates the missing tradeoff: in the regime \(\alpha_0(S)\le 2m/3+O(1)\), one needs to exploit the dependence pattern of the minimal zero-sum subsets, or a product/quotient decomposition, to turn the many zero-sum relations into superquadratic subset-sum growth. The core size alone cannot do it.

## Representation-pattern trichotomy suggested by the examples

For a maximum zero-sum-free core B, the chosen representations \(x=-\sigma(U_x)\) organize the complement:
- **Singleton representations** \(|U_x|=1\) are exactly antipodal pairs \(x=-b\). The sharp even and odd interval examples have almost all complement elements of this type and attain the BGGH bound.
- **Disjoint two-element representations** give disjoint zero-sum triples \(U_x\cup\{x\}\). The direct-product model has this pattern and its subset-sum support grows as \(7^r\).
- **Overlapping representations of size at least two** are the unresolved regime. A useful next theorem would show that sufficiently extensive overlap either permits an exchange producing a larger zero-sum-free core or forces extra subset-sum growth / a nontrivial period.

This is a concrete structural target: classify the representation hypergraph \(\{U_x:x\in T\}\) under the joint near-extremal defect budget, rather than trying to bound \(\alpha_0(S)\) in isolation.

## Pair-witness graph: matching versus small vertex cover

Restrict attention to complement elements with a two-element witness \(U_x=\{a,b\}\). Form a graph \(\Gamma\) on B with edge \(\{a,b\}\) for each such x. Distinct x give distinct pair sums, so no edge can be assigned two different x values. If \(\nu\) is the matching number, a maximal matching has \(2\nu\) endpoints forming a vertex cover C. Hence either:
- \(\Gamma\) has a large matching, yielding many disjoint zero-sum triples \(U_x\cup\{x\}\) (to be tested for independent generated subgroups); or
- \(\Gamma\) has a small vertex cover \(|C|\le2\nu\), and every pair-witness element has the form \(x=-a-b\) with \(a\in C\). Thus the pair-witness portion of T is contained in the union of at most \(|C|\) translates \(-a-(B\setminus\{a\})\), together with sums from pairs inside C.

The second case gives a concrete low-cover additive structure to analyze; the first connects to the independent-triple product criterion. This does not yet handle larger witnesses or prove that the generated subgroups are independent, but it turns the pair-overlap obstruction into a graph matching/cover dichotomy.

## Disjoint-witness reduction in the no-antipodal case

Assume \(S\cap(-S)=\varnothing\), choose B maximum-cardinality zero-sum-free, and fix witnesses \(U_x\subseteq B\) with \(x=-\sigma(U_x)\) for \(x\in T\). Then every \(|U_x|\ge2\). Suppose these witnesses are pairwise disjoint. Writing \(t=|T|=m-d\), we have
\[
2t\le\sum_{x\in T}|U_x|\le d,
\]
so \(d\ge\lceil2m/3\rceil\). If \(d\ge D(m)=\lceil2(m+1)/3\rceil\) and d is in the Han–Zhong range (as it is for sufficiently large m), the minimality core criterion proves BGGH. If \(d<D(m)\), the congruence classes leave only:
- \(m=3t\), \(d=2t\), and every \(U_x\) has size exactly 2, so the witnesses partition B into disjoint zero-sum triples \(U_x\cup\{x\}\);
- \(m=3t+1\), \(d=2t+1\), and either every \(U_x\) has size 2 with one unused element of B, or exactly one \(U_x\) has size 3 and all others have size 2;
- \(m\equiv2\pmod3\) is impossible below the threshold.

Thus the pairwise-disjoint case reduces to a family of disjoint zero-sum triples, with at most one extra core element or one four-element zero-sum block. If the generated subgroups of these blocks form an internal direct sum, then \\(|\\Sigma(S)|\\ge7^t\\) in the all-triple case and \\(|\\Sigma(S)|\\ge9\\cdot7^{t-1}\\) in the one-four-block case. The latter uses that a four-element zero-sum block with no antipodal pair has at least nine subset sums: the four singletons, their four distinct negatives from triple sums, and zero. The only remaining obstruction in this disjoint-witness regime is dependence among the block subgroups. The genuinely harder general case is overlapping witnesses.

## Independent zero-sum-triple packing criterion

A useful sufficient condition for the growth side of the unresolved representation pattern is the following. Suppose S contains disjoint zero-sum triples \(C_1,\ldots,C_r\), each with seven distinct subset sums, and their generated subgroups \(H_i=\langle C_i\rangle\) form an internal direct sum. Then
\[
\Sigma(C_1\cup\cdots\cup C_r)=\Sigma(C_1)+\cdots+\Sigma(C_r)
\]
has exactly \(7^r\) elements: the addition map from the product of the seven-element supports is injective by the direct-sum hypothesis. Hence \(|\Sigma(S)|\ge7^r\), and BGGH follows as soon as \(7^r\ge F(m)\).

The triple \(\{e_i,2e_i,-3e_i\}\) in the direct-product model satisfies these hypotheses. This criterion isolates one mechanism by which disjoint pair representations can force large growth. The unresolved issue is to obtain a sufficiently large independent packing, or to understand the dependencies when the generated subgroups are not in direct sum.

## Block-product / quotient amplification

The independent-block and proper-subgroup criteria combine. Let \(C_1,\ldots,C_r\subseteq S\) be disjoint blocks whose generated subgroups \(H_i=\langle C_i\rangle\) form an internal direct sum \(H=\bigoplus_iH_i\), and write \(s_i=|\Sigma(C_i)|\). Then
\[
|\Sigma(C_1\cup\cdots\cup C_r)|=\prod_{i=1}^r s_i.
\]
If H=G, this immediately gives \(|\Sigma(S)|\ge\prod_i s_i\). If H is proper, A11 quotient saturation and \(\pi_H(C_1\cup\cdots\cup C_r)=\{0\}\) imply that \(\Sigma(\pi_H(S\setminus\bigcup_i C_i))=G/H\). Choosing one complement subset sum in each coset and translating the block support gives disjoint copies of \(\Sigma(\bigcup_iC_i)\), so
\[
\boxed{|\Sigma(S)|\ge [G:H]\prod_{i=1}^r s_i.}
\]
In particular, triples with seven subset sums and one four-element zero-sum block with at least nine subset sums yield factors \(7\) and \(9\), respectively. This packages both product growth and quotient saturation into a single reusable criterion.
