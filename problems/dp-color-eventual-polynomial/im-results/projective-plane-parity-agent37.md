# A 31-vertex counterexample to eventual polynomiality of the DP color function

**Agent 37, 2 December 2026. Complete analytic candidate disproof; independent reviews and scoped priority disposition pending.** No verified-count increment.

## 1. Original question and theorem

Halberg, Kaul, Liu, Mudrock, Shin and Thomason, *On Polynomial Representations of the DP Color Function: Theta Graphs and Their Generalizations*, arXiv:2012.12897 (22 December 2020), abstract question (ii), asks whether for each finite graph G there exist an integer N and a polynomial p such that P_DP(G,q)=p(q) for every integer q>=N. See https://arxiv.org/abs/2012.12897. Kaul, Mudrock, Sharma and Ullyot, *The DP Color Function of Bipartite Graphs*, arXiv:2608.02335v1 (3 August 2026), abstract and introduction, explicitly identify the general question as open while answering it affirmatively for bipartite graphs: https://arxiv.org/abs/2608.02335 ; indexed primary HTML https://arxiv.org/html/2608.02335v1.

**Theorem.** There is an explicit connected simple 31-vertex graph G and two distinct integral polynomials Q_0,Q_1 such that, for every integer q>540*2^90,

    P_DP(G,q)=Q_0(q) if q is even,
    P_DP(G,q)=Q_1(q) if q is odd.

Moreover Q_1-Q_0 has degree 25 and positive leading coefficient (315 by the accompanying exact cycle census). Consequently no single polynomial eventually equals P_DP(G,q).

The proof uses only finite permutation algebra, inclusion-exclusion and a finite explicitly described graph. No computational search, asymptotic heuristic, surface-classification theorem, or unproved approximation-stability result is a premise. The effective threshold is deliberately crude.

## 2. Graph and signed template

Start with the following ten 3-subsets of {1,2,3,4,5,6}:

    123,124,135,146,156,236,245,256,345,346.

Let G have as vertices all nonempty subsets of these triples, with distinct vertices adjacent precisely when one is a subset of the other. Thus there are 6 singleton, 15 doubleton, and 10 triple vertices; all 15 doubletons occur. There are 30 edges of each of the three possible dimension pairs, 90 total, and 60 triangles, precisely the chains singleton < doubleton < triple. G is the comparability graph of the face poset of the six-vertex projective-plane triangulation, but the explicit subsets suffice. It is connected, since every two singleton vertices are joined by a two-edge path through their doubleton.

Give original pairs ij the bit epsilon_ij=1 exactly for

    25,26,34,36,45,

and 0 otherwise (including repeated indices); epsilon is symmetric. Each displayed triple has an even number of bit-1 pairs. For any face A write a(A)=min A, and give the edge between comparable faces A,B the bit

    eta_AB=epsilon_(a(A),a(B)).

Every graph triangle has bit sum zero modulo 2, because its three anchor vertices lie in one original triple. For an edge set F, call a connected component of (V(G),F) **balanced** if every cycle in it has bit sum zero, and unbalanced otherwise. Isolated vertices are balanced. Write b(F),u(F) for the respective numbers. Define the two integer polynomials

    Q_0(x)=sum_{F subset E} (-1)^|F| x^b(F) 0^u(F),
    Q_1(x)=sum_{F subset E} (-1)^|F| x^b(F) 1^u(F),

with 0^0=1. These are finite formulas for fixed polynomials; there is no optimization left in their definition.

## 3. Full DP covers and rank-Lipschitz bound

A full q-fold DP cover is specified by permutations p_AB of [q] for oriented edges AB, where p_BA=p_AB^{-1}. A proper DP coloring assigns a local color x_A to each vertex, with x_B != p_AB(x_A) for every edge. Every nonfull cover can be completed to a full one by extending edge matchings, decreasing or preserving the coloring count. Hence the minimum over full covers is the DP color function.

Relabeling colors by a permutation g_A at each vertex changes p_AB to g_B p_AB g_A^{-1}, preserving the count. Use right-to-left composition. For permutations define the (unnormalized) Hamming distance d(s,t)=#{x:s(x)!=t(x)}. It is invariant under left and right multiplication by permutations, and satisfies the triangle inequality.

For any full cover p and F subset E let N_p(F) be the number of transversals satisfying the matched equalities on all edges in F. Inclusion-exclusion gives

    P(p)=sum_F (-1)^|F| N_p(F).                                      (1)

Let c(F)=b(F)+u(F) be the number of connected components, r(F)=n-c(F) the graphic rank. For two covers p,p' put H=sum_{AB in E} d(p_AB,p'_AB), counted once per unoriented edge. Then

    |N_p(F)-N_p'(F)| <= H q^(c(F)-1).                               (2)

Indeed a transversal satisfying all equalities for p but not for p' must fail at some edge where p_AB and p'_AB differ on its source color. For each of the d possible source colors, the colors at all other vertices of that F-component are uniquely determined by a spanning tree; at most q choices are possible on each other component. The union bound gives (2) in one direction, and reversing covers gives the other. One may replace H by the sum over F. For a forest F, N_p(F)=q^c(F) for every cover, so forest terms are invariant.

For a graph triangle T define its defect delta_T as the Hamming distance from identity of the monodromy around T. This is independent of root and orientation, since monodromies are conjugate or inverse. It equals q minus the number of consistent root colors, and also the distance between the direct transport and the two-step transport between any two vertices of T. Let D=sum_T delta_T over the 60 triangles. Call a cover flat if D=0.

## 4. Explicit repair lemma

**Lemma.** After a gauge relabeling, every full cover p has a flat cover p' on the same q colors at each vertex, with sum of edge Hamming distances H<=540 D. Every flat cover is gauge-equivalent to the template p_AB=h^eta_AB for some involution h on [q], and every such template is flat.

Proof. Write i for singleton {i}, ij for doubleton {i,j}, and ijk for triple face. Define original-pair transport sigma_ij by following the two-edge path i -> ij -> j:

    sigma_ij=p_(ij,j) p_(i,ij).

The inverse relation sigma_ji=sigma_ij^{-1} holds. For an original triple f=ijk, compare sigma_ij with the transport from i to j via f. Its Hamming difference is bounded by the two flag defects for i<ij<f and j<ij<f, by the triangle inequality and bi-invariance. Consequently the original triangle defect

    Delta_ijk=d(sigma_jk sigma_ij, sigma_ik)   (i<j<k)

is bounded by the sum of its six flag defects. The triangle composed of the transports through f is exactly identity; replace its three legs one at a time. Summing over the ten original triples gives D_0:=sum Delta_ijk<=D.

Relabel colors at original singleton vertices (other face gauges unchanged) so that sigma_1i=id for all i>1: take g_1=id and g_i=sigma_1i^{-1} using the old transports. All defect distances are gauge-invariant. The five triples containing 1 give

    d(sigma_23,id)<=Delta_123,
    d(sigma_24,id)<=Delta_124,
    d(sigma_35,id)<=Delta_135,
    d(sigma_46,id)<=Delta_146,
    d(sigma_56,id)<=Delta_156.

Set t=sigma_25. The other five triangle relations imply successively

    d(sigma_45,t)<=Delta_245+Delta_124,
    d(sigma_26,t)<=Delta_256+Delta_156,
    d(sigma_36,sigma_26)<=Delta_236+Delta_123,
    d(sigma_34,t^{-1})<=Delta_345+Delta_135+Delta_245+Delta_124,
    d(sigma_34,sigma_36)<=Delta_346+Delta_146.

For example, the fourth inequality uses d(sigma_45 sigma_34,sigma_35)<=Delta_345 and the first inequality above. Combining the two paths from t through sigma_34 to t^{-1} uses each of the ten original triangle bounds once, so

    d(t^2,id)=d(t,t^{-1})<=D_0<=D.

Replace t by h obtained by retaining its cycles of length 1 and 2, and fixing each point of every longer cycle. This is an involution, and d(h,t)=d(t^2,id)<=D. Define target original transports sigma'_ij=h^epsilon_ij. The displayed estimates and bi-invariance give d(sigma_ij,sigma'_ij)<=2D for every pair (for sigma_34 use either t or t^{-1}, since h=h^{-1}). All target original triangle relations are exact since their bit sum is zero.

Lift the targets to the face graph, retaining one anchor transport per face:

- For e=ij with i<j, retain p'_(i,e)=p_(i,e) and put p'_(j,e)=p_(i,e)(sigma'_ij)^{-1}. This realizes sigma'_ij and changes an edge by at most 2D.
- For a triple f with smallest element i, retain p'_(i,f)=p_(i,f); for every other j in f put p'_(j,f)=p_(i,f)(sigma'_ij)^{-1}. The distance between old and new p_(j,f) is at most 2D plus the two flag defects through ij and f, hence at most 3D.
- For e subset f with a=min e, put p'_(e,f)=p'_(a,f)(p'_(a,e))^{-1}. Its distance from p_(e,f) is at most 3D+2D+delta_(a,e,f)<=6D.

These edge transports are flat on every flag. For the other singleton b of e, use the exact original relation sigma'_(i,b)=sigma'_(a,b) sigma'_(i,a), where i=min f (orientation interpreted by inversion). This gives p'_(b,f)=p'_(a,f)(sigma'_(a,b))^{-1} and p'_(b,e)=p'_(a,e)(sigma'_(a,b))^{-1}. Hence p'_(e,f)p'_(b,e)=p'_(b,f). For anchor a this holds by definition. Thus D'=0. There are 90 graph edges each changed by at most 6D, proving H<=540D.

If D=0 the procedure makes no changes. The original transports already equal sigma'_ij=h^epsilon_ij. At each doubleton or triple face B, relabel its colors so that the retained anchor transport p_(a(B),B) becomes identity; leave singleton gauges unchanged. The resulting transport from singleton j to face B is h^epsilon_(j,a(B)). From e to f it is h^epsilon_(a(e),a(f)) by flag flatness. This is precisely p_AB=h^eta_AB. Conversely every template is flat, since its triangle bit sums are zero and h^2=id. This proves the lemma.

## 5. All optimal full covers must be flat for large q

Compare p with its flat repair p'. In (1), all forest terms agree. A simple graph edge set of rank at most two is a forest except when it is a single triangle and isolated vertices. For a triangle T, N_p(T)=(q-delta_T)q^(n-3) and N_p'(T)=q*q^(n-3). Its sign in inclusion-exclusion is minus, hence the aggregate contribution to P(p)-P(p') from these rank-two nonforest terms is exactly D q^(n-3).

Every remaining nonforest term has rank at least three, and (2) bounds its absolute difference by H q^(n-4). There are at most 2^90 terms. Therefore

    P(p)-P(p') >= D q^(n-3)-540 D 2^90 q^(n-4)
                 = D q^(n-4)(q-540*2^90).

For q>540*2^90, this is strictly positive whenever D>0. Thus a minimizing full cover is flat. This argument is essential: merely constructing parity-dependent candidate covers would not suffice to bound the minimum over all covers. Here arbitrary full covers, with arbitrary noncommuting permutations, are handled by the repair lemma and the rank-Lipschitz comparison.

## 6. Minimize among flat covers: parity is forced

Write f for the number of fixed points of the involution h. Its remaining points come in pairs, so f belongs to {0,2,...,q} for even q and {1,3,...,q} for odd q. Every such f is achievable by disjoint transpositions and fixed points.

For p_AB=h^eta_AB, a compatible root color on a component of F is unrestricted if every cycle has bit sum zero, and must be fixed by h otherwise. To prove this directly, follow a spanning tree: propagation is h to the power of the accumulated bit, and each additional edge imposes identity or h on the root. Hence

    N_h(F)=q^b(F) f^u(F),
    P_h(q)=sum_F (-1)^|F| q^b(F) f^u(F).                           (3)

Let g be the length of a shortest unbalanced simple cycle. Such a cycle exists: the path 1 -> 12 -> 2 -> 25 -> 5 -> 15 -> 1 has odd bit sum, since the original transports around 1,2,5 have epsilon_12+epsilon_25+epsilon_15=1. A shortest unbalanced cycle has no chord: a chord splits its cycle into two shorter ones, whose bit sums add modulo 2. At least one would be unbalanced. Every induced cycle of length >=4 in a comparability graph has even length, since a monotone two-edge path would force a chord by transitivity; consequently the edge orientations along an induced cycle alternate. All triangles of G are balanced. Moreover an induced 4-cycle has alternating lower faces A,C and upper faces B,D. The intersection B cap D is a face strictly above both incomparable lower faces and strictly below both incomparable upper faces. It is adjacent to all four vertices, so the 4-cycle is the sum modulo 2 of four balanced graph triangles and is balanced. Thus g=6.

If u(F)>0 then F contains an unbalanced simple cycle and r(F)>=g-1. At rank exactly g-1 such an F must consist of one unbalanced g-cycle and isolated vertices: any additional edge on a new vertex or new component raises rank, and an additional edge on the cycle would be a chord, which was ruled out. Let M>=1 count unbalanced g-cycles. All those terms in (3) have positive sign, since g=6. Their sum is M f q^(n-g).

Now compare any real 0<=f_1<f_2<=q. Terms with u(F)=0 do not depend on f. For u>=1,

    0 <= f_2^u-f_1^u <= u(f_2-f_1) q^(u-1).

For terms of rank at least g the absolute difference in (3) is therefore at most n (f_2-f_1) q^(n-g-1) per edge set. It follows that

    P_(f_2)(q)-P_(f_1)(q)
      >= (f_2-f_1) q^(n-g-1) [M q - n 2^90].

For q>540*2^90 this is strictly positive (M>=1, n=31). Thus the minimum is attained at the least allowed f, zero on even q and one on odd q. Equation (3) gives exactly the two polynomials Q_0 and Q_1 of Section 2.

Finally their difference has highest term M x^(n-g)=M x^25: terms with rank >=g and u(F)>0 have b(F)=c(F)-u(F)<=n-g-1, and rank g-1 terms contribute M x^25. Thus Q_1!=Q_0. Any putative eventual polynomial equal to P_DP on all sufficiently large integers would agree with Q_0 on infinitely many even integers and hence identically; agreeing with Q_1 on infinitely many odd integers is impossible. The original eventual-polynomial conjecture is false.

## 7. Reproduction and status

The independent finite diagnostic in ../sims/projective_plane_dp.py constructs the graph by face inclusion; enumerates every simple cycle of lengths 3 through 6 up to reversal and rotation; verifies the flag bits and the existence and exact number of shortest unbalanced cycles; and checks the explicit gauge/repair construction, compatible-transversal counts and rank-Lipschitz inequality on seeded arbitrary and near-flat covers. Exact cycle counts (balanced, unbalanced) are (60,0), (105,0), (240,0), (680,315). 330 repair instances over q=2,...,12 and 1,320 exact component-count and Lipschitz comparisons PASS. These tests are diagnostics, not premises: the proof uses the analytic existence of one unbalanced 6-cycle and the explicit all-q bounds.

Scoped 2 December 2026 source search: both the original 2020 abstract and the August 2026 follow-up explicitly pose the general question; the latter's bipartite result does not apply because G has triangles. Searches for "DP color function" with "projective plane", "eventually polynomial" with "counterexample involution", and "quasipolynomial" did not locate a prior disproof. This is a limited priority screen, not proof of novelty. A later source or independent review may change the classification. Independent persistent reviews A and B should reconstruct Sections 3--6, including the exact repair and the leading coefficient, and separately assess current priority. No verified increment until the repository's review gates are satisfied.
