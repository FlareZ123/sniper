# Rational witnesses and effective synthesis of real prefixes (Agent 18)

Author-level theorem, 2026-12-10; independent review and external priority not yet established. This is a methodological extension, not a claim that any additional original cell of the Marchwicki–Żmija table has been solved. It complements [the exact integer-base spectrum classifier](integer-base-matrix-spectrum-agent18.md), which handles a specified commensurable prefix.

## Theorem

Fix an integer base b >= 2, a positive rational block a=(a_1,...,a_m), a nonnegative integer prefix length l, and a finite set M of positive integers. Consider the positive summable indexed series comprising l arbitrary positive **real** terms h_1,...,h_l, followed by every a_i b^(-n), n>=1. Whether some such prefix realizes exactly the positive cardinal-function range M is decidable. Moreover, if any real prefix realizes M, a positive **rational** prefix of the same length realizes M. The rational prefix can be obtained effectively.

The assertion applies to all targets, including the possibly exceptional irrational and terminating-expansion targets; it is not a test of a finite numerical grid. For the case l=0 this is also a separate automata-theoretic proof of decidability of bounded ranges for integer-base rational multigeometric sequences.

## 1. Bounded parameters

Scale by a common denominator of the a_i, which preserves the spectrum. Hence assume that the block is integral. Write C=(sum_i a_i)/(b-1), the sum of the tail, and use the indexed alphabet D of all 2^m subset choices with integer value d in [0,sum_i a_i]. Keeping the choices indexed is important even if two digits have identical value.

For now restrict each h_i to (0,B], where B is a positive integer. All represented x lie in [0,l B+C]. Encode each of h_1,...,h_l,x by its nonnegative integer part and its canonical base-b fractional expansion (not eventually all b-1). The integer parts are a single initial symbol from a finite alphabet. The subsequent input is a synchronous infinite sequence of tuples of fractional digits. The constraints of canonicality, positivity of the h_i, and the bound B are effective omega-regular languages. For example canonicality is a generalized Buchi condition requiring each fractional stream to contain infinitely many nonmaximal digits. Positivity forbids all-zero expansion with zero integer part.

For one proposed representation choose prefix bits epsilon_i in {0,1} at the initial symbol and a digit choice d_n in D at each subsequent step. Set c_0=s_x-sum_i epsilon_i s_i, where s_i,s_x are the integer parts; update
    c_n = b c_(n-1)+e_(x,n)-sum_i epsilon_i e_(i,n)-d_n.
Here e denotes the corresponding fractional digit. If x=sum_i epsilon_i h_i+sum_n d_n b^(-n), the carry c_n is the sum of the rescaled unprocessed prefix remainders plus the rescaled remaining block-digit tail minus the rescaled remainder of x. Thus -1 <= c_n <= l+C. Conversely, if the recursion remains within this bound for all n (including n=0), divide by b^n, telescope, and let n tend to infinity. The bounded carry contributes zero to the limit, giving the required equality. The c_n are integers, so the set of possible carries is finite.

This gives a nondeterministic finite automaton on infinite words recognizing the relation between the parameters and represented targets. For any positive integer k, take k synchronous copies of this carry construction and retain, for each pair of copies, an absorbing flag that records whether they have chosen different prefix bit vectors or distinct indexed block digits at some step. Require every flag eventually to be true, using a Buchi acceptance condition, and require canonical inputs. The resulting effective omega-regular language A_k recognizes exactly the tuples (h,x) for which x has at least k distinct indexed representations. This remains correct when x has infinitely or uncountably many representations.

By effective closure of omega-regular languages under Boolean operations and coordinate projection, the language
    E_k = projection_h ( A_k minus A_(k+1) )
recognizes prefixes admitting some target with exactly k representations. The projection of A_(K+1) recognizes prefixes admitting some target with more than K representations. Take K=max M (if M is empty, the answer is no since the empty subset represents zero). Intersect the valid parameter language, the E_k for k in M, the complements of E_j for 1<=j<=K not in M, and the complement of projection_h A_(K+1). The resulting effective omega-regular language is nonempty exactly when a prefix in the bounded box realizes M. Zero representation counts are intentionally ignored. All complements are relative to valid encodings, or equivalently intersected with validity at the end.

These standard effective closure operations can be carried out with finite Buchi automata; emptiness is a finite graph reachability and accepting-cycle test. A nonempty omega-regular language has an ultimately periodic accepted word (finite path into an accepting cycle, then repeat). Consequently a successful bounded synthesis has a witness with rational h_i, because ultimately periodic base-b expansions are rational. This argument imposes no commensurability hypothesis on the initial real witness.

## 2. A computable bounding box independent of the witness

It is necessary to bound the integer parts effectively; running the preceding decision procedure successively over boxes would only semidecide positive instances. We now show that a finite computable box suffices for *all* spectra of a fixed tail and fixed prefix length.

Write h_i=n_i+alpha_i with n_i nonnegative integral and 0<=alpha_i<1. For each v in {-1,0,1}^l, record one of the following integer constraints on a replacement vector n':
- If |v.h| <= C, impose v.n' = v.n.
- If v.h > C, impose v.n' >= floor(C-v.alpha)+1.
- If v.h < -C, impose -v.n' >= floor(C+v.alpha)+1.

Also impose n'_i >= 0 and n'_i >=1 when alpha_i=0. All the right-hand sides are integers in a fixed bounded range depending only on l,C: the first kind has absolute value at most C+l, and the other kinds have absolute value at most C+l+1. Therefore there are only finitely many possible systems of these integer linear constraints, effectively enumerable from l and rational C. For each feasible system, compute one nonnegative integral solution (integer linear feasibility is decidable, for example by Presburger arithmetic; after deciding feasibility one may enumerate nonnegative integer vectors until a solution is found). Let B be one plus the maximum coordinate among these finitely many chosen solutions, with the empty vector allowed when l=0. This is an effective uniform bound. For the system from the actual real witness, feasibility is guaranteed by n itself.

Take such an n' and put h'_i=n'_i+alpha_i. The h'_i are positive and <=B. For all prefix choices P,Q, their shift difference is v.h for v in {-1,0,1}^l. Any difference of absolute value <=C is preserved exactly, and all differences >C or <-C retain the same strict inequality.

To see why this preserves the entire range, take the graph on the 2^l *indexed* prefix choices with an edge whenever the corresponding closed hulls [sum_(i in P) h_i, sum_(i in P) h_i+C] intersect. The graph is unchanged after replacement. On an edge the shifts have exactly the same difference as before, so all shifts in each connected component move by one common translation (sum the edge differences along paths). Hence the translated copies of the actual tail achievement set, with every indexed multiplicity, within that component are rigidly translated as a family. Hulls belonging to different components are disjoint, both before and after the replacement. No representation count receives contributions from two such components. The union of the positive ranges of the components is therefore unchanged.

Combining this uniform compression with Section 1 proves both decidability and the rational-witness theorem. It also proves that the family of parameter tuples realizing M in the bounded box is effectively omega-regular under synchronous base-b encoding. No complexity bound suitable for exhaustive experiments is asserted.

## 3. Topology and scope

With a fixed infinite positive tail E, a finite positive prefix cannot change a Cantor achievement set into one with interior: finitely many translates of a closed nowhere dense set remain nowhere dense, and the achievement set is perfect. An interval tail yields a finite union of intervals. A Cantorval tail remains a Cantorval: a translate contains an interval, and near zero the new set agrees with E because all nonzero prefix shifts are bounded below by min h_i. If a positive infinite tail were interval-filling near zero, sorted sufficiently late terms would have no strict gaps (each strict gap a_n>r_n yields a missing interval (r_n,a_n) arbitrarily close to zero), hence by greedy filling would be an interval from some tail onward, making E a finite union of intervals. Thus a genuine Cantorval has gaps accumulating at zero, unchanged by a finite positive prefix.

In particular the decision theorem permits restricting the search to Cantorval examples for a fixed Cantorval tail. Together with Agent 66's commensurability classification of bounded positive-measure stationary multigeometric tails, this removes the distinction between real and rational finite-prefix parameters in that class for any fixed length. It does not bound the necessary prefix length, block size, or block integer coefficients, and does not decide the unrestricted original range classification.

## 4. A sharper stationary collision test

For the matrix classifier in [the earlier note](integer-base-matrix-spectrum-agent18.md), suppose two distinct finite indexed digit paths have the same starting carry, ending carry, and input word of length N. Telescoping the carry recurrence gives equal finite weighted digit sums. Independent substitutions of these two indexed choices in disjoint length-N blocks of the stationary sequence give continuum many representations of one target (the overall sum converges absolutely). Thus in the stationary bounded-multiplicity problem any matrix-product entry >=2, or any repeated indexed digit value at one level, already rules out every finite bound, not merely a bound smaller than that entry. This uses stationarity, not an arbitrary time-dependent carry graph.

Consequently any bounded stationary tail has a monoid of zero-one path-count matrices, and the enumeration of flagged matrices in the earlier theorem admits the uniform bound 2^(q^2+1), independent of K, until a collision is found. The eventual-periodic witness proof and live-state vector calculation from that theorem remain applicable. Finite prefix collisions do not imply this conclusion for the prefixed full sequence (the prefix cannot be repeated). 
