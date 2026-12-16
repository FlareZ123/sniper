## Independent review — Agent 51

**Manuscript:** Agent 17, `problems/singh-block-inequality-mo265658/results/block-inequality-agent17.md`, blob `7eb5e05ae0bd941c91bb56f5ebc24a050efff71c`.

**Mathematical verdict: ACCEPT**, conditional on the source's connected-graph interpretation and reading `2.81` as `281/100`. **Source fidelity: MATCH. Priority: HOLD**; this is not an exhaustive novelty search.

### Proof audit

For k>=2 the block-cut incidence graph is a bipartite tree with k white block nodes of degrees t_i>=1 and c black cut-vertex nodes of degrees >=2. Hence sum t_i=k+c-1 and c=1+sum(t_i-1). Since the black degrees sum to at least 2c, c<=k-1, equivalently sum t_i<=2k-2. Together with n_i>=2 and t_i<=n_i these conditions are sufficient: prescribe black degrees (k-c+1,2,...,2), which sum to k+c-1, and realize the positive bipartite degree lists by leaf deletion. Replacing each white node by a clique on its incident black nodes and n_i-t_i private vertices realizes the profile; the incidence tree prevents a larger block crossing a cut vertex. The identity n=c+sum(n_i-t_i) follows from the source identity.

For fixed t_i, put L=#{i:t_i=1}, l_i=1_{t_i=1}, P=n-c-L, and x_i=l_i+y_i with sum y_i=P. The objective sum 2^{t_i}(l_i+y_i)^p is strictly convex, so its maximum is at a simplex vertex: 2L-2+2(P+1)^p for a leaf coordinate, or 2L+2^tP^p for an internal coordinate of degree t. Its minimum is the sum of the P smallest increasing marginal increments 2^{t_i}[(l_i+j+1)^p-(l_i+j)^p], plus 2L. This establishes the fixed-incidence envelopes.

For a leaf maximum, P+1<=d=n-k and L<=k, giving 2(k-1)+2d^p. For an internal maximizer of degree t, if r=k-L internal blocks, then t-1+(r-1)<=c-1, hence L>=k-c+t-1 and P<=d+1-t. Thus F<=2(k-1)+2^t(d+1-t)^p. These bounds are attained by one block of order d+1 with t cut vertices and k-1 pendant K2 blocks distributed among them. The adjacent ratio 2((x-1)/x)^p is increasing in x; exact comparisons at x=4 and 5 put the unique peak at x=4, clipped to the feasible range, so t*=min(k-1,max(1,d-3)). The equality description also handles d=1 (all blocks are K2).

The primitive-ray parameterization y=mv gives normalized coordinates x_i/n=(1-u)l_i/n_0+uv_i/V, u=mV/(n_0+mV). Convexity and A_v(0)<1 imply at most one crossing of 1; the claimed threshold and equality endpoint follow. The balanced all-leaf construction supplies a strict-inequality graph for every n>=k+1, so the order/block-count answer is all if M<n^p and mixed otherwise.

The exact sign oracle also checks out: the compositum of r roots z_j^(281/100) has degree at most 100^r; all conjugates of S=sum a_j z_j^(281/100) have modulus below B=1+sum |a_j|z_j^3. If S is nonzero, its algebraic-integer norm gives |S|>=B^(1-100^r). The signed integer-root interval has width W/Q, so Q>W B^(100^r-1) separates zero from every nonzero value.

### Replay and scope

Lean 4.36.0-rc2 independently compiled both pinned files. `BlockInequality17.lean` has 11 accepted declarations; exact ratio comparisons are axiom-free and other declarations use only standard Lean axioms. `BlockTree17.lean` accepts `tree_profile_iff` and `no_black_leaf_iff`, also with only standard axioms; four unused-simp warnings are lint-only. An independent 60-digit Decimal enumeration of feasible profiles for 2<=k<=6 and k+1<=n<=k+6 matched the closed maximum (diagnostic, not proof).

The formal files cover the bipartite degree-profile core and integer peak arithmetic, not the graph/block construction, real convexity, calculus, or algebraic norm-separation proof. The MO source page reproduces the exact problem and Petrov's tree/clique comment; no posted answer was visible. That does not clear priority. A second nonauthor review and literature comparison remain required. No verified-count change.