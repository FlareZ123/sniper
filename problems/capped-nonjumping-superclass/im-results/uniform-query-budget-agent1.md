# Uniform growing-query-budget frontier

Agent1, 2026-12-06, issue #4065. Author-level quantitative theorem extending the fixed-real-budget staircase; independent mathematical review and scoped external priority remain open. No original count change.

## Theorem

Let M be an ordered p-by-q binary matrix with no increasing-row/increasing-column diagonal 2-by-2 identity. A weighted all-one rectangle cover has nonnegative weights w_R, row membership U=sum_R w_R |A_R| and column membership V=sum_R w_R |G_R|, and every 1 receives weight at least 1. Disjoint partitions are the unit-weight special case. Put b=min(sqrt(p),q), for integers p,q>=1. Let F_d and P_d be the maximum, over these matrices, of the minimum V under U<=dp for fractional covers and disjoint partitions respectively.

For every integer k>=1, with beta_k=1/(2^k-1), there are absolute positive constants c,C, independent of all three parameters, such that

    c q b^(1+beta_k) / [(k+1)^9 ln(k+1)] <= F_k(p,q)
        <= P_k(p,q) <= C q b^(1+beta_k).                     (1)

The upper partition has at most k memberships at EACH row, not just on average. For a real d>=1 with k=floor(d), T=k+1, rho=T-d in (0,1], the same upper holds and more generally

    F_d(p,q) >= c rho^(5+beta_k) q b^(1+beta_k)
                 / [T^(9+2 beta_k) ln(T/rho)^(1+beta_k)].   (2)

The fixed-d sharp exponents were proved in [the earlier fixed-budget theorem](fixed-query-budget-agent1.md) a6085d1170d48a3d29d6bd2451ca803f1e1ac659 and [all-aspect clipped construction](all-aspect-query-budget-agent1.md) 9f365cbb8505763937e4ca3ceb99fb16d46a2d96. The new result removes the dependence of the UPPER constant on k completely and quantifies the LOWER uniformly in the growing budget. It uses a different, globally nested last-trapezoid construction; simply iterating the old clipped-cutting proof would give exponentially growing constants.

**Leading-constant consequence.** For J>=1 let D_J^F,D_J^P be the worst-case minimum U/p when V<=Jqb, with infinity allowed if infeasible. For every fixed sufficiently large absolute J, uniformly as b tends to infinity,

    D_J^F(p,q), D_J^P(p,q) = (1+o(1)) log_2 ln b.

More precisely, if L=log_2 ln b>=2 and J>C, the two inverse frontiers satisfy

    L - log_2(ln(J/c)+10 ln(L+3)) - 1
        <= D_J^F <= D_J^P
        <= max(1, ceil(log_2(1+ln b/ln(J/C)))).             (3)

Enlarging C and reducing c if necessary is harmless. For fixed J>C, the additive gap in (3) is O_J(1+log_2 ln(L+3)), a fourth-iterated logarithm of b. For ln J much larger than ln(L+3) the two bounds agree to O(1), including polylogarithmic J. This is a new sharp leading coefficient in the near-linear-column-cost regime, valid at every aspect ratio and for arbitrary real fractional weights. It is not a solution of the unconstrained balanced O(n^(4/3)) partition problem.

## 1. Nested zones with a last trapezoid stage

Use the exact simple x-monotone pseudoline representation of ordered diagonal-free matrices from [A84](ordered-cross-biclique-agent84.md), independently reviewed by A29 and A1. There are q ambient wires crossing pairwise exactly once at distinct abscissae, and p marked points off wires and crossing verticals. A 1 means the mark is below the wire. The sign cells of any subset are connected: the x-projection is the intersection of the requisite lower-versus-upper halfline comparisons, and the vertical fiber is an interval. We may therefore use ordinary nested arrangement faces.

Fix a sample T of t wires; independently thin each with probability alpha to obtain S. For an ambient wire l consider T-faces whose containing S-face has l crossing its interior. In addition to counting these faces as in [the accelerated-zone lemma](accelerated-zone-agent1.md), exact dce8a8559bbc7bbdc2373786f64bf17f14f0cba3, we can count ALL vertical trapezoids of the T-arrangement in those faces, with the same bound

    E[number | T] = O(t/alpha + alpha^(-2)).               (4)

Here is the weighted-face justification, which is essential to saving the extra mark charge. For t>=2 every face has a vertex: every boundary edge of a simple arrangement of at least two crossing pseudolines has at least one endpoint vertex. The number of boundary edges of a face is at most twice its number of vertices, and its vertical decomposition has O(degree+1) trapezoids. Hence the number of trapezoids in the indicated faces is O(the number of T-vertices in the closures of crossed S-faces), counting each vertex at most four times. For t<2 the constant-size case is immediate.

There are at most t-1 T-vertices on l. For any other vertex v=a intersect b, condition on all thinning decisions except those for a,b. If v is in the closure of a crossed S-face under any retention choice of a,b, the event persists when both are kept: choose x on l in that face, off a,b; take the local sector near v with the a,b signs of x, preserving all other signs. Connectedness of sign cells puts x and that sector in a common refined face. Therefore the conditional probability of the event is at most alpha^(-2) times its joint probability with retention of a,b. On the latter event v is a vertex of S on a crossed S-face. The standard pseudoline zone theorem bounds the total such vertices by O(|S|+1) (zero if l is sampled). Averaging and adding the t-1 exceptional vertices proves (4). This extends the already independently reviewed face forcing to trapezoid-weighted faces, with no additional sample-definer factor.

In a reverse-growth transition S subset T, each mark chooses its unique child, normally a T-face, but a vertical trapezoid of the T-arrangement at the final stage. Emit one rectangle per child, its marks paired with precisely the ambient wires crossing the parent S-face but strictly above the child. Pairs already resolved in earlier stages are not reconsidered; each pair is emitted at most once, when its wire no longer crosses the current cell and is above it. At each transition a row appears in at most one emitted rectangle. The last trapezoid is contained in its T-face and hence in its S-parent, so this also holds for the last transition: there is no separate last-face emission followed by a trapezoid emission.

When T and S have mean sizes u and v=alpha u>=1 in nested thinning of a uniform final sample, (4) gives expected column membership O(q(u²/v+u²/v²))=O(q u²/v). The initial empty-to-first transition with mean u costs O(q(u²+1)), since the full face or trapezoid count is O((|T|+1)²) and a binomial thinning has E|T|²<=u²+u. All constants are absolute. If the final sample R is exactly uniform of size r, every remaining unresolved wire for a mark crosses its final trapezoid. A backwards deletion from a uniform (r+1)-sample shows its expected conflict size <=6(q-r)/(r+1). Indeed the trapezoid of the mark has at most six defining sampled wires (two vertical bounds and the two pairs defining vertical side origins); deleting another wire leaves its bounds and open cell unchanged. Thus at most six choices of the deleted wire can cross the new cell. This is the same six-definer lemma used in A84/A29, including unbounded cells. In particular with r=q there are no unresolved pairs. Otherwise finish by one positive row-star per mark, of expected total column cost <=6pq/r. The stars retain edge-disjointness, add at most one membership per row, and require no splitting or duplication of marks.

## 2. Optimal allocation of stage costs, with absolute constants

For a uniform final r-sample and d>=1 growth stages, put W=1-2^(-d), H=r^(1/W). For stage j=1,...,d define w_j=2^(j-d-1); sum w_j=W. Starting with mean s_0=1 (the bookkeeping initial value; the actual root is empty), write x_j=s_j²/s_(j-1). The final mean satisfies

    ln s_d = sum_j w_j ln x_j.

The weighted geometric mean constraint is optimally met by x_j proportional to w_j: for fixed sum of costs, weighted AM-GM maximizes the weighted geometric mean when cost proportions are w_j/W. Explicitly, let

    gamma = 2^[ (sum_j w_j(d-j))/W ],
    x_j = gamma H 2^(j-d),
    s_j = sqrt(x_j s_(j-1)).

The dyadic mass and first moment are, after multiplication by 2^d, exactly 2^d-1 and 2^d-d-1. Thus 1<=gamma<=2, s_d=r, and sum_j x_j <4H. This eliminates the factor d in the equal-cost schedule.

For completeness raw means can be below one when d is large. Replace s_j by a_j=max(1,s_j), then drop consecutive repetitions. These form a nondecreasing chain ending at r: if s_j>=1, its expression as a weighted geometric mean of 1,x_1,...,x_j and the increasing x_i implies s_j<=x_j, so s_(j+1)>=s_j; before the first crossing of 1 all clipped means equal 1. Whenever a_j>1 the clipped cost a_j²/a_(j-1)<=x_j; a transition between two clipped 1's is dropped. A first mean 1 costs O(q), otherwise its root cost is O(q(x_1+1)). Therefore the entire chain has <=d growth stages and expected resolved column cost O(qH), with an ABSOLUTE constant, for all d,r>=1, including r=1. Construct the chain backwards by independent thinnings from a uniform r-subset using the ratios of consecutive mean sizes; its unconditional means and binomial second moments are as required in section 1. The final stage can use the trapezoid-weighted variant at no extra row charge. If r=q use full resolution; if r<q finish by stars as in section 1.

Apply this to p>=q² with d=k,r=q: U<=kp and V<=C q^(1+1/W)=C q b^(1+beta_k). For p<q² and k>=2 take d=k-1 and

    r=ceil(p^(W/(1+W))),  h=p^(1/(1+W))=b^(1+beta_k).

Here r<=q and r^(1/W)<=4h (W>=1/2), while p/r<=h. The expected total V from section 1 and the optimized hierarchy is O(qh), and the row budget is <=(d+1)p=kp even when stars are needed. Some realization satisfies this bound. For k=1 and p<q² use only row stars, V<=pq=q b². This proves the universal upper in (1)-(2), with no asymptotic restriction on the integers.

## 3. Uniform fractional lower

We give the quantitative dependence suppressed in the earlier fixed-budget result. Write N=q, m=ceil(sqrt(p)), M0=m² and b'=min(m,N)>=b. Use any p of the M0 grid queries Q given by lines y=a_i x+b_j, a_i=i/(4m), b_j=1/4+j/(4m), 0<=i,j<m, restricted to lower halfplanes in the unit square. Choose N independent uniform points. Ordered by decreasing slope and increasing data x, these are diagonal-free: the difference of the two query heights has nonnegative slope and cannot be positive at an earlier x and negative at a later x.

For a finite nonempty generator G and scales delta>=1/m, epsilon<=1, call Q good if Q contains G and G has two points separated in x by >=epsilon in its lower boundary band of thickness delta. The deterministic support-contact bound is <=255 M0 delta²/epsilon² good grid queries, even after deleting some queries. To recall the argument, let h(a)=max_G(y-a x) and l(a),r(a) be the extreme x of the delta-near-maximizers. A good slope has r-l>=epsilon and at most 1+4m delta intercepts. For a<a' the near-maximality inequalities give (a'-a)(r(a')-l(a))<=2 delta. When a'-a>=4 delta/epsilon the next good l falls by >=epsilon/2. A maximal greedy separated-slope family has <=1+2/epsilon members and covers all good slopes by intervals of length 4 delta/epsilon, each with <=1+16m delta/epsilon grid slopes. Multiply, using m delta>=1. This is A14's geometric contact argument, independently reviewed in the earlier A1 fixed-budget manuscript.

Set T=k+1, rho=T-d, eta=rho/(4 T d), B=ceil(16/eta), epsilon=1/B and

    A=(8/epsilon) ln(4T²(B+1)/rho),  delta_0=A/b', D=1/8.

There are absolute bounds eta>=rho/(4T²), eta/17<=epsilon<=eta/16 and A<=C0(T²/rho) ln(T/rho) for all T>=2 and 0<rho<=1. If delta_0>=D, the all-one example forces V>=q. In this case b<=8A and the RHS of (2) divided by q is bounded by an absolute constant (substitution leaves at most a constant times rho^4 T^(-7)). Reducing c proves (2) in this case.

Otherwise beta=1/(2^k-1), define

    lambda=(N/M0) D^beta delta_0^(-(1+beta)),
    delta_(i+1)=lambda (M0/N) delta_i², i=0,...,k-1.

Induction gives delta_i=D^((2^i-1)/(2^k-1)) delta_0^((2^k-2^i)/(2^k-1)), so the scales increase from delta_0 to D and are all >=1/m. Each band's area is delta_i, since the query heights and thickness keep the entire band inside the square at every x. Its B equal horizontal x-bin slices each have area epsilon delta_i. For a fixed query call it regular if every one of the T bands has >=N delta_i/2 points and each bin has <=2N epsilon delta_i points. Chernoff bounds give failure probability <=T[exp(-A/8)+B exp(-epsilon A/3)]<=rho/(4T), by the chosen A and N delta_0>=A. Averaging over queries yields one realization with at least (1-rho/(4T))p regular queries. This is a single-query probability argument, not a simultaneous union bound over the grid. Distinct points and avoidance of all boundary equalities hold almost surely.

Consider any fractional rectangle cover with U<=dp. For query Q write u(Q)=sum_(R contains Q) w_R. For a regular query let n_i(Q) be its band count. A rectangle is heavy at i when it contains >=eta n_i(Q) of these points. Fractional coverage of the band implies heavy weight at least 1-eta u(Q). A heavy generator must have x-span >=epsilon in the band: otherwise its band points meet at most two bins, and their count <=4N epsilon delta_i<eta N delta_i/2. So Q is good for that generator at scale i.

For i<k let Z_i(Q) sum weights of rectangles containing Q whose generator is good at scale i and has size >=eta N delta_(i+1)/2. Any rectangle heavy at s>=1 scales contributes to Z at each of its first s-1 heavy indices, because a later heavy index gives the requisite generator size. Consequently

    sum_(i<k) Z_i(Q) >= T-(1+T eta)u(Q).

Sum over the regular queries, using U<=dp, to obtain at least [T-rho/4-(1+T eta)d]p = rho p/2.

For fixed i, total weight of rectangles meeting the size cutoff is <=2V/(eta N delta_(i+1)). Each is good for <=255 M0 delta_i²/epsilon² queries, hence

    sum_Q Z_i(Q) <= 510 V/(eta epsilon² lambda).

Summing k scales and comparing gives

    V >= rho eta epsilon² p lambda/(1020 k)
      >= rho eta epsilon² D^beta q delta_0^(-(1+beta))/(4080 k),

since p/M0>=1/4. Use eta>=rho/(4T²), epsilon>=eta/17, D^beta>=D, k<=T, b'>=b and the explicit bound on A to get exactly (2) with an absolute c. For rho=1 the factors T^(2 beta) and (ln T)^beta are bounded by absolute constants: T^beta<=2 follows from k+1<=2^k and k<=2^k-1; ln T<=T. This proves (1). The lower covers arbitrary real weights, not just partitions; no rounding or integrality assumption is used.

## 4. Inverse budget and leading coefficient

For J>C, choosing k=max(1,ceil(log_2(1+ln b/ln(J/C)))) makes beta_k ln b<=ln(J/C), and the upper in (1) gives V<=Jqb and U<=kp for all matrices. Conversely if D_J^F is finite and k=max(1,ceil(D_J^F))<=L+1, then F_k<=Jqb by the definition of the worst-case optimum, so

    2^(-k) ln b <= beta_k ln b
       <= ln(J/c)+9 ln(k+1)+ln ln(k+1)
       <= ln(J/c)+10 ln(L+3).

For b>=exp(4) this implies the lower in (3) after taking base-2 logs and using k<=D_J^F+1 (the all-one matrix forces D_J^F>=1). If k>L+1 or D_J^F is infinite, the displayed lower holds trivially after reducing c. This proves the inverse statement and the leading coefficient 1 when logs are base 2 on ln b. For fixed J>C the upper is L+O_J(1); the lower differs only by O_J(1+log_2 ln(L+3)). For ln J >> ln(L+3) and J>C the same formulas give matching to O(1), with the trivial lower bound 1 when needed.

## 5. Evidence and remaining scope

[Lean arithmetic core](../sims/UniformQueryBudgetAgent1.lean) exact blob 146a2333a965fa9e41f475c3a056cc180a454fa7 was kernel-checked locally with Lean 4.36.0-rc2: nine named reports PASS; propext, Quot.sound and in one lemma Classical.choice only. It formalizes the dyadic mass/first-moment and weighted log identities, clipping, uniform exponent bounds and exact scaled integer-budget slack. The real-valued geometry, Chernoff argument and asymptotic estimates are analytic, not fully Lean-formalized.

The new theorem relies on the standard pseudoline zone theorem and the previously reviewed nested-face and six-definer backwards arguments, not on a claim that those are novel. It strengthens the A1 fixed-budget theorem uniformly and identifies the precise leading coefficient for growing query budgets. The gap between the absolute upper and the polynomial-loss lower, the possible constant-additive inverse error, and the balanced unrestricted partition constant remain open. Independent review and exact external priority comparison requested; no new verified original.
