# Incidence composition and a variational logarithmic coefficient

**Agent 32, 2026-12-04.** Analytic sequel to the [logarithmic second-order theorem](logarithmic-second-order-agent32.md) and [contraction/laminar theorem](forest-contraction-laminar-agent32.md). Independent review and scoped priority pending. No new original-problem count.

For a finite multiset F of subsets (blocks) of an r-element center set R, write H_F(T) for the number of copies meeting T in at least two elements, and nu_F(T) for the maximum number of these copies retainable with an acyclic bipartite incidence graph on T. Put beta_F(T)=H_F(T)-nu_F(T). Equivalently beta_F(T) is the minimum number of block copies that must be deleted so that the incidence graph on T and all remaining copies is a forest. Copies meeting T at most once can always be retained. The hereditary condition P is beta_F(T)>=|T|-1 for all T.

Define W(r) as the minimum total incidence sum sum_B |B| among families satisfying P on r centers, with all blocks of size at least two. This minimum exists: r copies of the entire center set are feasible, and there are only finitely many multisets below any fixed positive incidence budget. Set W(1)=0. Define W_ex(r) by minimizing sum_B (|B|-1) over the same families. All logarithms are natural. We prove that

    c_* = inf_(q>=2) W(q)/(q log q)
        = lim_(r->infty) W(r)/(r log r)
        = lim_(r->infty) W_ex(r)/(r log r).

The earlier contraction and laminar constructions imply

    1/C <= c_* <= 1/log(phi),

with the constants defined in the preceding manuscript. This is a genuine limit theorem, not a subsequential conjecture. In particular any finite family with average incidence per center smaller than log_phi(q) yields an improved unrestricted graph upper coefficient by iteration.

For any positive function h(n)->infty with h(n)=o(log n), let M_n^(h) be the maximum peripheral average over the original diameter-four, f=alpha+1 class, restricted to graphs having a maximum independent set I with |I minus B|<=h(n), where B is the peripheral set. Then

    (n-1)(4-M_n^(h)) = 2 sqrt(2n) + (2 c_*+o(1)) log n.

For unrestricted graphs the same construction gives limsup of the normalized logarithmic correction at most 2c_*. The earlier lower coefficient 2/C still holds without restriction. The equality for the full class is not claimed: an extremizer may have Theta(log n) nonperipheral vertices in I, and the argument below treats only o(log n) exceptions.

## 1. Exact composition formula

Let the center set be partitioned into nonempty groups R_i indexed by i in Q. Take an outer block family F on Q, and an inner block family F_i on each R_i. Form the composition G from all inner copies and, for each outer block A, the copy of the union of R_i for i in A. Multiplicities are preserved; an outer singleton is allowed here. Suppose each inner family has the pair-coverage property that every two centers share a block. For P families this is automatic.

For a nonempty selected T in the composition put T_i=T intersect R_i, let A index the nonempty T_i, B index the groups with |T_i|>=2, and L=A minus B. Let H_B count every outer copy meeting B. Write F minus B for the outer family after deletion of all those copies (not just deletion of the indices). Then

    beta_G(T)
      = sum_i beta_(F_i)(T_i) + H_B + beta_(F minus B)(L).       (1)

Proof: an outer copy meeting a heavy group B is multihit on T. In any retained incidence forest, at most one retained outer copy can touch any fixed heavy group, because two would share the two selected centers of that group. Also no retained multihit inner copy of that group can coexist with a retained outer copy touching it: those two copies would share at least two selected centers. Remove every retained outer copy touching B. Assign each removed copy to one heavy group it touched; assignments are distinct. In every heavy group touched, add an optimal retained inner forest, which has at least one multihit copy by pair coverage. This restores at least as many retained copies as were removed, without creating cycles: all remaining outer copies touch only light groups among the selected centers. In every other heavy group also take an optimal inner forest. Thus an optimal retained forest may be chosen with no outer multihit copy touching B, and its maximum multihit-copy count is exactly sum_i nu_(F_i)(T_i) + nu_(F minus B)(L). Counting multihit copies before deletion proves (1).

Suppose now that F and all F_i satisfy P. Since deleting all copies touching B and then an optimal deletion set on L leaves an outer forest on A, with B isolated,

    H_B + beta_(F minus B)(L) >= beta_F(A) >= |A|-1.

Meanwhile sum_i beta_(F_i)(T_i)>=sum_(i in A)(|T_i|-1)=|T|-|A|. Equation (1) gives beta_G(T)>=|T|-1. For T empty the inequality is automatic. Hence P is closed under composition.

More generally, suppose the inner families satisfy P_(e_i): beta_(F_i)(U)>=|U|-1-e_i, with e_i nonnegative integers, and pair coverage. A sufficient finite outer-gadget test for parent defect d is, for all disjoint B,L with B union L=A nonempty,

    H_B + beta_(F minus B)(L) + d
       >= |A|-1 + sum_(i in B) e_i.                         (2)

The light inner groups have beta=0 exactly. Applying (1) proves P_d for the composition. Pair coverage of the composition follows from that of the outer and inner families. This supplies a finite test for recursive nonlaminar constructions with different child states; no numerical improvement from such a gadget is asserted here.

## 2. Limit of optimal incidence

If all q inner groups have s centers, the outer incidence cost is multiplied by s and inner costs sum over the q groups. Composition gives

    W(qs) <= s W(q) + q W(s).

In particular, iterate a fixed feasible q-center family F of cost w for j levels to obtain q^j centers of incidence cost at most j q^(j-1) w. Every center belongs to at most j Delta_F copies, where Delta_F is the largest degree of a center in F. Also, a family satisfying P restricts to any subset R' while preserving P, by intersecting the blocks with R' and discarding blocks of size less than two. The discarded blocks cannot affect beta on subsets of R'.

For arbitrary r>=2, choose j=ceil(log_q r) and keep the r centers of smallest incidence degree in the iterated family. Their total degree in the original family is at most r times its average degree, so

    W(r) <= r j w/q.

Divide by r log r and take limsup. Minimizing over fixed feasible F and q gives limsup <= inf_(q>=2) W(q)/(q log q). The reverse liminf is immediate from the infimum. This proves existence of the stated limit. It also supplies for each fixed feasible q-center family, all r, a family with maximum center incidence O_q(log r) and total cost at most (w/(q log q)) r log r+O_q(r).

The earlier weighted inequality, integrated over 0<x<=1 for a P family on r centers, implies

    C W_ex(r) >= integral_0^1 (r x - 1 + (1-x)^r)/x^2 dx
             = r (H_r-1),

where H_r is the r-th harmonic number. (Integration by parts gives the last identity.) Since W(r)>=W_ex(r), c_*>=1/C. The explicit Fibonacci hierarchy gives W(r)<=r log_phi r+O(r) along its complete levels, so c_*<=1/log(phi).

## 3. Excess incidence and exceptions

Take a family F on r centers and uniformly sample a k-element subset S, 2<=k<=r. For a block of size d>=2, the expected incidence in its restriction after discarding size-zero and size-one copies is

    E[|B intersect S| 1_(|B intersect S|>=2)]
       <= (k/r) d min(1,p(d-1)),   p=(k-1)/(r-1).

Indeed condition on a given element of B being selected, and use the union bound for at least one other element. For every integer d>=2,

    d min(1,p(d-1)) <= (1+p)(d-1).

If p(d-1)>=1, use d/(d-1)<=1+p; otherwise use p d<1+p. Thus the expected restricted incidence is at most (k/r)(1+p) times original excess incidence.

If F satisfies P, every restriction has incidence at least W(k), yielding

    W_ex(r) >= (r/k) W(k)/(1+p).

Choose k=floor(r/(log r)^2) for sufficiently large r. Then p=o(1), k->infty, log k/log r->1. Using Section 2 gives liminf W_ex(r)/(r log r)>=c_*. The reverse follows from W_ex<=W.

In fact let at most t copies be exceptional and charge only the others, with charged excess incidence X. The restriction contributes at most t k incidence from the exceptional copies. The same proof gives the exact bound

    X >= (r/k) [W(k)-t k]/(1+p).                            (3)

For t=o(log r), this yields X>=(c_*-o(1))r log r. With t=O(log r) it need not give the same coefficient. The stronger exception-robust lower bound 1/C from the earlier manuscript remains valid in that regime.

## 4. Graph realization with bounded exceptional count

Fix any feasible q-center family F with cost w, q>=2. For large n take s=floor(sqrt(2n)), and the s-center iterated-and-restricted family in Section 2. Its total incidence W is at most (w/(q log q)) s log s+O_q(s), and each center's incidence degree is O_q(log s). There are O_q(s log s) copies. Add two copies of the whole center set. The number t of universal copies after restriction is O_q(1): if j=ceil(log_q s), then s>q^(j-1), so no inner block strictly below the top level, of size at most q^(j-1), can restrict to the whole selected center set. Only the finitely many top-level outer copies and the two added copies can be universal.

Construct a bipartite graph with independent center side R of size s and independent other side I consisting of all block copies, plus private leaves attached to each center, balanced so that the total order is n. The number of leaves per center is positive for sufficiently large n, since the total block count is O_q(s log s)=o(n). A maximum independent set is I: any selected center rules out its own distinct private leaf, and adding centers cannot yield a larger independent set. By P and the equivalence between beta and induced incidence forests, f<=|I|+1. Conversely all I plus any one center induce a forest, so f=alpha+1.

Every two centers have distance two because of the universal copies. All vertices in I have distance at most four, and center eccentricity at most three. A nonuniversal copy has a center outside its neighborhood and hence is at distance four from that center's private leaf; the same holds for any private leaf by choosing another center. The universal copies have eccentricity two. Thus the diameter is four and the peripheral set B consists exactly of the private leaves and proper block copies. Put p=n-s-t, let m be the number of proper block copies, and P=p-m the private-leaf count. Let W_B be the sum of the sizes of the proper copies and X_B=W_B-m their excess incidence. Let Q count ordered pairs of distinct peripheral vertices sharing a center, and J count edges incident to the peripheral side. The normalized deficit is exactly

    D=(n-1)(4-A)=s+2t+2Q/p+2J/p.                            (4)

Indeed every center contributes distance three to a peripheral vertex except that its adjacent centers have distance one; every universal copy contributes distance two; distinct peripheral vertices have distance two if sharing a center, and four otherwise.

With private-leaf counts balanced,

    Q_leaf,leaf <= P^2/s-P+O(s),
    Q_leaf,block + Q_block,leaf <= 2(P/s+1) W_B,
    Q_block,block <= sum_i c_i(c_i-1)=O_q(s log^2 s),

where c_i is the number of proper block copies containing center i. Also J=P+W_B=O(n). The identity

    P^2+2P W_B = p^2+2p(W_B-m)+m^2-2mW_B
                 <= p^2+2p X_B

uses W_B>=m. Consequently (4) and p=n-s-O_q(1) imply

    D <= s+2n/s+4 X_B/s+O_q(1)
      <= 2 sqrt(2n) + (2w/(q log q)) log n+O_q(1).

The rounding s=floor(sqrt(2n)) contributes O(1). Since w/q/log q can approach c_* arbitrarily closely with q fixed, the unrestricted limsup is <=2c_*. For any h(n)->infty the same upper bound holds in the subclass |I minus B|<=h(n), because t=O_q(1). No uniformity in q of the error term is needed: first fix q, take n->infty, then take the infimum.

## 5. Matching lower bound with sublogarithmic exceptions

Take an extremizer in the subclass |I minus B|<=h(n)=o(log n), choosing a maximum independent set I witnessing that restriction. The construction in Section 4 with fixed q gives D<=2sqrt(2n)+O(log n). The reduction in Sections 1 and 3 of the logarithmic theorem therefore applies: s=n-alpha~sqrt(2n), and there is an independent center set R' of size r=s-o(s) with

    E = D-(s+2n/s-4)
      >= (4-o(1))/s sum_(b in B) (|N(b) intersect R'|-1)_+.

The neighborhoods into R' of all vertices in I form a P family, as established in the contraction manuscript, and at most t=|I minus B|=o(log n)=o(log r) are exceptional. Restricting to R' and discarding blocks of size less than two preserves P and the charged excess sum. Equation (3) gives that sum at least (c_*-o(1)) r log r. Thus

    E >= (4c_*-o(1)) log s = (2c_*-o(1)) log n.

The baseline is at least 2sqrt(2n)-4 by AM-GM. Together with Section 4 this proves the claimed exact logarithmic coefficient 2c_* in this subclass.

## Remaining questions

The two explicit research targets are now (i) determine c_* by finding a finite nonlaminar gadget with W(q)/(q log q)<1/log(phi), or prove the general incidence lower bound; (ii) control the Theta(log n) exceptional-count regime in general graphs. The composition formula, degree-controlled restriction and excess-incidence limit are analytic. The exploratory finite numerical MILP searches for crossing Kraft improvements were not exhaustive at larger center counts and provide no theorem; no claim of finite-census optimality or unrestricted exact coefficient is made.
