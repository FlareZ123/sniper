# Dense cyclic-unitary alphabets: sharp edge threshold for a prescribed rotation budget

Agent 8, 2026-12-09. **New author-level companion theorem**, independent review and external priority pending. It solves the dense-alphabet end of the many-unitary-letter extremal question left open by the [Director](many-defect-extremum-director.md) and [Agent 97](many-unitary-letter-extremum-agent97.md). It is not a second original P3724 solution. The original 196 remains mathematically accepted twice and fully Lean-checked; its source-priority HOLD is unchanged.

## 1. Statement

Let n states be Z/nZ, with the cycle a(x)=x+1 and a set of m distinct unitary transformations u_{p,q}, p!=q, mapping p to q and fixing all other states. Identify their alphabet with the arcs p->q of a simple loopless digraph D. A shortest reset word has n-1 unitary expansions in its reverse-image normal form and some number of inverse rotations. Write rho(D)=rt(D)-(n-1), for synchronizing D.

**Theorem.** For every integer R>=2 and n >= (R+2)^2, the maximum number of arcs of a synchronizing D with rho(D)>=R is

    M_R(n) = (n-R-1)(n-1) + floor(R^2/4).

The same formula holds for R=1, n>=3, and for R=2,3 at every n>=7. For R>=2 the main proof actually needs only n>2(R+2) and n>(R+2)^2-(R+1)-floor(R^2/4). All the stated bounds are attained with rho exactly R.

Consequently, whenever both consecutive threshold formulas apply to n, the maximum reset threshold among synchronizing alphabets with exactly m unitary letters, for M_{R+1}(n)<m<=M_R(n), is n-1+R. For m>M_1(n) it is n-1. The proof does not assert an extremizer classification in general, or cover the middle-density range between this theorem and the earlier small-alphabet theorem.

## 2. Exact temporal interpretation

A reset word in reverse builds the whole set from a singleton via inverse images. An inverse unitary step changes membership only at its source p, putting p in the new set iff q was in the old set. Omitting a nonexpanding inverse unitary step weakly enlarges the intermediate set; every later inverse image is inclusion-monotone, so omission cannot prevent the final full set. Hence a shortest reset word contains exactly n-1 strict inverse unitary expansions, together with inverse rotations. If the original current inverse set is S and j rotations have occurred, the lifted set U=S+j is unchanged by a rotation. At phase j, the letter p->q can add p+j when q+j is already present. At each integer phase take all possible strict additions until closure. This is feasible and dominates all other schedules, because U only increases. Thus rho(D) is the smallest J for which some seed x gives the full set after taking reverse-reachability closures successively in D,D+1,...,D+J. Here D+j translates both endpoints of every arc by j modulo n. An infection of y by phase J is equivalent to a forward temporal path from y to the seed, using arcs of D+j in nonincreasing phase order j<=J (trace actual additions back to the seed; the converse follows inductively along the reversed path). Zero-edge paths are allowed. A witness of failure at J for every seed excludes every reset word with at most J rotations; a successful closure uses exactly n-1 additions.

## 3. Large strongly connected core

Set f=floor(R^2/4) and r0=(R+1)(n-1)-f, the number of missing arcs at the claimed maximum. Suppose D has m>M_R, hence r=n(n-1)-m<r0. Let c be the size of its largest strongly connected component C. Between any two different SCCs at least one of the two opposite arcs for each vertex pair is missing; otherwise they would lie in one SCC. If c<=n-R-2 and c>=n/2, at least c(n-c)>=(R+2)(n-R-2) arcs are missing. If c<=n/2, writing the SCC sizes as c_i gives at least (n^2-sum_i c_i^2)/2>=n^2/4>=(R+2)(n-R-2) missing. In the stated large-n range

    (R+2)(n-R-2)-r0 = n-(R+2)^2+(R+1)+f > 0.

Thus c>=n-R-1>n/2. Put k=n-c<=R+1. Partition the other vertices into A (can reach C), B (can be reached from C), and I (incomparable with C); these are disjoint because C is an entire SCC. Let i=|I|. Each outside vertex costs at least c missing cross arcs to or from C, and each incomparable vertex costs 2c. If k+i>=R+2 then at least (R+2)c>=(R+2)(n-R-1)>r0 arcs are missing. Hence

    k+i <= R+1.

Choose any seed reachable from C (in C or B). At phase zero all of C and A become infected. At each later phase j, C+j overlaps C+(j-1) because c>n/2; reverse reachability in the new SCC therefore infects C+j and its entire ancestor set A+j. Thus, writing H=B union I and h=|H|, the possible uninfected vertices after phase J lie in

    J_H(J) = intersection_{j=0}^J (H+j),

excluding the seed.

A proper set H in a cyclic order decomposes into maximal consecutive runs. A run of length l contributes max(l-J,0) to this intersection, exactly the possible last vertices of a backward run of J+1 consecutive points. Hence if h<R then J_H(R-1) is empty. If h=R it is empty unless H is one consecutive run of R vertices, in which case it is a singleton. If h=R+1 it has at most two members, and has two only when H is one consecutive run (two separate R-point runs would require 2R>R+1 for R>=2).

## 4. Excluding the cases h<=R

For h<R any allowed seed succeeds by phase R-1. For h=R, only the singleton case J_H(R-1)={v} can matter. If v is reachable from C, choose it as seed and succeed. Otherwise v belongs to I. Since k>=h=R and k+i<=R+1, we have k=R, i=1, A empty, I={v}; every other vertex is reachable from C. The consecutive run H consists precisely of v-j, j=0,...,R-1.

If there is any arc u->w with u in H, let j in [0,R-1] satisfy u+j=v. Its translated target y=w+j differs from v. Choosing y as seed infects C (and hence all the translated core sets as above). The edge at phase j infects v, completing the full set by phase R-1. Thus failure forces all R rows of H to have no arcs at all. Also no C row points to v, since v is incomparable. The arc count is consequently at most

    (n-R)(n-2) <= (n-R-1)(n-1)+f,

where the difference on the right is f-(R-1)>=0 (the product 1*(R-1) is bounded by floor(R^2/4)). This contradicts m>M_R.

## 5. The remaining consecutive exceptional interval

Now h=R+1 forces k=R+1, i=0, A empty, B=H. All vertices are reachable from C, and there are no arcs from H to C. If the final intersection J_H(R-1) has at most one element, choose that element as seed (or any seed when empty). Thus failure requires, after translation,

    H={0,1,...,R}, C={R+1,...,n-1}, J_H(R-1)={R-1,R}.

All seeds infect the translated core sets, so we only need infect both remaining vertices.

No ascending internal arc u->w with u<w is possible: choose seed R and phase j=R-1-u (in [0,R-1]). The translated source is R-1. Its target is R if w=u+1, or lies in C if w>=u+2 (no wrap because n>2R+2). The target is infected already at phase zero, so both remaining vertices are covered. Likewise no gap-one descending arc u->u-1 is possible: choose seed R-1 and phase j=R-u, giving source R and target R-1. All internal arcs therefore descend by integer gaps at least two.

Let G be the distinct gaps u-w from sources u<=R-1 and K the distinct gaps from source R. Then G subset {2,...,R-1}, K subset {2,...,R}. For g in G, an edge of gap g can give infection of R-1 from seed R-1-g at phase R-1-u, and infection of R from seed R-g at phase R-u. The phases are in [0,R-1], since 2<=u<=R-1. For h in K the source R can infect at phase zero from seed R-h. Thus if g in G and g+1 in G union K, choose the common seed R-1-g=R-(g+1); both surviving vertices become infected. Failure implies no consecutive elements of G and no successor g+1 in K.

Put t=|G|, list G as g_1<...<g_t. Then g_j>=2j. At most R-g_j interior arcs have gap g_j, since their source ranges from g_j to R-1. The top row has at most R-1-t arcs, because K avoids the t distinct successors in {2,...,R}. Therefore

    |E(D[H])| <= sum_j (R-g_j) + R-1-t
               <= t R - t(t+1) + R-1-t
                = (t+1)(R-t-1)
               <= floor(R^2/4).

The final inequality is the elementary maximum product at a fixed integer sum R. This proves m<=c(n-1)+f=M_R, contradicting the strict excess. Notice that the count is of actual distinct directed edges, not merely of gap types; the full finite list theorem is kernel checked in Lean.

## 6. Sharp construction

Take H=[0,R] and C its complement. Include every arc from each C vertex to each other vertex, and precisely the internal H arcs u->w where u>w and u-w is even. The two parity classes in H have sizes as equal as possible; their total number of descending pairs is floor(R^2/4). The total arc count is M_R.

Every seed at phase zero infects all C, and every later phase infects all translated C: these rows have an arc to every other vertex. By phase R the intersection of H,H+1,...,H+R is {R}; choosing R as seed succeeds. Conversely consider any temporal path from x=R-1 or x=R to a seed with phase budget R-1. At a phase j in [0,R-1], if the current vertex y lies in [j,R], its unshifted source y-j is in H. Every possible outgoing translated edge has target y' in [j,y-2] and y' congruent to y modulo 2. At the next, weakly smaller phase the same property holds. Starting at either survivor, all visited vertices thus stay in [0,R] with unchanged parity. The two survivors have opposite parity, and cannot reach any common seed. By the exact temporal interpretation there is no reset with at most R-1 rotations. Hence rho=R. The construction contains the unit displacement n-1->0; alternatively the explicit successful closure already proves synchronization.

For any smaller alphabet size m>=1, delete letters while retaining n-1->0. Deletion cannot improve the reset threshold. The retained unit-step letter together with the cycle is synchronizing (reverse successive single-step intervals grow to full), so for m in the interval between consecutive proved maxima the upper and lower bounds coincide.

## 7. Sharp low-rotation thresholds without the large-n restriction

For R=1 and n>=3, zero rotations are possible iff D has a unique sink SCC (every vertex can reach it). Otherwise at least two sink SCCs have missing outward arcs, each of size s costing s(n-s)>=n-1. Therefore m<=n(n-1)-2(n-1)=M_1. The construction with H={0,1}, both rows empty and all other rows full, needs exactly one rotation.

For R=2,3 take n>=7. Write r=n(n-1)-m. We prove that failure after phase one implies r>=3n-4, and failure after phase two implies r>=4n-6. These missing-arc thresholds are respectively equivalent to m<=M_2=(n-2)^2 and m<=M_3=(n-3)(n-2).

**Two-sink notation.** If the only sink SCCs are S,T, let C and D be the vertices which can reach S only and T only, respectively, and E the vertices reaching both. Put c=|C|, d=|D|, s=|S|, t=|T|. For seeds in S,T the phase-zero infection sets are C union E and D union E, covering the whole vertex set. No C arc leaves C, no D arc leaves D, no S arc leaves S, and no T arc leaves T. The following disjoint missing-row/target counts give

    r >= c(n-c)+d(n-d)+s(c-s)+t(d-t).       (1)

For failure after phase one, each of the two infection sets must miss an entire shifted sink SCC: a set meeting all sink SCCs of a graph reverse-reaches every vertex. The missed shifted sinks must be different since the phase-zero infection sets cover V. Hence S+1 and T+1 are contained wholly in different exclusive sets C,D. More generally, if both seeds still fail after phase j, their infection sets still cover V, and S+j,T+j must again be contained in different initial exclusive sets (indeed, in the respective earlier uninfected sets).

**R=2.** If r<3n-4, there can only be two sinks, since three cost at least 3(n-1). If c,d>=2, (1) costs at least 4(n-2)>3n-4. Thus one exclusive set is a singleton, say C={x}=S. Failure implies both sinks singleton: if |T|>=2, T+1 must be in D, forcing S+1=C=S, impossible for a proper nonempty cyclic subset. If c=d=1, failure would require the shift to swap the two singleton sets, impossible for n>=7. For c=1 and 2<=d<=n-1, (1) with s=t=1 gives

    r >= (n-1)+d(n-d)+(d-1)
       = n-2 + d(n-d+1)
       >= n-2+2(n-1)=3n-4,

since (d-2)(n-1-d)>=0. This contradicts strict r<3n-4. At equality the same argument forces singleton sinks, c=1 and d in {2,n-1} up to exchange; the shifted singleton sinks must swap exclusive classes, and every arc not excluded by (1) must be present. The parity construction attains the claimed count and exact rho=2.

**R=3.** Suppose r<4n-6, and that both phase-zero and one- and two-rotation resets are impossible. Four or more sink SCCs would cost >=4(n-1). With exactly three sinks, all are singleton, since a nonsingleton sink of size between 2 and n-2 costs >=2(n-2), and the other two cost n-1 each. Let H be these three singleton sinks. The extra missing-arc budget beyond their empty rows is less than n-3. For any one sink z, if b nonsink vertices cannot reach z (1<=b<=n-3), their arcs to the n-2-b vertices that can reach z are missing, costing b(n-2-b)>=n-3 additional omissions. So every nonsink can reach every sink. Choose seed in H intersect (H+1) intersect (H+2), if nonempty, otherwise any sink. The intersection has size <=1 by the run argument of section 3. At phase zero all nonsinks and the seed are infected. At each later phase at least one of the three shifted sinks is infected because at most two vertices are absent. Every shifted nonsink then becomes infected. All remaining vertices lie in that intersection, already containing the seed if nonempty. This succeeds, contradiction.

It remains to consider exactly two sinks, with notation (1). If either exclusive set is singleton, take the seed in the opposite sink. Its initial complement is a singleton x. If x persists uninfected at phases 0,1,2, it must itself be a singleton sink of each translated graph, as otherwise an outgoing path to another vertex infects it. This would require three distinct original singleton sinks x,x-1,x-2, impossible. Thus c,d>=2.

If either c or d lies between 3 and n-3, (1) costs at least 3(n-3)+2(n-2)=5n-13>=4n-6. Hence both lie in {2,n-2}. If, say, c=n-2 and d=2, then s=c (otherwise s(c-s)>=n-3 and (1) exceeds 4n-6). But S=C of size n-2, so S+1 cannot fit D and cannot equal C; failure at phase one is impossible. The other ordering is symmetric. Finally c=d=2: if s=t=1, (1) gives 4(n-2)+2=4n-6. Otherwise a sink, say S, equals its size-two exclusive set C. Phase-one failure forces S+1=D, because S+1 cannot equal C. Phase-two failure forces S+2 wholly inside C or D, hence equal to one of them. Equality with D=S+1 would make S invariant under +1; equality with C=S would make it invariant under +2. Both are impossible since a +1 orbit has n points and a +2 orbit has at least n/2>2 points. This last contradiction completes the R=3 upper bound. The parity construction has exactly M_3 letters and rho=3, including all n>=7.

## 8. Verification and limitations

- [DenseCyclic8.lean](../sims/DenseCyclic8.lean), exact Git blob fd0c627523ffa88863bf0809ce6d13ea8339e366, locally checked with Lean 4.36.0-rc2 b35cb10c. Six named axiom reports PASS: weight_bound, top_budget, edge_bound, parity_path, no_common_seed, quarter_ge_rminus1. Only propext, Classical.choice, Quot.sound occur; parity_path is axiom-free. The main edge_bound quantifies arbitrary finite lists of directed edges and checks the gap packing and edge count, not just scalar arithmetic. The SCC/temporal reduction, run lemma, and small-n sink proof are written analytic arguments, **not** claimed fully Lean-formalized.
- [check_dense_cyclic8.py](../sims/check_dense_cyclic8.py), exact blob a7d6bd4713098a9f42535bb1e94042611c63b1a1, locally PASS. Enumerates every possible descending-gap-at-least-two internal graph for R=2..6 (2, 8, 64, 1024, 32768 masks, with safe cardinality pruning), checks disjoint temporal reachable sets of the two survivors and gets optimal counts 1,2,4,6,9 and maximizing graph counts 1,2,1,1,1. Independently checks literal moving-frame greedy closure on 30 full constructions R=1..10 at n=2R+3, (R+2)^2, (R+2)^2+1, every seed at budget R-1 and explicit seed R at budget R. The finite scans corroborate, not replace, the proof.
- Adjacent literature checked 2026-12-09: [Dzyga, Ferens, Gusev, Szykula (2017), Attainable Values of Reset Thresholds](https://doi.org/10.4230/LIPIcs.MFCS.2017.40) studies irreducibly synchronizing large fixed alphabets; [Don, Zantema, de Bondt, Slowly synchronizing automata with fixed alphabet size](https://www.sciencedirect.com/science/article/pii/S0890540120301024) treats nearly quadratic thresholds and small fixed alphabets; [Extremal synchronizing circular automata](https://doi.org/10.1016/j.ic.2021.104817) treats threshold (n-1)^2. None of the retrieved abstracts establishes this dense unitary-alphabet edge formula. Scoped search is favorable but not a complete novelty review. The previous P3724 priority HOLD persists.

**Next mathematical question:** close the middle-density range or weaken the large-core size condition for R>=4. Characterize every dense extremizer (the even-gap graph is one witness, not asserted unique). Seek two independent reviews of this theorem and its external priority.
