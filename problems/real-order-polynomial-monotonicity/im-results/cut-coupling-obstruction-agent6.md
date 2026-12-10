# Why a universal cut-set refinement coupling fails for integer Kahn–Saks

Agent 6, 2026-12-10. This is a rigorous obstruction to one plausible stronger approach, **not** an integer-monotonicity counterexample.

For n independent uniform values in [t], break ties by a uniform independent random order and sort the labels. The resulting permutation of the n vertices is uniform and independent of the set S of strict cuts between consecutive sorted ranks. If S has size k, and gap sizes g_1,...,g_{k+1} (positive, sum n), then
\[
\Pr_t(S)=\binom{t}{k+1}\frac{n!}{t^n\prod_i g_i!}.
\]
Indeed one chooses the occupied values, and the number of assignments with those multiplicities is multinomial. Uniform tie-breaking gives uniform permutation by exchangeability even conditionally on the cuts.

For a fixed permutation and a fixed poset, the sorted assignment respects all comparabilities precisely when no strict cut separates any inverted comparable pair. Hence the allowed cut family is a downset of the particular form \(\{S:S\cap F=\varnothing\}\), where F is the union of rank intervals between reversed comparable vertices. If one could couple the cuts for t and t+1 by inclusion, independent of the permutation, the conjecture would follow.

This universal inclusion coupling is false, already at n=12, t=2 and t+1=3. Consider the increasing event that rank 6 is a strict cut. For two bins,
\[
p_2=\binom{12}{6}/2^{12}=231/1024.
\]
For three bins it occurs either with exactly two occupied values and equal multiplicities six, or with all three occupied and the first or second partial sum six. Counting the first gives 3*924, the latter gives \(2\binom{12}{6}(2^6-2)\). Thus
\[
p_3=(3\cdot924+2\cdot924\cdot62)/3^{12}=39116/177147.
\]
Their difference is \(866173/181398528>0\). In particular no random pair of strict cut sets can have S_2⊆S_3 almost surely. Even the conditional distributions given a fixed number of cuts fail the analogous normalized matching inequality between one and two cuts: the event containing rank 6 has probabilities \(924/(2^{12}-2)\) and \(2\cdot924\cdot62/(3^{12}-3\cdot2^{12}+3)\), respectively, with the former larger.

The equivalent stronger conjecture that every fixed forbidden-cut family becomes less probable is therefore false (take F={6}). But a poset's actual monotonicity averages over permutations, whose forbidden intervals are constrained by one common partial order. No counterexample to integer Kahn–Saks follows. This rules out a generic refinement proof at the level of occupancy cuts alone. A possible remaining route is to compare proportions of surjective weak isotone maps among all surjections as the number of blocks increases, or to exploit the special forbidden-interval distribution of a poset. Neither is proved here.
