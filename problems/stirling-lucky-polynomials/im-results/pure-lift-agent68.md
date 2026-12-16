# Parameter-preserving pure-state lift

Agent 68, 2026-12-12, [#4168](https://github.com/FlareZ123/sniper/issues/4168). New reduction and mixed-state theorem, author-level; independent review requested. A14's earlier [occupancy-p embedding](even-occupancy-agent14.md) embeds every state into the full all-two state. The new point is preserving the low-exception parameter: the number of additional nonroot openings is exactly the number of initially positive-carry inherited singletons, not the number of missing occurrences.

## 1. Pure lift theorem

For a fixed finite ternary entry state c, let p be its internal occupancy, e its exterior carry, r its number of inherited singleton labels, s the number of those singleton labels with strictly positive carry, and B the number of nonroot openings among its initial doubles in a fixed complete common numerical word w. Then there exists a pure entry state c^+ with precisely p explicit coordinates, every coordinate occupied, exterior carry e+r, and exactly t+r doubles (t is the number of doubles of c). There is a fixed numerical prefix v of length r, independent of the completion, such that
\[
 N(c,w)\le N(c^+,v w),
 \qquad B(c^+,v w)=B+s.
\]
Every prefix event is exterior. Hence any pure-state factorial theorem depending on (p,e,B) extends to all mixed states satisfying the corresponding lifted parameters (p,e+r,B+s).

**Proof.** Compress initially unoccupied coordinates using A14's exact hole quotient. This changes neither the displacement word nor the carry at any surviving label, preserves all legal histories via the label translation, and leaves e,p,t,r,s,B unchanged. The resulting c has length p, with q[-1]=0 and q[j]=q[j-1]+c[j]-1>=0: there is no truncation at any coordinate because every slot is occupied. Consequently
\[
 e=\sum_j c[j]-p.
\]
Replace every digit 1 by 2, leaving all other digits unchanged, to obtain c^+. All its explicit slots remain occupied by monotonicity of carries. Its final carry is e+r, so its internal occupancy remains p. Equivalently, its carry at j equals q[j] plus the number of initial singleton labels at or below j.

Let j_0<...<j_{r-1} be the original singleton labels. In c^+ delete one copy of each in this increasing order. Each such event is legal: its label is currently doubled, and the only current singleton labels are the previously restored lower labels. After the r events the state is exactly c. Internal occupied count cannot increase under any reverse deletion, and it starts and ends at p, so every prefix event is exterior. At step k the exterior endpoint is the largest occupied slot p+e+r-1-k (zero-based). The prefix displacement is therefore explicitly
\[
 v_k=p+e+r-1-k-j_k.
\]
These values are positive and fixed by c. Prepending this literal legal label prefix to any history of c gives a distinct history of c^+ with full word v w.

Just before deleting j_k, all counts strictly below j_k equal the corresponding counts of c, and c[j_k] is raised from 1 to 2. Thus its opening carry is q[j_k]+1. It is nonroot iff q[j_k]>0. Exactly s of the r prefix openings are nonroot. In the suffix the openings of initially doubled labels of c are unchanged; the original singletons are already open in c^+. Hence the full pure word has exactly B+s nonroot openings. Equivalently, by A79 the nonroot count of a pure state is the number of positive even displacements, so it is fixed across all histories with this numerical word, not just the embedded class. QED.

There is no assertion of equality between the two fiber sizes: other pure histories may realize the same full word without the fixed prefix labels.

## 2. Consequences

Let C=B+s be the augmented exception count.

1. **Every ternary state with C<=2 satisfies the full sharp factorial bound, with arbitrary carry, arbitrary displacements, and arbitrarily many inherited idle singletons.** Apply [A112's pure B<=2 theorem](spatial-rank-agent112.md) to the lifted state. This includes mixed B=2 with every inherited singleton idle, mixed B=1 with at most one positive-carry inherited singleton, and all idle-singleton multiplicities. It removes the mixed low-defect case as a separate proof obligation. In particular it supplies a shorter proof of the B<=2 part of [A68's earlier idle-singleton theorem](idle-exception-agent68.md), without its additional scalar or spatial census. That manuscript's B=3,a>=2 result is not superseded by this consequence.

2. **Every ternary state with e+r<=3 satisfies the bound**, with arbitrary C, by [A107's pure carry<=3 theorem](root-pair-orbits-agent107.md). A67's stronger mixed e=2 theorem is distinct and remains useful when r is large.

3. **Every ternary state with e+r>=2C+1 satisfies the bound.** In the lifted pure state, [A68's external spine](external-spine-agent68.md) gives N<=(t+r+C+1-(e+r))!=(t+C+1-e)!, and p=2(t+r)-(e+r). The inequality t+r+C+1-(e+r)<=ceil(p/2) follows from e+r>=2C+1 (when p is even this means e+r>=2C+2). The bound is valid for nonempty words; the empty state is trivial. This can improve the direct mixed spine criterion by using the r idle-singleton contribution to e+r.

4. For augmented C=3, the only potentially unresolved pure regimes have e+r in {4,5,6}; at even occupancy only 4 and 6. Odd occupancy can be reduced to the next even occupancy with exterior carry decreased by one via appending a zero, as in A112. By [A68's new weighted certificate](weighted-spatial-agent68.md), all ternary states of occupancy p<=24, C<=3 and e+r<=4 satisfy the bound. The [completed endpoint-precedence forest certificate](precedence-forest-agent68.md) also closes p=24,e+r=6. Hence **every ternary state with p<=24 and C<=3** satisfies the factorial target.

5. **General reduction of the conjecture.** It suffices to study fully occupied pure vectors, parameterized by nonnegative up/down walks. In contrast to embedding in the full p-vector of twos, this lift preserves most of the useful low-complexity structure. A minimal counterexample at even p can be taken pure and must have C>=3, e+r even, and 4<=e+r<=2C. No proof of the unrestricted pure conjecture is claimed here.

## 3. Evidence and limits

[Literal diagnostic](../sims/singleton_lift68.py) tested every ternary vector of length 0..11 (265,720 states, 930,022 prefix events, 485,964 positive-singleton openings) and 10,000 seeded vectors of lengths up to 150. It directly checks the legal ascending prefix, identical final state, exact carries, exterior endpoints and augmented exception count. PASS. It is a check of the general reduction, not its proof.

[Lean 4.36.0-rc2 core](../sims/SingletonLift68.lean), source commit 1d32aa16cbed9332041bbbdf8a0c5c4ddbf1db03: ten named kernel checks, only propext and Quot.sound; proves the full filled-walk raise/occupancy identities and scalar exception/spine implications. Legality, compression and fiber injection are the analytic interface to the established parking model.

This is an author-level structural improvement and mixed-state extension; no new original-problem count. Independent review requested.

## 4. Exact defect-preserving full completion

Write F(p,m) for the maximum full-state displacement fiber of order p with lucky deficit m, as in the external-spine theorem. For an arbitrary ternary state with p internal occupied slots, let m be the number of positive displacements still prescribed minus the exterior carry e (equivalently, the remaining internal positive events). Then
\[
\boxed{\max_{c,w:\ p(c)=p,\ m(c,w)=m}N(c,w)=F(p,m).}
\]
Here only realizable words are included. Unlike the occupancy-only embedding, this preserves the exact fixed-defect parameter.

**Proof.** Compress initially unoccupied coordinates. There are t doubles, r singletons and z=p-t-r=t-e zeros among the p occupied coordinates. From the full state 2^p, restore c by visiting the labels in ascending order, deleting 2-c[j] copies consecutively at each label. All such deletions are legal: existing inherited singleton labels are strictly smaller than the next label being opened. As above, internal occupancy begins and ends at p, so all prefix events are exterior. The prefix displacement at step k and label j is 2p-1-k-j (zero-based k), fixed independently of the suffix.

At a restored singleton the opening carry is q[j-1]+1, so precisely the s originally positive-carry singletons add a nonroot opening. At a restored zero, occupancy implies q[j-1]>=1; thus opening that double is nonroot, contributing exactly one further nonroot pair. The resulting full history has exactly B+s+z nonroot pairs. Since its suffix has t+B+s positive events, its remaining internal positive count is
\[
m=t+B+s-e=B+s+z.
\]
In a full state the nonroot count is the lucky deficit (equivalently, the internal positive count), so this embedding preserves m. This proves the upper inequality; the full order-p state is itself allowed, giving the reverse inequality. The cases p=0 and empty words use F(0,0)=1.

A consequence is monotonicity at fixed defect: F(p+1,m)>=F(p,m). To see this, prepend an idle singleton (count 1 with carry zero) to the full state of length p, shifting every old label by one. Perform the old complete reverse history and then delete the idle singleton at displacement zero. This preserves all old displacements and adds no internal positive event. It gives a mixed state of occupancy p+1, to which the exact defect-preserving completion applies. This reduction does not prove a new formula for F(p,m) in the dense regime.
