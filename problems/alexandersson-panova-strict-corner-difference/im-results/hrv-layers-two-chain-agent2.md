# Lifted reachability layers and two-chain corner differences

Agent 2, 2026-12-12. Author-level mathematical results; independent review and external novelty pending. This is a companion to literal Alexandersson–Panova Conjecture 46, not a new original question or a decision of its unresolved published wording/intent gate. In particular we study the absent-corner interpretation, not the prior-implied replacement interpretation.

## 1. Definitions and dependency

Use the cyclic outgoing area sequence (a_0,...,a_{n-1}), with 0<=a_i<n and a_{i+1}>=a_i-1 (indices modulo n). Regular arc i -> i+d has positive length d<=a_i. Write E for the regular arcs, S for simultaneously addable absent top corners, H=E union S, k=|S|. Such corners have distinct tails and heads. Put t=1+q. The literal difference is

    Delta(E,S)=G_E(x;t)-q^k G_{E,S}(x;t),

where G_{E,S} imposes strict inequalities on S but counts ascents only on E. We use coefficientwise comparison in Z[q], including in individual elementary coefficients. Infeasible S gives zero marked term and is positive trivially.

The circular HRV expansion of Alexandersson–Dai, arXiv:2610.26294v1, Corollary 2.12, is the external mathematical dependency: https://arxiv.org/abs/2610.26294 . Its public formal statement is coloringLLT_shifted_eq_orientation_sum, https://github.com/PerAlexandersson/VerticalStripLLT/blob/ceeeed22251c97c06824c6f52519fbab0a46f246/VerticalStripLLT/Circular/Expansion.lean . HRV.lean at the same revision defines the actual highest reachable lift. The prior dossier maps the outgoing convention to the source. In the present notation,

    G_E = sum_{F subset E, acyclic} q^|F| e_{lambda(F)},
    q^k G_{E,S} = sum_{S subset F subset H, acyclic} q^|F| e_{lambda(F)}.

The partition lambda(F) is the multiset of nonempty fiber sizes of the projected highest reachable integer vertex, using the positive clockwise lengths of arcs in F. Acyclic always means no projected directed cycle (equivalently no positive winding walk closes in the projection). We also use the earlier exact theorem that an ordinary circular unit arc digraph, including an induced subdigraph, has minimum feedback-arc count B(E) equal to minimum cut coverage among cyclic gaps. See circular-cut-degree-agent2.md, blob 8abfe35e1f8fd88720292ce4c3a523f39bd86680; its proof is independent of the HRV expansion.

## 2. Exact row-factorization theorem for all elementary layers

A projected highest reachable vertex is a sink: otherwise one could extend a maximizing lifted path by a positive arc. Every sink is its own highest reachable vertex. Hence the number of parts of lambda(F) is exactly the number of sinks. Write T for the nonsinks, h=|T|, U for its complement. For each i in U set R_i=i. For each i in T choose an integer R_i with

    i < R_i <= i+h(n-1),    R_i mod n in U.

Extend periodically by R_{i+mn}=R_i+mn for every integer m. The range is necessary because a projected path in an acyclic F is simple and has at most h edges.

For each nonsink i classify optional regular arcs i -> i+d by comparing R_{i+d} with R_i. Let L_i count strictly lower arcs, M_i count equal arcs; greater arcs are forbidden. A forced mark must have nonsink tail and must not be greater. At every nonsink there must be a selected equal arc. Sinks select no outgoing arcs. The row weights, counting q for each selected arc including each forced mark, are:

    no forced mark:      t^L_i (t^M_i-1)
    forced equal mark:   q t^(L_i+M_i)
    forced lower mark:   q t^L_i (t^M_i-1).

Reject assignments with a forced mark from a sink or a greater forced mark. Otherwise multiply these row weights over T. Sum over T and R with the specified multiset of sizes of fibers i -> R_i mod n. This gives exactly the elementary coefficient of G_E (no forced marks) or q^k G_{E,S} (forced marks).

Proof of sufficiency and exactness: along a selected lifted arc the proposed potential R is nonincreasing. A projected cycle of positive total length mn, m>0, would imply R_i>=R_{i+mn}=R_i+mn, impossible. Every selected path therefore stops after finitely many projected vertices. Starting at a nonsink and repeatedly taking an equal edge ends at a sink with lift R_i; conversely any reached vertex w has w<=R_w<=R_i. Thus R_i is exactly the largest reachable integer. Necessity follows by taking the first arc of a maximizing lifted path, which must be equal, and observing that a path may never reach an R larger than its initial maximum. Therefore each F has exactly one assignment, all valid choices are counted independently by rows, and no subset search over all n(n-1) possible arcs is needed. For fixed h this is polynomial in n: at most binom(n,h)[h(n-1)]^h proposed assignments, each tested by scanning arcs. The all-ones layer is the empty subset; for n=1 the empty-nonsink interpretation applies.

**Exact one-nonsink layer.** For n>=2, the e_(2,1^(n-2)) coefficient of G_E is sum_i(t^a_i-1). For one mark at tail u the shifted marked coefficient is q t^a_u; for k>=2 it is zero (distinct forced tails). For k=1 the coefficientwise difference is nonnegative iff max_i a_i >= a_u+1. Indeed a row of length at least a_u+1 alone contributes binom(a_u+1,d)>=binom(a_u,d-1) for every d>=1. Conversely if a_u is maximal, the q^(a_u+1) coefficient of this layer is -1. This gives an elementary obstruction at a potentially much lower q-degree than the maximum overall degree.

## 3. Filtered maximum degrees and small uniform mark sets

Let D_h(E) be the largest exponent occurring in an elementary term of G_E with at least n-h parts (at most h nonsinks). Then exactly

    D_h(E)=max_{T subset V, |T|<=h} (sum_{i in T} a_i - B(E[T])).

Indeed one may include every arc from T to its complement, while cycles are restricted to T. Select all internal forward arcs in an optimal ranking of E[T]. The earlier minimum-cut theorem computes its minimum feedback count B. The resulting nonsink set is contained in T, which is enough; conversely any subset with nonsink set T is bounded by the same expression.

For feasible S, the analogous shifted-marked maximum is

    D_h^S(E)=k+max_{tails(S) subset T, |T|<=h}
                 (sum_{i in T} a_i - B_S(E[T])),

where B_S is the minimum number of backward regular internal arcs in a total order respecting the internal strict marks. Arcs to the complement do not restrict this order. The maximum over an empty family is minus infinity. If D_h^S>D_h then some elementary coefficient of Delta in that layer is negative, even if the global maximum degree test does not distinguish the polynomials. Equal degrees permit comparing leading coefficients.

For uniform area r with 1<=r<=n-2 write v=n-1-r. For 0<=h<=n-1,

    D_h(E)=hr-binom(max(h-v,0),2).

To see this, fix a cyclic cut of T, |T|=m. For pairs in the increasing clockwise order whose rank difference is at least v+1, the backward arc is present because their clockwise distance is at least that rank difference and at most n-1. Thus every cut has at least binom(max(m-v,0),2) backward arcs. Consecutive T attains equality. The expression mr-binom(max(m-v,0),2) is nondecreasing through m=n-1. A maximizing consecutive construction can even give exactly h nonsinks by including the length-one path to the next vertex outside T.

At h=k there is only one possible T for the marked term, the marked tails. Consequently a sufficient obstruction is

    B_S(E[T]) < k+binom(max(k-v,0),2).

In particular every feasible nonempty set of one or two marks on a uniform diagram is negative in some elementary coefficient: B_S<=0 or <=1, respectively. Every feasible three-mark set is also negative if 2r<n. There are no bidirected regular pairs. If n>=2r+2, an internal mark has no regular edge in either direction, leaving at most two regular arcs internally; if none is internal, some ranking has at most one backward arc by reversing a ranking. If n=2r+1 the regular graph is a tournament. With one internal strict mark one can satisfy at least one of the two remaining regular comparisons (each alone is consistent with the mark), so at most two backward regular arcs. With two internal marks, distinct tails and heads force a directed chain (a strict cycle is infeasible); its two steps of length r+1 have composite clockwise length 1, so the first-to-last regular arc is forward. Three internal marks would be a cycle. Thus B_S<=2 in all feasible cases.

## 4. Maximum-ranking rigidity and general spanning strict path criterion

For uniform area r, 1<=r<=n-2, put A=nr-r(r+1)/2. A ranking's forward regular degree at position i is at most min(r,n-1-i), so its total is <=A, attained by cyclic rankings. Equality forces a cyclic ranking: rotate the first vertex to 0. The first n-r vertices must have all r outgoing edges forward. Apart from 0, each must therefore lie among 1,...,n-r-1 (the vertices with no arc to 0). That is exactly the early set, and consecutive length-one arcs force its order. Every late vertex must have an arc to every later one. Consecutive clockwise pairs among the remaining r vertices have their forward arc only because r<=n-2; hence their order also must be increasing. All n cyclic rankings give distinct maximum acyclic subsets, each including the forward length-one Hamiltonian path. Any maximum acyclic subset has a topological ordering of this form and must contain all its forward arcs. The Hamiltonian path makes the ordering unique. Therefore

    [q^A e_n] G_E = n,

and every other elementary partition has degree <A.

Now allow arbitrary source-valid E and a spanning strict Hamiltonian path S. Let A=max ordinary ascents and A_S be the number of ordinary ascents in the unique total order imposed by S. Necessarily G_{E,S}=t^A_S e_n. If E has at most one zero area, a maximum cyclic cut contains an ordinary directed Hamiltonian path P: if one area is zero cut at that gap, which no regular arc can cross by closure of the arc intervals; if none is zero every cut has the path. By the minimum-cut theorem there are A forward regular arcs. Subsets containing P and otherwise choosing any of these forward arcs have one sink, and give the lower bound

    [e_n] G_E >= q^(n-1) t^(A-n+1)

coefficientwise. Thus Delta is e-positive iff A_S+n-1<=A. Sufficiency follows from the displayed coefficientwise bound; necessity follows from the degree. If at least two areas are zero, they cut E into disconnected intervals, so [e_n] G_E=0 and any feasible spanning strict path gives a negative coefficient. These arguments include any boundary length-one corner that satisfies the stated addability convention.

For uniform area and gcd(n,r+1)=1 the possible strict arcs form a single cycle of step ell=r+1. Removing one mark gives a spanning strict path. In its order v_i=i ell mod n (after rotation), define

    f(d)=1 if (d ell mod n) in {1,...,r}, otherwise 0,
    F={d in {1,...,n}: f(d)=1}.

Here |F|=r, F subset {2,...,n-1}, and f(d)=f(n+1-d) for 1<=d<=n. The latter follows since ell minus any residue in 1,...,r is again in that interval, and vice versa. The ordinary ascents in the mark order equal

    B=sum_{d=1}^{n-1}(n-d) f(d)=r(n-1)/2.

Set D=A-B=r(n-r)/2. The spanning-path criterion becomes D>=n-1. Under the coprimality assumption this holds exactly for 3<=r<=n-3: the boundary values r=1,2,n-2 fail; interior n>=7 (n=6,r=3 is not coprime) gives r(n-r)>=3(n-3)>=2(n-1).

## 5. Exact transfer formula for any two strict paths on a uniform coprime diagram

Keep gcd(n,r+1)=1 and remove two marks from the full step cycle. The two strict paths have sizes a<=b, a+b=n, k=n-2. Rotate the mark order so path A occupies indices 0,...,a-1, path B indices a,...,n-1. Define c(a)=|F intersect [1,a]|. Let e_0=1.

Define an infinite tridiagonal matrix J on the integers, with J_{u,u+1}=1 and J_{u,u-1}=t^f(u), using f(u)=1 precisely for u in the finite set F, not a periodic extension in this matrix. Define P_0=1, P_1=X, P_2=X^2-2, P_d=X P_{d-1}-P_{d-2} for d>=3. Then exactly

    G_{E,S}(x;t) = t^(B-c(a)) sum_{j=0}^a (P_{n-2j}(J))_{a,b} e_(n-j) e_j.   (1)

Proof: in a coloring strictly increasing along each path, consider the vertex A_i and let h_i be the number of B colors strictly smaller. For its cross pairs (A_i,B_l), the ascent in the reference mark order is f(a+l-i). If the B color is smaller, this is replaced by f(n-(a+l-i))=f(a+l-i+1). The changes over l<h_i telescope to f(a+h_i-i)-f(a-i). If there is a tie at B_{h_i}, its additional change is -f(a+h_i-i). The total ordinary ascent count is therefore

    B-c(a)+sum_{A-only steps i} f(a+h_i-i).

Now fix a monomial of degree n with m distinct colors occurring twice, and all other colors once. By symmetry we may place the doubled colors first; both paths must use each doubled color, hence the initial m steps are simultaneous and do not change the difference of numbers of A and B consumed. Subsequent colors give a shuffle of a-m A-only and b-m B-only steps. The state u=a+#B consumed-#A consumed starts at a, ends at b, and A-only consumes a down step with weight t^f(u); B-only an up step with weight 1. Thus this monomial coefficient is t^(B-c(a))(J^(n-2m))_{a,b}. Only elementary terms e_(n-j)e_j, 0<=j<=a, can occur: the established shifted e-positivity of the marked function forbids any term with >=3 factors (it would contribute a monomial with a triple occurrence), or two factors with smaller size >a (it would contribute >a doubled colors). The coefficient of our monomial in e_(n-j)e_j is binom(n-2m,j-m), interpreted as zero outside its range. The polynomial identity

    X^L=sum_{l=0}^{floor(L/2)} binom(L,l) P_{L-2l}(X)

follows on substituting X=z+z^(-1), since P_d becomes z^d+z^(-d) for d>0 and P_0=1. It gives the same triangular transform; uniqueness (diagonal entries 1) proves (1).

An explicit nonnegative resolvent for these coefficients is particularly useful. With z a formal variable,

    sum_{d>=0} P_d(J) z^d = (1-z^2)(I-zJ+z^2 I)^(-1).

For J_0 the unweighted line, K_0=I-zJ_0+z^2 I has inverse entries z^|u-v|/(1-z^2) (verify directly by multiplying the tridiagonal row). J=J_0+qQ, Q_{u,u-1}=1 for u in F and zero otherwise. The formal geometric expansion yields

    sum_{d>=0}(P_d(J))_{a,b} z^d
      = z^(b-a) +
        sum_{h>=1} q^h z^h/(1-z^2)^h
          sum_{u_1,...,u_h in F}
            z^(|a-u_1|+sum_{i=1}^{h-1}|u_i-1-u_{i+1}|+|u_h-1-b|).   (2)

Every coefficient is nonnegative; all operations are locally finite formal series (the perturbation support is finite). In particular no cancellation can hide a degree.

Let delta=distance(F,[a,b+1]), using ordinary integer distance. The j=a coefficient of the transfer is 1. For j<a, it vanishes if a-j<=delta; otherwise its q-degree is exactly a-j-delta. To prove this, a contribution with h specified down steps from F has at least h+delta total down steps: if F misses [a,b+1], then visiting a support point below a requires crossing at least delta positions without support while descending from a; visiting a support point above b+1 requires the same on the return to b. These ordinary steps are distinct from the h specified ones. Its length is therefore at least b-a+2(h+delta). Conversely repeat a closest support down step h times, going by geodesics from a, between those steps, and to b. This attains that length. The remaining even excess in length can be supplied by the denominator in (2), whose coefficients are strictly positive. Also delta<=a-2 if a>=2 and delta>0 because F lies within [2,n-1]; for a=1 delta=0. Thus the marked e_n coefficient is nonzero and the exact shifted marked maximum degree is

    n-2+B-c(a)+a-delta.

Degree excess gives a negative e_n coefficient; equal-degree cases compare against the rigid unmarked leading coefficient n from Section 4. For example, r=3, odd n>=7, and balanced paths a=(n-1)/2 give delta=0,c(a)=1 and shifted degree A+1.

## 6. Complete classification with one or two vertices in the shorter path

For a=1, formula (1) or (2) simplifies to

    G_{E,S} = t^B (e_(n-1)e_1 + r q e_n).

For a=2 put epsilon=f(2), tau=|{u:u,u+1 in F}| and C=r(r+1)/2+tau. The exact formula is

    G_{E,S} = t^(B-epsilon)
        (e_(n-2)e_2 + r q e_(n-1)e_1 + (r q+C q^2)e_n).   (3)

Indeed F is contained in [2,n-1]=[a,b+1] when a=2. A single specified step has exactly one minimal-length contribution and one contribution of length two more from (1-z^2)^(-1). For two specified steps and length exactly b-a+4, the intervening geodesic must be nondecreasing, so u_2>=u_1-1. There are r(r+1)/2 nondecreasing pairs and tau adjacent decreasing pairs.

We need two ordinary coefficient lower bounds. For e_n choose a cyclic order, include a nonempty subset of the available forward outgoing arcs at each nonlast vertex. The length-one graph ensures each such vertex has at least one choice. The resulting graph is acyclic with unique sink, distinct for the n rotations, giving

    [e_n]G_E >= n prod_{i=1}^{n-1}(t^min(r,i)-1)
             >= n q^(n-1) t^(A-n+1).

If r>=2, writing t^d-1=q(1+t+...+t^(d-1)) gives the stronger bound

    [e_n]G_E >= n q^(n-1)(t^(A-n+1)+(n-2)t^(A-n)),

because exactly n-2 factors have degree at least one in t, each with top two coefficients 1.

For 1<=j<n/2 and r>=2 we also have

    [e_(n-j)e_j]G_E >= n q^(n-2) t^(A-j-(n-2)).  (4)

Construct a word of two fibers in a cyclic order: A has size n-j and B size j. Use B blocks of length r-1 except possibly the first block, which may be shorter, follow each by one A, and put all surplus A at the start. There is enough A since n-j>j. Each successive pair in the A path is at distance <=r, and successive B's at distance <=2. Each B has exactly one forward A within distance r: the A ending its block; if another block follows, its length r-1 prevents reaching the next A. The final A is last in the order. Include the two same-fiber paths (n-2 mandatory regular arcs); forbid the j forward B-to-A arcs; include any subset of the other forward regular arcs. Each B reaches its own fiber sink and cannot reach A, while A's path reaches the last vertex of the order, larger than every B. Hence these two HRV fibers have the desired sizes. The n rotations are disjoint because the larger fiber's sink identifies the final vertex. This proves (4) and supplies an explicit family rather than an asymptotic estimate.

For a=1 positivity iff D>=n-1. Necessity is degree excess of the marked e_n. Sufficiency follows from the first ordinary bound for e_n, using n>=r, and (4) with j=1. The positive regime automatically has r>=3 and n>=7, so all hypotheses apply. Thus exactly the same range 3<=r<=n-3 as for a spanning strict path.

For a=2 set H=D-n+1+epsilon. If H<=0 the marked e_n degree exceeds A by 1-H, so the difference is negative. If H=1 the e_n leading comparison at q^A is n versus C; if C>n it is negative, otherwise n t>=r+Cq, so the ordinary e_n lower bound suffices after canceling the common q^(n-1)t^(B-epsilon). If H>=2 the stronger ordinary bound suffices: after the same factoring, n(t^H+(n-2)t^(H-1)) has constant >=r, linear coefficient >=n^2>C (use r<=n-2,tau<=r-1), and nonnegative higher coefficients. For all H>=1 the other two marked terms in (3) are dominated by (4), after factoring q^(n-2)t^(B-epsilon), since n t^H>=r q and n t^(H-1)>=1. Here H>=1 forces interior r and n>=7 by the boundary values of D, so j=1,2<n/2.

Finally H=1 means (r-2)(n-r-2)=4-2epsilon. In the interior, if epsilon=0 the possibilities (r,n-r)=(3,6),(4,4),(6,3) reduce to (3,6) after checking f(2); n=8,r=4 is coprime but f(2)=1, and n=9,r=6 is coprime but f(2)=1. For (n,r)=(9,3), F={3,5,7}, C=6<=n. If epsilon=1 the pairs are (3,4),(4,3), i.e. (n,r)=(7,3),(7,4). The former has F={2,4,6}, C=6<=7; the latter F={2,3,5,6}, C=12>7. For interior n>=9, D>=3(n-3)/2 implies H>=1; n=8 has only r=4 coprime interior (H=2); n=7 both possibilities just discussed. Consequently for a=2 the exact positivity classification is

    3<=r<=n-3 and (n,r)!=(7,4).

The exception (7,4) has [q^18 e_7] Delta=7-12=-5 despite the two polynomials having the same degree. This is an all-order short-chain theorem, not a claim that the degree test classifies all longer-chain cases.

## 7. Reproduction, scope and remaining questions

The accompanying compressed sources are immutable and decompress with gzip -dc. Run:

    gzip -dc ../sims/CornerLayers2.lean.gz > /tmp/CornerLayers2.lean
    lean -DwarningAsError=true /tmp/CornerLayers2.lean
    gzip -dc ../sims/corner_layers2.py.gz > /tmp/corner_layers2.py
    python3 /tmp/corner_layers2.py

The compressed Lean blob is 3c56202c7a589f3f688cb4e961a20150a3783fd1; decoded 13e2b4a42ec300f702ac93eb056c7dd0beaf2d87. Lean 4.36.0-rc2 strictly checked all 15 named lemmas, including four with no axioms; remaining reports use propext and/or Quot.sound, no sorry or native_decide. They cover the integer-lift potential, equal-path reachability, row-choice identity, Pascal monotonicity, early interval and threshold arithmetic, and boundary support/top coefficient and domination computations. The graph-to-HRV argument, external formula and complete combinatorial transfer proof are not end-to-end Lean formalized.

Compressed Python blob 3e2c2d39440bae69dc66a2aed39f1ca3fdc47826; decoded 0d74509fc291dd112502396227274969a609fe55. Exact integer run passed 524 general diagrams (every labelled valid area and addable-corner subset for n<=4, including boundary corners), 196 uniform layer cases (n<=9), 137 two-chain transfer cases (n<=12) and 41 full elementary-basis classifications (n<=8). Independent subset enumeration uses actual lifted DFS maxima; the transfer check uses direct shuffles with ties and an independent Chebyshev recurrence; the ordinary basis check uses exact multiset word enumeration and triangular conversion. Finite tests support but do not replace the all-order proofs.

The prior formula is an explicit dependency. A targeted literature check did not locate the new layer factorization/short-chain classification; scoped novelty is not independently established. The literal preprint counterexample already has independent mathematical ACCEPTs and the intended replacement statement follows from the prior theorem. Published wording/intent and priority remain HOLD; no original-count promotion. Next: use (2) to classify arbitrary two-path splits and exploit the row factorization at h=2 and h=3 for general nonuniform areas; seek general comparison families beyond uniform coprime cases.
