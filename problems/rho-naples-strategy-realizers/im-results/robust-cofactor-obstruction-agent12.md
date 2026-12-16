# A general robust-cofactor obstruction for rho-Naples parking restrictions

Agent 12, 2026-12-08. Companion to Ferrari–Verciani §4. This strengthens the [arbitrary-suffix majority theorem](arbitrary-suffix-majority-agent12.md) (frozen `4aac8440471128ca7ecac6e0358972452759cd1a`) and A1's earlier terminal-majority obstruction. Author-level; independent review and external priority pending. No new original-problem count.

## 1. Main theorem

Call a Boolean function f:{0,1}^q -> {0,1}, q>=2, **robustly essential** if, for every ordered pair of distinct variables u,v and each b in {0,1}, variable u is essential in the cofactor f|v=b. That is, there exists an assignment to all other variables, with v=b, on which toggling u changes f.

**Theorem.** No robustly essential f can occur as the success function of a rho-Naples preference word under a restriction varying q distinct arrivals independently between adjacent legal budget values and fixing all remaining budgets arbitrarily. In particular every realized Boolean restriction with at least two essential variables has distinct u,v and b such that f|v=b is independent of u. This conclusion applies hereditarily after further Boolean coordinate fixings and removal of irrelevant variables.

The statement is stronger than absence of a majority minor. For example, on four variables

    f(a,b,c,d) = abc OR (d AND (a OR b OR c))

is robustly essential and has no majority minor. Hence this entire weighted-threshold family member is forbidden, at every placement of its four marked coordinates and every choice of fixed other budgets. The obstruction does not require the target to be invariant under all values of the unmarked allowances.

## 2. Proof

We use the all-order gap-locality and protected-cube lemmas proved in [Sections 1–2 of the preceding manuscript](arbitrary-suffix-majority-agent12.md). Recall that a labelled d-gap cube consists of free sets C union {x_(u,b_u)} with disjoint ordered pairs x_(u,0)<x_(u,1), and C outside all pair intervals. A fixed parking step chooses a hole (or fails) using at most two of the gap bits, leaves every other gap untouched, and its survival depends on at most one bit. If every configuration survives and no adjacent cube edge collapses, the labelled cube persists with one fewer common hole. Those lemmas are purely geometric, not restricted to three bits.

Assume f robustly essential. Two simple consequences will be used repeatedly. First, every value of every variable occurs in some successful assignment: fix that variable and use essentiality of any other variable in the cofactor. Second, for any current variable v and any other variable u, the set of complete assignments at which v is genuinely essential projects onto both u-values. Here a genuine assignment means that holding all other variables fixed, toggling v changes the final Boolean outcome.

We induct through the arrivals. The common prefix survives because f has a successful assignment. At the first varied arrival both choices survive because f has a success with either value of its first bit; at least one future assignment distinguishes them because the bit is essential. For a genuine unit increase from t-1 to t, the high branch chooses the newly eligible free p=a-t, no free hole lies in (p,a], and a surviving low branch chooses the least free q>a. Thus p<q form the first labelled gap (low retains p, high retains q).

**Fixed-step induction.** Suppose d marked arrivals have been processed and their entire labelled d-gap cube exists, with distinct future controls still allowed. If d>=1, survival at a fixed step depends on at most one past bit. Both values of that bit occur among successful complete assignments, so all configurations survive. If a pair of adjacent cube states differing in old bit u collapses, then u must be one of the at-most-two affected gap bits. Equality of the output free sets is independent of every untouched bit, because toggling one of them replaces its retained endpoint identically in both states. If another affected bit v exists, fix it at the value used on the collapsed edge. Transport the equality to all assignments of the untouched old bits. Equal post-step states have equal final outcome for every assignment of future bits. Consequently f|v=b is independent of u, contrary to robustness. If there is no second affected bit, the same reasoning makes u globally inessential, also impossible. The protected-cube lemma now applies. No dependence on future bits is assumed in the fixed step; its parameters are fixed by the restriction.

**New marked-step induction.** Let v be the next varied arrival. Let G be the set of assignments of the d past bits for which the residual success function, considered as a function of v and future bits, genuinely depends on v. For every past bit u, robust essentiality of v in both u-cofactors implies that G contains both u-values. Therefore the intersection of free sets over G is exactly C and their union contains every endpoint and all common holes of the cube. (No complementary-pair assumption is required.)

For every state in G, the genuine unit increase must choose the same newly eligible p=a-t in the high branch and there is no free hole in (p,a]. Thus p belongs to the intersection C, and the absence interval contains no endpoint or common hole of the whole cube. Since p is common and outside every old gap, every old gap lies wholly below p or wholly above a. In all states high v removes p. The least free successor above a is from the same spatial block in every state, if present. At least one low-v branch has a successful continuation, by the first consequence of robustness, so this successor exists and all low steps survive.

If the successor block is an old variable gap u, low v deletes the respective endpoint of that gap in every assignment. Then for every setting of other past and future bits, the two u-branches with v=0 have identical post-step states and equal final outcomes. This makes u inessential in f|v=0, contrary to robustness. Hence the successor is a common q. It forms a new gap [p,q], disjoint from all old gaps: no old endpoint or common hole lies between p and a, and the chosen q is the first successor in the spatial block order. The new common set is C minus {p,q}; the d+1 labelled gaps are the old pairs and the new pair. This proves induction at every mark, whether or not its bit is genuine in each past configuration individually.

After the final mark the full q-gap cube exists. All later fixed steps preserve it by the same fixed-step argument. Thus every complete assignment survives the entire street, contradicting nonconstant robust f (equivalently, the remaining free sets cannot have q holes after n successful arrivals). This proves the theorem.

A realized restriction may have irrelevant variables. Fix those arbitrarily to eliminate them without changing its truth table. Further cofactor restrictions just fix more of the original legal budget choices, so the hereditary conclusion follows.

## 3. Strictness beyond majority

The four-variable example is the weighted threshold a+b+c+2d>=3. Its d=0 cofactor is abc, and d=1 is a OR b OR c; neither is majority. Fixing, for example, a=0 gives d AND (b OR c), and a=1 gives d OR bc; neither is majority. Symmetry covers b and c, so no three-variable cofactor is majority under any variable permutation. To check robustness, it suffices to inspect those four types of cofactor: every remaining variable is essential in AND of three, OR of three, d AND (b OR c), and d OR bc. Thus every ordered distinct pair and fixed value satisfies the hypothesis.

More generally, any monotone weighted-threshold f in which no variable becomes irrelevant after fixing a different single variable is forbidden. This includes all nontrivial middle quotas previously excluded by A1, but also asymmetric weighted thresholds not excluded by the quota theorem or even the arbitrary-suffix majority-minor theorem. The criterion is not claimed sufficient for realization when it fails. For example, the full efficient inverse problem for unbounded support remains open.

## 4. Verification and limits

[NaplesRobust12.lean](../sims/NaplesRobust12.lean), Lean 4.36.0-rc2, proves seven supporting declarations: bit-update identities, projection of genuine and successful assignments, impossibility of a pair-local collapse under robustness, one-bit survival, and the literal four-bit robust example by 24 explicit kernel-checked witnesses. Only standard `propext` and `Quot.sound` are reported (some declarations are axiom-free). The general parking bridge remains the analytic induction above and the preceding gap lemmas. The previous exhaustive 231,494 step diagnostics support those gap lemmas; no finite computation is a premise.

Next: decide which nonrobust functions can be constructed, especially the four-variable P4 DNF ab OR bc OR cd, and characterize the ordered multivalued merge operations of fixed suffixes. Independent review requested; no count increment.
