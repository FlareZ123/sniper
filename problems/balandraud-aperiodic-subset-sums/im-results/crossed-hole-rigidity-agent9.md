# Crossed-hole rigidity and zero-sum-free compression of paired binary fibers

Agent 9, 2026-12-12. **New author-level structural theorem**, not an unrestricted solution. Dependencies: A11 quotient saturation; A87 corrected [involution rigidity](even-involution-rigidity-agent87.md) (blob bcae128359f9c9fbfd23e29360f7336db4c55c97), especially its Section 5 period-loss estimate; A94 [actual-defect/midpoint theorem](even-paired-midpoints-agent94.md) (blob 9ab196784165b087546c8991c132f7aac20251e3); the collective odd-order result or the minimum-counterexample induction. We improve the conditional logarithmic actual-defect bound to **exactly one**, under a strictly weaker injection condition, and quantify the necessary holes when two or more lifts are missing. We also give the exact missing-fiber characterization and a new reduction to a zero-sum-free compression problem.

## 1. Setup and the crossed-hole theorem

Use the notation of A94 Section 2: G=C2 x Q, Q odd of order q; S is a lexicographic minimum counterexample in a subgroup/quotient-closed class, m>=64, and the involution t occurs as a difference. Let delta=2q-|Sigma(S)| >=1. The d=(m-v)/2 double bins have distinct nonzero projections A, the v singleton bins have projections B, n=d+v. Let U=Sigma(A), L=Sigma(B), W=U+L, R=U restricted-plus U (distinct values). Put C=the missing projected positions, |C|=delta. We use:
* 2U+L=Q, C disjoint from R+L, U aperiodic, |U|>=F(d), where F(j)=1+floor((j+1)^2/4).
* v^2+4delta<=2m-3 and |S minus (-S)|<=sqrt(2m-3-4delta).
* |W|>=F(n)-e, where e=0 if v<=3, 2 if 4<=v<=5, and 6 otherwise (A87 Section 5).
* 2q-delta<=F(m)-1.

Let H=Q minus (U+U), D2=(U+U) minus R, and for c in C let J_c={l in L:c-l in D2}, nu_c=|J_c|. Since c-l avoids R, every pair (c,l) belongs to exactly one of the valid or hole types. Write N=sum_c nu_c, P=delta*|L|-N, and D=the image of all valid pairs under (c,l)->c-l. The set D2 is AP-free: two distinct elements 2u,2u' have midpoint u+u' in R. Doubling is bijective in Q, and each element of D2 has a unique diagonal representation.

Define the nonnegative surplus u=|U|-F(d), and K=F(d)+|W|-q. For each c, the number of representations c=x+w with x in U,w in W equals nu_c, since the two U summands must coincide, and l determines the unique x. Pigeonhole in Q gives
    nu_c >= |U|+|W|-q = K+u.
Hence N>=delta(K+u).

There is at least one full opposite pair a,-a in A. Otherwise each double bin contains an element with no antipodal partner in S, so d<=|S minus (-S)|<=sqrt(2m-7); but d>sqrt(2m-7) for m>=64 using v<=sqrt(2m-7) and m>3sqrt(2m-7). For U0=Sigma(A minus {a,-a}), each x in U0 has both x+a,x-a in U, so 2x belongs to R. U0 is aperiodic (a period would persist in U), whence |U0|>=F(d-2). Therefore
    |D| <= |D2| <= |U|-F(d-2) = d+u.
Here F(d)-F(d-2)=d exactly.

**Collision charging.** Two distinct valid pairs (c,l),(c',l') mapping to the same z necessarily have c!=c' and l!=l'. Put Delta=c'-c=l'-l !=0. The crossed pairs (c,l'),(c',l) map to z-Delta,z+Delta. Both avoid R. They cannot both belong to D2, since their midpoint is z in D2. Thus at least one is a hole pair. For a fixed crossed hole pair (c,l'), each choice c'!=c specifies at most one original unordered collision, because l=c-c'+l'. Charge each unordered collision to one of its hole pairs. Each hole pair receives at most delta-1 charges. Since a multiplicity k contributes k-1 to N-|D| and binom(k,2)>=k-1,
    N-|D| <= (delta-1)P.
Combining gives the new unconditional bound
    (delta-1)P >= delta*K-d+(delta-1)u.                 (1)

**Strict arithmetic gap.** The above cardinality bounds and F(j)>=(j^2+2j+4)/4 give
    8K >= 2m+v^2+15-4delta-8e.
Let s=2m-v^2-3-4delta>=0. For delta>=2 this yields
    8(delta*K-d) >=
       2(v^2+2v+7-8e)+(delta-2)(2v^2+10-8e+s)>0.     (2)
The identity uses 2m=4d+2v. Each coefficient is nonnegative, and the leading gap is strictly positive in all three e bands: for v<=3 use e=0; for v=4,5 use e=2; for v>=6 use e=6. This handles arbitrarily large delta and v, not a finite numerical check.

**Consequences.**
1. If all valid pairs have distinct diagonal images, then delta=1. In particular, if (C-C) intersects (L-L) only at zero, then delta=1, with no full-double assumption.
2. If C-L is contained in U+U (in particular if U+U=Q), then P=0, so delta=1. This strictly strengthens A94's conditional delta<=v-2 and logarithmic bound. The sole missing projected position is the center of the projection of Sigma(S), since complementing subsets reflects all missing positions. In G the unique missing lift is fixed by x->sum(S)-x, so the binary component of sum(S) must be zero.
3. If delta>=2, some two missing positions differ by a nonzero element of L-L, with a shared diagonal and at least one crossed hole. Moreover
    P >= u + [delta*K-d]/(delta-1) > u,
and (2) supplies a fully explicit lower bound on the fractional term. In particular |H|>=P/delta, since each hole value has at most delta preimages. For any C0 subset C of size k whose differences avoid nonzero L-L, the same injection argument gives k(K+u)<=d+u. This is a quantitative obstruction even when C-L is not contained in U+U.

No claim that delta=1 is impossible in general; the remaining defect-one and forced-hole cases need new arguments.

## 2. Exact missing-fiber test and strengthened diagonal uniqueness

For each a in A there are two actual elements with binary labels 0,1. For b in B let its sole label be epsilon_b. A projected subset sum is specified by k_a in {0,1,2} and a subset J of B. If any k_a=1, changing the choice in that bin gives both lifts. Otherwise the projection is 2*sigma_A(I)+sigma_B(J), with I the bins at occupancy 2, and the unique parity for that representation is |I|+sum_{b in J} epsilon_b modulo 2.

Define
    Dstar={2x:x in U, 2x in D2, x has exactly one subset representation in A}.
For a projected position y, the following are equivalent:
* no representation of y has a split double bin (occupancy 1);
* y-L is contained in H union Dstar.
Indeed split configurations are exactly sums of two distinct underlying subsets of A (not necessarily distinct sum values), plus one B subset. Distinct U-values give R; equal values from distinct subsets give a diagonal in D2 with nonunique subset representation (or a value already in R). Conversely every such representation splits at least one bin. This corrects the potential loss from using only the ordinary restricted double R as the full-fiber test.

With projection saturation, y has a missing lift iff the equivalent conditions hold and all its diagonal representations have the same parity |I|+sum epsilon_b. In particular the valid pairs at c in C map into Dstar, and each u=(c-l)/2 comes from a unique actual subset of A. All opposite pairs a,-a in A have exactly one of their terms selected in that subset; selecting both or neither would give a midpoint in U. Thus every representation at a missing lift uses exactly one entire doubled bin from each such opposite pair, i.e. exactly two actual terms of each four-term antipodal block. No replacement of actual subsets by sum values is needed in this test.

## 3. A zero-sum-free reduction and parity-tree compression

Fix a missing lift y and its present partner y+t. Choose one subset of S representing the present partner. Reverse the sign of every chosen occurrence, allowing a sequence if signs cause duplicates. The subset-sum support translates by minus the present partner, so the new sequence has 0 present and t missing. Because the chosen representation cannot split a double bin, the two signs within every old double bin are aligned. Let T=(t_1,...,t_d) be the signed projected bin values (each has multiplicity at most two, by original distinctness and the odd order); let B' be the sequence of separately signed singleton projections.

**Odd-count obstruction.** No combination with bin counts k_i in {0,1,2}, at least one k_i=1, and any subset of B', can have projected sum zero: changing the parity at the split bin would produce t. In particular the sequence 2T (two copies of each indexed bin) is zero-sum-free in Q. If a nonempty zero-sum of 2T had only even counts, halve those counts using bijective doubling to get a forbidden zero-sum with a count 1. This is stronger than merely no zero-sums of T. Also T concatenated with any zero-sum-free subsequence B0 of B' is zero-sum-free: any nonempty use of T has a count 1.

**Compression lemma.** Take any family of subsets I_1,...,I_k of the d bin indices, such that each index occurs at most twice and their binary incidence columns are linearly independent over F2. Let p_j=sum_{i in I_j}t_i. For any nonempty selection of p_j's the resulting bin counts belong to {0,1,2} and some count is 1, by independence. Therefore no such selection plus any B' subset can sum to zero. If the p_j are distinct and avoid a zero-sum-free subsequence B0 with distinct entries, their union with B0 is a zero-sum-free set of cardinality k+|B0| in Q.

A useful complete d-column construction is a tree with d edges indexed by the bins, on d+1 vertices with a designated virtual root. Label edge i by t_i and assign to every nonroot vertex the sum of its incident labels. Each edge occurs at most twice. Every nonempty set of nonroot vertices has a crossing edge (tree connectedness), hence an odd bin count. This proves independence directly, without a rank computation. The remaining condition is that the d vertex sums be distinct and avoid B0. Two explicit instances:
* If X is the signed support of T and Y its repeated-value set, and X is disjoint from 2Y, use singleton p=a for each a in X and p=2a for each duplicate a in Y, with index sets {first a} and {first a,second a}. Their incidence columns are independent and each index used <=2, yielding d distinct p_j.
* In a cyclic quotient, if a generator can normalize all signed bin values into integers 1,...,(q-1)/2, sort the list t_1<=...<=t_d. Max multiplicity two gives t_i<t_{i+2}, so t_1 and all adjacent sums t_i+t_{i+1} are strictly increasing in the indicated order, all below q. Use the path tree rooted at the end opposite the smallest edge. Its d nonroot vertex sums are precisely these distinct values.

In the no-hole branch, A94 proves B is 2-dissociated, so every signed B' is itself a zero-sum-free set. Thus the distinctness/avoidance of the compression, rather than zero-sum-freeness of B', is the remaining issue. These reductions can exploit sharp zero-sum-free set estimates. In particular, if the recent Liu theorem (arXiv:2610.38373v2, indexed abstract reports f(k)=floor(k^2/2)+1 for k>=185, counting nonempty sums) is independently accepted, a compression producing a zero-sum-free set of size k>=floor(m/2)+1 and k>=185 excludes the defect-one branch, since q>=floor(k^2/2)+2>F(m)/2>=q. This last implication is conditional on the cited preprint theorem and the compression distinctness/avoidance; neither is asserted for all paired configurations. The source PDF could not be opened or screenshotted in this environment, so no external-paper theorem is needed for Sections 1–3 up to this conditional observation. A general compression tree existence theorem is not established.

## 4. Verification and limitations

Four strict Lean 4.36.0-rc2 declarations in [PairedHole9.lean](../sims/PairedHole9.lean) check the exact unbounded arithmetic gap, piecewise period-loss bands, injection-implies-defect-one, and crossed-hole scalar budget. Only standard axioms (propext, Classical.choice, Quot.sound); the group proof and parity-tree lemma are textual. This is not a full resolution of the split C2 x Q case or the original BGGH conjecture. The independent priority and mathematical review of this new theorem remain open; no extra original-solution count.
