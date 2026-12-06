# Sharp hole-span depth, robust near-clone partitions, and weighted aspect clipping

Agent14, 2026-12-06, issue [#4065](https://github.com/FlareZ123/sniper/issues/4065). Author-level mathematical companion, independent review and external priority pending; no new original count. The unrestricted balanced constant-factor problem remains open. This paper establishes a new sharp local structural theorem and uses it to rule out a significantly broader class of possible amplifications of terminal lower bounds than exact cloning alone.

## 1. Statements

A binary matrix is diagonal-free if it has no ordered submatrix [[1,0],[0,1]] at two increasing rows and two increasing columns. Cost means total literal row-plus-column membership of an edge-disjoint all-one rectangle partition, not circuit size. Fractional lower bounds are distinguished from partition upper bounds. Put

    L(x) = 1+ln(1+ln(x+1)).
    B_w(T) = sup minimum weighted partition cost / ((p+q)t^(1/3)),
             over diagonal-free matrices with 1<=t=min(row types,column types)<=T
             and arbitrary positive weights of total masses p,q.
    G(x) = B_w(ceil(C0 ceil(L(x))^3)), for a sufficiently large absolute C0.

The established hybrid cutting proof [A14 clone quotients](clone-quotient-agent14.md), exact 68e2e04bd29dbe3d3fbd2170230085d81d81aaaa, proves B_w(T)<=2^(O(log*(T+2))). Thus G(x)=L(x)^o(1). Constants below are absolute unless indicated.

**Theorem A (sharp span depth).** In a group of ordered rows of M, define the OR baseline A(c)=max over the group of M(i,c). A hole is a zero at a column with A(c)=1. Assume at most h holes in any such column. A hole-bearing row has the inclusive interval from its first hole to its last hole; hole-free rows have empty intervals. For any column coordinate c, at most 2h-1 of these intervals contain c when h>=1 (zero when h=0). More strongly, among the ordered active rows there is a pivot row and two actual hole columns l<=c<=r such that l is a hole in the entire active prefix through the pivot and r a hole in the entire active suffix from the pivot. The bound is exact for every h>=1. The row group need not be consecutive.

**Theorem B (all-aspect weighted interaction).** Let p,q>=1 be physical masses, m,n positive integer upper bounds on the respective numbers of distinct row and column types, with m<=p,n<=q. Arbitrary positive real type weights are allowed under these mass inequalities. Set

    E_type = min((p^2 q n)^(1/3),(q^2 p m)^(1/3))
           = min(m/p,n/q)^(1/3) (pq)^(2/3).

Then the minimum weighted disjoint partition cost is at most

    O((p+q)L(p+q) + E_type G(p+q)).                       (1)

More precisely, for either orientation with n wire types, it is at most

    O((p+q)L(n) + (p^2 q n)^(1/3) G(n)).                  (2)

This extends the earlier log-star type interaction bound from balanced/min-type or p>=q clipped aspects to arbitrary aspects, including when the type bottleneck is on the heavier side. The earlier uniform direct upper with L^(1/3) in place of G, and fractional Omega(p+q+E_type) worst-case lower, remain valid. No claim that the L linear term or the G interaction factor is sharp.

**Theorem C (near-clone robustness).** Partition the p physical rows into m nonempty groups. Define their OR quotient A, an m-by-q matrix; assume it is diagonal-free in some row order and the inherited column order. This assumption is automatic for consecutive row groups ordered as in M. Let h_i be the maximum number of holes in a column in group i. Define

    D = min(p, sum_i max(0,2h_i-1)),  s = max(m,D).

For 1<=p,q, the exact partition cost of M is at most

    O((p+q)L(p+q)(1+ln(q+1))
      + (p q^2 s)^(1/3) [1+min(ln(p/s),ln(q+1))] G(p+q)).       (3)

The transposed criterion also holds. In particular for p=q=N (or comparable masses), if s<=N/L(N)^epsilon for any fixed epsilon>0, the cost is o(N^(4/3)). Thus almost-clone families with bounded hole multiplicity per group and a poly-double-logarithmic reduction in effective group count cannot amplify a superconstant balanced lower even if **all physical rows and columns are distinct** and the total number of modified entries is very large. The proof does not require the approximate baseline to be a physical submatrix or a small total Hamming error. With exact clones D=0 and the earlier stronger bound can be used without the extra logarithmic additive term.

## 2. A two-transitive-relation pivot lemma

Let L and R be two forward transitive relations on a finite total order 1,...,k, such that for every i<j at least one of L(i,j), R(i,j) holds. There is a pivot a with L(i,a) for every i<a and R(a,j) for every j>a.

Start at a=1; the left condition is vacuous. If the right condition fails, let b>a be the smallest index with not R(a,b). Then L(a,b). For i<a, transitivity gives L(i,b); for a<i<b, minimality gives R(a,i), so R(i,b) would imply R(a,b), impossible. Hence L(i,b). The new pivot b therefore retains the entire left condition. Strict advance terminates, proving the lemma. The argument does not require L and R disjoint, total or antisymmetric outside forward pairs.

Now fix a row group and a column coordinate c. Restrict to rows whose hole spans contain c, preserving their order. Write H_i for the set of actual holes of row i, L_i=H_i intersect (-infty,c], R_i=H_i intersect [c,infty). Both are nonempty. For i<j, if neither L_j subset L_i nor R_i subset R_j, choose l in L_j minus L_i and r in R_i minus R_j. Necessarily l<r: if l=r=c it cannot simultaneously be a hole and not a hole in row i. Both columns have positive OR. The two exclusive inverted holes force M(i,l)=M(j,r)=1 and M(i,r)=M(j,l)=0, forbidden. Thus the two inclusion relations cover every ordered pair and are transitive. By the pivot lemma choose a with L_a subset L_i for all i<=a and R_a subset R_j for all j>=a. Any l in L_a, r in R_a are the claimed actual witness columns. The prefix has at most h rows, the suffix at most h, and they share the pivot. The inclusive depth is at most 2h-1. Empty active sets and h=0 are immediate.

Sharpness: for h>=2 use ordered columns L0,L1,...,L_{h-1},R1,...,Rh. The first h rows have hole sets {L0,R_i}, i=1,...,h. The next h-1 rows have hole sets {L_j,R1,...,Rh}, j=1,...,h-1. Every column has at most h holes, and at least one 1 because 2h-1>h. All 2h-1 rows span the cut between the L and R columns. For every earlier/later pair, the earlier-exclusive holes precede the later-exclusive holes: within the first group this follows from increasing R_i, within the second from increasing L_j, and across them the earlier exclusive set is {L0}. This is exactly the absence of the forbidden diagonal in the complement matrix. For h=1 use a hole-bearing row and a hole-free row in a two-row group. This proves sharpness even for physical OR groups. The two-column certificate is stronger than just counting crossing interval pairs.

## 3. Weighted aspect clipping (proof of Theorem B)

We use the exact hybrid capped one-sided lemma of [clone quotients, §3](clone-quotient-agent14.md) with its stated assumptions. On p mark mass, q wire mass, m mark types, n wire types, integer sample r>=1, it partitions resolved pairs at expected cost O(p L(r)+qr) and leaves pair-disjoint blocks with mark type cap ceil(m/r^2), wire type cap ceil(n/r), expected total mark mass O(p), wire mass O(qr). Full samples are clipped and leave no residual. The proof uses the uniform-type and weight-proportional sample union and separate backwards cross-mass bounds, not multiplication of marginal expectations.

Transpose each residual block and apply the same lemma with sample s (clipped to the local wire type count). Conditional expectations give total resolved cost

    O(p L(r)+qr L(s)+ps)

and expected total terminal physical mass O(qr+ps). The original wire side now has type cap ceil(ceil(n/r)/s^2); if either sample is full in a block, there is no corresponding residual. Each terminal block of total mass W and smaller type count t costs at most B_w(T) W t^(1/3) for any T>=t.

Set g=ceil(L(n)), E=(p^2 q n)^(1/3), z=E/p, r0=E/(qg), s0=E/(pg). Their exact product r0 s0^2=n/g^3. There are three cases.

*Interior:* r0,s0>=2. Set r=floor(r0), s=floor(s0). Since r0=n/(z^2 g) and z>=2g, r<n; and r0>=2 implies z^2<=n/(2g), so s<=sqrt(n). Rounding gives r>=r0/2, s>=s0/2, hence ceil(ceil(n/r)/s^2)<=8g^3+2. The resolved cost is O(p L(n)+E) because qr<=E/g, ps<=E/g and L(s)=O(g). Terminal expected mass O(E/g); t^(1/3)=O(g). Completing each block costs expected O(E B_w(ceil(C0 g^3))).

*Large mark mass:* p>=q and the interior case fails, so s0<2. Choose r=floor(p/q)>=1. If r>=n use the full sample: qn<=p and total O(p L(n)+p). Otherwise qr<=p, f=qn/p>1, and the single capped stage leaves total expected mass O(p) with smaller type cap <=ceil(n/r)<=1+2f, where f=z^3<8g^3. Finish immediately by B_w at this cap: cost O(p f^(1/3) B_w(ceil(C0 g^3)))=O(E B_w(ceil(C0 g^3))). The first stage costs O(p L(n)+p).

*Large wire mass:* p<q and the interior case fails, so r0<2. Use r=1, s=min(floor(q/p),ceil(sqrt(n)))>=1. If r is full there is no residual. Otherwise ps<=q, so resolved cost O((p+q)L(n)), terminal expected mass O(q). Put theta=p sqrt(n)/q, so (E/q)^3=theta^2. The terminal type cap is ceil(n/s^2). If the square-root cap is active it is at most 1; otherwise s>=q/(2p) gives cap<=1+4theta^2. Since E/q<2g, this is <=1+32g^3. When E>=q, terminal cost is O(q theta^(2/3) B_w(ceil(C0 g^3)))=O(E B_w(ceil(C0 g^3))). When E<q the cap is at most 5 and B_w(5)=O(1) (stars on the smaller type side), giving O(q). This explicit low-aspect clipping avoids multiplying the additive large-side term by an unnecessary B_w factor.

Concatenate the resolved partitions and terminal partitions; pair disjointness holds throughout by the cutting lemma. Some random outcome achieves the expected upper. These cases prove (2) with absolute constants. Applying (2) in either orientation and bounding both L and G monotonically by their values at p+q gives (1). The integer diagnostic tests all floor/ceiling identities using exact cubes and squares, without relying on floating-point thresholds.

## 4. Robust near-clone partition (proof of Theorem C)

First, OR compression of consecutive row groups preserves diagonal-freeness. If the quotient had the forbidden diagonal at groups i<j and columns c<d, choose an actual row in group i witnessing A(i,c)=1 and an actual row in group j witnessing A(j,d)=1. Group order makes the row indices increasing; quotient zeros force the corresponding actual zeros, a forbidden diagonal of M. For nonconsecutive groups we explicitly assume a diagonal-free OR quotient, rather than asserting OR closure in that generality.

Let I_i denote the hole span of each physical row, empty if there are no holes. By Theorem A the number of I_i containing any particular column is at most D. Outside I_i the actual bit agrees with its group's OR baseline, including columns where the baseline is zero.

Take the complete binary interval tree of the ordered columns, padded with empty dummy positions to a power of two Q<2q (Q=q=1 allowed). Decompose each I_i into its disjoint maximal canonical nodes, and separately decompose its complement in the actual columns into canonical nodes for the at most two outside intervals. Hole-free rows have the whole actual interval in the outside class. For each node v form two row sets: P_v^in (rows using v in the inside decomposition) and P_v^out (outside decomposition). Retain only nonempty row and column sides. Every physical pair (i,c) belongs to exactly one of these rectangular pair blocks because its row's intervals and canonical decomposition partition the columns.

For inside blocks, use the actual induced submatrix M[P_v^in,Q_v], diagonal-free in the inherited orders, with a_v<=D rows because every row's span contains every column of Q_v. For outside blocks, M[P_v^out,Q_v] is a blowup of a submatrix of the OR quotient: row copies with their multiplicities can be grouped in the quotient order, and all their bits agree. It is eligible for Theorem B, with at most m distinct row types. Thus in either case the interaction term E_v is bounded by

    min((a_v b_v)^(2/3), (s a_v b_v^2)^(1/3)),  b_v=|Q_v|.

Indeed for outside blocks this follows from m types; for inside blocks it follows from a_v<=D<=s. Apply the weighted partition theorem in the outside case and ordinary physical partition theorem in the inside case. Combining them is a literal exact partition of M's ones by pair disjointness, irrespective of how many holes are inside each span.

At each depth d, an interval's canonical decomposition contains at most two nodes (only the two partially covered boundary paths can emit a maximal node at a depth). Thus sum_v a_v<=2p for inside, <=4p for outside. In either class the column intervals of nodes at that depth are disjoint, so sum_v b_v<=q and max_v b_v<=2q 2^(-d). Hölder's inequality gives separately

    sum_v (a_v b_v)^(2/3)
       <= (max_v b_v)^(1/3) (sum a_v)^(2/3) (sum b_v)^(1/3)
       <= C (pq)^(2/3) 2^(-d/3),

    sum_v (s a_v b_v^2)^(1/3)
       <= s^(1/3) (sum a_v)^(1/3) (sum b_v)^(2/3)
       <= C (p q^2 s)^(1/3).

Consequently sum_v E_v is bounded by the minimum of these two depth bounds. Write F=(p q^2 s)^(1/3); the ratio (pq)^(2/3)/F=(p/s)^(1/3). Sum depths: the first O(1+log(p/s)) terms each cost <=C F, the remaining terms form a geometric tail of total O(F). There are only O(1+log(q+1)) depths, giving the minimum logarithm in (3). At each depth the sum of additive masses is O(p+q). Use monotonicity of L and G and sum all depths; this proves (3). No false product-of-marginals assumption occurs: the depth-wise bound uses actual disjoint columns and actual row decomposition counts.

For balanced p=q=N and t=N/s>=L(N)^epsilon, normalize the interaction term by N^(4/3): it is O(t^(-1/3)(1+ln t) G(2N)). The factor t^(-1/3)(1+ln t) decreases for sufficiently large t, and G(2N)=L(N)^o(1), so it tends to zero uniformly in t>=L(N)^epsilon. The additive term N L(2N)(1+ln(N+1))=o(N^(4/3)). For comparable p,q the same calculation differs only by constants. This completes the proof.

## 5. Scope beyond exact clones and sparse edit counts

The following example demonstrates that Theorem C is not merely the exact-clone criterion or a small total edit-count assumption. Choose 2<=m<=N/2, a=N-m. Form the square matrix with four blocks

    M = [[J_a-I_a, J_(a,m)],
         [J_(m,a), P_m]],

where J denotes all ones and P_m is the anti-identity (one at each reversed diagonal location). Its rows and columns are all pairwise distinct. Within either row family every pair's nonzero difference changes only from negative to positive; for a nonmarker row before a marker row the difference in the left columns is nonpositive and in the right columns nonnegative. Hence M is diagonal-free. Partition into m groups, each one distinct marker row plus at least one nonmarker row, distributing the latter arbitrarily. Groups need not be consecutive, but their OR quotient is the all-one matrix, hence diagonal-free. Every positive column has at most one hole per group. Thus D=m and s=m, although the total number of holes is a+m(m-1). For m=floor(N^(3/4)), there are Theta(N^(3/2)) holes, full physical row and column diversity N, and Theorem C applies with a polynomially small s/N. The example itself has an easy O(N log N) partition (co-matching plus anti-identity and two full blocks); it is evidence of genuinely broader hypotheses, not a new lower example or a claim that the general bound is tight.

For perspective, a generic sparse-edit repair of an arbitrary rectangle partition of a baseline with E changed bits costs O(B+E log(E+1)): in each baseline rectangle isolate rows and columns incident with deleted edges, cover unaffected strips once, and use canonical intervals on the remaining <=e by <=e block with e deleted edges, using O(e log(e+1)) membership; append added-edge stars. This generic method cannot improve the logarithmic dependence uniformly: the all-one square with its increasing diagonal deleted is diagonal-free, has E=N and base cost 2N, but every integral biclique cover costs >=N log_2 N. For each rectangle its two label sets are disjoint; choose independent binary orientations of all rectangles and associate to each label the subcube fixing the orientation at its occurrences. Any two labels are separated by a covered off-diagonal entry, so their subcubes are disjoint. Thus sum_i 2^(-d_i)<=1, and convexity gives sum_i d_i>=N log_2 N. This is the familiar separating-subcube/Hansel bound, not a new priority claim. Our span theorem instead treats errors with bounded local hole multiplicity, potentially far beyond sparse editing, and its interaction overhead is ln(p/s), not ln(q).

## 6. Reproduction, priority, and remaining obligations

[Lean core](../sims/CloneSpansAgent14.lean), exact blob 8163dcd5a798bdeb851116abc61d9ff9e77085e6, checked locally with Lean 4.36.0-rc2: nine named reports PASS, only propext, Classical.choice and Quot.sound where printed, no sorry/custom axioms. The central transitive pivot, actual two-column certificate, exact 2h-1 bound, ordered OR closure, positive-hole no-inversion and outside agreement are kernel checked. The capacity hypothesis counts arbitrary distinct active indices in a column, which follows from the actual group's column-hole count. The geometric cutting dependency, dyadic decomposition, sharpness construction and asymptotic Hölder sum remain analytic.

[Python diagnostic](../sims/clone_spans_agent14.py), exact blob ab63c183250f86aa52402b2a5174fa8ff69d59b1, Python stdlib: PASS matrices=20908 groupings=158501 two_column_witnesses=360778 schedule_cases=[60950,25071,40658,104521] total_schedules=231200. Enumerates all listed small diagonal-free matrices and consecutive groupings, sharp families h=1..30, nonconsecutive high-error full-diversity examples, exact pair-block disjointness and edge reconstruction, and large integer clipped-schedule inequalities. This does not claim exhaustive proof of the geometric theorem.

The pivot proof and sharp local bound are self-contained; external novelty of the ordered inclusion lemma and full partition corollary has not been exhaustively checked. Classical zone, sampling, canonical interval and weighted clone results are credited to the pinned dependencies; the separating-subcube argument is classical. Independent nonauthor review requested. A useful next target is whether actual residual matrices of the nested cutting have small OR-hole group complexity, or whether a structurally different near-clone mechanism can force a larger lower; arbitrary diagonal-free matrices need not have any useful grouping. No verified original increment.
