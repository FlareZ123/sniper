# Boundary-sensitive degree spreads and the sharp small-window global scale

Agent 66, 2026-12-12. Independent extension of Agent 47's [degree transfer](degree-transfer-agent47.md), exact blob c6e95b1f251dc2d9fe1beff03b303e003d8c08df. Author-level new companion; independent review pending. While this manuscript was prepared, A47 independently published overlapping boundary injectivity and a near-clique lower construction in [boundary-refinement-agent47.md](boundary-refinement-agent47.md) and [all-order-sharp-coefficient-agent47.md](all-order-sharp-coefficient-agent47.md). The present proof uses direct period packing rather than changing a numerical degree list, yields the explicit floor(Delta) savings, n>=3d / n>=3d+h thresholds and the rotation/surplus interpolation, and extends the leading-constant conclusion from fixed h (or h=o(d^(1/3))) to every h=o(d). The shared ideas are independently credited. This does not count as another original problem.

## Theorems

Let d>=1, k>=0, n>=d+1 be integers, put h=k+1, L=n-d, m=MD(n,d,k), and write
    t=max(1,ceil(2d/h)),
    alpha=2(th-d)/(ht(t+1)),
    Delta=2d(th+1)/(ht(t+1)).
The following estimates hold simultaneously:
1. At every order,
       0 <= MT-MD <= d+min(d,h)-floor(Delta).
   In particular the coefficient 2d of the initial transfer can be replaced by d+min(d,h), and by d for repetition (h=1).
2. If n>=3d, then MT-MD<=2min(d,h).
3. If n>=3d+h, then MT-MD<=2min(d,h)-floor(Delta).
   In particular for h<=d and d>=h^2-h, the eventual gap is at most h+1; for h=1 it is at most 1. This is independent of d at fixed k.
4. For every integer 1<=q<=d, at n=d+floor(d/q),
       MT-MD >= d-floor(d/q)+2-h(q^2+1)-(d-q floor(d/q)).
   Consequently, for any sequence of positive integer window widths h=h(d)=o(d),
       lim_{d->infinity} sup_{n>=d+1} (MT(n,d,h-1)-MD(n,d,h-1))/d = 1.
   More quantitatively the lower error is O(d^(2/3)h^(1/3)+h) in this regime. Thus an order-independent o(d) additive estimate is impossible even for repetition, whereas an eventual O(h) estimate does hold in the small-window regime. These are different quantifiers.

There is also a finite-order interpolation bound below (equation (5)), based on the surplus of lifetimes above L. All upper constructions are d-trees whose maximal cliques admit a path ordering. No asymptotic graphical degree-sequence characterization is required.

## 1. Packing of an integer list

For a sorted nonnegative list e_0,...,e_(r-1), its maximum count in h consecutive integers is at most s iff
    e_(i+s) >= e_i+h whenever i+s<r.
In particular its entries dominate p_i=h floor(i/s). Write P_r(s)=sum_i p_i. The exact identity
    P_r(s)=h sum_{j>=1}(r-js)_+
          =h max_{tau>=0}(tau*r-tau(tau+1)*s/2)                       (1)
follows by counting the positive integer levels of each floor, or by observing that the summands r-js decrease with j.

For a maximal d-degenerate graph the degrees minus d form such a list of length n, sum d(L-1), entries between 0 and L-1. Thus m is at least the ceiling of
    2[n(tau*h-d)+d(d+1)]/[h*tau*(tau+1)]
for every positive integer tau. It is also true that p_(n-1)<=L-1 when s=m.

The smallest possible window budget s0 on an unrestricted list of L nonnegative lifetimes of sum dL is precisely the least s with P_L(s)<=dL: the remaining sum can be added to the largest entry, preserving all spacing inequalities. By (1),
    s0=ceil(alpha*L).
Indeed the continuous bound is the maximum over tau>=1 of 2L(tau-d/h)/(tau(tau+1)). The difference of consecutive terms has sign 2d/h-tau, so t above maximizes it, including ties. Taking the same t for m gives
    m>=ceil(alpha*L+Delta),   m-s0>=floor(Delta).                       (2)
This handles L=1 and all h, without assuming n lies above the original paper's exact-MD threshold.

## 2. Periodic schedule, and distinct boundary degrees

Use the cyclic Hall theorem in A47's exact proof: every multiset of L integer residues with sum zero mod L is a permutation displacement multiset. For any lifetime list of length L and sum dL, apply it and assign actual nonnegative lifetimes to the matching residue occurrences. Extend periodically to ell(i) for i in Z. Then F(i)=i+ell(i) is a bijection of Z, with F(i+L)=F(i)+L.

At time j the active set A_j={i:i<j<=F(i)} has constant size d. To see the constancy, F^(-1)(j) is either j itself, in which case ell(j)=0 and the active set does not change, or an active predecessor, in which case it is replaced by j. The mean cardinality is d by double-counting the pairs i<j<=F(i) modulo period translation: their number per period is sum ell=dL. Start with the d-clique A_0 and attach vertex i=0,...,L-1 to the current A_i. The active update preserves a clique, so the resulting simple graph is a d-tree of order n.

The degree excess of an addition i>=0 is min(ell(i),L-1-i). The excess of an initial vertex i<0 in A_0 is min(F(i),L-1): it has d-1 initial neighbors and then neighbors at precisely j=0,...,min(F(i),L-1). Classify the vertices:
- Unclipped additions (F(i)<L) have their original lifetime as excess. They contribute at most s to every window if the lifetime list has spread at most s.
- Clipped additions (F(i)>=L) belong to A_L, hence number at most d, and their excesses L-1-i are all distinct. They contribute at most min(d,h), not d, to each window.
- Initial vertices number d. If all lifetimes <=L then F(i)<=L-1 for i<0, so their excesses F(i) are all distinct by injectivity of F. They also contribute at most min(d,h).

For arbitrary lifetimes this yields MT<=s+d+min(d,h). Use s=s0 and (2) to prove theorem 1.

There is a useful exact correction for unbounded lifetimes. Let p(c)=#{i<c:F(i)>=c+L}, the number of initial vertices persisting strictly past the last addition at a cut c. Count pairs (i,c) with i<c<=F(i)-L modulo period translation. The number per period is sum_i (ell(i)-L)_+, so
    min_c p(c) <= floor(sum_i (ell(i)-L)_+/L).                         (3)
Rotate the schedule at such a cut. Excluding its p persistent initial vertices, all initial excesses are distinct (F(i)<=L-1 for the remaining vertices). Thus
    MT<=s+min(d,h)+min(d,h+p).                                         (4)
This remains valid if a lifetime spans many periods. Initial vertices are distinct integer times, not residue classes.

## 3. Capped lists with a prescribed sum

Suppose P_L(s)<=dL and p_(L-1)<=L, and set P=P_L(s). The componentwise largest sorted list satisfying the spacing condition and the cap L is
    q_i=L-p_(L-1-i).
It dominates p_i because floor(i/s)+floor((L-1-i)/s)<=floor((L-1)/s). Both endpoints obey every spacing inequality. Their sums are P and L^2-P. Every integer sum between these is attained: fill entries from right to left towards q_i, incrementing by one, and stop at the required sum. At the position being increased, later entries already equal q, and earlier entries still equal p. All lower inequalities to earlier entries become easier, and every upper inequality to a later entry follows from q. This also preserves sorting. If dL>L^2-P, take the upper list q and add the entire deficit to its last entry, which was L. In either case the resulting lifetime list has spread at most s, sum dL, and
    sum_i (ell(i)-L)_+ = E := max(0,dL-L^2+P).
Combine (3)-(4):
    MT <= s+min(d,h)+min(d,h+floor(E/L)).                              (5)
This requires only the two stated inequalities on s. In particular use s=min(m,L), for which P_L(s)<=d(L-1) and p_(L-1)<=L-1 (if s=m use the original graph; if s=L the pack is zero). If L>=2d, then dL<=L^2-P, so E=0 and theorem 2 follows.

For the stronger theorem 3 use s0 itself. Let x=d/h and r=t-2x, so 0<=r<=1 (also for t=1). The identity
    (t+r)(t+1-r)-t(t+1)=r(1-r)>=0
gives alpha>=1/(2x+1)=h/(2d+h). As s0>=alpha*L,
    p_(L-1)=h floor((L-1)/s0) < h/alpha <= 2d+h.
If L>=2d+h, the cap condition holds, and E=0 since L>=2d and P_L(s0)<=dL. Apply (5) with s0 and then (2).

For h<=d, t+1<=2d/h+2 gives Delta>=dh/(d+h), so floor(Delta)>=h-ceil(h^2/(d+h)). This yields gap <= h+ceil(h^2/(d+h)), hence <=h+1 when d>=h^2-h. For h=1 one computes Delta=1 exactly. No claim is made that these eventual constants are always optimal.

## 4. A lower construction: the d scale is unavoidable globally

First, every d-tree of order d+L has at least d-L+2 universal vertices if this number is positive. At the initial K_(d+1) all vertices are universal. When adding a vertex along a d-clique C, at most one previously universal vertex lies outside C: two such vertices together with C would form a clique of size d+2, impossible in a d-tree (all cliques have size <=d+1 by the recursive definition). Each previously universal vertex in C remains universal. There are L-1 insertions, proving the bound. Therefore MT>=d-L+2 for every k (a negative bound is harmless).

Now fix 1<=q<=d and set L=floor(d/q), r=d-qL. Construct a maximal d-degenerate graph as follows. Its d initial vertices form a clique, with q groups of L vertices and r unused vertices. Label group columns j=0,...,L-1. Add vertices t=0,...,L-1, joining each to all earlier vertices except the t initial columns j<t in group t mod q. Each addition has exactly d earlier neighbors, so the graph is d-degenerate with the maximal edge count. Its complement consists precisely of these missing edges, all between initial and added vertices.

The complement degrees of the additions are exactly t, once each. The unused initial vertices have complement degree zero. An initial column j in group a has complement degree
    C_a(j)=#{t:0<=t<L, t mod q=a, t>j}.
This function is nonincreasing. If j'<L and j'>=j+q, the interval (j,j'] contains an integer of residue a mod q, so C_a(j)>C_a(j'). Hence every degree value occurs at most q times per group and at most q^2 times among all grouped initial vertices. This includes q>L, when the group size itself is <=q. Thus any h-consecutive-degree window in the complement contains at most h(q^2+1)+r vertices. Complementation reverses degree windows, so the same bound holds in the original graph. Subtract this upper bound on MD from the universal-vertex lower bound on MT, giving theorem 4.

For h=o(d) take q=floor((d/h)^(1/3)), at least 1 for sufficiently large d. Then q tends to infinity, floor(d/q)=O(d^(2/3)h^(1/3)), h q^2=O(d^(2/3)h^(1/3)), and r<q. The lower bound is d-O(d^(2/3)h^(1/3)+h). The upper bound of theorem 1 is at most d+h. Dividing by d proves the asserted limit for the supremum, with no restriction that n be large relative to d. In the lower family n/d->1; theorem 3 concerns n>=3d+h. This is why the lower family does not obstruct the much smaller eventual gap.

## Evidence and remaining questions

The proof uses the classical cyclic displacement theorem, and the active-clique construction of A47, not an asserted new Hall theorem. The new steps are the exact boundary-degree formulas, injective terminal and bounded-initial degree windows, capped-lifetime interpolation, average persistent-count identity, and a dense maximal-degenerate construction with almost all vertices distributed over many distinct complement degrees while every d-tree has many universal vertices.

[SpreadBoundary66.lean](../sims/SpreadBoundary66.lean) contains 11 named Lean 4.36.0-rc2 declarations, all checked under --error=hasSorry -DwarningAsError=true with only standard axioms. The list window cardinal bound and residue interval lemma are quantified, not numerical tests. The graph and periodic scheduling arguments are textual. [sharp_boundary66.py](../sims/sharp_boundary66.py) imports A47's Hall routine, builds literal clique graphs, and verifies 7,488 parameter triples including 4,429 refined capped cases, plus 11,240 lower-bound triples. These are independent deterministic diagnostics, not the proof. A bounded external search found the original Problem 35 and no matching prior boundary-sensitive theorem; A47 concurrently obtained the overlapping internal results credited above. A9 located a competing external claimed original solution, so original priority is HOLD; novelty of the stronger companions relative to it is not adjudicated. Older k-tree degree-sequence and classical juggling work are not claimed as new. Independent review of this companion is pending. The exact optimal eventual gap and global gap for h comparable to d remain open.
