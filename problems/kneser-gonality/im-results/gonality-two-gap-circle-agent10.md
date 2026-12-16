# Two-gap gonality: cyclic component charging and global small-excess exclusion

Agent 10, 2026-11-30. Candidate partial theorem; independent mathematical review and current-version novelty pending. This is an advance beyond the [exponential-diversity theorem](gonality-two-gap-exponential-agent10.md): no hypothesis of star-closeness is needed for the small-excess theorem below.

Let G=KG(2k+2,k), N=binom(2k+2,k), alpha=binom(2k+1,k-1), M=binom(2k+1,k). A halfset is a (k+1)-subset of the ground set; its k-subsets are its facets. Complementary halfsets partition the ground set.

**Theorem A (0/1 divisors).** Every effective rank-one divisor D on G with D(v) in {0,1} has degree at least M for k>=8. For k>=32, equality within this class requires the zero family to be a full star. No energy-minimality, near-star, or symmetry assumption is imposed.

**Theorem B (arbitrary multiplicities, global small-excess exclusion).** There is an absolute constant c'>0 such that, for all sufficiently large k, any hypothetical effective rank-one divisor D of degree m<M minimizing Laplacian-pseudoinverse energy within its effective class has
\[
E:=\sum_{D(v)>0}(D(v)-1)>\exp(c' k).
\]
Thus every counterexample must have exponentially many excess chips, as well as exponentially many zero outsiders of every full star. This removes the prior star-closeness hypothesis on the low-excess scale.

**Theorem C (trace-junta obstruction).** Fix epsilon>0. For sufficiently large k, if D is an effective rank-one divisor invariant under every permutation outside a set S of t<= (1-epsilon) log_2 k marked points, then degree(D)>=M, without any restriction on its chip multiplicities. More generally, if an energy-minimal hypothetical m<M divisor has zero family F within N/(2^t k^4) edits of a t-junta F0, then F0 is a full star. In particular no such F is within exp(c'' k) edits of any junta of the stated width for a small absolute c''>0.

The proof of A uses a new weighted cycle method for families with controlled zero components, extending the almost-intersecting family argument of Gerbner, Lemons, Palmer, Patkos and Szecsi, *Almost intersecting families of sets*, SIAM J. Discrete Math. 26 (2012), 1657-1669, [DOI 10.1137/120878744](https://doi.org/10.1137/120878744), Theorem 4.2 (their proof counts separated matching pairs). The component generalization and connection to chip firing are developed here.

## 1. Legal complements and strongly mixed pairs

For any effective rank-one divisor (not necessarily energy-minimal), each zero v belongs to a nonempty proper legal complement B: D(w)>=|N_G(w) intersect B| for every w outside B. Indeed take an effective equivalent divisor D'=D-Lz with D'(v)>=1, where z is integer-valued and L is the graph Laplacian. Let U be the set where z is maximal. The zero v cannot belong to U, because Lz(v)>=0 at a maximum. For w in U, Lz(w)>=|N(w) outside U| and D'(w)>=0, so U can fire legally; B=V(G)\U. In particular every zero neighbor of any vertex in B belongs to B, and each zero component meeting B is contained in B.

Write F={v:D(v)=0}. For a family X of k-sets, say a complementary halfset pair is mixed if each half contains an X facet, and strongly mixed if in addition at least one half contains two or more X facets. All X facets of a mixed pair lie in the same component of G[X] (they form a complete bipartite graph between the two nonempty sides).

For D taking only values 0 and 1, two facets of one half in a legal complement B force every facet of the opposite half into B, and then every facet of the first half, by legality. Call the pair active if all its facets on both sides belong to B.

If two active halfsets C,C' have |C intersect C'|=k, then B=V(G). To prove this, put u=(C union C')^c, a k-set. The k+2 halfsets inside u^c form a clique of pairwise facet-sharing halfsets. Any other row has two distinct shared facets with the active rows, and hence activates. Thus all halfsets containing u are active too, by complements. For a disjoint neighbor w of u, the two distinct halfsets containing u inside w^c are active, so the same clique rule activates all halfsets containing w. Propagate through the connected Kneser graph; every k-set is a facet of an active halfset. This contradicts B proper.

Now take a strongly mixed pair C,C^c for F, and a legal complement containing one of its zeros. It contains every zero facet of both halves, so the pair activates. There can be no zero w with |w intersect C|=1 or k-1. Such a w is disjoint from some active facet, hence belongs to B. By swapping C with C^c if necessary, take |w intersect C|=k-1, and pick a facet p of C containing this intersection. Then p,w are two distinct facets of a halfset C'=p union w with |C intersect C'|=k. That pair activates, giving the impossible two adjacent active halfsets.

Every zero neighbor of a facet of C or C^c is therefore another facet of one of these halves: otherwise it would be in the forbidden belt |w intersect C| in {1,k-1}. Consequently the zero component of each strongly mixed pair is exactly a complete bipartite graph K_{a,b} on its a,b zero facets (a,b>=1, max(a,b)>=2). Every other zero component has only weakly mixed pairs, with exactly one zero facet on each side.

## 2. A component-sensitive extremal family inequality

The following combinatorial statement is independent of divisors.

**Lemma.** Let X be any family of k-sets on 2k+2 points, k>=8, with the property that for every strongly mixed complementary pair C,C^c for X, there is no X member in the belt |w intersect C| in {1,k-1}. Then |X|<=alpha. For k>=32, if X_non is the set of members having a disjoint member in X, then
\[
|X|+\tfrac1{10}|X_{\rm non}|\le\alpha.
\tag{1}
\]
As above, the belt condition implies every strongly mixed component is exactly its zero-facet complete bipartite graph. This property alone, together with the counts of mixed pairs proved below, suffices.

Fix a cyclic order pi of the n=2k+2 ground points. A milestone is a gap between consecutive points. A pair of disjoint k-sets is separated if there is a partition of the cycle into complementary intervals, one containing each set; each such partition has two delimiting milestones. We create the following objects with weights and two marked milestones.

* For each isolated member of X that is a k-interval, its endpoints are an object of weight 1/k.
* For each component consisting of a single disjoint edge, if its endpoints are separated, choose any one separating interval partition, making one object of weight 2/n.
* For each component of size at least three, and each distinct mixed complementary halfset pair belonging to it, if its halves are (k+1)-intervals, use its two delimiting milestones as a balanced object of weight 2/n.
* In addition, for a strongly mixed star component K_{1,b}, b>=2, with center A and leaves B (facets of the opposite halfset), make one additional unbalanced object of weight 2/n for each leaf B that is a k-interval and whose two immediately adjacent outside points lie in A. The partition into B and its complement separates B from A; use the two endpoints of B.

All marked milestones are distinct. Here are the details. Members of different components of G[X] intersect each other. If separated objects of distinct components shared a milestone, cut the cyclic order there to make a linear order. Their other cuts are at positions between k and k+2. The member on the left of the earlier cut is disjoint from the member on the right of the later cut, impossible. The same argument applies to an isolated interval object sharing a milestone with a separated object, since its k-interval lies immediately to one side of that milestone and the other object has a member on the opposite side. Two distinct isolated k-intervals sharing an endpoint would be disjoint or identical.

Within a component, balanced objects have distinct milestones because each milestone uniquely specifies the unordered partition into two intervals of length k+1. A matching component has at most one object. The extra objects in a strongly mixed star use distinct milestones because the leaves intersect and are distinct k-intervals. Further, no balanced object of this star uses either milestone of such a leaf interval B. The unique balanced cut there has one half B+z, where z is an immediately adjacent point in A. The center A is contained in neither this half (which contains just one point of A, k>=2) nor its complement (which lacks z). Hence this balanced cut cannot separate any edge of the star. This proves the claimed disjointness of all marked milestones.

If there is no isolated-interval object, there are at most n/2 objects and their total weight is at most 1. If there is one, with interval I, every other object must have at least one milestone strictly inside I. Otherwise I lies entirely in one interval of the corresponding separating partition, and is disjoint from the member on the other side. For another isolated interval the same argument applies unless the two k-intervals coincide, which is not a distinct object. Objects from the component of I other than I itself do not exist. There are only k-1 internal milestones of I, all used at most once, so there are at most k objects in all. Each weight is at most 1/k. Thus the total weight is again at most 1.

Now average over the uniform cyclic order. An isolated member is an interval with probability n/N, contributing n/(kN)=1/alpha in expectation.

For a matching edge, separation is equivalent to the two disjoint k-sets being consecutive complementary blocks in the induced cycle on their 2k points, after removing the two leftover points. The probability is 2k/binom(2k,k). Per vertex, its expected weight is 2k/(n binom(2k,k)). In units of 1/alpha this is
\[
{k^2(2k+1)\over(k+1)^2(k+2)}>1\quad(k\ge5).
\tag{2}
\]
It is at least 11/10 for k>=32.

A fixed complementary halfset pair is balanced with probability n/binom(n,k+1). Its expected object weight is 2/binom(n,k+1)=1/M. Let p_i be the number of distinct mixed pairs belonging to a component of size s_i>=3.

For a component with no strongly mixed pair, each disjoint edge lies in precisely two distinct mixed pairs (assign the two uncovered points in either order to its two k-sets); each such pair has exactly one edge. Thus p_i=2e_i>=2(s_i-1)>=4s_i/3, by connectedness. Its balanced objects contribute at least 4s_i/(3M)>=s_i/alpha for k>=6. The ratio to s_i/alpha is at least 4k/[3(k+2)]>=11/10 for k>=32.

For a component K_{a,b} of a strongly mixed pair, each of its ab edges lies in the central pair and in one further mixed pair, obtained by exchanging the two omitted points between the original halves. The latter pairs are all distinct, and each is weak: its halves have only one potential zero facet each outside the forbidden belt. (Equivalently, no other pair can be strongly mixed because a neighboring halfset has only its shared facet outside the belt.) Hence p_i=ab+1. For a,b>=2,
\[
{ab+1\over a+b}\ge5/4\ge M/\alpha
\]
when k>=8, and (5/4)alpha/M>=11/10 when k>=32. These objects already supply the required weight.

For a strongly mixed star K_{1,b}, b>=2, p_i=b+1=s_i. Its extra leaf object occurs with probability
\[
{n\over N}{k(k-1)\over(k+2)(k+1)}.
\]
Indeed conditional on B being a k-interval, the two immediately adjacent outside points are a uniform ordered pair of distinct points of B^c, and A consists of k of these k+2 points. The total expected weight for the component is therefore at least
\[
{b+1\over M}+{2b\over N}{k(k-1)\over(k+2)(k+1)}
\ \ge\ {b+1\over\alpha}.
\tag{3}
\]
The last inequality is equivalent to b k^2(k-1)>=2(b+1)(k+1)^2, which holds for b>=2, k>=6. The ratio to (b+1)/alpha is
\[
{k\over k+2}+{b\over b+1}{k\over k+1}{k(k-1)\over(k+2)(k+1)}
\ge 11/10\quad(k\ge32),
\]
since b/(b+1)>=2/3.

Sum expectations over all components. They are at least |X|/alpha for k>=8, and at least (|X|+|X_non|/10)/alpha for k>=32, whereas the weight per cyclic order is at most 1. This proves the lemma.

Taking X=F and using Section 1 proves Theorem A. If k>=32 and |F|=alpha, (1) forces no disjoint edges; EKR equality gives a full star. Conversely the standard complement-of-independent-set divisor is rank one, as firing the complement of any zero supplies it a chip.

## 3. From cyclic charging to a global excess bound

Let D be energy-minimal, m<M and E<=exp(c' k), with c' to be chosen small. Use the notation of [the exponential-diversity proof](gonality-two-gap-exponential-agent10.md): H_1={D>=2}, H_r={D>=r}, r=floor(3k/4), A the bad centers, G' the good-center graph with blocked edges removed, and Z the union of its components of size <=N/k. That proof established |A|=O(E), |H_1|<=E, |H_r|=O(E/k), and |Z|<=E/10 on this scale for a sufficiently small c'. Each zero v has a legal complement B_v with |B_v|<=2m/(2k+1), and |B_v|+|H_r|<=N/k for large k. Every activated good-center component lies in B_v union H_r.

Delete from F all zeros adjacent in G or the Johnson graph J to H_1, and all zeros adjacent in G to A union Z. Call the resulting family F'. Both G and J have degree O(k^2), so
\[
|F\setminus F'|=O(k^2 E).
\tag{4}
\]
For every v in F', every facet of every complementary pair containing v has D<=1: all other facets of its own half are J-neighbors, all opposite facets are G-neighbors. Also every disjoint neighbor center of v is good and outside Z.

We claim F' obeys the belt condition of Section 2. For a strongly mixed pair C,C^c for F', take B_v containing one of its zero facets. All F' facets of the two halves belong to B_v; the entire pair consists of ordinary-light facets as just observed, and activates. If a belt zero w in F' exists, it joins B_v because it is disjoint from some active facet. With a suitable facet p of C (or C^c), it then activates an adjacent halfset C'=p union w, whose complementary pair likewise consists entirely of ordinary-light facets. Take the common center u=(C union C')^c, swapping orientations as needed. This is disjoint from w, so u is good and outside Z. Two active usable pairs at u activate its entire G' component by the majority clique lemma. But this component has size at most |B_v|+|H_r|<=N/k, forcing u in Z, contradiction.

Apply (1) to F'. As f=|F| satisfies f-alpha>=E+1, (4) gives |F'|>=alpha-O(k^2 E). Hence |F'_non|=O(k^2 E). Its isolated members I form an intersecting family with
\[
|I|\ge\alpha-O(k^2 E),\qquad |F\setminus I|=O(k^2 E).
\tag{5}
\]
If E=0, this already contradicts f>alpha. For E>0, apply Das--Tran, *Removal and stability for Erdős--Ko--Rado*, [arXiv:1412.7885v3](https://arxiv.org/abs/1412.7885), Theorem 1.2 with one star, zero disjoint-pair parameter, and size deficit parameter 1-|I|/alpha=O(k^2 E/N). This satisfies the required smallness because k^3 E/N tends to zero exponentially. The theorem gives a full star S with |I symmetric-difference S|=O(k^3 E), as its error factor is O(k/(n-2k))=O(k). By (5), |F\S|=O(k^3 E).

Let c be the absolute constant of the earlier exponential-diversity theorem. Choose c'<c, small enough for all the preceding estimates. Then E<=exp(c' k) implies |F\S|<=exp(c k) for sufficiently large k, excluded by that theorem. This proves Theorem B. Importantly, the cyclic lemma makes the global argument work without assuming F is initially near a star.

## 4. Trace-junta obstructions

Take a marked set S of t points, 1<=t<k; a t-junta of k-sets is a family F0 determined only by the trace A intersect S. Write R=[2k+2]\S, and for I subset S let O_I consist of the k-sets having trace I. Its size, as a fraction of N, is
\[
p_I={(k)_{|I|}(k+2)_{t-|I|}\over(2k+2)_t}
=2^{-t}(1+O(t^2/k))
\tag{6}
\]
uniformly for t=O(log k), by expanding the falling factorials. In particular the minimum and maximum orbit sizes are asymptotic to N/2^t.

First suppose the divisor D itself is invariant under permutations of R and has degree m<M. Its zero family is a junta, and max_v D(v)<=m/min_I |O_I|=O(2^t)=o(k) if t<=(1-epsilon)log_2 k. Any legal firing set U satisfies |cut(U)|<=sum_{w in U}D(w)<=max D *|U|. The spectral cut bound |cut(U)|>=(2k+1)|U|(1-|U|/N) implies |U|>N/2 for all sufficiently large k. Its complementary set B then has |cut(B)|<=m and |B|<=2m/(2k+1)<=N/k. By Section 1 every zero component has size <=N/k, even though we have not assumed energy-minimality.

Consider two traces I,J of zeros, disjoint, with at most one marked point outside I union J. In the unmarked coordinates, their sizes a=k-|I|, b=k-|J| have slack |R|-a-b=2-|S\(I union J)|>=1. The bipartite disjointness graph on the two full orbits is connected: any two a-subsets at Johnson distance one have a common b-subset disjoint from both, since the slack is at least one; Johnson connectivity joins every a-set, and each b-set has an a-neighbor. The argument works as well if I=J=empty (the only possible coincident trace). Thus the zero component includes an entire orbit of size asymptotic to N/2^t, which is much larger than N/k, contradiction.

Let P be the family of zero traces. No complementary pair of traces belongs to P, so |P|<=2^{t-1}. If |P|<=2^{t-1}-1, (6) gives
\[
|F|/N\le 1/2-2^{-t}+O(t^2/k)<\alpha/N
\]
for large k, since 2^t t^2/k tends to zero and alpha/N=1/2-1/[2(k+1)]. Otherwise P contains exactly one trace from each complementary pair. It is an upset: if I belongs to P and I+x does not, then its complement belongs to P and is disjoint from I leaving one marked point, forbidden. A self-dual upset is intersecting, as disjoint traces I,J would give I^c in P by upward closure. Hence F is intersecting, again |F|<=alpha. Both cases contradict m<M. The t=0 invariant divisor is constant; a degree below M forces it to be identically zero, of rank zero. This proves the exact-symmetry assertion.

For the robust assertion, now assume D is energy-minimal with m<M, and |F symmetric-difference F0|<=delta=N/(2^t k^4), where F0 is a t-junta. Every zero component has size <=N/k. If F0 includes full orbits of two disjoint traces with slack >=1 as above, delete the at most delta missing zero vertices from their bipartite disjointness graph. The original a-orbit Johnson graph has degree O(k^2) and spectral gap |R|=Theta(k). Retain only Johnson edges between remaining a-sets having at least one remaining common b-neighbor. A removed a-vertex spoils O(k^2) edges. A removed b-vertex spoils at most the number of unordered pairs of its a-neighbors, O(k^4), since its unmarked complement has size a+1 or a+2. Thus at most O(k^4 delta)=O(N/2^t) Johnson edges were lost. If all resulting components have size <=half the a-orbit, summing spectral cut lower bounds over components (including missing a-vertices as singleton components) would give Omega(k N/2^t) lost incidences, impossible. A component of size >half the a-orbit yields a zero component in G via remaining common b-neighbors, larger than N/k for large k. Contradiction. Thus the trace family P of F0 again has at most half the masks and cannot contain any two disjoint masks covering t-1 or t points.

If fewer than half, the gap from alpha above is Omega(N/2^t), much larger than delta, impossible. If exactly half, P is a self-dual intersecting upset. We need a quantitative gap for such upsets other than dictators. Let f: {0,1}^t -> {0,1} be its indicator, and I_tot the total uniform Boolean influence. Since f has mean 1/2, the cube Fourier identity for g=2f-1 gives I_tot=sum_{A nonempty}|A| hat g(A)^2>=1. Equality forces g linear in the coordinate signs; g^2=1 then forces at most one nonzero coefficient, and monotonicity forces a positive dictator. Each influence is an integer multiple of 2^{1-t}, so a nondictator has I_tot>=1+2^{1-t}.

For j=|I|, a second-order uniform version of (6) is
\[
p_I=2^{-t}\left[1+{t-2j-(j-t/2)^2+t/4\over k}
+O(t^4/k^2)\right].
\]
This follows by taking logarithms of the falling factorials and expanding each log(1+x); t=O(log k) ensures uniform error. The symmetric-in-complement quadratic correction has uniform mean zero and contributes zero over a self-dual family. The remaining linear term has mean over f equal to -I_tot/2 by the elementary influence identity for a monotone Boolean function, I_tot=2 E[(2j-t) f]. Thus
\[
|F_0|/N=1/2-I_{\rm tot}/(2k)+O(t^4/k^2).
\]
Since 2^t t^4/k tends to zero, a nondictator satisfies alpha-|F0|>=N/(2k 2^t), much larger than delta. It cannot approximate a zero family of size >alpha. Hence F0 is a dictator, which is exactly a full star in the k-slice. If the edit bound is exp(c'' k) instead, for sufficiently small absolute c'' it is less than delta uniformly on the stated width; the full-star possibility is then excluded by the exponential-diversity theorem. For t=0 the only juntas are empty or the whole slice; the empty case contradicts |F|>alpha, and the whole-slice case is ruled out by the same robust Johnson connectivity argument with both traces empty. This completes Theorem C.

## 5. Status

The original gap-two gonality equality remains unresolved for general large excess and zero families far from all small juntas. Theorem A solves the unrestricted binary-coefficient case, Theorem B rules out all subexponential and small exponential excess irrespective of initial star diversity, and Theorem C excludes all low-width orbit-symmetric divisors and robustly forces a star for close junta approximations. The cyclic inequality (1) is a reusable extremal-set-system tool with a uniform strict margin on nonisolated members. No original-question count increment, no independent review yet. Novelty relative to Ballinas et al., arXiv:2609.00258v2 and later versions remains to be checked.

A next promising direction is a direct weighted version of the cyclic component count, charging strong-pair interactions to excess chips at unit cost rather than the O(k^2 E) exceptional deletion in (4), or a density-sensitive route forcing all remaining divisors into the low-excess/star/junta regimes.