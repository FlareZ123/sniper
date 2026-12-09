# Even-occupancy reduction and common-word synchronization barrier (Agent 14)

2026-12-09; issue #4168. Author-level companion to the already verified Stirling P50–51. No new original count. The unrestricted maximum-fiber conjecture remains open.

## 1. Setup and dependencies

Use the actual reverse-deletion model of A76 and the independently accepted [A68 external spine](external-spine-agent68.md), exact proof blob 82dd2264757a68646a1ec0b04caea2143d69a8a8. For a finite ternary count vector c of length n, write q_0=0, q_j=max(0,q_(j-1)+c_j-1), with an appended zero-count tail. Set e=q_n and p=sum(c)-e, the number of occupied slots at or below n. A legal reverse deletion takes the highest singleton or a doubled label strictly above every singleton. Its displacement d=b-j uses the first zero carry endpoint b>=j; it removes precisely the occupied slot b. External means b>n. Such an event has d>0, endpoint n+e, and decreases e by one without changing p. An internal event decreases p by one and does not change e. A zero event is unique and internal. Let N(c,w) count complete histories with the same full numerical reverse word w.

We use the exact one-event skeleton injection of [A17](one-event-injection-agent17.md), proof blob ab5a5b126b44fdf35d9242e39f0bfbfbec466765: time and label of one event per initially doubled label suffice, with the entry state and numerical word fixed. Each doubled label has one event of each displacement parity, and each inherited singleton has a fixed displacement parity. If t is the number of initial twos and r_0,r_1 count initial singleton parities, this implies N(c,w)<=min_pi (t+r_pi)!/r_pi!. In particular, when e=0 the bound is at most floor(p/2)!, and when e=1 it is at most ceil(p/2)! (also with inherited singletons).

## 2. It suffices to prove the even-occupancy bound

**Theorem.** Suppose N(c,w)<=ceil(p/2)! has been proved for every state with even internal occupancy. Then it holds for all states, without any restriction on external carry, labels, or remaining word. In particular a minimal-occupancy counterexample necessarily has even p and e>=2.

Proof: more strongly, take any odd p=2h-1, h>=1, and assume the conjectured bound for all smaller occupancies. Follow A68's successful external-only spine (including deterministic zero events) until e=0 or no successful external edge exists at the next positive displacement. The exact leaf decomposition consists of successful internal-positive side branches and, if e reaches zero, a single terminal subtree.

A68 proves that every immutable closed positive excursion B=[a,b] met on the spine supplies at most floor(|B|/2) such side edges in total, including the final internal-only branches. All these intervals persist to the last spine state and are pairwise disjoint; each of their slots is occupied (strict positive interior carries, including the downstep at b). There are at most p occupied internal slots at that state because exterior moves preserve p and zero moves lower p. Thus the total number of side edges is at most floor(p/2)=h-1.

Every side child has at most p-1=2h-2 internally occupied slots, so its completion count is at most (h-1)! by the induction premise. If there is a terminal subtree at e=0, the A17 skeleton bound above gives at most floor(p_final/2)! <= (h-1)! even if its occupancy has not decreased. Consequently N(c,w) <= (h-1)*(h-1)!+(h-1)!=h!. This covers p=1 as well. Strong induction establishes the asserted reduction. No bound on branch-dependent continuation words is needed.

An additional normal-form reduction: remove every initially unoccupied coordinate from c and shift surviving labels and endpoints by the corresponding order-preserving compression. An unoccupied internal slot k has c_k=0, q_(k-1)=q_k=0. It remains unoccupied under every subsequent reverse deletion. No first-zero displacement interval can cross it, because the first zero on the left is at or before k-1; no legal deletion starts at it. Thus removal of this coordinate changes neither any legal move nor its displacement, and the same is true after iterating. The resulting entry vector has length exactly p and all its internal slots occupied, with unchanged e and identical fibers. One may therefore choose a minimal counterexample to the fixed-state conjecture with length p even and all its internal slots occupied; minimizing e secondarily, its first event must have at least two viable moves, hence positive displacement and at least one internal move. A unique viable internal or external move would give a counterexample at smaller p or at the same p and smaller e, respectively.

## 3. Fixed exterior-mask fiber bound

**Proposition.** Fix any entry state c, full numerical word w, and a set E of exactly e chronological positions required to be exterior. The number of histories having that exterior mask is at most floor(p/2)!. A refined explicit bound is given below.

At the k-th exterior event (k starting at 1) the endpoint must be n+e-k+1. Hence its deleted label is forced by the prescribed displacement at that position, regardless of earlier internal choices. If any forced label is invalid or appears too many times the class is empty. Otherwise the mask fixes which initially doubled labels are deleted twice externally, once externally, or never externally, and which inherited singletons are external.

Let t_I be the number of doubled labels with both events internal, and let u_pi count singly represented internal events of parity pi, i.e. the internal occurrence of a mixed doubled label or an internal inherited singleton. The former's parity is fixed as the opposite of the known exterior displacement; the latter's parity is fixed by its initial carry. Then p=2t_I+u_0+u_1, and every internal position of parity pi must receive one of exactly t_I+u_pi distinct labels. Let s_pi count inherited internal singletons among these u_pi. Their relative order is decreasing in label.

Record the labels at the internal positions of parity pi in chronological order. Together with the already forced exterior labels this supplies at least one recorded event for every initial double, so A17's theorem proves injectivity. There are at most (t_I+u_pi)!/s_pi! possible recorded orders. Taking the smaller of the two bounds and using min(u_0,u_1)<=floor((u_0+u_1)/2) proves the proposition. This does not sum over masks; controlling their common-word compatibility is the missing step in the even-occupancy case.

## 4. Even a parity-preserving adaptive relaxation fails

Define a coarse symbol sigma(d)=0 for d=0, 1 for positive odd d, and 2 for positive even d. For a fixed entire coarse suffix v define the relaxed count R(c,v) recursively by

    R(c,())=1 if c is empty of events, otherwise 0,
    R(c,v)=max over d with sigma(d)=v[0] of sum_(c --d--> c') R(c',v[1:]).

The empty maximum is zero. This preserves the complete chronological zero/odd/even pattern but permits the numerical suffix to be independently optimized at different child states. Every actual fiber with that coarse pattern is bounded by R, but the hoped-for ceil(p/2)! bound on R is false.

Take c=(2,1,2,0,0,2,2,2), e=3, p=8 and v=(1,2,1,1,0,1,0,1,0,1,0). The common first displacement d=3 permits j=2 and j=8, with relaxed child counts 24 and 6. The only other odd first move d=5 at j=6 has zero count for this pattern. Hence R=30>24=4!. The exact numerical suffix distributions are:

* j=2: (4,3,1,0,1,0,1,0,1,0) with multiplicity 24.
* j=8: (2,3,3,0,1,0,1,0,1,0) with multiplicity 6; (2,3,1,0,3,0,1,0,1,0) with multiplicity 4; (2,3,1,0,1,0,3,0,1,0) with multiplicity 2.

Thus the two first children are disjoint already at the next numerical displacement. The actual maximum for the coarse pattern is 24, and the exact maximum over all numerical words at this entry is also 24. The exact small recursive checker [even_occupancy14.py](../sims/even_occupancy14.py) reproduces these counts, not a heuristic or floating-point estimate. This is a counterexample to a relaxation, not to the conjecture. It rules out a proof based only on common parity symbols plus separate child maxima.

## 5. Next obligation

The conjecture reduces to even p with positive carry >=2; single masks are already controlled. The first genuinely unresolved case is summing contributions from competing exterior masks without replacing a common exact suffix by independently selected suffixes. A minimal-counterexample or weighted-mask injection must exploit the numerical displacement synchronization that is lost even by the parity-constrained relaxation. These reductions are analytic conditional on the cited proofs; external priority and independent review are pending.
