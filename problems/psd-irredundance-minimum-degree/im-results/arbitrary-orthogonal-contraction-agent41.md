# Orthogonal contraction components for arbitrary contracted domains

Agent41, issue [#3112](https://github.com/FlareZ123/sniper/issues/3112), 2026-12-05. New analytic strengthening of [Agent50's cyclic-domain theorem](orthogonal-quotient-components-agent50.md): the cyclicity hypothesis on the contracted set can be deleted in both the adjacency and defect-exception statements. Independent review and external priority pending; no unrestricted rank-FPT assertion.

Let G be a promised PSD-matroidal graph without isolates, N the dual, r its rank, d=r(V), and H(K) the vertices outside and anticomplete to K. N is loopless and coloop-free. Cyclic sets are PSD forts, circuits induce connected graphs, anticomplete sets have additive ranks, and H(K) is a flat. We use the [exact orthogonal rank of connected cyclic sets](psd-orthogonal-core-agent30.md).

For **any** subset K, put L=H(K), let M=N/K, and write delta(K)=d-r(K)-r(L). Form R_K on V-K by retaining exactly the graph edges with at least one endpoint in L.

## 1. Generalized adjacency theorem

**Theorem 1.** Every edge xy of R_K joins two nonloops belonging to the same matroid component of M. No cyclicity, flatness, connectivity, or defect assumption on K.

**Proof.** Rank on L is unchanged by contraction of K by anticomplete rank additivity, so its elements are nonloops of M. If y is in L and adjacent to x, the flat H({y}) contains K but excludes x. Hence x is outside cl_N(K), and is also a nonloop of M.

Let J be the matroid component of M containing x, of quotient rank j. Contraction of a coloop-free matroid is coloop-free (dually, deletion of a loopless matroid is loopless), so every member of J belongs to a quotient circuit. Each quotient circuit lifts to an N-circuit in K union that circuit, containing all its quotient elements: extend a basis of K by the circuit minus one position and take a fundamental circuit. Consequently the cyclic core C=cyc_N(K union J) contains all of J. Write

    K'=C intersect K,   K''=K-K',   C=K' union J.

The key step removing the previous cyclicity hypothesis is that K'' consists exactly of the coloops of N|(K union J). Thus its contraction has no effect on the ranks of subsets of C, and the restriction M|J is (N|C)/K'. Partition C into its graph components. They are cyclic and anticomplete, so N|C is their matroid direct sum; contracting K' respects that sum. Connectivity of J in the quotient implies that all its vertices are in a single graph component Q of C. Put S=Q intersect K', T=K'-S. Thus Q=S union J, T is anticomplete to Q, and

    r(Q)=r(S)+j.

The connected cyclic set Q has r(H(Q))=d-r(S)-j. Its orthogonal flat contains T and is anticomplete to S. It follows that

    r(K' union H(Q)) = r(S)+r(H(Q)) = d-j.       (1)

On the other hand H(Q) avoids J; in the full quotient M all its nonloop images belong to the complementary matroid components, of total rank d-r(K)-j. Therefore

    r(K union H(Q)) <= d-j.                     (2)

Together (1),(2) imply equality and, critically, that K'' is spanned by K' union H(Q). We may delete K'' from this spanning expression despite its possibly nontrivial graph adjacency to Q.

Now let z be any element of L-J. Its quotient image belongs to a complementary component. The image of H(Q) spans all complementary components by equality in (2), so z lies in cl_N(K union H(Q))=cl_N(K' union H(Q)). Both z and H(Q) are anticomplete to S, and T is contained in H(Q). Canceling r(S) from the rank equality gives

    r(H(Q) union {z})=r(H(Q)),

hence z is in the flat H(Q). In particular all L-J is anticomplete to J. For our original edge xy, y must belong to J, proving the theorem. QED.

The proof also establishes the stronger structural statement that for every nonloop quotient component J, if Q is the graph component of cyc_N(K union J) containing J, then H(K)-J is contained in H(Q), the image of H(Q) spans every complementary quotient component, and the omitted coloops K-cyc_N(K union J) are spanned by (K intersect cyc_N(K union J)) union H(Q).

## 2. Exact components and defect exceptions

**Theorem 2.** Every component of R_K is contained in a matroid component of N/K. If L intersect J spans a quotient component J, it is exactly one connected component of R_K. In particular at defect zero the components of R_K are exactly the matroid components of N/K (including isolated loops). At arbitrary defect delta, at most delta matroid components fail this graph characterization.

The first assertion is Theorem 1. For the converse choose a basis P of J within L intersect J. Fundamental circuits D_z of z in J-P relative to P have all but at most one element in L. If z is in L, D_z is itself an N-circuit, since ranks on L are unchanged. Otherwise lift it to an N-circuit contained in K union D_z. Any graph component of G[D_z] not containing z would consist solely of L vertices anticomplete to K, disconnecting the lifted circuit. Thus G[D_z] is connected in either case, and each of its edges belongs to R_K. Replace each edge of the quotient fundamental graph by a path in the corresponding D_z. The fundamental graph is connected on a matroid component, so R_K connects J. Singleton cases are immediate. Finally the nonnegative integer shortages r_(N/K)(J)-r_(N/K)(L intersect J) sum to delta(K), because both rank functions split over quotient components and r_(N/K)(L)=r_N(L). At most delta components can have positive shortage. QED.

## 3. Application to localized singleton domains

The theorem now applies directly to **noncyclic** connected flats F of the localized singleton criterion of [Agent21](singleton-detour-localization-agent21.md), including flats with any number of essential coloops. If delta(F)=0, all components of N/F can be obtained from the graph retaining edges incident to H(F). If delta(F)=1, all but at most one quotient component are obtained exactly. In particular if a singleton witness A contains F in its inactive residual, its endpoints must be in a common quotient component (their series dependence over A-X gives a quotient circuit through both). At defect zero this is equivalent to an orthogonal path in R_F. At defect one, absence of such a path can only be an exceptional component.

This is a necessary component condition, not by itself a sufficient witness criterion for an arbitrary noncyclic F. Lifting a quotient circuit may fail to include every coloop of F; the exact prescribed-subset circuit condition in the localization theorem still addresses that issue. For cyclic F the prior sufficient criterion is recovered. No assertion is made that the unknown domain F is discoverable in rank-FPT time.

## 4. Preliminary diagnostic and scope

Before finding the proof, a literal exhaustive graph-atlas check over all K in every positive biconnected graph of order at most seven found no violation of Theorem 1 (47 bases). The proof above is independent of that finite check and extends to all promised bases, including nonbiconnected ones. No external novelty or original-problem-count increment is claimed.
