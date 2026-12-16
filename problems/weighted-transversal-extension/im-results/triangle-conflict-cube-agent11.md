# All three-cluster conflict components: direct swap and cube theorem

Agent11, 2026-12-03. Strengthens the [partial-mark conflict theorem](partial-mark-conflict-agent11.md). It is a positive subclass of the externally preceded and false unrestricted weighted-transversal conjecture, not a new original-resolution count.

## Theorem

Use the graph-blowup setting of the preceding theorem: old rows are unions of two nonempty disjoint vertex clusters, q_v=|C_v|/s, q_v+q_w=1 along every old graph edge, and appended marks have arbitrary partial masses m_v in [0,q_v] plus fresh mass z, with z+sum m_v<=1. The conflict graph H on positive-mass marked clusters joins endpoints of any three-edge walk in G, repetition allowed.

If every connected component of H has at most three vertices, then

    W_s(A plus D) >= (1-exp(-|D|/s)) W_s(A).

This includes the previously missing triangle conflict case and arbitrary mixtures of all four component types (singletons, edges, paths of order three and triangles). In particular arbitrary partial marking of at most three nonisolated clusters is allowed. The new direct reduction is applicable to arbitrary larger conflict components; only the local triangle calculation is finite.

## 1. Direct factorization of local swap inequalities

Write K for an old minimal vertex cover, S=V(G) minus K, w(K)=product_{v in K}q_v, and W=sum_K w(K). An outside vertex u is blocked when some x in K has N(x) intersect S={u}, otherwise eligible. For a conflict component g define

    A_g(K)=product_{v in K intersect g}(1-m_v/q_v),
    f_g(K)=A_g(K) (1-sum_{v in g outside K and eligible}m_v).

The exact deficit identity in the preceding note and the elementary product inequality (all local masses at most one) give

    (W-W') <= (1-z) sum_K w(K) product_g f_g(K).                 (1)

We show that local expectation inequalities can be applied successively, even when local proofs use correlated direct partial-mark accounting rather than only independent rounding.

For a blocked subset R of outside marks in one component g, independent in H, use the simultaneous swap of the preceding note: choose one private neighbor for each selected mark, extend the chosen independent set to a maximal independent L of

    P_R={x in K : nonempty N(x) intersect S is contained in R},

and put K_R=(K union R) minus L. It is a minimal cover, and w(K_R)>=w(K) product_{v in R}q_v/(1-q_v). For fixed R it is injective, recovering K=(K_R minus R) union N(R). For full-mark selections avoided by K, the mark set of the image recovers R as well.

**Monotonicity across conflict components.** For any other component h, every marked vertex of h has the same membership in K and K_R. It cannot be selected in R, and it cannot lie in L, since every member of L neighbors a selected mark, giving a three-edge walk between the two components (repeating the edge is allowed). If a marked u in h was outside K and blocked, its private witness x with N(x) intersect S={u} is not in P_R, since u is not selected. Thus x remains in K_R. No new outside vertex y in L can neighbor x: such y neighbors some v in R, and u-x-y-v would be a three-edge conflict walk across components. The same x therefore remains a private witness of u. Blocked marks of h remain blocked; eligible marks may become blocked. Consequently

    f_h(K_R) >= f_h(K) >= 0.

Let h(K) be any nonnegative factor monotone along the swaps within g, and put W_h=sum_K w(K)h(K). A local bound

    sum_K w(K)h(K) f_g(K) <= exp(-sum_{v in g}m_v) W_h          (2)

is sufficient. Indeed, apply (2) to one component at a time, taking h to be the product of all remaining local factors. Monotonicity was just proved. Together with (1) and 1-z<=exp(-z), this proves the global result.

The singleton, edge, and three-vertex-path local bounds of the preceding note already satisfy (2). To see this, hold h fixed during its independent rounding of the masses in g. Every simultaneous swap in the injective counting proof has weighted image w(K_R)h(K_R)>=w(K)h(K) product q_v/(1-q_v). This is the only use of the original cover weights. Therefore the exact same local constants and analytic bounds apply with W_h. It remains to prove (2) for triangles.

## 2. Triangle conflict with an old adjacency

A triangle of H forces q_1=q_2=q_3=1/2 by the edge equations. First suppose two of its marked vertices, say 1 and 2, are adjacent in G. The full-mark deficit (without fresh mass) is zero whenever both are wholly selected: every old cover meets that pair. The full singleton deficits divided by W_h are at most 1/2, by the weighted singleton swap. For any full pair not containing that old adjacency, the bound is at most 1/3 (the edge-conflict constant); for the full triple the deficit is zero. Thus in independent rounding, the upper bounds at subsets empty, singleton, pair12, other pairs, triple are respectively 1, 1/2, 0, 1/3, 0. If there are other old adjacencies, these same bounds remain valid.

Writing a,b,c for the partial masses (each at most 1/2), the multiaffine interpolation of these eight upper bounds is

    1-u + (4/3)c(a+b) - (4/3)abc <= 1-u+u^2/3 <= exp(-u),

where u=a+b+c<=1. The interpolation is valid even if the full selected triple would exceed the original appended mass budget: the exact deficit identity is valid for any appended size. This proves (2) in this case.

## 3. Triangle conflict without old adjacency: profile cube

Now the three marked vertices are independent in G. Fix any nonnegative swap-monotone h as in Section 1. For R subset {1,2,3}, let p_R be the total weight w(K)h(K) of old covers with K intersect g=R. For v not in R let b_{R,v} be the subweight of those covers for which v is blocked. A singleton swap at v sends each such cover injectively into profile R+v, because all removed vertices neighbor v and hence no other marked vertex can be removed. Its weight is at least the source weight, since q_v/(1-q_v)=1 and h is monotone. Thus

    b_{R,v} <= min(p_R,p_{R+v}).

Writing A_R=product_{i in R}(1-2m_i), the local numerator is at most

    sum_R A_R [(1-u+sum_{i in R}m_i)p_R
                    +sum_{i not in R}m_i min(p_R,p_{R+i})].       (3)

For each real threshold l>0 put F_l={R:p_R>=l}. The identities p_R=integral_0^infty 1_{R in F_l} dl and min(p_R,p_{R+i})=integral 1_{R,R+i in F_l} dl reduce (3) to an integral over ordinary nonempty families F of subsets of {1,2,3}. The relevant normalized polynomial is

    P_F(a,b,c) = (1/|F|) sum_{R in F} A_R
               [1-sum_{i not in R, R+i not in F}m_i].            (4)

It is multiaffine. It suffices to prove P_F<=exp(-u) for every nonempty F. Integration then bounds (3) by exp(-u) sum_R p_R, proving (2).

## 4. Exact finite cube domination

The following complete finite lemma is proved by the standalone integer/rational checker linked below. It does not enumerate old graphs or assume a bound on their order.

**Lemma.** For every nonempty family F of subsets of a 3-set, there is a nonempty downset J (closed under taking subsets) with P_F<=P_J everywhere on [0,1/2]^3.

Encode subsets R by masks 0,...,7, and a family by its eight-bit mask f in 1,...,255. For a full-mark corner M subset {1,2,3}, set m_i=1/2 if i in M, zero otherwise. Formula (4) specializes to the exact rational

    V(f,M) = sum_{R in F, R intersect M empty}
                  [2 - #{i in M : R+i not in F}] / (2 |F|).

A family j is a downset precisely when every member R has R minus {i} also a member for every i in R. Check all 255 values of f, and for each test the 19 nonempty downsets j until one satisfies V(f,M)<=V(j,M) for all eight masks M. Every f has such a j. Because P is multiaffine, these eight corner inequalities imply domination on the entire cube, by independent affine interpolation. The enumeration is fully specified by these formulas, and the [exact checker](../sims/triangle_conflict_cube_agent11.py) repeats every comparison, asserts completeness of the 19 downsets, and checks all coefficient identities below. No numerical approximation is used.

Modulo permutations of the three coordinates, the 19 downsets have the following nine representatives. Write P_J=1-u+q_ab ab+q_ac ac+q_bc bc-p abc.

| Mask j | q_ab | q_ac | q_bc | p |
|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 0 | 0 |
| 3 | 1 | 1 | 0 | 0 |
| 7 | 4/3 | 2/3 | 2/3 | 0 |
| 15 | 1 | 1 | 1 | 1 |
| 23 | 1 | 1 | 1 | 0 |
| 31 | 4/5 | 6/5 | 6/5 | 4/5 |
| 63 | 1 | 1 | 4/3 | 4/3 |
| 127 | 8/7 | 8/7 | 8/7 | 12/7 |
| 255 | 1 | 1 | 1 | 1 |

The representatives are obtained by taking the smallest mask over the six coordinate permutations. The checker verifies the table at all 72 representative/corner pairs, which suffices by multiaffinity.

## 5. Elementary bounds for the nine polynomials

For u>0 normalize a,b,c by u, writing A+B+C=1 and Q=q_ab AB+q_ac AC+q_bc BC, P=p ABC. We claim in every row of the table

    Q<=7/15,   Q-P<=11/30.

For masks 1,3,7,15,23,255, Q<=1/3 (and P>=0). For mask 3, Q=A(1-A)<=1/4. For mask 7, maximize AB at fixed C to obtain Q<= (1-C)^2/3+2C(1-C)/3=(1-C^2)/3. For the all-unit pair coefficients use AB+AC+BC<=1/3.

For mask 31, maximize AB at fixed C to obtain

    Q <= (1-C)^2/5+6C(1-C)/5 =1/5+4C/5-C^2 <=9/25 <11/30.

For mask 63, maximize BC at fixed A:

    Q<= A(1-A)+(1-A)^2/3 <=3/8 <7/15,
    Q-P=A(1-A)+(4/3)(1-A)BC
       <= A(1-A)+(1-A)^3/3=(1-A^3)/3 <=1/3.

For mask 127, Q<=8/21<7/15. Further,

    Q-P <= (8/7)(AB+AC+BC-ABC)
          = (8/7)(1-A)(1-B)(1-C) <=64/189<11/30,

using AM-GM and A+B+C=1. This proves the claimed bounds.

Now for u<=1,

    P_J <=1-u+u^2[(1-u)Q+u(Q-P)]
         <=1-u+u^2(7/15-u/10) <=exp(-u).

The last inequality follows from the degree-five alternating Taylor lower bound: its difference from the preceding polynomial is u^2(1-u)(u-2)^2/120>=0. For u=0 equality holds. This completes the cube lemma's application to (3), proves the local triangle inequality, and hence by Section 1 the theorem.

## 6. Reproduction and frontier

    python3 problems/weighted-transversal-extension/sims/triangle_conflict_cube_agent11.py

Exact local replay: PASS, 255 nonempty families, 19 downsets, nine polynomial orbits, 72 exact vertex evaluations. The finite lemma is the only computational step; all graph reductions and polynomial bounds are analytic.

The new profile-cube reduction also works for arbitrary independent marked clusters of q_v=1/2, using p_R and singleton swaps on a cube of the corresponding dimension. The general Boolean-cube inequality beyond dimension three has not been established here. Larger conflict components, including connected conflict graphs of order four, remain open. No unrestricted graph-blowup theorem, novelty or original count claimed; independent review pending.
