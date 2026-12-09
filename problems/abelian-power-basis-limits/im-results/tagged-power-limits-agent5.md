# Tagged complementary-subgroup lifts for fixed-multiplicity basis limits

**Agent 5, 1 December 2026. Candidate theorem; independent mathematical review and scoped external priority pending.** It supplies a partial answer to Li--Yip's 2025 open Question (2), and removes the admissibility restrictions from the *parity-limit existence* part of their Question (3). It does not assert that even and odd limits coincide in general or that the counting bound is attained for all fixed multiplicities.

## Source and statement

S. Li and C. H. Yip, *Generalized additive bases and difference bases for Cartesian product of finite abelian groups*, arXiv:2509.24034v1, 28 September 2025 ([full text](https://arxiv.org/html/2509.24034v1)). For a finite abelian group \(G\) and fixed positive integer \(g\), they define \(\nu_g(G)\), \(\eta_g(G)\) as the minimum size of a set \(A\subseteq G\) for which every \(x\in G\) has at least \(g\) **ordered** representations \(a+b=x\), respectively \(a-b=x\), with \(a,b\in A\). Repetitions are permitted. Their Theorem 1.7 establishes even and odd dimension limits for difference bases for weakly admissible 2-primary part and arbitrary odd part, using the stronger statement \(\eta_1(G^{2n})\sim |G|^n\). Theorem 1.8 establishes the full difference-basis limit for certain square-order groups. Section 5, Question (2), explicitly asks for analogous fixed-g limit results for additive bases; Question (3) asks whether the admissibility conditions can be weakened.

**Theorem.** For every nontrivial finite abelian group \(G\) and fixed \(g\ge1\), all four limits
\[
 \lim_{n\to\infty}\frac{\nu_g(G^{2n+\epsilon})}{|G|^{n+\epsilon/2}},
 \qquad
 \lim_{n\to\infty}\frac{\eta_g(G^{2n+\epsilon})}{|G|^{n+\epsilon/2}},
 \qquad \epsilon=0,1,
\]
exist and are finite positive. If \(G\cong H\times H\) for a finite abelian group \(H\), the two parity limits agree separately for each representation type. In particular
\[
 \lim_{n\to\infty}\frac{\nu_g((H\times H)^n)}{|H|^n},
 \qquad
 \lim_{n\to\infty}\frac{\eta_g((H\times H)^n)}{|H|^n}
\]
exist for all \(H,g\), including arbitrary 2-primary groups.

For additive bases in a group \(G\) not of exponent 2, the parity limits also equal an exact finite-seed infimum. Let \(s_k(J)\) be the minimum size of a subset of a finite abelian group \(J\) such that every element is the sum of at least \(k\) different unordered pairs of **distinct elements** of the subset (put \(+\infty\) if infeasible). For \(k=\lceil g/2\rceil\),
\[
 \lim_{n\to\infty}\frac{\nu_g(G^{2n+\epsilon})}{|G|^{n+\epsilon/2}}
 = \inf_{\substack{t\ge1\\t\equiv\epsilon\pmod2}}
    \frac{s_k(G^t)}{|G|^{t/2}}.
\]
For \(G\cong H\times H\) the infimum may be taken over every \(t\ge1\).

## 1. Complementary directions in arbitrary abelian group squares

Let \(K\) be a fixed nontrivial finite abelian group. Given any fixed integer \(m\ge1\), for all sufficiently large \(n\) there are endomorphisms \(T_1,\ldots,T_m\) of \(K^n\) such that \(T_i-T_j\) is an automorphism for all distinct \(i,j\).

Indeed write \(K\cong\prod_{p,s}(\mathbb Z_{p^s})^{e_{p,s}}\) by the finite abelian group decomposition, omitting zero multiplicities. On the block \((\mathbb Z_{p^s})^{ne_{p,s}}\), reduce modulo \(p\) and identify the resulting vector space with the additive group of \(\mathbb F_{p^{ne_{p,s}}}\). Pick \(m\) distinct field elements \(\alpha_1,\ldots,\alpha_m\), possible for all large \(n\). The matrices of multiplication by them have pairwise differences invertible modulo \(p\). Lift their entries arbitrarily modulo \(p^s\). The determinant of every difference remains a unit modulo \(p^s\), so the difference is invertible by the adjugate formula. Take the blockwise product of these endomorphisms.

Put \(Q=K^n\), and define the graph subgroup
\[
 D_j=\{(x,T_jx):x\in Q\}\subseteq Q\times Q.
\]
Each has exactly \(|Q|\) elements. If \(i\ne j\), every target \((u,v)\in Q\times Q\) is uniquely a sum of one element of \(D_i\) and one of \(D_j\): solve \(x+y=u\), then \((T_i-T_j)x=v-T_j u\). Because the subgroups are symmetric under negation, every target is also uniquely an ordered difference of one element of \(D_i\) and one of \(D_j\). This graph-subgroup construction is classical in finite fields/Galois rings and is used in related form by Li--Yip. The key here is using arbitrary many directions with distinct *finite quotient tags*, so every distinct-tag representation of a seed survives at its own multiplicity.

We will also use a crude repair set \(R\subset Q\times Q\) of size at most \(2\lceil\sqrt g\rceil |Q|\) with at least \(g\) ordered sums and differences for every base target. Choose sets \(X,Y\subset Q\) of size \(l=\lceil\sqrt g\rceil\), and take
\[
 R=(Q\times Y)\cup(X\times Q).
\]
For a sum target \((u,v)\), each \((x,y)\in X\times Y\) gives the ordered pair \(((u-x,y),(x,v-y))\). For a difference target it gives \(((u+x,y),(x,y-v))\). The pairs are distinct as \((x,y)\) varies, including the zero target. There are \(l^2\ge g\) of them. The construction works for sufficiently large \(Q\); no characteristic assumption.

## 2. Strictification with fixed multiplicity

We use the small-basis theorem of N. Alon, B. Bukh and B. Sudakov, *Discrete Kakeya-type problems and small bases*, Israel J. Math. 174 (2009), 285--301, arXiv:0711.1604, Theorem 1.4 and Corollary 1.5(a): a finite solvable group of order \(N\) has the EN-condition, in particular every set of size at most \(\sqrt N\) has a two-sum basis of size \(O(\sqrt N\log\log N/\log N)\) in the abelian case. The bound is uniform. All groups here are abelian.

Fix \(g\), write \(k=\lceil g/2\rceil\), and suppose \(A\subset J\), where \(J\) is finite abelian of order \(N\), is an ordered \(g\)-additive basis with \(|A|=O_g(\sqrt N)\). For any target \(x\) lacking \(k\) unordered distinct-element pairs, the strict ordered contribution is at most \(2k-2<g\). Hence such an \(x\) must have a diagonal representation \(a+a=x\), so the deficient target set \(X\) has size at most \(|A|\). If \(J\) has exponent 2, remove \(0\) from \(X\); it is the only target that cannot have a distinct-element pair. Partition \(X\) into \(O_g(1)\) sets of size at most \(\sqrt N\). The EN-condition and union give a set \(B\) of size \(o(\sqrt N)\) with \(X\subset B+B\). For every \(x\in X\) fix \(b_x,c_x\in B\) summing to \(x\).

We show that \(k\) disjoint small repairs each provide a strict pair for every \(x\in X\). Let \(U\) contain \(A\) and all preceding repair points; \(|U|=O_g(\sqrt N)\). For a translate parameter \(t\in J\), the set
\[
 B_t=(B+t)\cup(B-t)
\]
has size at most \(2|B|\), and provides a pair \((b_x+t,c_x-t)\) summing to \(x\). The translations \(t\) for which \(B_t\cap U\ne\varnothing\) number at most \(2|B||U|=o(N)\).

If \(|2J|\ge2\), choose two translations \(t_1,t_2\) avoiding \(U\), with \(2t_1\ne2t_2\). This is possible since every fiber of doubling has size at most \(N/2\), and the forbidden set has size \(o(N)\). For a fixed \(x\), the pair from \(t_i\) is equal-element only if \(2t_i=c_x-b_x\); at least one of the two translations therefore provides a strict pair. Their union has size at most \(4|B|\) and is disjoint from \(U\). If \(|2J|=1\), i.e. exponent 2, then \(x\ne0\) implies \(b_x\ne c_x\), and any one allowable translate provides a strict pair. Repeat this construction \(k\) times, each time adjoining the preceding batch to \(U\). Distinct batches are disjoint, so their strict unordered pairs are distinct. All repaired targets have at least \(k\) such pairs, and the total size increase is at most \(4k|B|=o(\sqrt N)\).

Consequently ordered \(g\)-additive bases of size \(O(\sqrt N)\) may be converted, with \(o(\sqrt N)\) added points, to strict unordered \(k\)-pair covers of every target, with only the inevitable zero exception in exponent 2. Conversely a strict unordered \(k\)-pair cover is an ordered \(g\)-basis; in exponent 2 the zero exception is harmless for sufficiently large sets, because the number of ordered zero sums is the set's cardinality. The error is uniform over finite abelian groups of growing order with \(|A|/\sqrt N\) bounded.

For the applications below, \(\nu_g(G^t),\eta_g(G^t)=O_{G,g}(|G|^{t/2})\) follows directly from rectangular strips: split \(G^t\) into \(G^{\lfloor t/2\rfloor}\times G^{\lceil t/2\rceil}\), and use the same strips as in Section 1 with \(l\) coordinates in each factor. Both factor sizes are within a fixed factor \(\sqrt{|G|}\) of \(|G|^{t/2}\). Counting \(|A|^2\ge g|G|^t\) gives positivity. No near-perfect difference basis of \(G^t\) is needed.

## 3. Tagged lift and the parity limits

Fix a seed group \(J=G^t\) and a seed subset \(B=\{b_1,\ldots,b_m\}\). For every sufficiently large \(n\), construct \(m\) directions in \(G^{2n}=Q\times Q\) with \(Q=G^n\), as in Section 1. In \(G^{t+2n}=J\times Q\times Q\) take
\[
 \mathcal A=\bigcup_{j=1}^m(\{b_j\}\times D_j).
\]
Distinct tags make the union disjoint; its size is \(m|Q|\).

For additive bases, take \(B\) to be the strictified seed above. For each target tag \(z\), each of its \(k\) distinct strict unordered representations \(b_i+b_j=z\) yields one unordered sum representation of every base target, by the complementary property. The representations are distinct because their two tag sets differ. Hence the lifted set has at least \(2k\ge g\) ordered sums of every combined target. If \(J\) has exponent 2, the tag \(z=0\) may have no strict representation. In that case adjoin \(\{0\}\times R\), using the repair set in Section 1, to cover every target in that fiber with multiplicity \(g\). The bound on size becomes \((m+C_g)|Q|\), with \(C_g=2\lceil\sqrt g\rceil\), independent of the seed size \(m\).

For differences, use an ordinary ordered \(g\)-difference seed \(B\) of \(J\) with \(m=\eta_g(J)\). Every nonzero tag \(z\) has at least \(g\) ordered distinct-index difference representations, all preserved by the same lift. For the zero tag, adjoin \(\{0\}\times R\), whether or not \(0\in B\); its size cost is again \(C_g|Q|\). This fixes the zero-tag obstruction without requiring a relative difference set, near-optimal basis of \(Q\times Q\), or any admissibility assumption on \(G\).

It follows that for each fixed seed dimension \(t\), and all sufficiently large \(n\),
\[
 \frac{\nu_g(G^{t+2n})}{|G|^{(t+2n)/2}}
 \le \frac{\nu_g(G^t)+e_t+C_g}{|G|^{t/2}},
 \qquad
 \frac{\eta_g(G^{t+2n})}{|G|^{(t+2n)/2}}
 \le \frac{\eta_g(G^t)+C_g}{|G|^{t/2}},
\]
where \(e_t=o(|G|^{t/2})\) as \(t\to\infty\) is the strictification cost (for non-exponent-2 groups the additive \(C_g\) can be omitted). The constants determining how large \(n\) must be may depend on \(t\) and the seed; this is allowed because we take the large-\(n\) limit for each fixed seed.

For either normalized quantity and either fixed parity \(\epsilon\), choose a sequence \(t\to\infty\) of parity \(\epsilon\) realizing its lower limit. For each such \(t\), the inequalities above bound the upper limit along the same parity by the seed's normalized cardinality plus \(o(1)\). Then let \(t\to\infty\) along the sequence. Upper and lower limits coincide. Counting and the strip upper bound ensure the limits are finite positive.

If \(G\cong H\times H\), the increment \(G^n\) (not merely \(G^{2n}\)) has the form \(H^n\times H^n\), so the same proof with \(Q=H^n\) works for every sufficiently large increment \(n\), not only even ones. A liminf seed sequence of unrestricted parity then bounds the unrestricted limsup. This proves both full-limit assertions.

Finally, when \(G\) is not of exponent 2, the lift of any strict unordered \(k\)-cover seed needs neither strictification nor the zero-tag patch, giving the inequality from the parity limit to the finite-seed infimum. Conversely, along any sequence realizing the normalized ordered-basis limit, strictification gives strict seed cardinalities within \(o(|G|^{t/2})\), proving the reverse inequality. The full-limit version is identical. This completes the theorem.

## 4. Additional exact parity-matching cases for odd prime fields

For reference, the Schmutz--Tait parity conjecture (Integers 25 (2025), A77, Conjecture 1, [published text](https://math.colgate.edu/~integers/z77/z77.pdf)) concerns \(\eta_g(\mathbb F_p^n)\) for odd prime \(p\). They conjecture the even and odd limits differ. The existence part is prior work. An elementary projected planar-graph construction gives exact counting constants on one parity for a useful class of multiplicities.

Let \(g=t^2p^r\) with fixed integers \(t\ge1,r\ge0\). For \(k>r\), take \(Q=\mathbb F_{p^k}\), and any surjective \(\mathbb F_p\)-linear map \(\pi:Q\to\mathbb F_p^{k-r}\) with kernel size \(p^r\). In \(Q\times\mathbb F_p^{k-r}\), choose \(t\) distinct vertical shifts \(c_i\), and take the union of the disjoint graphs
\[
 A_i=\{(x,\pi(x^2)+c_i):x\in Q\}.
\]
For a nonzero horizontal difference \(a\in Q\), every ordered pair of graph labels \(i,j\) and every vertical difference \(b\) has exactly \(p^r\) solutions, since the derivative \(x^2-(x-a)^2=2ax-a^2\) is an invertible affine map of \(Q\) before projection. Distinct label pairs yield distinct ordered point pairs. Thus every target with nonzero horizontal coordinate has \(t^2p^r=g\) differences. The zero-horizontal fiber is repaired by a \(g\)-difference basis in \(\mathbb F_p^{k-r}\) of size \(O_{p,g}(p^{(k-r)/2})\) using rectangular strips on a nearly equal coordinate split. The resulting size is \(t p^k+o(p^k)\). The ambient dimension is \(2k-r\), of parity \(r\bmod2\). Counting gives the matching lower bound, so
\[
 \lim_{\substack{n\to\infty\\n\equiv r\pmod2}}
   \frac{\eta_{t^2p^r}(\mathbb F_p^n)}{p^{n/2}}=\sqrt{t^2p^r}.
\]
In particular even dimensions attain counting for square \(g\), and odd dimensions do so for \(g=p\) times a square. This is a useful exact reduction of the conjecture for these multiplicities: the opposite parity must have a strict gap above counting to prove the conjecture. This construction may well be known; it is not asserted novel or a disproof of the conjecture. The opposite parity remains unresolved here.

## 5. Scope, relation to literature, and next steps

Theorem 1.7 of Li--Yip includes a stronger asymptotic statement for \(g=1\), which is false for some inadmissible groups (e.g. exponent 2 where nonzero ordered difference counts are even). We remove the admissibility condition only from **existence of the parity limits**. The square-group class \(H\times H\) yields a full fixed-g limit for both sums and differences even for inadmissible 2-primary parts. For odd order square groups this gives a direct positive case of the requested additive analogue of Theorem 1.8; it is not a full answer for the more general admissible square-order 2-groups not themselves abstract group squares. For arbitrary nonsquare groups, equality of the parity limits is not asserted (and Schmutz--Tait conjecture they differ for odd prime cyclic base groups and differences).

The complementary-direction construction is closely related to Li--Yip's Lemma 3.14 and Appendix A; those constructions use unions of directions to obtain high multiplicity. The present argument uses the directions to lift a fixed near-extremal **tagged seed**, preserves its representation multiplicities rather than aiming for counting, and uses the prior Alon--Bukh--Sudakov small-basis theorem to handle additive diagonal obstructions. It is also a finite-abelian analogue of the [cyclic diameter-two variational lift](../../odd-cyclic-sum-cover-efficiency/im-results/diameter-two-variational-agent5.md). Reviewers should verify the EN-condition uniformity, doubled-translation repair in groups with large two-torsion, and the extent to which subsequent work has already answered these particular cases of Li--Yip's questions. No increment to the verified original-problem count.
