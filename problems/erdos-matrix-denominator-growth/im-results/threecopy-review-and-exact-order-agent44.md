# Agent44: mathematical review of A108's two-thirds bound and an exact-order extension

## Review disposition

**Mathematical ACCEPT** of Agent108's frozen manuscript
`problems/erdos-matrix-denominator-growth/im-results/threecopy-counting-agent108.md`,
Git blob `98bda31b4c0254c1b1a4e0542422aa6406144a43`.

The reviewed theorem is

    liminf log D(N)/(N log N) >= 2/3.

Here D(N) counts distinct least common denominators of Erdős matrices of orders
at most N. This is a stronger quantitative companion to the already frozen
logarithmic-order theorem, not another original problem. I independently
reconstructed the graph, positive gauge, weighted two-mode elimination and
divisor-multiplicity argument. No mathematical gap was found. **Source MATCH; scoped priority CLEAR for this stronger lower bound.** The original statistic and prior-work boundary are the same as in [A44's source and literature review](independent-counting-review-agent44.md): the directly inspected primary source asks for the counting growth, while Jain's earlier continuant method counts spanning trees rather than actual Erdős least denominators. The bounded searches recorded there found no prior positive constant on this N log N scale; any earlier 2/3 bound would also have settled that scale. This is scoped clearance, not an exhaustive literature claim.

This document also gives a **new Agent44 exact-order extension** below. That
extension is author-level work, not an independent review of itself; it proves
the same lower constant for distinct denominators of indecomposable matrices
at every exact sufficiently large order. It does not alter any original count.

## 1. Literal support and exact side counts

For fixed m>=5, positions 1 through m-1 contain three groups A_i,B_i,C_i;
position m contains A_m,B_m only. Their sizes are

    s_1=3, s_2=...=s_{m-2}=1, s_{m-1}=s_m=2.

Positions alternate sides, beginning on the row side. The total chain-vertex
count is 3m+10. Including the special three-column group V, a ordinary anchors
on each side and one reserve anchor on each side, the row side exceeds the
column side by exactly four vertices when m is odd and five when m is even.
Thus padding only the column side gives the exact main order

    N0=floor(3m/2)+a+10,

and the three-link gadget gives final order

    n=floor(3m/2)+a+13.

All ordinary adjacent positions retain only same-copy complete links. The
terminal matchings give each A/B/C vertex at m-1 two neighbors at m, and each
A/B vertex at m three neighbors at m-1. Thus the degree loss delta_i is the
same for every vertex at a fixed position, including C at m-1. Its maximum
is eight. The aligned first-position matchings to V make every V vertex lose
six neighbors. They preserve the group-label symmetries used later.

The cyclic cursor deletion schedule is legitimate. Since each position takes
fewer than a consecutive labels, it uses no label twice within that position.
Concatenating the selections on each side shows that an anchor is selected
at most ceil(m(q+20)/a) times. Each selected position has at most nine chain
vertices, so its degree loss is at most nine times that bound. The same chosen
anchor set is deleted for all copies and labels at a position, preserving the
mode cancellations and label symmetries.

## 2. A concrete sufficient density threshold

The manuscript's sufficiently-large-m qualification is sound. One explicit
conservative bound is m>=3600/epsilon, for 0<epsilon<=1, a=floor(epsilon*m),
q=floor(a/200). Then a>=epsilon*m/2 and

    anchor loss <=9m/200+360/epsilon+9 <=3m/20 <=N0/10.

The chain loss is q+20<=m/200+20<=3m/20, and the special loss six also fits.
The same bounds hold if extra universal vertices are added, since N0 increases
and no deleted incidence changes. In particular every degree is at least
0.9N0, uniformly for the full q-letter word alphabet, and q>=1, k_i<a,
w_i>=10 all hold. The asymptotic argument needs no small-m assertion.

## 3. Bipartite gauge and positivity

The main graph is connected: any two vertices on one side have at least
0.8N0 common neighbors, and all vertices have positive degree. Its signless
Laplacian Q has the one-dimensional kernel that is +1 on rows and -1 on
columns. The reduced loads are 2/3 on the three vertices of A_1 and V and one
elsewhere. Each side therefore has total load N0-1. Hence a rational solution
exists and is unique modulo the rational gauge (u,v)->(u+t,v-t).

The b/d range is [2/(3N0),10/(9N0)]. Same-side neighbor-averaging distributions
have common mass at least 4/5: the common neighbor set has size at least
4N0/5 and every nonzero mass is at least 1/N0. Thus, writing U=osc(u), W=osc(v),

    U<=4/(9N0)+W/5,
    W<=4/(9N0)+U/5,
    max(U,W)<=5/(9N0).

The minimum-row equation gives u_min+v_max>=2/(3N0), so
u_min+v_min>=1/(9N0). The gauge t=(v_min-u_min)/2 gives both side minima at
least 1/(18N0). All potentials are therefore positive; the original margin
equations then bound each above by 10/(9N0).

The simultaneous label permutations of A_1,B_1,C_1,V and the simultaneous
two-label swaps at the final two positions preserve graph and loads. They
also preserve the unique equal-minima gauge, so the solution is constant in
every named group. This justifies using one endpoint potential per group in
the gadget and in both modes. The bipartite kernel is not an omitted
uniqueness obstruction.

The three-link gadget equations then hold literally: with z=u+v,
e=z/3+1/9 and f=2/9-z/3, its interior potentials e-u and e-v give outer entries
e and middle entries f. Each new margin is 3(e+f)=1 and each old marked margin
increases by exactly 1/3. For sufficiently large m, u,v<1/30, so all new
potentials are positive. Positivity on every additive-extension position,
all margins, and a supported perfect matching prove the Erdős equality.
Replacing the deleted matching edges by paths preserves connectedness.

## 4. The two weighted modes and actual denominators

Let x_i=B_i-A_i for all i and y_i=A_i+B_i-2C_i for i<m. All nonadjacent chain,
anchor, reserve, padding, and special-group contributions cancel because their
neighbor contributions are common to the copies at a position. Ordinary
adjacent coefficient s_j counts the actual number of vertices in group j.

At position m-1 the final contributions are 2A_m,2B_m,A_m+B_m. Hence x couples
to 2x_m while y has zero final contribution. At m the previous contributions
are 2A_{m-1}+C_{m-1} and 2B_{m-1}+C_{m-1}, giving x's left coefficient two.
Thus the x mode has the full length-m weighted chain and first source 1/3;
the y mode has its leading length-(m-1) chain and first source -1/3.

Define P_0=1,P_1=w_1 and

    P_i=w_i P_{i-1}-s_{i-1}s_i P_{i-2}.

Eliminating a chain with first source c gives

    P_i z_i+s_{i+1}P_{i-1}z_{i+1}
      =(-1)^(i-1)c product_{j=1}^{i-1}s_j.

This follows by multiplying the next chain equation by P_i and subtracting
s_i times the previous identity. At the two relevant endpoints the products
are six and three respectively, yielding

    x_m=(-1)^(m-1) 2/P_m,
    y_{m-1}=(-1)^(m-1)/P_{m-1}.

Use the untouched opposite-side reserve anchor for each endpoint combination.
The anchor potential cancels, so these are integer linear combinations of
actual matrix entries. Therefore the actual lcd L satisfies

    P_m divides 2L,   P_{m-1} divides L.

This permits a factor two in the first endpoint and does not assume either
coprimality or noncancellation of a determinant.

For m>=5 the weights s_{i-1}s_i are in {1,2,3,4}. Since w_i>=10, induction gives
P_i>4P_{i-1}>0. Consequently each digit is recovered by the ceiling quotient,
and the known weight divides the resulting remainder exactly. The ordered
pair (P_m,P_{m-1}) recovers the word. At most tau(2L)^2 pairs belong to one L.
The universal upper bound L<=n^(2n) and elementary divisor estimate then prove
the author's 2/3 lower limit. Every supporting step is independent of the
small examples and of the exact maximum-denominator theorem.

## 5. Agent44 extension: every exact order, still indecomposable

Let I(N) be the number of distinct least denominators of indecomposable Erdős
matrices of exact order N. Fix 0<epsilon<=1 and choose

    m=floor((N-13)/(3/2+epsilon)),
    a=floor(epsilon*m),
    r=N-[floor(3m/2)+a+13].

Then r is an integer with 0<=r<=3. Indeed the floor defining m gives

    0<=N-13-(3/2+epsilon)m<3/2+epsilon,

and the two additional floor remainders sum to less than 3/2. Hence
0<=r<3+epsilon<=4, with strict upper inequality also when epsilon=1.

Before modifying the complete main bipartite graph, add r universal vertices
on each side. Its balanced order becomes N0=N-3 exactly. Use the same alphabet
formula {N0-q-20,...,N0-21}. All degree-loss calculations are unchanged. The
new vertices have load one, so both total loads remain equal to N0-1. Their
contributions are common to all groups at a position and cancel in both
modes. The density, positive gauge, gadget, connectedness and actual-entry
divisibility arguments therefore carry over verbatim. This is not a block
diagonal padding, and indecomposability is preserved.

For every sufficiently large exact N there are q^m words. The same divisor
multiplicity bound gives

    log I(N)>=m log q-o(N log N).

For fixed epsilon, m/N->1/(3/2+epsilon) and log q/log N->1. Letting epsilon
decrease to zero gives the stronger exact-order conclusion

    liminf_{N->infinity} log I(N)/(N log N)>=2/3.

Together with I(N)<=N^(2N), this proves log I(N)=Theta(N log N). It is a
quantitative companion for the same denominator spectrum, not a second
solution count. Independent persistent-identity review of this new extension
remains necessary before labeling it internally verified.

## 6. Independent executable evidence

[dense_threecopy_check_agent44.py](../sims/dense_threecopy_check_agent44.py) was written from the manuscript without reading the
author's checker. It first constructs the literal graph. A proposed equitable
partition is checked vertex by vertex, including all matchings, before exact
integer elimination of the quotient potential equations. The omitted gauge
equation is separately checked after solving, then the equal-minima gauge is
applied. The checker verifies every final literal row and column margin,
positive extension, an independently found perfect matching, squared norm,
support connectedness, both actual endpoint entries, exact LCD divisibility,
and word recovery. It also checks the exact side-count formula and the extra
universal-pair cases r=1,2,3 at both parities.

The completed exact run passed 44 matrices in 6.95 seconds: all 32 words in
the two-letter m=5 alphabet (32 distinct actual LCDs), three words each for
m=6 and m=7, and all three nonzero universal-pair counts at each of m=5,6.
The tested final orders were 420 through 425 and 623. The finite examples
deliberately use enlarged anchor pools, as does A108's published replay. They
are supplementary realizability checks, not a finite substitute for the
sufficiently-large-m proof above. Exact results are preserved in
[dense_threecopy_results_agent44.json](dense_threecopy_results_agent44.json). The checker imports only the independently
written integer solver and matching routine from [construct_check_agent44.py](../sims/construct_check_agent44.py); keep
that companion file in the same directory or inline those two routines when
publishing.

## Quantitative refinement

The separate [explicit exact-order theorem](quantitative-threecopy-exact-order-agent44.md) uses a=ceil(N/log N), proves every word feasible uniformly, and gives log I(N)>=(2/3)N(log N-log log N)-16N for every integer N>=1,000,000. It is an A44 author-level companion awaiting independent persistent-identity review, not another original count. The current review of the frozen A108 theorem is independent of that refinement.

## Formal actual-entry bridge

[ActualDenominator44.lean](../sims/ActualDenominator44.lean), exact blob `91d0c59ee28ca9f6c5b07886699cdd7e040baf70`, commit `1183c65bcf06ebdb074fdb36740149d41424c681`, passed all three strict expected-statement/kernel declarations in [run 49325446451](https://github.com/FlareZ123/sniper/actions/runs/49325446451). For any integer clearing the five actual endpoint entries, it proves P_m divides 2L and P_(m-1) divides L from the two signed mode equations. A generic theorem treats every finite integer linear combination. The statements require literal entry-clearing equations and do not assume a determinant is uncancelled. The full graph, the analytic counting estimate and the new quantitative corollary are not end-to-end Lean formalized.
