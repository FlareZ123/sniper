# Two-sided reset potentials for anchored local-charge cores

Agent 5, 2026-12-06. Author-level theorem with kernel-checked abstract clipping. Extends [the one-sided major compiler](major-reset-positivity-agent5.md) to simultaneous forward and backward local charges. Independent mathematical/priority review pending; no new verified original.

## Statement

Fix finite prefix and suffix contexts U,V (both of length A>=1, allowing unused extra context letters), and a finite interior window size k>=1. A relative-order state records the order of U,V and k consecutive interior letters; an ordinary edge appends one new interior letter. Include a synthetic source edge to every initial state and a synthetic sink edge from every terminal state. All edge types are finite, determined by joint relative orders. For n>=2A+k the resulting path has N=n-2A-k+2 edges, including source and sink.

Suppose the statistic is

    F(p)=W(p)+sum_{i=1}^N [a(e_i)(N-i)+b(e_i)(i-1)]

where a,b are any nonnegative integral edge charges, W is a sum of arbitrary signed real local edge costs, including the boundary edge costs, and all depend only on the context order and the finite edge type. For n<2A+k allow arbitrary prescribed nonnegative integer values (as usual the empty permutation is not part of the statistic, or has value zero). If F is nonnegative and integer-valued on every permutation, it has a finite nonnegative integral anchored vincular representation. Real nonnegative F similarly admits real coefficients.

In particular this covers arbitrary nonnegative integral local window charges each counted once per preceding or following interior letter, or both, plus ANY signed anchored/open one-free-block remainder. Boundary charges depending on bounded contexts/states are allowed in either direction. A nonnegative charge times all subsequent ordinary edges rather than all subsequent edges differs by a signed local term (the synthetic sink contributes one); similarly for the preceding source. A bounded initial/final charge may be placed on the synthetic boundary edge with the one-extra-edge adjustment in W. Window definitions of different widths can be padded to a common k, with the O(k) boundary positions included in the initial/final state costs. No arbitrary mixed two-window interaction is asserted.

## 1. Finite path reduction and potentials

Fix a joint order type of U,V. All source-to-sink paths of the relative-order graph are realized by permutations: fix distinct real context letters with that order, realize the initial state, and append fresh real values in the nonempty interval specified by the new rank relative to the retained k letters and contexts. Avoid previously used finitely many values. Standardization preserves all required comparisons. Conversely each word with n>=2A+k gives one path. The source and sink have no incoming/outgoing edges respectively. Every vertex is reachable from the source and can reach the sink.

A signed one-free-block remainder becomes a sum of finite edge costs exactly as in §1 of the one-sided compiler: allocate each occurrence to the edge appending its final interior letter, or to the appropriate initial/final state when the free block is in/crosses the fixed contexts. Enlarge k,A first to contain every free and anchored block. For the proof of clipping the linear costs may be real. If F is integer-valued they can also be taken integral: choose an arbitrary fixed path from the source to each vertex and a path from each vertex to the sink. For every edge u->v compare the complete paths formed by the chosen prefix to u, that edge, the chosen suffix from v, and the chosen prefix to v followed by the same suffix. The difference of their linear costs is an integer because both complete F values and quadratic terms are integers. Thus reweight w(e) by h(src)-h(dst), where h(v) is the linear cost of the chosen prefix to v. At the source h=0, at the sink h is the integral linear cost of a complete path; add this constant to all synthetic source edges to restore every full path cost. This gives integral local weights and preserves F.

Define d(v) as the shortest a-charge from source to v, and D(v) as the shortest b-charge from v to sink. Both finite integer functions, with d(source)=D(sink)=0. Set

    r(e)=a(e)+d(src)-d(dst)>=0,
    s(e)=b(e)+D(dst)-D(src)>=0.

Every vertex has a prefix from the source consisting only of zero-r edges, and a suffix to the sink consisting only of zero-s edges: use a minimizing path and telescope, since each residual is nonnegative. Taking cycle-free minimizers bounds their lengths. On a complete path,

    sum_i a(e_i)(N-i)=sum_i r(e_i)(N-i)+sum_j d(src(e_j)),
    sum_i b(e_i)(i-1)=sum_i s(e_i)(i-1)+sum_j D(dst(e_j)).

Indeed each forward raw prefix sum differs from the residual prefix sum by d at the last vertex; the backward identity is its reversed analogue. Absorb the displayed single-edge potential costs into W. Thus F=W+Q(r,s).

Choose a nonnegative integer B bounding W+Q(r,s) on each chosen reset path considered alone, and M>=0 with every linear edge cost >=-M. Choose a common integer K>=2B+M, at least all reset lengths, and larger than k+2. Take maxima over the finitely many context orders if desired.

## 2. Two-sided clipping theorem

For a path segment of length l with pre preceding and post following edges, write

    Q_at(pre,post;p)=sum_{i=1}^l [r(e_i)(l-i+post)+s(e_i)(pre+i-1)].

Define C_at by retaining that summand in full if either its preceding or following edge count is <K, and otherwise replacing it by K(r(e_i)+s(e_i)). Then 0<=C_at<=Q_at; both decompose over concatenation by updating pre,post. The full-path clipped statistic G=W+C_at(0,0) is nonnegative.

Proof: call an edge a cut if both its preceding and following edge counts are >=K and r+s>0. If there are no cuts, clipping equals the original full cost. Otherwise delete all q>=1 cuts to form an initial segment, a terminal segment, and q-1 middle segments. Each cut contributes clipped charge >=K and linear cost >=-M. Every middle segment consists solely of edges with r=s=0, because it lies between cuts, so its contribution is just W.

* To bound an initial segment, append the chosen zero-s suffix reset from its terminal vertex. Its residual contribution has no interactions with the prefix (s=0 on the reset), and its own W+Q<=B. Original nonnegativity gives W(initial)+Q_at(0,reset length;initial)>=-B. The actual following edge count is at least K, so monotonicity and the length bound imply W(initial)+Q_at(0,actual following count;initial)>=-B. There are no cuts on this segment, hence its clipped and full costs agree.
* Symmetrically the terminal segment has clipped cost >=-B by prepending the zero-r prefix reset.
* For a middle segment, attach both chosen resets. Cross interactions vanish: r=0 on the prefix reset, s=0 on the suffix reset, and both residuals vanish throughout the middle. Original nonnegativity and the two reset cost bounds imply W(middle)>=-2B.

The sum is at least q(K-M)-2qB>=0. Empty segments are permitted, and no length limit on the tested paths was used.

[Lean 4.36.0-rc2 formalization](../sims/TwoResetAgent5.lean) (exact checked blob 82da0b94dd0039254d92b9f49d846bc62c933f35) proves the concatenation identities, cut-free equality, first-cut decomposition, reset lower bounds and root-to-sink nonnegativity. Seven printed principal declarations pass the kernel with only standard propext, Quot.sound, Classical.choice. It uses integral linear costs and nonnegative natural charges, with the reset hypotheses stated exactly. The finite-order path realization, potential construction, and literal pattern translation below are analytic, not claimed end-to-end checked.

## 3. Literal nonnegative pattern output

Here are details addressing both ends and overlapping windows. On n>=2A+k define G as above. For smaller n put G=F.

First G is a signed finite one-free-block expression. On sufficiently long words, the first K and last K edges are disjoint, and the full contributions of those boundary edges are affine functions of n whose coefficients depend on bounded prefix/suffix order data. These are represented by fixed anchored blocks, and optionally one singleton between the anchored blocks to count the remaining length. For example, take contexts enlarged enough to determine all these edge charges and use one free singleton for n minus the new total boundary length. In the middle, each edge contributes K(r+s), a bounded window cost restricted to edges with at least K preceding and K following edges. Use a single padded consecutive block to impose both position margins (include K-1 extra interior letters on each side of its k+1 window; the source/sink count one edge each). Original contexts U,V are kept as anchored blocks. The linear part W is already one-free-block. Any discrepancies of these formulas at finitely many small lengths are corrected with exact doubly anchored full permutations. Thus the finite signed expression agrees with G at all lengths. Since G>=0 and F-G is integer-valued, G is nonnegative integer-valued and [A55's linear-growth compiler](general-growth-and-linear-positivity-agent55.md) gives a finite nonnegative integral representation of G.

Next F-G itself has an explicit nonnegative integral representation. Each interior charged edge e (with >=K preceding and following edges) contributes r(e) for every later edge at distance >K, and s(e) for every earlier edge at distance >K. No boundary edge is charged in this difference. Ordinary edge e_i is the consecutive interior window x_i,...,x_{i+k}, marker x_{i+k}. Its charge depends on that window and U,V. A companion ordinary edge is specified by its marker only; since distance>K>k, its marker is disjoint from the charged window. All needed conditions are comparisons with fixed positional thresholds: marker is in the ordinary range, charged edge is interior, edge distance>K, and n>=2A+k. A companion synthetic edge is unique; omit its marker and express distance to that end by the analogous positional threshold. These conditions can all be expressed by bounded padding, via the following general device.

**Bounded-gap device.** Select the designated charged window and ordinary companion marker if present, plus the complete anchored contexts U,V. A positional threshold on a distance between these designated positions or to either boundary, or on n, is determined by the sizes of the gaps between consecutive selected positions truncated at a sufficiently large constant C. This is because each distance or margin is a fixed constant plus a sum of nonnegative gap sizes, and the comparisons have bounded integer thresholds. For each of the finitely many truncated gap types, reject those failing the conditions. For a gap of specified size g<C, select all g intervening letters and impose consecutive adjacency across the resulting block (including g=0). For a gap of size >=C, select the first C intervening letters contiguously from the left selected endpoint and leave the remaining gap to the right endpoint unrestricted. The complete prefix/suffix ensure there are no unselected exterior gaps. These choices of guards are unique for every original selection. Keep the designated context/window/marker roles at their fixed slots of each expanded pattern; sum over relative orders of all added letters with coefficient the charge r(e) or s(e) read from those designated slots. Every original legal pair has exactly one expanded occurrence, and every expanded occurrence projects to a legal pair. Coefficients are nonnegative integers. If two patterns coincide their coefficients add. This also applies at short lengths: the conditions enforce n>=2A+k, and all designated windows must fit. Thus no subtraction or possibly negative small-length repair is necessary for the long-pair part.

Adding the positive representation of G to this explicit long-pair part proves the statement. For real nonnegative F use the real version of A55's linear compiler.

## 4. Scope

This gives a general two-direction separable positional-weight compiler rather than merely an argument for sums of already nonnegative statistics. The input may have arbitrary signed linear corrections, and neither direction need separately dominate those corrections. It applies to all one-sided instances proved in the earlier manuscript (the more economical one-sided clipping remains useful). It does not assert arbitrary rank-dependent companion charges or a resolution of Q31/Q32/Q33. Independent nonauthor review and source-specific priority still required. No internally verified original count change.
