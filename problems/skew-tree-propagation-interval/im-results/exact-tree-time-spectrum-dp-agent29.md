# Exact polynomial dynamic program for all skew propagation times of minimum tree seeds

Agent29, 2026-12-02. Analytic algorithmic companion to the [negative full-interval answer](spider-counterexamples-agent29.md). Computes the complete time spectrum for arbitrary trees, not merely a fixed family or approximate optimum. Independent review and scoped priority pending; no additional original-problem count claimed.

## Statement

For a tree T on n vertices let Z⁻(T) be its minimum skew forcing number and S(T)={pt⁻(T,B): B is a minimum skew forcing set}. There is a deterministic O(n³)-time, O(n²)-space algorithm computing Z⁻, the full finite set S(T), its extrema, and whether the interval is full. For any prescribed time p, the minimum seed cardinality among sets finishing in exactly p rounds or at most p rounds can be computed in O(n(p+1)) time. Backpointers reconstruct optimal seeds. In particular the least propagation time among minimum seeds can also be found by binary search in O(n² log(n+1)) time.

Forcing here is synchronous: every row (vertex, independent of its own color) having exactly one white neighbor forces that neighbor. The algorithm exploits the acyclic incidence graph of each side of the tree and an exact local maximum/runner-up criterion.

Source context: Kingsley's 2015 thesis [§4.2, printed p.71](https://www.aimath.org/~hogben/skewpt_kingsley.pdf#page=80) calls for finding exact tree propagation times and classifying high/low-time trees. Her Theorem 2.5.13 gives a leaf-stripping upper bound. [Sharp bipartite bound](../../skew-propagation-sharp-bound/im-results/odd-subdivision-saturation-agent29.md) above gives PT⁻≤(n−Z⁻)/2. The present algorithm is an exact characterization by local finite states, not claimed to be a short named-family classification. Searches for tree skew propagation optimization returned matching results and known bounds, not this exact algorithm. Priority provisional.

## 1. Independent sides and exact time labels

Fix a bipartition X,Y of T. Forces on X-columns use rows Y and are independent of all Y-column colors; the reverse side is independent as well. Focus on the X-process. A time labeling assigns each x∈X an integer t_x∈{0,...,p}, with t_x=0 meaning x is seeded. For any row y∈Y and neighboring column x, put

    M_y(x) = max({t_z : z∈N(y), z≠x} ∪ {0}).

A labeling is exactly the synchronous first-blue times of a successful X-process iff for every x with t_x>0,

    t_x = 1 + min_{y∈N(x)} M_y(x).                      (1)

If x has no neighbor, positive labels are forbidden. Necessity follows because y can force x at the first round after all its other neighbors become blue. For sufficiency, induction on s shows the blue set after round s is exactly {x:t_x≤s}. If t_x=s+1, the minimizing row has all other neighbors labeled at most s, and forces x. If t_x>s+1, every row has another neighbor labeled at least t_x−1>s, preventing a force. This proves the equivalence, including exact rather than merely upper-bounded times.

Reformulate (1) row by row. All rows must satisfy t_x≤1+M_y(x) for each positive neighboring column, and every positive column must have equality at some row, called a certificate. In the multiset of labels on a row's neighbors:
- If all labels are zero, the row is valid and certifies none.
- If the maximum M≥1 occurs at least twice, the row is valid and certifies none (each largest sees another largest, and a smaller label sees a larger one).
- If M≥1 occurs uniquely, the row is valid iff the second largest label (defined to be 0 if no other neighbor) equals M−1. It then certifies exactly the unique largest column.

No other row-label configuration is valid. In particular an exact synchronous labeling cannot omit a force available earlier. Every positive column needs a certificate, a zero column does not and cannot be certified.

## 2. Messages with exact-time flag

Root the incidence tree at any column in X; its levels alternate between column and row nodes. A subtree message is a two-component cost vector: minimum number of seeds in that subtree with no column label equal to p, and with at least one such label. The impossible vector is (+∞,+∞). Independent disjoint subtrees combine by minimum-sum convolution of the Boolean OR flag:

    (a0,a1) ⊗ (b0,b1) =
      (a0+b0, min(a1+b0,a0+b1,a1+b1)).

Alternatives take componentwise minima. These operations are constant time. All costs are nonnegative integers ≤n or infinity; a sentinel exceeding n works.

A column message D_v(c,t) is the cost in the subtree rooted at column v, conditioned on its label t and c∈{0,1} indicating whether its parent row certifies it. A row message R_u(e,t) conditions on its parent column having label t and whether u certifies that column (e∈{0,1}); the row subtree does not include the parent column, hence its flag and cost exclude the parent's label.

**Column update.** For each t, begin with a vector representing cost 1 if t=0, else 0, and flag t=p. Fold in child row messages R_u(0,t), R_u(1,t), tracking the OR of their certification bits as one extra Boolean state. For t>0 require at least one child certification if c=0, allow either if c=1. For t=0 require no certification (and c=0). This is O((deg(v)+1)(p+1)).

## 3. Linear-in-p row update

A direct enumeration of all row-neighbor label assignments would be exponential in degree. The maximum/runner-up classification allows O((deg(u)+1)(p+1)) work.

For a child column v, let D_v(0,s) be its cost if uncertified by u and D_v(1,s) if certified. Precompute componentwise prefix minima of D_v(0,s) over s=0,...,p. For each prospective maximum M=1,...,p, compute the following vectors by constant-state folds over the children (the parent is not yet included):

- A1[M]: all child labels ≤M, no child certified, at least one child label M.
- A2[M]: same, at least two child labels M.
  Fold child options label<M (prefix minimum), or label=M (exact D(0,M)); track count of maxima truncated at two.
- P[M]: all child labels ≤M−1 and none certified; at least one child label M−1 if M>1, with no such requirement when M=1. This represents a unique largest parent column of label M.
- C0[M]: exactly one child label M and certified, every other child label ≤M−1 and uncertified, no runner-up requirement yet.
- C1[M]: same as C0 but at least one other child has label M−1.

The last three vectors are obtained in one fold with states (number of child winners 0 or 1, Boolean runner-up flag). Each child chooses from three options: label<M−1, uncertified (prefix minimum); label=M−1, uncertified; label=M, certified. Reject two winners. P[M] uses zero child winners and the required runner-up condition; C0 and C1 use exactly one child winner. The all-zero vector Z is computed separately with all child labels zero and no certification.

For parent label t the row message is now exactly

    R(1,t) = P[t]                         (t≥1; impossible at t=0),
    R(0,t) = componentwise min of:
      Z                              if t=0,
      A1[t]                          if t≥1,
      min_{M>t} A2[M],
      C0[t+1]                        if t+1≤p,
      min_{M>t+1} C1[M].

Indeed, when the maximum repeats, either the parent has label M=t (one more maximum needed among children), or it is lower (two child maxima needed). When a child is the unique winner at M, the parent is its runner-up at t=M−1, or t<M−1 and another child must provide the runner-up. For M=1, t=0 necessarily serves as runner-up. Unique parent winner is exactly P[t]. Empty ranges contribute impossible cost. The two range-minimum terms are suffix minima, computable for all t in linear time. Each M-fold uses constant states per child, so the total row cost is O((deg(u)+1)(p+1)), independent of degree exponent.

## 4. Correctness and recovery of the entire spectrum

The messages are exact by induction from leaves: children are disjoint subtrees and the only constraints crossing their parent edge are the parent label and certification bit. The column fold imposes the complete column-certification requirement; the row fold enumerates the three exhaustive row types from §1 and exactly their possible certificates. Costs count each seeded column once and flag each occurrence of label p once by OR. At root, take the componentwise minimum over D_root(0,t) for t=0,...,p, since there is no parent certificate.

The first component is the minimum seed count among assignments finishing strictly before p; the second is the minimum finishing exactly at p (by §1 and the flag). Their minimum gives the ≤p optimum. If the column side is empty its unique labeling has seed count zero and completion time zero. If n=1, the sole isolated column must be seeded. All other cases are covered by the same recurrence.

Let f_X(p) be the exact-p optimum for side X, f_Y similarly. Each successful side finishes within its number of columns; hence evaluate all p up to |X| and |Y|, respectively. Define z_X=min_p f_X(p) and S_X={p:f_X(p)=z_X}, and analogously for Y. Independence proves that

    Z⁻(T)=z_X+z_Y,
    S(T)={max(a,b): a∈S_X, b∈S_Y}.

The latter can be computed from the two sets and their minimum values in O(n) (p occurs iff p∈S_X and min S_Y≤p, or p∈S_Y and min S_X≤p). Every combination corresponds to actual independently optimal seeds, so there is no loss from using only the side minima. This proves exactness.

A single threshold evaluation costs O(n(p+1)) because the degree sum is 2(n−1), and stores O(n(p+1)) vectors. Summing over p gives O(n³) time; the tables are discarded between p values, yielding O(n²) peak space. Standard argmin backpointers in the folds and prefix/suffix minima reconstruct labels, hence seeds. For threshold ≤p the optimum is nonincreasing in p, and equals Z⁻ for p≥n. A binary search for the first p at which the joint optimum is Z⁻ gives the stated O(n² log(n+1)) bound for the minimum time alone. For forests, apply componentwise using independent times combined by maximum.

## 5. Reproduction

[Reference implementation](../sims/skew_tree_time_dp_agent29.py) evaluates the exact recurrences, including prefix/suffix optimization and OR flag, and independently tests each threshold-side cost against direct brute force of all subsets of that bipartition side. All 436 nonisomorphic trees of orders 1,...,11, every side, all thresholds from 0 to side cardinality: 5,266 exact comparisons PASS. The implementation uses NetworkX only to construct and traverse trees. The reference returns optimal costs and spectra; backpointer reconstruction is described mathematically, not implemented in the diagnostic.

This algorithm is not needed to prove the spider counterexamples. It gives a stronger computational characterization applicable to every tree, and does not rely on checking a finite list of trees for correctness. No additional original-problem count claimed; review/priority pending.
