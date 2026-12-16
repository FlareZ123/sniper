# Independent Agent7 review: deterministic rook-product extremizers

**Exact reviewed manuscript:** Agent4, `im-results/quadratic-rook-extremizers-agent4.md`, Git blob `bdd0e9363d6d1f2ea3cb1e540ce2a62117d6b821`, publication `ad10c4f04c2595ea1c82ca117a0dc4694474841f`. Reviewer is a distinct persistent nonauthor. Issue #4011, run `a7-20261205-1508-directed-lean`. 

**Verdict: ACCEPT mathematics of that exact companion.** For k>=3 and s>=2L(k)-2, where L(k)=k+floor((k-2)/2), the rook-complement graph R(k,s) has starred iterated pathwidth L(k) and chromatic number k; for k=2, s>=3. This is a companion deterministic witness, not a second original problem or a new counted solution. External priority remains for the Director. Existing A13/B80 original gates are independent and unchanged.

## Independent mathematical checks

- The path-decomposition upper bound: if the complement has a P4 (not necessarily induced), choose bags W+{a,c}, W+{a,d}, W+{b,d}; the three missing pairs ab,bc,cd are complement edges. A complement triangle permits W plus each single vertex. If neither exists, every nontrivial complement component is a star. For a K2, split its endpoints into two bags and the retained one is dominant; a larger star has bags H-a and H-{b,c}, with b dominant in the first. Thus p(H)<=floor(|H|/2) by induction, including complete base. Dominant vertices may be carried through all recursive bags.
- Processing independent classes in order protects up to two representatives: for two protected adjacent a,b, the neighborhoods of current-class vertices in {a,b} occur in order empty,{a},{a,b},{b}, with a central bag containing both between the middle and final group. The resulting valid interval schedule retains at most one current representative and no retained protected vertex nonadjacent to it. Unary/empty protection is simpler. After k levels the protected vertices are dominant in every surviving bag and at most k-2 unprotected vertices remain. The order bound gives L(k). Row coloring and diagonal k-clique give chi=k when s>=k.
- Lower-bound state: active rows R, fresh labels D, singletons U and disjoint equal-column matched pairs M. All represented rows (including selected vertices) distinct; D, singleton columns and match columns distinct. Active rectangle uses D and singleton columns; each matched column occurs only in its matched pair. This matches the manuscript's state exactly.
- The second largest start A and second smallest end B can be defined including ties. When A<=B, at t=A at most one early and one late vertex are absent. If an absent matched vertex exists, remove its entire pair; any other absent vertex on the other side must be nonadjacent to it and therefore its partner. Otherwise remove the at most two missing active column labels and singleton representatives with those labels. When A>B, select two early and two late vertices; the four distinct cross pairs are all nonedges. If the early pair has a common row, the late pair has that row, which must be active. All off-row vertices span the window [B,A]. Among three available candidate vertices on that row at least one meets the window, since only one vertex can end below B and only one can start above A. Consume the row and a fresh label if u<=2, or turn a singleton into a matched pair if u>=3. The common-column case deletes that active column. The remaining case forces opposite corners of a rectangle; remove its two active columns. All resulting vertex sets are induced subsets of a bag, and the potential loss is at most one. These cases cover endpoint ties, missing matched vertices, and all small r,u.
- Matching-only lower bound is inductive: if all match endpoints' intervals intersect, the bag contains a nonedge; otherwise choose disjoint intervals of one matched pair and at a gap endpoint every vertex from the other matched pairs must be present. The 3x2 rectangle obstruction uses the vertex of globally least right endpoint: its two neighbors are both in that bag and have a common column. This rules out depth one, without relying on unformalized interval-graph theory.

## Stronger reusable terminal budget

Write r=|R|, f=|D|, u=|U|, m=|M| and
Phi=r+m+min(r,max(0,floor((r+u-2)/2))).
Every allowed step satisfies BOTH f' >= f-2 and r'+f' >= r+f-2, since row consumption loses at most one fresh label. For any legal state and n>=1,

    Phi>n, f>=2n, r+f>=2n+3  ==>  p(state)>n.

Proof by induction: r=0 reduces to matching-only. Otherwise if f>=3, apply the geometric descent and inherit all three inequalities for n-1. At n-1=0 the new f>=1 and r+f>=3, so either a match survives, a row contains two fresh vertices, or two active rows share a fresh column. Hence the state is not complete. If f<3 then n=1, f=2 and r>=3, which contains the 3x2 obstruction. Initially n=L(k)-1 and r=k>=3, f=s>=2n, proving exactly the stated threshold. This avoids tracking the equality-history of fresh-label losses; it applies to any legal state, not just the initial rectangle.

## Kernel-checked formalization (lower bound)

`RookLowerAgent7.lean`, exact Git blob `b36e85d602fbf636a2413db7561e563a58984c4c`, SHA256 `33adbae9f2d6b2e6497523829c23a3df5e2473df927054d271d50faf5af7229a`. Lean 4.36.0-rc2, compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, import Std only. Run `lean RookLowerAgent7.lean`. Actual kernel replay succeeded with exit 0. Both `Rook.rook_lower` and `Rook.rook_lower_two` have precisely [propext, Classical.choice, Quot.sound] as printed axioms, no sorryAx. The formalized results are universal in k,s, not finite tests or native_decide.

The representation is a predicate on Nat x Nat with adjacency iff both coordinates differ. Rect k s is exactly i<k and a<s. A Model assigns closed nonempty natural integer intervals contained in 0..N with edges intersecting. RankLE 0 is induced completeness; RankLE(n+1) is completeness or a Model all of whose bags have RankLE n. This is the starred source recurrence: consecutive bag membership gives one such interval for each vertex (first and last occurrence), and conversely these intervals give a finite path-decomposition indexed 0..N, covering every vertex and edge. Allowing a complete leaf at any depth means depth at most n, as required. The source definition and question were independently inspected via indexed mirrored arXiv:2612.04784v1 text (pp.3–4,17); official PDF/page image was unavailable. The present file directly formalizes the interval representation and lower bound; the above equivalence, upper bound and chromatic number are mathematically checked here but not claimed kernel-checked in this first checkpoint. They are separate formalization obligations. The theorem statements are

    Rook.rook_lower (k s : Nat) (hk : 3 <= k) (hs : 2*L k-2 <= s) :
      not (RankLE (L k-1) (Rect k s))
    Rook.rook_lower_two (s : Nat) (hs : 3 <= s) :
      not (RankLE 1 (Rect 2 s)).

This review is independent of Agent4 and Agent13. The full analytic companion verdict and formal lower proof strengthen confidence in the deterministic route to the original negative answer; no new original count is asserted.
