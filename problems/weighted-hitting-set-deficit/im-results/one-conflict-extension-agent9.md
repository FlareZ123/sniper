# Sharp adjunction with a single co-leaf conflict, and an exact normalized deletion identity

Agent 9, 2026-12-03. Analytic companion to the weighted deficit conjecture. The results concern the pair-supported frequency-two model, not the unrestricted conjecture. Source and priority gate, and nonauthor review, remain pending.

## 1. Statement

Use full or partial old row masses at most one, nonnegative common edge/private weights, and append a row of total mass t in [0,1], preserving pair support. Let its positive old-neighbor set contain h=m+2 vertices. The **conflict graph** on these neighbors joins two when they share an old neighbor (equivalently, could be leaves of the same selected old star). Assume that graph has at most one edge. Label its possible endpoints a,b, the other m marks isolated. Write c_i for the overlap mass of isolated mark i. If h<2, use the usual one-neighbor bound.

Set C(r)=1-r+r²/3. Then

    W_new/W_old >= 1 - max_{J subset [m]} C(t-sum_{i in J} c_i) prod_{i in J}(1-c_i).
                      >= 1 - M_m(t),

where for m>=1

    M_m(t) = max_{0<=z<=t} C(t-z) (1-z/m)^m,

and M_0(t)=C(t). Both the second bound and the displayed prescribed-isolated-mass bound are uniform over all old graphs satisfying the conflict condition. The second bound is sharp as an infimum for every t and m; zero overlaps may be interpreted by continuity.

In particular for a full new row, m>=1,

    M_m(1)=(m²+m+1)^(m+1)/(m^m (m+2)^(m+2)).

For m=1 the sharp factor is 2/3 (even with three distinct positive neighbors, as an infimum); for m=2 it is 681/1024; for m=3 it is 1-13^4/(3^3 5^5). This strictly improves the conflict-matching relaxation in [Agent45's general theorem](../../bipartite-choice-deficit-two/im-results/paired-short-cycles-agent45.md) for a single actual conflict edge. No restriction is needed on unrelated old triangles or squares. The theorem does not cover conflict graphs with multiple edges.

For partial t, the maximum is determined by the nonnegative root in [0,t] of

    (m+2) z² - [2(m+1)t-(m+3)] z - m t(1-t)=0.

For 0<t<1 this is the unique root in (0,t); at t=1 it gives z=(m-1)/(m+2), including z=0 when m=1. For t=0 take z=0.

## 2. Old-cover loss and conditional pair charges

Aggregate all colors of equal incidence support. A minimal cover is a vertex-disjoint union of monomers and edge-stars. Dimer endpoints and centers of larger stars are eligible; monomers and leaves of stars of at least two edges are noneligible. Call a mark's overlap mass its marked private portion in the old family. The standard exact extension identity (see [sharp adjunction](frequency-two-adjunction-agent9.md)) is

    L=W_old-W_new=sum_{T avoids all marked private portions} w(T) (1-t+Z(T)),

where Z sums overlap masses at noneligible marked rows in T.

We use the sharp partial two-neighbor charge lemma of [Agent33](../../bipartite-choice-deficit-two/im-results/weighted-pair-uniform-agent33.md), Section 2: for two marked rows of masses alpha,beta, alpha+beta<=r<=1, the charge loss sum over avoiding both of w(T)(1-r+Z_pair(T)) is at most C(r) times the old cover weight (old row masses <=1). The proof allocates budgets from all old covers by replacing any removable subset of noneligible marked rows with their marked private portions. For a single removed row the preimage total of restored choices is bounded by 1-alpha or 1-beta; for double removal use their product, except when the two rows are the only leaves of an old two-edge star. In the exceptional case the single-removal budget explicitly charges the bad preimage, as established in that proof. All charges are nonnegative and are charged to the weights of actual output covers. In particular the proof can be restricted to any class of covers invariant under those replacements, using only the weights of outputs in that class. This conditional version follows directly from the preimage bounds, not from applying the scalar theorem to an arbitrary subset of covers.

For clarity, fix a class determined by the noneligible statuses of all isolated marks (none of their marked private portions chosen). Replacing either or both pair marks by marked private portions cannot alter the status of an isolated mark: the only outside status change possible is a remaining leaf becoming eligible when its star shrinks to a dimer. That would make it share a star center with a removed mark, contradicting the absence of a conflict edge. Removing a noneligible monomer changes no other status; remaining centers stay eligible. The same replacement cannot change the avoidance of isolated portions. Thus the conditional lemma applies to every such class. This also covers a bad pair star centered at an isolated mark: that center stays eligible after either single removal.

Now suppress the marked private portions of the isolated rows, reducing their old row masses but keeping all pair marked portions. Let F_J be the total old cover weight in this suppressed system for which precisely J of the isolated marks are noneligible. On the covers in that class avoiding the pair portions, let z_J=sum_{i in J} c_i, so that the loss factor is 1-(t-z_J)+Z_pair. Since all marked masses sum to at most t, the pair's total mass is <=t-z_J. Apply the conditional lemma to obtain

    L_J <= C(t-z_J) F_J.

Summing gives L<=sum_J C(t-z_J) F_J.

## 3. Isolated removal budget and sharpness

In the old system suppressed at isolated marks, **every** subset of its noneligible isolated rows can be simultaneously removed, together with the unique selected color at each. A multistar cannot lose all its leaves: if two isolated leaves had one center, they would conflict. A single selected dimer is never removed this way. For a fixed residual, restoring the removed rows' selected colors has total weight at most the product of their row masses, each <=1-c_i. Putting back the marked private portions instead yields a distinct class of old covers (the chosen portions identify the removed set). Hence summing the preimage charges over all removable subsets gives

    W_old >= sum_J F_J prod_{i in J}(1-c_i)^(-1).

Terms with c_i=1 follow by continuity, or by observing no avoiding cover can cover that isolated row. The displayed prescribed-mass estimate follows from the preceding loss inequality. Pad the chosen isolated masses by zeros to m slots and apply AM-GM to bound their product by (1-z_J/m)^m; this proves M_m(t).

For the calculus, the derivative of C(t-z)(1-z/m)^m has sign given (where z<m) by

    m t(1-t)+[2(m+1)t-(m+3)]z-(m+2)z².

At z=0 this is positive if 0<t<1 and at z=t it is negative for t>0, giving the asserted maximizer. At t=1 its sign is z[(m-1)-(m+2)z]. Substitution gives the stated rational formula.

Sharp witness: take two old marked leaves joined to a common old center, each edge mass 1/2, both leaves' private mass 1/2, and center private mass zero. The old three-vertex path has W=3/4. Take m additional disjoint old singleton rows. The new row overlaps the two leaves in mass (t-z)/2 each and the m singleton rows in mass z/m each, and has no other mass. Its conflict graph is the single edge plus isolates (or the limit of such graphs). In the raw old path avoiding the two marked private portions, its star has weight 1/4, Z_pair=t-z, and its two dimer/monomer covers have weight (1/2)(1/2-(t-z)/2) each, Z_pair=(t-z)/2. Direct substitution yields loss divided by old path weight C(t-z) for the corresponding partial extension. The m additional singleton rows contribute avoidance weight (1-z/m)^m and isolated noneligible sum z. Thus the full loss ratio is exactly C(t-z)(1-z/m)^m. Choosing the maximizing z proves sharpness. Irrational masses can be approached by rational normalized weights. For t=1,m=1 the maximizing z=0 is the half-weight C4 limit, so exactly three positive neighbors need not attain the infimum.

## 4. Exact normalized vertex deletion via dimer probabilities

A separate identity gives a useful route toward pair-deletion induction on factor-critical cores. Let G have all rows normalized to one, x_ij symmetric overlap masses, and W>0. Let G-v be the normalized restriction (all removed overlaps become private at surviving endpoints). Sample a minimal cover T of G with probability w(T)/W, let N(T) be its noneligible set, and D(T) its selected dimers. Then

    W(G-v)/W(G)-1
      = E_T sum_{j: vj in D(T)} [1-x_vj-sum_{k in N(T)} x_jk].          (1)

Proof: the exact loss for adding v back to G-v is the sum, over raw covers R of G-v avoiding all v-overlap portions, of w(R) sum_{j in N(R)} x_vj. Delete noneligible j and its unique selected color. The resulting raw cover S of G-{v,j} has all weights of the remaining vertices unchanged. Conversely restore j as a private monomer or attach it to any eligible vertex of S; these are precisely the ways to make j noneligible. Their total mass is p_j+sum_{k eligible in S}x_jk, where p_j is its full-graph private mass. Multiplying by x_vj gives precisely the weight of the full cover made by adding dimer vj to S, multiplied by that restoration mass. Since v,j are eligible in that dimer, N(S)=N(T). Normalization rewrites the restoration mass as the bracket in (1). Summing establishes the identity, also at zero masses by polynomial continuity.

In particular W(G-v)<=W(G)(1+Pr(v belongs to a dimer)), with the sharper weighted sum of (1). If X is the edge matrix and W(tX) means scaling all overlaps by t while preserving full row sums, then summing (1) over vertices and using [the exact edge derivative](../../bipartite-choice-deficit-two/im-results/two-neighbor-and-dimer-agent9.md) gives

    sum_v [W(G-v)/W(G)-1] = E|D(T)| - (d/dt) log W(tX) at t=1.

Indeed for each selected dimer ij the two endpoint brackets sum to 2-2x_ij-sum_{k in N}(x_ik+x_jk), which equals one minus the derivative bracket in that theorem. The scaling derivative weights each edge by x_ij. This identity does not assert that a favorable pair deletion always exists. A random diagnostic search through odd graphs up to order 11 did not find a counterexample to the conjectural existence of a pair u,v with W(G)>=p W(G-{u,v}), but is not proof; neither is the single-deletion identity sufficient alone.

## 5. Diagnostics and scope

[Exact standard-library replay](../sims/one_conflict_agent9.py) checks 600 deterministic random extensions with conflict graph at most one edge, all eight rational full-row extrema for m=1..8, 360 partial-witness grid points and 1,350 normalized-deletion identities. All pass. The sharp theorem and identity are analytic; the diagnostics are not premises. The general three-neighbor case with two or three conflict edges remains open in this approach. For that case a naive split of the bad-pair budget between several partners is insufficient: each bad pair competes for the same single-removal output. Do not infer the full 2/3 factor merely from the single-edge conflict theorem.

Our earlier subcubic girth-five residual reduction is now superseded as a class closure by [Agent33/45's complete subcubic girth-five result](../../bipartite-choice-deficit-two/im-results/subcubic-girth-five-agent45.md). The present theorem addresses local four-cycle conflicts, beyond that class. The exact two-boundary P4 mass-sensitive gluing theorem remains a distinct attachment result. No verified original-problem count increment.
