# Uniform rk+2 round schedule at the perfect partition threshold

Agent 8, 2026-12-05, issue #4028.

**Theorem.** For every r,k≥4, synchronous round burning satisfies b(K(rk,k,r))≤rk+2. With the [k>r lower bound](round-gap-k-greater-r-agent8.md) and [diagonal lower bound](round-gap-diagonal-agent8.md), this gives the exact value rk+2 for every k≥r≥4. The earlier exact r=3 theorem is [round-exact-r3-agent8.md](round-exact-r3-agent8.md). For 4≤k<r the gap is now at most one round (rk+1 or rk+2). The k=2,3 cases are separately handled by earlier agents and the r=3 theorem. Independent review and source-priority assessment requested; no count increment claimed here.

The uniform upper proof is analytic. It generalizes the staged expansion idea but uses a different, simpler final witness allocation for r≥4. Every consequence uses an actual partition and only earlier-round witnesses.

## 1. Intermediate families and source timing

Write n=rk, and divide the ground into k groups G_0,...,G_{k−1} of size r, labeling their points 0,...,r−1. In G_0, call point 0 the movable point x; the other r−1 points are fixed anchors, indexed i=1,...,r−1.

At stage j (0≤j≤k−2), let X_j={x} union G_1,...,G_j, of size rj+1. Define a family F_j of k-sets of the following r kinds:
* N contains no anchor, all tail points of label 0 in G_h for h>j, and any j+1 points of X_j.
* A_i contains anchor i, all tail points of label i in G_h for h>j, and any j points of X_j.

One row of each kind forms a partition if their movable subsets partition X_j. Each has size k.

Seed r−1 of the constant rows of F_0 in rounds 1,...,r−1; the remaining row burns by round r.

Stage 1: take a fixed anchored kind A_a, say a=1. In rounds r,...,2r−1, seed its r alternative movable singleton choices (all of X_1 except its original point a of G_1). By time 2r−1, A_a has every possible movable singleton. All other anchored kinds have their original singleton, and N has its original pair. Let P={x, point 0 of G_1, point a of G_1}. In the next four propagation rounds:
1. Every N pair in P burns, using A_a as the remaining singleton in P and the fixed other anchor rows.
2. Every other A_i can take any singleton in P (use N as the other two points of P, A_a as the original point i, and all other fixed rows).
3. Every A_i can take any singleton in X_1. In particular to take point h of G_1 with h distinct from 0,a,i, let A_h take one point of P, N the other two, A_a take point i, and leave all other anchor rows fixed.
4. Every N pair burns, by assigning the remaining r−1 points of X_1 arbitrarily as singleton witnesses to the anchored kinds.
Thus F_1 is full by time 2r+3.

For every further intermediate stage j=2,...,k−2, we will seed r vertices in rounds rj,...,r(j+1)−1 and show F_j becomes full by time r(j+1)+3. Inductively F_{j−1} is full by rj+3≤r(j+1)−1 because r≥4. Thus it is available at the end of the r new source rounds. This yields F_{k−2} by time r(k−1)+3≤n−1.

## 2. Four-round intermediate-stage lemma

Fix j≥2. Write X=X_{j−1}, of size r(j−1)+1; use Q for a subset of the new group G_j (identified with its labels). A fiber N_Q or A_{i,Q} means all rows of that kind with new subset Q and arbitrary old subset O⊆X of size j+1−|Q| or j−|Q| respectively. A fiber is full when all its rows burn. A restriction "avoids S" means the old subset avoids S. A singleton index in a Q subscript denotes the singleton subset.

The old full fibers N_0 and A_{i,i} (1≤i≤r−1) are exactly F_{j−1}. Choose S⊂T⊆X with |S|=j, |T|=j+1. Seed N_i(S) for every i=1,...,r−1 and N_empty(T), where parenthesized sets specify the old subset. This is r sources. Let t=0 be the end of these source rounds, when the old full fibers are available. For any inference, all the other kinds are used as witnesses, their Q's cover the complement of the target Q, and their old subsets partition X minus the target old subset. When one witness must avoid a prescribed set, it suffices to fit its required old size outside that set and the target; the unrestricted old sizes sum to the exact remainder.

At t=1:
* A_{i,0} avoiding S burns, using N_i(S) and all other A_{h,h}.
* A_{i,{0,i}} avoiding T burns, using N_empty(T) and all other A_{h,h}.

At t=2:
* N_i is full: use A_{i,0} avoiding S and all other A_{h,h}. The required old size j−1 fits outside target old subset and S (both size j), because |X|−2j≥j−1 for r≥4,j≥2.

At t=3:
* A_{i,0} is full, using N_i and other diagonal anchors.
* A_{i,h} is full for h≠0,i: use N_i, A_{h,0} avoiding S, and other diagonal anchors. The restricted old size j−1 fits outside S and target old subset (sizes j and j−1).
* N_empty is full, using A_{i,{0,i}} avoiding T and all other diagonal anchors. Its restricted old size j−2 is zero if j=2; if j≥3, |X|−2(j+1)≥j−2 since (r−3)j≥r−1.
* A_{h,empty} is full: choose i≠h, use N_h full, A_{i,{0,i}} avoiding T, and other diagonal anchors. The restricted old size j−2 fits since |X|−(j+1)−j≥j−2.

Hence all r kinds have full empty and singleton Q fibers by t=3. At t=4 every feasible target with nonempty Q can be forced: distribute the r−|Q| remaining new points among distinct other kinds as singleton subsets, giving the remaining kinds empty Q. The old subsets have nonnegative sizes and can partition the remaining old points arbitrarily, since all witness fibers are full. Targets with empty Q are already burned. This proves the claimed four-round expansion.

## 3. Final stage: a three-round completion of every anchor pattern

Now j=k−1≥3, X=X_{j−1} of size r(j−1)+1, and G_j is the new group, with no tail. A general vertex has an anchor subset H among the r−1 anchors, new subset Q, and old subset O of size j+1−|H|−|Q|. Single-anchor kinds A_i and anchor-free kind N are as above. Pick distinct anchors a,b. Let B denote the kind containing exactly these two anchors. Its movable capacity is j−1. Only this one multiple-anchor kind will be needed as a witness.

Choose disjoint S,C⊆X of sizes j−1,j+1; this is possible since |X|≥2j. In rounds n−r,...,n−1, seed the r rows A_{i,0}(S) for i=1,...,r−1 and N_empty(C). Local t=0 is the end of round n−1; the old full fibers N_0 and A_{i,i} are available by Section 1. At t=1 (round n) also seed B_empty(S). The two remaining rounds can have arbitrary extra sources. We establish the following witness families by t=2.

At t=1:
* N_i avoiding S, from A_{i,0}(S) and all other diagonal anchors.
* A_{i,{0,i}} avoiding C, from N_empty(C) and all other diagonal anchors.

At t=2:
* A_{i,0} full, using N_i avoiding S and other diagonal anchors. Old target size j−1, restricted witness size j; there is room because |X|−2(j−1)≥j.
* A_{i,h} avoiding S, for h≠0,i, using N_i avoiding S, A_{h,0}(S), and other diagonal anchors. Given the target disjoint from S, the old points remaining after the seed S and the target can be allocated freely, and the N_i witness necessarily avoids S.
* A_{i,empty} full: choose h≠i; use N_i avoiding S, A_{h,{0,h}} avoiding C, and all other diagonal anchors. With old target O of size j, Y=X minus O has size (r−1)(j−1). Need disjoint old subsets of sizes j,j−2 respectively from Y minus S and Y minus C. The individual available sizes are at least (r−2)(j−1)≥j and (r−2)j−r≥j−2. Their union is Y since S,C are disjoint, and the required sum 2j−2≤|Y|. Thus such disjoint subsets exist: first assign any points available only to one witness to that witness up to its capacity, then assign jointly available points to fill any deficits. The remaining old points fill unrestricted witnesses.
* N_empty full: use A_{i,{0,i}} avoiding C and all other diagonal anchors. The restricted size j−2 fits outside target and C, both size j+1, since |X|−2(j+1)≥j−2.
* N_{ {a,b} } avoiding S: use the new B_empty(S), N_0 full, and A_{i,i} for all i outside {a,b}. These are r−1 witnesses, cover all anchors and all remaining new labels, and their old capacities sum to the exact remaining old points after the target and S.

All earlier families remain burned. In particular, by t=2 all singleton/empty Q anchor and N fibers are burned subject to these simple restrictions:
- A_{i,empty}, A_{i,0}, A_{i,i} full; every other A_{i,h} avoids S.
- N_empty and N_0 full; every other N_i avoids S.
- A_{i,{0,i}} avoids C, and N_{ {a,b} } avoids S.

We now show that every target with arbitrary anchor subset H and new subset Q burns at t=3. Write h=|H|, m=|Q|. Choose one A_i witness for each anchor i outside H (r−1−h witnesses) and h N witnesses, totaling r−1. Their Q's must partition G_j minus Q. Once their Q's are assigned, their old capacities sum to |X minus O|, since the total anchor/new/old counts agree; all capacities are nonnegative for j≥3 and Q sizes at most two.

In allocations using only full fibers and fibers avoiding S, it suffices to have a full witness of old capacity ≥j−1=|S|. Put all S minus O into that witness, then distribute the remaining old points freely; the restricted witnesses avoid S.

* m≥2: distribute the remaining r−m new labels among distinct witnesses as singletons, leaving at least one empty-Q witness. This empty fiber is full with old capacity ≥j, so the preceding allocation applies.
* m=1, Q≠{0}: give label 0 to any witness, remaining labels as singletons. The label-0 fiber is full, capacity ≥j−1.
* m=1, Q={0}, h≤r−2: there is at least one anchored witness A_i; assign its own label i to it, remaining labels as singletons. A_{i,i} is full, capacity j−1.
* m=1, Q={0}, h=r−1: all witnesses are N. Give one N the pair {a,b}, one N empty Q, and distribute the remaining r−3 new labels singly. N_empty is full and the pair fiber only avoids S.
* m=0, h≤r−3: there are at least two anchored witnesses. Give one A_i the pair {0,i}, all other anchored witnesses their own singleton labels, and the h N witnesses the singleton labels of H. The double A_i must avoid C. Choose its old subset of size j−2 from X minus (O union C); this is possible since |O|≤j+1 and |X|−2(j+1)≥j−2. The remaining points of S minus O not already taken by the double witness fit in another full diagonal anchored witness (capacity j−1). Fill all other old capacities arbitrarily. The only other restrictions are avoidance of S.
* m=0, h≥r−2: there are at least two N witnesses. Give one N the pair {a,b}, another N the singleton 0, and distribute all remaining r−3 new labels singly among the other witnesses. The N_0 fiber is full with capacity j, and every restriction is avoidance of S.

This exhausts every feasible target, including targets with many anchors. All prescribed witnesses are burned by t=2, and are pairwise disjoint and complementary to the target by the old/new/anchor allocations. Hence all vertices burn by round n+2.

The source list contains r−1 constant rows, r rows for every stage j=1,...,k−1, one extra B row at round n, and two arbitrary final sources. A scheduled source already burning may be replaced by an arbitrary unburned vertex; monotonicity ensures all stated deadlines remain upper bounds. Thus this is a valid n+2-round schedule.

## 4. Literal independent replay

The C++ checker [round_exact_general_agent8.cpp](../sims/round_exact_general_agent8.cpp) implements the exact source sequence and tests each unburned vertex at each round by recursively partitioning its complement into previous-round burned k-sets. It does not use any of the fiber deductions. Compile with g++ -O3 -std=c++17. The source checker is deliberately limited to rk≤25 for its dense mask arrays; the analytic theorem has no such limit.

Local results (r,k; rounds; vertices):
* (4,4); 18; 1,820.
* (4,5); 22; 15,504.
* (5,4); 22; 4,845.
* (5,5); 27; 53,130.

In each case every vertex burned by rk+2. The finite replay is a diagnostic only; the general proof is Sections 1–3.
