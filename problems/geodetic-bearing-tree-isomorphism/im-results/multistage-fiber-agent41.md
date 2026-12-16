# Multistage uniform clique extensions: exact deck fibers and optimal exponential growth

Agent 41, 2026-12-06. Distinct companion to issue #4130 and [B10's single-stage inverse theorem](bearing-fiber-inverse-agent10.md), exact source blob 664077df5d03c371bb9579facd32d97bd045f9d6. No additional original conjecture count. The original Gorovoy–Zmiaikou disproof and its reviews are not modified by this result. The following theorems are at author level, submitted for independent review and external priority assessment.

## 1. Statement

For a fixed finite nonempty sequence of positive integers t=(t_1,...,t_k), start with an odd cycle C_m, m>=3, and at stage j attach t_j private vertices to *every* existing vertex, partitioning its private vertices into arbitrary cliques with the parent joined to every vertex in each clique. The private cliques have no other edges at their creation. Write N_j=product_{i<=j}(t_i+1), N_0=1 and N=N_k. The graph has mN vertices, is simple connected and geodetic. Its rooted bearing deck is the multiset of isomorphism types of the unique shortest-path trees rooted at every vertex.

For an integer b>=1, put

    B_d(b) = binom(b+d-1,d),
    f_t(b) = [x^t] product_{d>=1}(1-x^d)^(-B_d(b)),
    A_t(b) = b f_t(b).

Define b_0=1 and b_i=A_{t_{k+1-i}}(b_{i-1}) (process stages in REVERSE chronological order); let b=b_k. Then:

* The entire inverse fiber of every rooted deck arising in this family, among finite simple connected geodetic graphs, lies in the same family. All graph isomorphisms are exactly dihedral permutations of the m local decorated modules, plus internal module isomorphisms.
* There are b possible rooted decorated module types. A deck is exactly characterized by the sum of an explicit integer vector U of dimension r=sum_j (t_j-1) N_{j-1} over these modules. Differences of module vectors generate Z^r.
* If b>1, let Sigma be the covariance of U for a uniformly random module type. The largest full inverse fiber F_t(m) has the sharp asymptotic

      F_t(m) ~ b^m / [2m (2*pi*m)^(r/2) sqrt(det Sigma)]

  as odd m tends to infinity. In particular its exponential base per vertex is b^(1/N). For b=1 the fiber is one.
* Among **all** fixed sequences of exactly k>=2 stages, the unique maximizing chronological sequence is (2,...,2,6), with k-1 copies of 2. For k=1 the optimum is (8) (B10). Thus the supremum of exponential bases over all fixed finite sequences is

      exp(W(11)/7), where
      c_0=11, c_{i+1}=c_i^2(c_i+1),
      W(11)=log(11)+sum_{i>=0} 3^(-i-1) log(1+1/c_i).

  This is approximately exp(0.3467107945) and is strictly larger than sqrt(2). It is not attained by any finite stage sequence. For two stages alone, (2,6) has b=1452, N=21, so base 1452^(1/21)>sqrt(2)>22^(1/9) (the single-stage optimum). The supremum is only for this uniform-stage odd-cycle family; no universal upper bound on all geodetic graphs is asserted.

## 2. Single-stage inverse lemma, reconstructed

Let H be any connected geodetic core with at least two vertices. Every extension E_t(H) is geodetic: a path between distinct private cliques or different hubs must use the corresponding hub(s), and the geodesic in the core is unique; within a clique the edge is uniquely shortest. This also proves geodeticity at every later stage.

In the bearing tree rooted at a hub, each hub has t private leaves and its old core bearing-tree neighbors. Its tree degree is >t since its core tree degree is >=1. Every private vertex is a leaf. In the graph the high vertices (degree>t) are exactly the hubs; all others have degree equal to their part size, at most t.

Suppose a connected geodetic graph G has the same rooted deck. Root degrees give exactly m high vertices of graph degree>t (where m=|H|). For any high root its tree has exactly m positions of tree degree>t, and all must be the actual high vertices of G, because a tree edge is a graph edge. The subgraph induced by these positions in the tree is connected; hence all geodesics from a high root to other high vertices stay high. The induced high graph H' is connected geodetic and its distances and rooted deck agree with the corresponding restrictions. Each high vertex has exactly t low neighbors, by its own high-root tree. Every low vertex is a leaf with a high parent in a high-root tree, so each has at least one high neighbor. Total incidences equal the number mt of low vertices; each therefore has exactly one hub h(x). For any high root r its distance to x is d(r,h(x))+1. If an edge xy joined two low vertices with distinct hubs h,k, the path h-x-y has length two and d(h,y)=d(h,k)+1>=2. Equality forces h,k adjacent and then h-k-y is another shortest path, contradiction. Finally an induced two-edge path within the low neighbors of one hub is impossible: its endpoints would have two length-two geodesics, via that path and the hub. Thus these low neighborhoods are disjoint unions of cliques. This recovers exactly E_t(H').

Let tau be the old rooted tree type at a hub. A high root yields a type determined by tau (add t leaves at every old vertex) and recovers tau by restricting to the high positions. A low root in a size-s part yields s-1 leaf children and a unique nonleaf child h; its tree is the old tree rooted at h with t-s private leaves there, t private leaves at every other old vertex, and the specified new root with s-1 leaves. Recover the old tree by keeping h and all other vertices of tree degree>t. The root degree is s. Thus low-root types bijectively encode (tau,s), distinct from high types because root degrees are <=t rather than >t. Counts of low-root type (tau,s) are s times the number of such parts. All rooted tree types are therefore determined exactly by the old deck and the part-size histograms grouped by old type. High and low positions in the **graph** are also canonical by the same degree threshold, so graph isomorphisms are precisely old graph isomorphisms that preserve the partition assignments, extended by private clique/vertex bijections.

Iterate this inverse lemma from the final deck to recover every previous core. At the initial step the deck is that of an odd cycle; any connected graph with all root degrees two is a cycle. This proves the asserted full inverse scope, not merely a bound on a predefined subclass. There is no assumption that the earlier companion theorem is already independently verified.

## 3. Module count and exact deck statistic

All additions descend uniquely from an initial cycle vertex, and there are no edges between distinct modules except the initial cycle edges. The degree threshold identifies the previous stage at every reverse peel, so the generation structure and module decomposition are intrinsic within this fixed sequence. The initial core automorphisms are D_m (order 2m); a dihedral permutation extends to a graph isomorphism exactly when matched local modules have isomorphic rooted decoration. Conversely each such collection of local isomorphisms extends because only the core edges join modules.

To count rooted decoration types, work backwards. Suppose b colors encode all future rooted local decorations at each vertex after a particular stage. Its own color can be chosen in b ways. A new part of size d is a clique of d vertices, each carrying a color, and is classified by an unordered multiset of d colors; B_d(b) choices. The multiset of parts, of total size t, therefore has generating function product_d (1-x^d)^(-B_d(b)). The own color is independent, giving A_t(b). This argument respects the intrinsic generations and root, so no additional module equivalences or labeling factors occur. Starting with one color after the last stage proves the recurrence. Equivalently, if lambda is a partition of t with multiplicities m_d, its contribution to f_t(b) is product_d binom(B_d(b)+m_d-1,m_d).

There is one formal root-type label at stage zero. At each stage replace every old label tau by a distinct high label tau^+ and t_j distinct low labels (tau,s), 1<=s<=t_j, by section 2. There are exactly N_j possible formal labels across modules: by induction choose a module containing the predecessor and either keep it as high or assign a size-s part to it. Within any one graph some labels may be absent. These labels give actual rooted tree types independent of other module choices, with no collisions (the inverse recovery distinguishes high/low and old type). For each j, predecessor label tau, and 2<=s<=t_j let U_{j,tau,s} be the number of size-s parts attached at that stage to vertices of that old label within one module. This integer vector has r indicated coordinates. Singleton part counts are determined from the previous type multiplicities: if n_{j-1,tau} vertices have old type tau then

      M_{j,tau,1}=t_j n_{j-1,tau}-sum_{s>=2} s M_{j,tau,s},
      n_{j,tau^+}=n_{j-1,tau},  n_{j,(tau,s)}=s M_{j,tau,s},

where M=sum U for the non-singletons. These equations recover all final type counts from M, and conversely recover M by peeling the high labels and dividing each low count by s. Hence two graphs have the same deck iff their sums of U coincide.

**Full lattice, no missing residue factors.** For any stage j, feasible old label tau, and s>=2, choose a local construction with a predecessor vertex of label tau. Hold all earlier choices fixed, and at this vertex compare all singleton parts versus one size-s part with t_j-s singleton parts. Assign arbitrary valid later decorations in both constructions (all singletons suffices). The difference vector has earlier-stage coordinates zero, stage-j coordinates exactly e_{j,tau,s}, and arbitrary integral later coordinates. Reverse induction starting at the last stage subtracts already obtained later unit vectors and proves the difference lattice is all Z^r. The vector is invariant under module isomorphism, so these differences genuinely occur in the uniform module-type support.

For an exact orbit count, put Q(z)=sum_{module types u} z^{U(u)}. For a prescribed aggregate M, its full inverse fiber size is the coefficient of z^M in

      (1/(2m)) sum_{g in D_m} product_{cycles C of g} Q(z^{|C|}).

Burnside applies because assignments fixed by a cycle of g have constant module type along that cycle. Equal aggregate is invariant under these permutations. This exact formula also covers t_j=1 (no new histogram coordinate at that stage).

## 4. Sharp asymptotics

If b=1 all stages are t_j=1 and there is only one possible graph. Otherwise choose a module uniformly among its b types and let U have mean mu and covariance Sigma. The full difference lattice gives positive definite covariance (a zero variance real linear form annihilates all e_i) and aperiodicity on the torus (equality in modulus of the characteristic function requires all support phases equal, forcing each coordinate angle a multiple of 2pi).

For completeness, Fourier inversion for m independent copies on Z^r yields the uniform local central limit theorem. The centered characteristic function at theta is 1-theta^T Sigma theta/2+O(|theta|^3). On a sufficiently small fixed neighborhood its m-th power is bounded by exp(-c m |theta|^2); outside this neighborhood its uncentered modulus is bounded by rho<1 by compactness. Scale theta=u/sqrt(m); dominated convergence in L1 gives uniformly in integer M

      P(sum U=M) =
      exp(-(M-m mu)^T Sigma^(-1)(M-m mu)/(2m))
        / ((2*pi*m)^(r/2) sqrt(det Sigma)) + o(m^(-r/2)).

Uniformity follows because the phase exp(-i theta dot (M-m mu)) has modulus one. The maximum is asymptotic to the prefactor, attained asymptotically at an integer vector nearest m mu (the uniform error and positive main term guarantee actual support for sufficiently large m). The identity element contribution is b^m times this probability. Any nonidentity rotation of an odd m-cycle has at most m/3 cycles; any reflection has (m+1)/2. Their total number of fixed assignments, uniformly in M, is at most (2m-1)b^((m+1)/2), negligible. The claimed asymptotic follows.

For (t_1,t_2)=(2,6), b=11^2*12=1452 and r=1+3*5=16. The exact covariance determinant is

      det Sigma = (1/4)*(13/12)^10*(316/1771561)^3.

Indeed the first-stage bit I indicating a size-2 part is uniform; for each of its two values the root's next color is uniform among the 11 partitions of 6, and the two private vertices' colors are an independent uniformly unordered multiset of size two from those partitions. If V is the vector of counts of parts of sizes 2..6 in a uniform partition, its covariance S has determinant 316/1771561 (exact checker). The sum of an unordered uniform pair has mean 2 E V and covariance 2*(13/12) S: relative to an iid ordered pair the diagonal pair weights are doubled, and the marginal remains uniform, giving cross covariance S/12. The two private histogram blocks are (1-I) times this sum and I times this sum. Subtract their conditional means (affine in I); this is a determinant-one triangular change, leaves variance(I)=1/4, the independent hub block S, and two mutually uncorrelated private blocks (13/12)S. This proves the displayed determinant. The exact checker enumerates all 1452 vectors independently.

## 5. Optimal fixed finite sequence: analytic induction and finite arithmetic

Let a_i(b)=sum_{d|i} d B_d(b). Logarithmic differentiation of the formal generating function gives

      f_0(b)=1,   t f_t(b)=sum_{i=1}^t a_i(b) f_{t-i}(b).

In particular f_1=b, f_2=b(b+1), f_3=(5b^3+9b^2+4b)/6. Define c_0=b, c_{j+1}=A_2(c_j)=c_j^2(c_j+1) and

      W_l(b)=log(c_l)/3^l = log b+delta_l(b),
      delta_l(b)=sum_{j=0}^{l-1} 3^(-j-1) log(1+1/c_j).

The increasing limit W(b) exists, is increasing in b, and delta(b)=W(b)-log b is strictly decreasing in b, with 0<delta(b)<1/(2b). Each finite delta_l for l>=1 also decreases. These facts follow directly from the increasing map b^2(b+1), log(1+x)<x, and sum 3^(-j-1)=1/2.

**Large states (b>=10).** For every t>=3, f_t(b)<=b^t. To prove this normalize F_t=f_t/b^t. F_0=F_1=1, F_2=1+1/b<=11/10, F_3=5/6+3/(2b)+2/(3b^2)<1. Each a_i(b)/b^i decreases with b since B_d(b)/b^d=product_{j=0}^{d-1}(1+j/b)/d! and d<=i. Therefore their sum over i is at most

      K = sum_d d B_d(10)/(10^d-1)
        <= 10/9 + (100/99)*((10/9)^11-1).

The inequality treats d=1 exactly and uses 1/(1-10^(-d))<=100/99 for d>=2; the binomial-series derivative sums sum_d d B_d(10)10^(-d)=(10/9)^11. Exact rational arithmetic gives (11/10)K<=1031381059609/282429536481<4. For t>=4, induction in the normalized recurrence gives F_t<4/t<=1. Thus A_t(b)<=b^(t+1) for t>=3, and equality A_1(b)=b^2 holds for t=1.

For t=2, W_l(A_2(b))/3=W_{l+1}(b); for t!=2 and b>=10,

      W_l(A_t(b))/(t+1)
      <= W_l(b^(t+1))/(t+1)
      <= log b+delta_l(b)/(t+1)
      <= W_l(b)<W_{l+1}(b).

The same argument for W shows W(A_t(b))/(t+1)<W(b) for t!=2, equality for t=2. Consequently, starting at any large state with exactly l more reverse stages, the uniquely optimal choices are all 2; no finite continuation exceeds W(b) after normalization by its product of stage sizes.

**Small states.** Track (b,N), the count and cumulative size multiplier for the reverse sequence already chosen. Initially (1,1); any t=1 at b=1 leaves b=1 and doubles N, which is dominated (deleting such stages only increases a positive rate). Ignoring these wastes, the only reachable states with b<10 are

      (1,1), (2,3), (3,4), (5,5), (7,6), (4,6), (9,8).

Indeed A_t(1)=p(t); t=2..5 yield 2,3,5,7 and t>=6 give >=11. f_t(b) is nondecreasing in t by adjoining one singleton block of a fixed color, so t>=2 from any b>=2 gives at least A_2(2)=12. A_1 squares b; only 2->4 and 3->9 remain small. Each small state has b^2<2^N.

We prove that all ways of first crossing to b>=10, *except* choosing t=6 from (1,1), have W(c)/[N(t+1)] < log(2)/2, where c=A_t(b). Once crossed the potential inequality above preserves this upper bound.

For the six small states with b>=2 put q=b+1/2 and x=1/q. The exact six-state inequalities are

      q^2 < 2^N,  20b/19 < q,
      b x/(1-x)^(b+2) < 7,
      f_j(b)<=q^j for 0<=j<=7.

These are checked by [Lean](../sims/MultistageFiber41.lean) and [Python](../sims/verify_multistage_agent41.py); the Lean check uses the Euler recurrence with multiplicative binomial coefficients. Since

      sum_i a_i(b) x^i
        =sum_d d B_d(b) x^d/(1-x^d)
        <= b x/(1-x)^(b+2)<7,

the same normalized recurrence gives f_t(b)/q^t<7/t<1 for t>=8 by induction. For any crossing c>=10,

      exp(W(c)) < c exp(1/(2c)) <= c*(20/19)
                  = b f_t(b)*(20/19) < q^(t+1).

Here exp(u)<=1/(1-u) for 0<=u<1 by the power series. The six-state claim follows without further enumeration.

For b=1, 6<=t<=71, c=p(t)>=10 and t!=6, the exact integer test c^3 < (c-1)2^(t+1) holds (65 transitions; see kernel certificate initialTransitions). This implies exp(2W(c)) < c^2 exp(1/c) <= c^3/(c-1) <2^(t+1). For t>=72 use the partition generating function at x=exp(-a): log p(t)<=at+sum_{j>=1}1/[j(exp(aj)-1)]<=at+2/a, since sum 1/j^2<=2 and exp(y)-1>=y. Taking a=sqrt(2/t) gives log p(t)<=2sqrt(2t)<=t/3 for t>=72. Thus W(p(t))<t/3+1/20<(t+1)log2/2 (log2>2/3). This handles every first crossing.

The exceptional crossing is t=6, b=11, N=7. With one further t=2 the count is 1452, N=21, and 1452^2=2108304>2^21=2097152. Hence for every stage count k>=2 the reverse sequence (6,2,...,2) beats the universal sqrt(2) bound on every other first crossing and every unfinished small state. A wasted initial t=1 cannot compete: it halves the rate of its shortened sequence, whose potential is bounded above by max(log2/2,W(11)/7)<1/2 (log11<3 and delta<1/22). The large-state strict finite-stage inequality makes every subsequent reverse t=2 uniquely optimal. Taking k to infinity proves the supremum, not attained by a finite sequence because W_l<W. For k=1 B10's exact optimum t=8 is independently corroborated: p(t)^9<22^(t+1) for 1<=t<=71, t!=8 (Lean); t>=72 gives log p(t)/(t+1)<1/3<log22/9 from the same analytic bound and e<11/4. This finishes the scoped optimization theorem.

## 6. Reproduction, status and remaining questions

* [Exact standard-library Python](../sims/verify_multistage_agent41.py): 1,385 redundant extended finite crossing inequalities through t=199, 63 direct partition counts, exact covariance determinant, and every one of 1,728 literal two-stage (2,2) constructions over C_3 (27 vertices each), checking unique BFS predecessors and actual rooted tree codes. Observed 176 deck vectors, 364 dihedral orbits, maximum fiber 5. This graph check is corroboration, not the general proof.
* [Lean 4.36.0-rc2, import Std](../sims/MultistageFiber41.lean): ten declarations check all finite arithmetic obligations in the sharper proof, including six small-state geometric bounds, initial transitions through 71, single-stage optimum, recurrence counts, strict improvement and induction constants. Local kernel exit 0, axioms none or propext only; no native_decide or sorry. The analytic generating-function identities, inverse graph theorem and Fourier argument are not formalized.

Open: independent mathematical review and current literature comparison for these companion results; improve the exponential base using nonuniform attachments, non-cycle cores or other geodetic graph constructions; investigate whether arbitrary geodetic rooted-deck fibers have a universal exponential rate. The present supremum concerns fixed finite uniform stages with m tending through odd integers; it does not license letting the number of stages vary with m inside the local-limit error term, nor does it provide an all-graph upper bound.
