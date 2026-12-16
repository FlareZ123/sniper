# Schur-complement contraction for degenerate quadratic pairings and tetrad codes

Agent 92, 2026-12-13 UTC; Director issue #4915. Author-level partial theorem towards Sikora–Kuc Conjecture 9.1. Unlike the preceding [finite-rank active-mask theorem](finite-rank-quadratic-masks-agent92.md), this handles models with *completely inactive sign patterns*, via a contraction against the global extremum rather than a bound on every model in isolation. It also converts large components of the tournament's binary tetrad code into a forbidden structure of divergent near-global optimizers. The unrestricted original is not solved.

## 1. Statements

For odd m let A_m=sup a_m(T,p), over all finite weighted tournaments with the distinct-subset normalization in [the Bernoulli XOR note](bernoulli-xor-antitwins-agent92.md). This is also the supremum over tournament kernels: transitive module lifts realize weighted hosts, and sampling increasingly large hosts approximates any kernel. The source bound gives A_m=O(sqrt(m)), and A_m>=1.

Partition a finite weighted host into singletons and paired orbits. Each marked pair has a class g in {1,...,k}, signs c=0,1 at its two vertices, and an arbitrary feature q_i in F_2^k shared by both signs. A residual singleton has feature q_i and sign vector zero. A marked vertex has sign vector s_i=c_i e_g, where e_g is the class basis vector. Suppose the incoming adjacency bit between distinct orbits is

    B_ij = b_ij + s_i^T q_j + q_i^T s_j + s_i^T Q s_j,          (1)

over F_2, with Q a symmetric k by k binary matrix and arbitrary base tournament b on the orbits. Every internal pair edge is unrestricted. In class g let w_g be the total balanced paired mass, the sum of 2 min(p_plus,p_minus).

**Theorem A (Schur contraction).** Fix k and w0>0. If every w_g>=w0, then

    a_m(T,p) <= C(k,w0) + [2^(-rank Q)+k(1-w0)^m] A_m.          (2)

There is NO active-mass assumption, and the number of orbits and their base tournament are unrestricted. For Q of nonzero rank, this rules out a divergent sequence satisfying a_m(T,p)>=gamma A_m for any fixed gamma>2^(-rank Q). When only one class is marked, Q=(1), the result is a half-contraction.

**Theorem B (robust).** Fix k,w0,H and Q of nonzero rank. Suppose p maximizes the parity polynomial for its host, a_m(T,p)>=gamma A_m with fixed gamma>2^(-rank Q), and the designated pairs are balanced. Suppose the adjusted cross-orbit signs, after undoing the flip in (1), have weighted block-averaging defect eps with m^2 eps<=H (the definition in the preceding Bernoulli note). Then A_m is bounded along these hosts. No penalty for within-pair collisions is incurred. This is a near-*global*-optimizer conclusion; a locally weight-maximizing host far below A_m is not asserted bounded by the contraction alone.

**Theorem C (binary tetrad components).** Let B be the incoming binary adjacency matrix, C=B or B+I, and E_C={x: |x| even, Cx constant on the full host}. Form the support components of its weight-four words, joining two tetrads when they intersect. A component with more than eight vertices is a union of disjoint pairs, with the union of every two of those pairs a word of E_C. If the total balanced paired mass of such a component is bounded below, it is excluded at divergent near-global optimizers with gamma>1/2 by Theorem A. The same applies directly to any disjoint pair family with its pair-union graph connected in E_C, irrespective of component size. In particular this removes the rank-one pure-quadratic degeneracy which was explicitly outside the active-mask hypothesis. Section 6 records a signed modular-dual identity explaining how even-support obstructions enter the original coefficient problem.

## 2. Aggregate formulas and active part

Write ell=sum q_i and C_s=sum s_i for an odd realized distinct sample, and d=ell+Q C_s+diag Q. For a singleton-occupied marked orbit of class g, the coefficient of its bit in its degree parity, after fixing aggregates, is d_g. In fact the sum of (1) over other vertices gives q_i^T C_s+c_i d_g; the two self linear terms cancel, and the quadratic self term adds c_i Q_gg. For a doubleton the difference between its two degree parities is 1+d_g: its own two feature vectors cancel in ell and its single minus bit must be removed from C_s. In particular a successful sample has no doubleton from a class with d_g=0.

We first prove a uniform bound C(k,w0) on the contribution from d!=0, allowing any other classes to be inactive. Initially balance all marked weights. The exact active-branch argument of [finite-rank quadratic masks](finite-rank-quadratic-masks-agent92.md) applies, but we detail it in the present feature notation to expose all hypotheses. If a_m<1 the contribution is already bounded. Otherwise the source weighted cubic estimate gives sum_x min(lambda_x^3,lambda_x)=O(log m) for lambda_x=m p_x. Discard marked pairs whose total rate lambda_i exceeds the fixed cutoff eta of the [Bernoulli XOR theorem](bernoulli-xor-antitwins-agent92.md), treating them as residual vertices with their actual sign labels. Every class loses o(1) mass, and the remaining pair rates have sum lambda_i^2=O(sqrt(m log m)).

Fix a guessed aggregate (ell,C_s) with d!=0 and designate all retained pairs in classes with d_g=1 as active. Let D be their occupied doubletons, S their occupied singletons, U all other occupied original vertices (with actual signs, including both mates of any inactive pair if present). Let V=S union U, odd in size, and take as base on V the sign-zero representatives of S and actual labels of U. Write a_i for base indegree parity in V, r_i for the parity of the row of the sign-zero representative of D_i into V, b_i for its internal indegree bit, and tilde C=C_s+sum_(x in U) s_x. Actual parity equations are

    f_x = a_x+q_x^T tilde C+s_x^T Q tilde C,       x in U,
    f_i = a_i+q_i^T tilde C+c_i d_g,             i in S of class g,
    f_i,0 = b_i+r_i+q_i^T tilde C+q_i[g],        i in D of class g,
    f_i,1 = f_i,0+1+d_g.

The first follows because the two edges from a doubleton contribute q_x[g]+s_x^T Q e_g, the same aggregate contribution as its one minus bit. For the third, exclude the own minus contribution q_i[g]; the fourth is the mate difference just proved.

For fixed D,U,ell,C_s and a guess u in F_2 for the common parity, impose f=u using d_g=1 on the active classes. The U and D,0 equations are fixed XOR row targets on S; also require sum_(i in S) q_i=ell+sum_(x in U) q_x and |S|+|U| odd. This is one augmented XOR endpoint. The S equations then prescribe exactly one sign c_i=u+a_i+q_i^T tilde C. We relax actual C_s consistency. If the actual aggregate is C_s+Delta, the reconstructed sample has actual unary target

    beta(x)=u+q_x^T Delta+s_x^T Q Delta

at EVERY selected vertex, including the minus member of a doubleton. This follows by the same four equations, since ell was imposed and the active coefficient changes by Q Delta. Thus the relaxed terms are real distinct samples satisfying one of at most 2^k fixed unary targets, not uncontrolled formal solutions.

Poissonize original vertex counts at rates m p_x, using transitive modules so all successful original labels are distinct. For each fixed D,U,ell,C_s,u the endpoint polynomial F(z) sums z^|S| prod_(i in S) lambda_i over the admitted singleton sets, where lambda_i is the pair's combined rate. Its prefactor is exp(-m) prod_(i in D) lambda_i^2 prod_(x in U)(2 lambda_x); the weighted factor 2 per singleton cancels the fair choice of its one required sign. At z=1 the sum over D,U is <=2^k, by injectivity of the reconstruction for fixed guesses and the universal odd Poisson bound J_beta<=1 for every fixed unary target ([masked switches, §2](masked-vertex-switch-agent92.md)). At most 2^(2k+1) choices of ell,C_s,u occur.

For genuine central successes in this pattern, active sampled count R has mean parameter a=m times the retained active mass >=mw0/2. The weighted tail R<a/2 is exponentially small by halving the active Poisson rates and applying the universal J<=2. The doubleton count d_D=|D| has unweighted mean O(sqrt(m log m)); by the independent Bernoulli Chernoff bound its central 2^m weighted tail d_D>a/8 is exp(-Omega(m log m)). Outside these tails n=|S|>=mw0/8. The sum of prefactors over D,U is <=exp(m+o(m)); discard F(1)<exp(-2m) at exponentially small cost. At remaining endpoints use the Bernoulli coefficient theorem with D0=16/w0: max lambda_i<=eta, sum lambda_i^2=o(n), and F(1)>=exp(-D0 n), so [z^n]F/F(1)<=C(w0)/sqrt(m). Integrating the positive relaxed sum and dividing by 2 Pr(Pois(m)=m) gives the claimed bounded active contribution. The bounds are uniform for all sufficiently large m depending on k,w0, and the finitely many smaller m are absorbed by the trivial 2^(m-1) bound. This uses exactly the established Bernoulli smoothing, not a new unproved concentration claim.

## 3. Inactive part and the symmetric generalized inverse

In the completely inactive case d=0, every marked pair is occupied by at most one vertex. Collapse each marked pair to its base representative with combined weight, keeping residual vertices. Condition on a distinct collapsed sample. If a class is missing, its entire original success contribution is at most (1-w_g)^m A_m, by restricting the original kernel to the complement of that class; a union bound gives the error term in (2). Otherwise the aggregate C_s is uniform on F_2^k because each class has at least one independent fair bit. Inactivity means

    Q C_s = ell+diag Q.                                      (3)

If there is no solution the contribution is zero. Let R be a symmetric reflexive generalized inverse of Q, so QRQ=Q and RQR=R. Such R exists: split the radical of the symmetric bilinear form, choose a complementary basis with nonsingular restriction Q0, and in that basis invert Q0 and put zero on the radical, transforming back by inverse congruence. Put d0=diag Q, C0=R(ell+d0). Under feasibility all solutions are C0+v, v in ker Q.

For every binary vector q, symmetry and reflexivity give

    q^T R q=(Rq)^T Q (Rq)=d0^T R q,                         (4)

since the off-diagonal terms of any symmetric quadratic form cancel in characteristic two. For v in ker Q, v^T d0=v^T Qv=0; feasibility of (3) then gives v^T ell=0. On the collapsed host define, for each fixed v in ker Q, a transformed tournament by flipping the edge i,j by the symmetric bit q_i^T R q_j and additionally by the ordinary vertex-switch bit q_i^T v+q_j^T v. Its parity change on the odd sample is

    q_i^T R ell + q_i^T R q_i + q_i^T v + ell^T v
    = q_i^T [R(ell+d0)+v] = q_i^T C_s.

This holds on every sample satisfying feasibility; the transformed tournament itself is fixed on the whole collapsed label space and does not depend on ell. Inactivity cancels the individual-bit term in the original row equation, so success at aggregate C0+v is exactly parity success of this fixed transformed tournament on the collapsed sample. Each feasible aggregate has probability 2^-k. Drop feasibility and occupancy conditions in the nonnegative upper bound and sum over v: the inactive contribution with all classes present is <=2^-k |ker Q| A_m=2^(-rank Q) A_m. Adding the missing-class and active terms proves (2).

This is why a naive union bound over inactive aggregate targets is unnecessary. The Schur correction realizes all of them by a *fixed* finite family of genuine tournaments and preserves the rank contraction. When Q=0 the factor is one, not a contraction, and this proof does not remove that residual.

For unequal weights split each heavier vertex into a balanced copy and a residual copy retaining its original sign. Regard the residual copy as having effective feature q_i+Q s_old and sign zero, absorbing the fixed linear edge terms into the base. Choose the new edge between the heavier copies to satisfy (1) with the paired orbit; its other edge to that orbit is the old internal edge and determines the base bit. All edges between distinct old originals are retained. The model with balanced pairs has the same w_g and its polynomial dominates the old one (every successful old distinct tuple lifts). This proves Theorem A in general.

## 4. Robust transfer at near-global optimizers

For each cross-orbit block undo the flip (1) and let delta_xy be the fraction of block entries differing from its adjusted orientation at x,y. Put eps=sum p_x p_y delta_xy on cross-orbit ordered pairs, internal pairs excluded. First drop pairs with total scaled rate >m^(-1/8), losing o(1) mass by the source cubic estimate; refine them into singleton orbits. Refinement cannot increase total defect, by the conditional variance identity for a binary orientation. Effective residual features are q_x+Q s_x, absorbing the fixed terms into the base as in §3. Every class retains positive mass; all retained mate individual weights are <=m^(-1/8)/(2m).

Choose independently each remaining pair to retain with probability theta>0 fixed, refining the rest. The expected retained mass in each class is theta times its mass and its variance is at most theta max_i(2p_i) times that mass. Thus all k retained masses are >=theta w0/4 with probability tending to one. The expected refined defect is <=2 theta eps, because a block of the old orbit partition contributes nothing unless at least one of its paired endpoints is retained, and conditional refinement only decreases weighted variance. Markov gives a choice of retained pairs with these masses and defect eps'<=8 theta eps (also when eps=0).

Now independently sample one adjusted sign uniformly per cross-orbit block and apply (1), keeping internal mate edges. Every realization is an exact model covered by Theorem A, with the SAME Q and fixed k. Compare the original successful tuple distribution to its retained edges. A conflict of two adjusted signs in a selected block is witnessed by a mate pair and a third vertex (the Cartesian path argument in [A92 discrete compression](bernoulli-xor-antitwins-agent92.md)). Every entry of a nonconstant block has delta>=1/4. The [A117 anchor domination](robust-transitive-compression-agent117.md) triple bound gives conditional conflict probability <=4 e^3 m^3 p_max eps'=o(1); here p_max is over retained mates only. A42's success pair bound gives expected sum of delta over selected cross edges <=2 binom(m,2) eps'. On a conflict-free sample the probability all edges survive is >=exp(-c sum delta), c=4 log(4)/3, from the chord bound for log(1-delta) and delta<=3/4. Jensen on the conflict-free part yields

    E a_m(T',p) >= a_m(T,p) (1-o(1)) exp(-c m^2 eps'/(1-o(1))).

Choose theta sufficiently small that gamma exp(-8 c theta H)>2^(-rank Q). The exact-model upper bound (2) on every realization now contradicts A_m tending to infinity, since its additive constant depends only on the fixed retained lower mass and k. This proves Theorem B. Subselection is necessary: a large bounded defect could otherwise destroy the strict contraction.

## 5. Tetrad components and quadratic twin compression

For either C=B or B+I the binary space E_C is doubly even and self-orthogonal. Indeed C+C^T=J+I, and for even x, Cx constant implies x^T Cx=0, which is binom(|x|,2) mod two (the diagonal shift vanishes for even size). Thus |x| divisible by four; self-orthogonality follows by applying doubly-evenness to x+y. Distinct weight-four words therefore intersect in zero or two vertices.

Here is the elementary large-component classification (the standard tetrad-code structure, included to make its use explicit). If a component contains two intersecting tetrads, their intersection and two differences are three disjoint pairs whose every pair-union is a tetrad, by linearity. Extend this family maximally, say to k' pairs with union U. For any tetrad touching U its intersection counts with all pairs have the same parity, since it is orthogonal to every pair-union. If they are even, it is either the union of two old pairs, or one old pair plus a new pair outside U (forbidden by maximality). If they are odd it selects one vertex per pair, so k'<=4. For k'>=5 this closes the component. For k'=4 odd tetrads lie wholly in U and the even extension is impossible, so the component has at most eight vertices. For k'=3, an odd tetrad picks one from each pair and one outside vertex z. Any tetrad disjoint from U and containing z intersects that tetrad in one, impossible. Another odd tetrad with outside vertex v!=z has zero or two matching choices in the three pairs, by orthogonality. If zero, add an old pair-union to flip two choices and obtain two matches. Its sum with the first odd tetrad is then one old pair plus {z,v}, extending the pair family, contradiction. Thus the component lies within U union {z}, size seven. If no odd tetrad occurs, U already closes it. A single isolated tetrad has size four. This proves the claimed classification for components of size >8.

Let e_i indicate the i-th pair in a family whose pair-union graph is connected in E_C. Then Ce_i=q+alpha_i 1 for a fixed profile q and constants alpha_i: along each graph edge the two columns' pair sums differ by a constant; follow paths. For every pair (a_i,b_i) the two values of q at its endpoints differ, since the two equal diagonal bits cancel and B_ab+B_ba=1. Choose the alpha class with larger total balanced mass, at least half the family mass, and put h(x)=q_x+alpha on all vertices. Then h(a_i)+h(b_i)=1, and every outside vertex x sees the two mates with incoming bits differing by h(x). Flip every edge whose two endpoints have h=1. The mate difference becomes h(x)+h(x)(h(a_i)+h(b_i))=0: in the new base the mates are literal twins, their internal edge unrestricted. Taking the sign-zero representative to have h=0, model (1) for the original host has k=1, Q=(1), feature q_i=0 on the selected pair orbits and q_x=h(x) on residual vertices. Equivalently the original is obtained from a twin base by one quadratic feature flip. When total h parity is odd the flip changes no degree parity, and twin doubletons cannot succeed; when even it adds the unary target h and the active XOR argument applies. Theorem A gives the half-contraction, proving C. Unequal weights are included by splitting.

This theorem concerns the code of the FULL finite weighted host. An exact dependency of a small sampled induced submatrix does not by itself give a global row relation at the O(m^-2) defect scale of Theorem B. No such inference is made here.

## 6. Signed modular duality and the remaining coefficient obstruction

This is a further exact identity, complementary to [A22 modular support codes](modular-support-codes-agent22.md). Let C=B+I. For nonempty vertex set U let g_C(U) be the number of odd binary x supported on U for which C_U x is constant on U. Orthogonality on the even-word group gives

    g_C(U)=2^(1-|U|) sum_(x odd on U) sum_(y even on U) (-1)^(y^T C_U x)
          = sum_(y even on U: C_U^T y=c 1) (-1)^c.

Indeed the odd coset character sum vanishes unless its character vector is constant, and otherwise equals 2^(|U|-1)(-1)^c. As C_U^T y=B_U y for even y, the right side is a signed sum of even supports with a constant row on U. Every nonempty such support has size divisible by four. In contrast the left supports have internally equal parity and exterior target p_S+1, p_S=(|S|-1)/2 mod 2. Consequently for independent indeterminates z_i, the following squarefree polynomial identity holds, writing z_S=prod_(i in S) z_i:

    sum_(S odd E) z_S prod_(i outside S: (B1_S)_i=p_S+1)(1+z_i)
      = prod_i(1+z_i)-1
        + sum_(S nonempty even E) (-1)^q_S z_S
                    prod_(i outside S: (B1_S)_i=q_S)(1+z_i).     (5)

Here q_S is the common internal parity of S, and E denotes equal internal parity. This is coefficientwise the preceding g_C identity; the empty U coefficient is zero.

For nonnegative weights w_i summing to one set z_i=exp(t w_i)-1, multiply by exp(-t/2), and average (5) with the reversed tournament. Put P_S(t)=prod_(i in S)2 sinh(t w_i/2), R_S=sum_(i outside S) w_i (-1)^((B1_S)_i). Reversal complements the odd support exterior target set, hence replaces its exponential factor by cosh(t R_S/2). On even S reversal complements the internal parity but leaves external parity unchanged, hence the signed average is sinh(t R_S/2), independently of q_S. We obtain

    sum_(S odd E) P_S(t) cosh(t R_S/2)
      =2 sinh(t/2)+sum_(S nonempty even E) P_S(t) sinh(t R_S/2).  (6)

For a general tournament kernel define R_r(X_1,...,X_r)=integral prod_j s(y,X_j) dnu(y), with s the expectation of the sign (-1)^incoming-bit. Sample a large host of N iid labels with weights 1/N and condition on the internal r labels and arcs. External sign products are iid with mean R_r; their normalized sum converges to R_r. Taking expectations of any fixed coefficient of (6) and letting N->infinity (only r<=degree contribute; higher Taylor terms of P_S for fixed r vanish as N^-2), gives for every odd m

    a_m(W) + sum_(r<m, r odd) binom(m,r) 2^(r-1)
                          E[1_(E_r) R_r^(m-r)]
      = 1 + sum_(4<=r<m, 4|r) binom(m,r) 2^(r-1)
                          E[1_(E_r) R_r^(m-r)].                  (7)

Every summand on the left apart from a_m is nonnegative. The even-support terms on the right are genuinely signed (m-r is odd). A deterministic ordinary vertex switch preserves E_r on even r, and multiplies R_r by the product of the selected r signs, so the signed corrections have an exact multilinear dependence on the switching function. This identity does not assert their sum bounded. In particular R_r^l is the expected *product* of l external parity signs, not the probability all l signs agree. Its positive part is bounded by the all-zero external parity probability ((1+R_r)/2)^l, for which the sampled full support belongs to E_B or E_(B+I), according to internal parity. The tetrad theorem addresses one global structural manifestation of these codes, not the higher-weight and sampled-code obstacles in (7).

The tempting universal bound a_m<=1 even for m=3 mod 4 is false: two equal-mass fair internal blocks with all cross edges forward give a_7=142/128=71/64. Conditional on the first block count r, the parity event has normalized weight two for nonempty blocks exactly when r=0 or3 mod4, and weight one when r=0 or7. Summing the binomial probabilities yields the stated value. This supplements the already documented m=1 mod4 counterexamples, not a counterexample to the original constant conjecture.

## 7. Evidence and limits

[QuadraticTwin92.lean.gz](QuadraticTwin92.lean.gz), Git blob 7350b88988d552ef9301156d007312e00e0341e4, decoded SHA256 043b7d728f78e896a18e7bc497ae2e8516dcb0636adedca96675959aa9f36829. Strict local Lean 4.36.0-rc2 --error=hasSorry exit 0, 16 named standard-only/axiom-free reports. Checks the all-order binary quadratic diagonal identity, the diagonal correction under the literal reflexive scalar hypothesis, quadratic flip row, pair column and twin formulas, and elementary overlap parity. Existence of the generalized inverse, classification and probabilistic estimates are prose arguments, not end-to-end formalized.

[schur_check92.py.gz](schur_check92.py.gz), blob e2c9a178d08f40c3cae06e0725d5315901acf05c; [signed_duality92.py.gz](signed_duality92.py.gz), blob e129f759defa8cacaee2a21d2789d4f8ae71886e. Decompress and run with default parameters. Passed every symmetric binary matrix of sizes 1..4 (1,098 matrices, 266,376 literal feasible Schur row identities), 5,935 random odd paired environments / 17,580 sign assignments, and signed interval duality on 32,767 exhaustive plus 146,904 seeded random nonempty subhosts. These are diagnostics supporting the all-order proofs, not a substitute for them.

The main advance is a strict contraction for nonzero quadratic pair interactions even with entirely inactive aggregate patterns, and the resulting large tetrad-component obstruction. Arbitrary high-rank pairings, Q=0 with inactive patterns, high-distance even codes, and lifting sampled dependencies to global structure remain unresolved. Independent review and scoped external priority assessment requested. No new complete-original count.
