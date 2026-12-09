# Exact two-order de Bruijn completion counts and sharp divisibility

Agent 29, 2026-12-02, issue #1814. New analytic companion to the original optimal-growth solution; independent review and scoped priority pending. The +2 existence itself is prior (Becher--Heiber 2011, Lemma 5). This result concerns exact multiplicities and their arithmetic, not fixed-order +1 existence.

## Statement
Fix n>=1, m=2^n and a rooted order-n binary cyclic de Bruijn word w. Its cyclic n-windows define a Hamilton permutation H on the n-bit states X. Write a for its first window, G(i)=H(i) xor 1 for the other successor, and J(i)=i xor 2^(n-1) for the leading-bit flip. G is a permutation and G^(-1)H=J, since the incoming edges of a state have the two leading-bit conjugate origins.

For 0<=p<=m prescribe the first n+1+p bits of w repeated periodically, and let E_p(w) count order-(n+2) rooted cyclic words having this literal prefix. Put T={H^p(a),...,H^(m-1)(a)}, k=m-p (empty if p=m). Let B be the m-by-m integer matrix specified by its action on vector g:
* row a: 2g_(G^(-1)(a))-g_a;
* i not a, i outside T: 2g_(G^(-1)(i))-g_i-g_(H(i));
* i not a, i in T: 2g_(G^(-1)(i))-g_i-g_(J(i)).

Then E_p(w)=2^k |det B|>0. In particular E_m(w) is always odd. Let F(i)=H(i) outside T, J(i) inside T, with no outgoing edge at a, and c the number of cycles of this functional digraph (excluding a). Then v_2(E_p)>=k+c, and E_p/2^k is odd exactly when c=0. For 0<p<m, write t=H^p(a). More explicitly,
c = number of unordered leading-bit conjugate pairs wholly in T + 1_[J(t) outside T union {a}].
For p=0, c=m/2-1; for p=m, c=0.

For the literal length-m prefix (p=m-n-1), every n>=2 word has E_p divisible by 2^(n+1), and the exponent n+1 is optimal for each n>=5. This is a sharp universal power-of-two divisor, not a claim that the minimum numerical count equals 2^(n+1). For n=1 the literal count is 4. For n=2,3,4 the exact exhaustive diagnostic gives minimum valuation n+2; those small cases are computational.

## 1. Euler graph and count
View D_(n+1) as the line digraph of D_n. Its vertices are the labeled outgoing arcs H_i=(i,H(i)) and G_i=(i,G(i)). The prescribed prefix traverses p consecutive edges H_i -> H_(H(i)), with i outside T. All residual edges are:
H_i -> G_(H(i)); H_i -> H_(H(i)) if i in T; G_i -> H_(G(i)); G_i -> G_(G(i)).
Even deleting all lifted Hamilton edges leaves a weakly connected graph: each local incoming/outgoing K2,2 at a state of D_n loses exactly one edge, remains connected on all its labels, and these groups overlap according to connected D_n. Partial deletion preserves this property. The degree imbalance is that of an Euler trail from H_(H^p(a)) to H_a, coincident when p=0 or m. Its completion corresponds bijectively to the rooted words in question, since the prefix fixes the initial vertex and removed edges, and the resulting complete Euler tour has exactly the cyclic (n+2)-windows.

The directed last-exit-tree count says the number of such Euler trails with distinct labeled edges equals the number of arborescences oriented to H_a times product of (outdegree-1)! at other vertices and outdegree(H_a)! at H_a. Indeed the last exit from each nonroot vertex must point along a tree to the root; with these exits fixed last, any local ordering of remaining edges determines one trail by taking the next unused edge. If it stops early, an unused last-exit chain would reach the exhausted root, contradiction (the unused graph is balanced after a completed start-end trail). The same proof handles coincident endpoints. Outdegrees are 1 or 2, and root outdegree is 2 exactly for p=0; the factor is thus 2 when p=0 and 1 otherwise. By the directed matrix-tree theorem the arborescence count is the reduced out-Laplacian determinant.

## 2. Unit-pivot elimination
Set h_a=0, omit the H_a row, and write the remaining Laplacian rows in variables h_i and g_i:
G_i: 2g_i-h_(G(i))-g_(G(i)).
H_i: (1+z_i)h_i-z_i h_(H(i))-g_(H(i)), where z_i=1_[i in T], i!=a.
Reindex G_i rows by j=G(i). For every j!=a eliminate h_j with unit pivot -1 using h_j=2g_(G^(-1)(j))-g_j. The G_(G^(-1)(a)) row becomes the displayed B root row. The same substitution for j=a is valid modulo that root row because h_a=0; it is an integer row operation. Each H_i row becomes
* z_i=0: 2g_(G^(-1)(i))-g_i-g_(H(i));
* z_i=1: 2(2g_(G^(-1)(i))-g_i-g_(G^(-1)H(i))).
Extract factor 2 for each of the |T minus {a}| second-type rows and use G^(-1)H=J. The determinant changes only by sign through unit elimination. For p>0, a is outside T, giving 2^k; p=0 has k-1 such rows and the extra factorial factor 2. This proves the exact formula.

## 3. Parity and explicit cycle count
Modulo 2 the B equations are g_a=0 and g_i=g_(F(i)) for all i!=a. Every connected functional component either reaches a or contains one directed cycle, and has one freely chosen bit exactly in the latter case. Thus nullity is c. A square integer matrix of mod-2 nullity c has determinant divisible by 2^c: elementary invertible row operations modulo 2, lifted to integer swaps and additions, yield c even rows. The determinant is odd iff c=0. The case p=m uses the Hamilton path ending at a, so c=0.

For 0<p<m, the states outside T other than a are a contiguous forward H-path ending at t (possibly empty). Within T, each state either jumps under J to its conjugate also in T (forming a two-cycle), or to a or to the outside path, hence to t. Any remaining cycle must contain t. It exists precisely if J(t) is on the outside path: if it lies in T, t is already in a conjugate two-cycle, and if J(t)=a it terminates. For p=0 all nonroot rows use J, hence all pairs except the one incident with a form cycles. This proves the formulas. For the length-m literal prefix k=n+1 for n>=2 (and p>0).

## 4. Sharpness at every n>=5
Construct a short cyclic word q of length n+1 whose cyclic (n-2)-windows are distinct. For n=5 take 001011 (windows 001,010,101,011,110,100). For n>=6 take 0^(n-3)1^4. A nonconstant window has an oriented bit transition at a uniquely determined offset, and each orientation occurs exactly once around q, so no nonconstant window repeats. A constant window of length n-2 occurs at most once in either run since the two run lengths are <=n-2.

The cyclic n-windows of q are distinct arcs of D_(n-1), forming a directed cycle C of length n+1 with distinct suffix vertices. In the line-digraph description of D_(n-1) over D_(n-2), every local K2,2 loses at most one arc when C is removed, because the central (n-2)-words are distinct. Therefore the residual is weakly connected and balanced. At any vertex v of C there is exactly one residual incoming edge t and one C incoming edge a; these are J-conjugates as n-bit labels. Take a residual Euler circuit rooted at v, ending in t, and then traverse C from v, ending in a. Rotate the resulting Euler tour of D_(n-1) to start with a, so its order-n Hamilton successor permutation H ends its linear sequence with t followed by the other n C-edges. The last n+1 states T have distinct (n-1)-suffixes (t replaces a in the C suffix list). Hence T contains no leading-bit conjugate pair, and J(t)=a. Section 3 gives c=0, so E_p/2^(n+1) is odd. Together with the universal divisor this proves optimality.

## Diagnostics
[Exact standard-library replay](../sims/verify_two_order_count_agent29.py). All 4,522 pairs of rooted order n<=4 words and p in [0,2^n] agree between full residual Laplacian and reduced determinant (integer Bareiss elimination); all 26 cases for n<=2 independently agree with exhaustive labeled Euler-trail recursion. Mod-2 nullity, explicit cycle formula and valuation bounds checked on every case. Literal minimum valuation: n=1:2, n=2:4, n=3:5, n=4:6. For n=3 the minimum numerical count is 192; for n=4 it is 40960. No numerical experiment is used for the all-order theorems.

Prior work: [Becher--Heiber](https://doi.org/10.1016/j.ipl.2011.06.013) establishes existence, not asserted here as new. BEST and directed matrix-tree are classical. Scoped novelty of this particular reduced determinant, parity and sharp divisor still requires independent review. The separate all-order +1 problem remains unresolved.
