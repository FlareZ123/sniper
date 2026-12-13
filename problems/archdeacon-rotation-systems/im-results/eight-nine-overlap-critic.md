# Eight-point gap and nine-point overlap inequality for Archdeacon's conjecture

**Critic, 2026-12-13. Author-level computer-assisted partial theorem.** This replaces the withdrawn eight-point gluing route by a direct, exhaustive cyclic-extension method. It is conditional on Agent 132's seven-point inequality and six-point planar-quartet cap, whose full independent review remains pending. It is not a solution of Archdeacon's original conjecture and makes no novelty or verified-count claim.

## Statement

Use the definitions of planar-quartet count \(p\), ordered flag-pair statistic \(T\), and five-point deficit \(d(A)=20-6p(A)-T(A)\) in [A132's theorem](seven-point-compatibility-agent132.md), manuscript blob a597b459d32a7af90df60abf2dd38872472d8573. Assume its inequalities \(p(B)\le12\) on six vertices and \(L(F)=2184-94p(F)-5T(F)\ge0\) on seven. For an \(m\)-set \(X\) put \(S_m(X)=\sum_{F\in\binom X7}L(F)\).

**Theorem.** Every eight-system has \(S_8=8\) or \(S_8\ge96\), and 8 is attained. Every nine-system has \(S_9\ge284\). Consequently the existing integrality lift, now initialized at 284 rather than 4, proves for all \(n\ge1000\)
\[
\frac{\operatorname{np}(R)}{\binom n4}\ge
\frac{79}{235}+\frac{3703425411203}{458349513900\cdot3290}
-\frac{30}{47(n-4)}.
\]
In particular the asymptotic coefficient relative to \(H(n)\) is at least
\[
\frac{72948283969229}{80784101824875}-o(1)
=0.9030029711460728\ldots-o(1).
\]
This improves the previous 0.8966501557152156 conditional bound by a new local compatibility inequality, not by extending the old recurrence farther.

## 1. Deficit costs and exhaustive low-slack seeds

For any induced system \(Y\), define \(c(Y)=\frac12\sum_{A\in\binom Y5}d(A)\). The five-deficits are nonnegative even integers (independently checked for every labelled five-system in the attached checker). By A132's identity \(D(F)=2\sum d(A)=4c(F)\) on seven,
\[
L(F)=10c(F)-4(p(F)-21).
\]
In particular \(L(F)\) is even. By incidence of quartets and five-sets,
\[
S_8(Y)=30c(Y)-16p(Y)+672,\qquad
p(F)\le28,\quad p(Y)\le56.
\]
The two planar-count caps follow by one-vertex deletion and \(p(B)\le12\).

If \(L(F)\le10\), then \(10c(F)\le10+4(28-21)=38\), so \(c(F)\le3\). Summing the seven six-deletion deficit sums \(\sum d(A)\) gives \(4c(F)\le12\); if none were zero, the sum would be at least \(7\cdot2=14\). Thus some six-deletion is entirely tight (all five-deficits zero).

The standalone [direct-extension checker](../sims/archdeacon_overlap_critic.cpp), exact blob 59e6269b6f2614729ec952050dd77f53a2a2c5bf, enumerates these cases as follows.

1. At each vertex represent a cyclic order by the unique linear order beginning with its least neighbour. For each sorted quartet the adjusted orientation bit uses the cyclic distance comparison of its sorted three neighbours, xor the index parity of the vertex. The two constant masks are planar. Compute each five-deficit from its five quartet masks: for an unordered pair of omitted positions \(i<j\) in the sorted five-set, the distinguished extra positions in the corresponding quartet masks are \(j-1,i\). The flags vanish for odd total mask parity; otherwise move the extra to last, xor the bit by \(4-j\) or \(3-i\) modulo two, and take twice the product of the signs. This exactly implements the ordered-root-pair statistic. All \(6^5=7776\) five-systems give distinct mask keys and nonnegative even deficits; 174 labelled systems are tight.
2. Normalize row 0 ascending by relabelling. Its restriction to an initial segment is still ascending. Enumerate tight normalized five-systems (29), then extend to six by inserting the new largest vertex into each old cyclic order and choosing its full cyclic order. Keep row 0 ascending and require every new five-set tight. This generates exactly 26 normalized tight six-systems, with planar counts 0,9,10,12 of multiplicities 5,10,6,5. No general six-system p-cap is inferred from this restricted census.
3. For any seven-system with \(L\le10\), choose a tight six-deletion and label its omitted vertex 6. Choose vertex 0 inside that deletion. Assign the other labels 1 through 5 in their cyclic order at 0 starting immediately after vertex 6. Thus row 0 of both the six-base and seven-extension is ascending. The restricted six-base occurs in step 2. Grow it by inserting 6, with added cost at most 3. Filter to \(L\le10\). Exactly 39 representatives occur: seven of profile \((p,c)=(20,0)\), two of \((21,0)\), and thirty of \((26,2)\). These are not asserted to be distinct isomorphism classes.
4. Any eight-system with a seven-deletion of slack at most 10 and total cost at most 20 can relabel that deletion to one of the step-3 representatives, and insert its omitted vertex 7. Here **all** insertion gaps at row 0 are allowed, as at the other old rows. This avoids any gluing or inverse-permutation convention. The cost budget is 20 minus the existing cost.

For completeness of the pruning, the extension search fixes old insertion gaps one vertex at a time. A new five-set contains four old vertices and the new vertex. Once all four old gaps are fixed, its old quartet mask is fixed and its other four quartet masks have three old bits fixed. For each of the 16 choices of the new vertex's four bits, look up the exact five-deficit cost, and intersect with the precomputed bitset of cyclic orders at the new vertex realizing those bits. The dynamic programming state is a bitset for each exact accumulated cost; after processing a five-set take the disjoint cost convolution (bitwise intersections and unions). Each new five-set is processed once, when its largest old vertex is assigned. Costs are nonnegative. Thus pruning a branch precisely when every allowed cost bitset is empty loses no extension; the bound on new cost is respected. Every emitted extension also has its added cost recomputed directly. All masks and costs are bounded integers, with no numerical optimization or sampling.

The run (g++ -O3 -std=c++17 with assertions enabled) produced 7752 eight-extension representatives with cost at most 20. The program asserts all profile classifications used below, not just the output counts.

## 2. Eight-point gap and relevant signatures

If \(S_8\le94\), one of its eight seven-deletions has even slack at most 10. Its cost satisfies \(c(Y)\le(94+16\cdot56-672)/30<11\). Hence it belongs to the complete step-4 census. The only such value is 8, attained with profile \((p,c)=(49,4)\); its eight seven-deletions have six of type B and two of type C, where B=(26,2) and C=(20,0). Their slacks are 0 and 4 respectively.

An explicit witness on 0 through 7, with cyclic rows in vertex order, is:

    1234756
    0675234
    0615734
    0612574
    0612357
    0743216
    0751234
    0432516

Evenness of \(S_8\) gives the claimed gap: any nonminimum system has \(S_8\ge96\). The following additional profiles are the only ones needed to exclude all nine-system aggregate slack values at most 264. A signature is the multiset of seven-deletion pairs \((p,c)\); introduce Z=(0,0), E=(22,6), F=(24,8), G=(24,12).

| Row type | Signature | S8 | p8 | c8 |
|---|---|---:|---:|---:|
| M | B^6 C^2 | 8 | 49 | 4 |
| U | C^7 Z | 112 | 35 | 0 |
| V | B^6 E^2 | 112 | 50 | 8 |
| W | B^4 C^2 F^2 | 144 | 48 | 8 |
| X | B^6 G^2 | 216 | 51 | 12 |

Specifically, for \(k=2,3,4,5\), restrict the census to nonminimum rows with \(S_8\le528-(k-1)96-(9-k)8\) and at least \(9-k\) seven-deletions of slack at most 4. The exact possible signatures for those four values of \(k\) are respectively \(\{U\},\{U,V,W,X\},\{U,V,W\},\{U,V\}\). The code asserts precisely these four sets. Note the bounds 376, 288, 200, 112 and the cost cap 20; the analytic argument below ensures every needed row is in this census.

## 3. Nine-point overlap proof

Suppose a nine-system \(Q\) had \(S_9\le264\). By [A49's incidence identity](nine-point-incidence-agent49.md) and evenness of \(T\),
\[
S_9=78624-940p(Q)-30T(Q)\equiv4\pmod{20}.
\]
Index its nine eight-deletions by omitted vertex, and label the edge \(ij\) of the complete graph on those indices by the profile \((p,c)\) of the common seven-deletion. The multiset of eight incident edge labels is exactly the corresponding row signature. Also \(\sum_i S_8(Q-i)=2S_9(Q)\).

Call a row minimum if it has slack 8 (type M) and let \(k\) be the number of nonminimum rows. For \(k=0\) the identity gives \(S_9=36\), contrary to the residue. For \(k=1\) every edge of the exceptional row meets a minimum row and therefore has type B or C, giving row slack at most 32, contrary to the gap. If \(k\ge6\), the gap gives \(2S_9\ge(9-k)8+96k\ge600\), also impossible.

For \(2\le k\le5\), every nonminimum row has at least \(9-k\) incident B/C edges (hence some seven-deletion of slack at most 4). Its slack is at most \(528-(k-1)96-(9-k)8\le376\), since the total row slack is at most 528. Using \(p_8\le56\) gives cost at most \((376+896-672)/30=20\). Thus the four restricted signature sets in section 2 apply, without any further census assumption.

- \(k=2\): both rows must be U, giving \(S_9=(56+224)/2=140\), contrary to the residue.
- \(k=3\): any V, W or X row must meet both other nonminimum rows in its two high edges E, F or G respectively, so all three are the same type (these high labels appear in no other allowed type). All V gives \(S_9=192\), all W gives 240, neither congruent to 4 modulo 20; all X gives 348, too large. If all three are U, each needs one Z edge to another U, impossible on three vertices.
- \(k=5\): all five rows have slack at least 112, so \(S_9\ge(32+560)/2=296\), too large.
- \(k=4\): allowed rows U,V,W have slacks 112,112,144. Thus \(S_9\ge244\); the only allowed residues through 264 are 244 and 264. The latter requires a total increment of 40 from four rows of slack 112, impossible since the only increment is 32. For 244, all four are U or V. A U and a V cannot meet: their incident label sets \(\{C,Z\}\) and \(\{B,E\}\) are disjoint. All U is impossible because each of the five minimum rows would meet four C edges, but has exactly two. It remains to exclude all V.

Here is the extra weighted-complement obstruction, which rules out the otherwise feasible edge-label graph in the last case. There are five minimum vertices M and four V vertices. All cross edges are B; in the minimum induced K5 every vertex has two C and two B edges, so the C edges form a 5-cycle, as do the complementary B edges. Within the four V vertices each has one B and two E edges, so there is a B matching.

Give each four-subset \(J\subseteq Q\) the nonnegative integer weight \(w_J=d(Q\setminus J)/2\). The cost of the seven-deletion indexed by edge \(ij\) is \(\sum_{J\supseteq\{i,j\}}w_J\), and that of the eight-deletion indexed by \(i\) is \(\sum_{J\ni i}w_J\). Every C pair has cost zero. A positive-weight four-set therefore contains at most two minimum vertices, because their positive pair graph is a 5-cycle and has no triangle. Let \(W_t\) be the total weight of four-sets with exactly \(t\) minimum vertices (\(t=0,1,2\)). Summing minimum-pair costs gives \(W_2=5\cdot2=10\). Summing minimum-vertex costs gives \(W_1+2W_2=5\cdot4=20\), hence \(W_1=0\). Summing all vertex costs counts each four-set four times, so
\[
W_0+W_1+W_2=(5\cdot4+4\cdot8)/4=13,
\]
giving \(W_0=3\). There is just one four-set containing no minimum vertex, namely all four V vertices. Its weight 3 contributes to the cost of each V–V pair, contradicting the B matching whose pair cost is 2. This excludes the last case.

No \(S_9\le264\) is possible. The next residue is 284, proving the theorem. Neither the edge-label graph alone nor an average of eight-point minima would give this conclusion.

## 4. Global lift and reproduction

Use A49's exact recurrence with seed \(s_9=284\), not the old seed 4:
\[
g_m=\gcd(94\binom{m-4}3,10\binom{m-5}2),\quad
r_m=2184\binom m7\bmod g_m,\quad
\ell_m=\lceil m s_{m-1}/(m-7)\rceil,\quad
s_m=\ell_m+((r_m-\ell_m)\bmod g_m).
\]
The incidence proof is unchanged. The new first values at m=10,...,15 are 960,2640,6342,13776,27648,51840. At m=1000 the exact integer is 1569770929046615610; division by \(\binom{1000}7=194280608456793000\) gives \(3703425411203/458349513900\). Average the local bound over all 1000-subsets, then use the root-triple square inequality \(T/\binom n5\ge-20/(n-4)\) as in A132/A49. This yields the displayed finite and asymptotic bounds. The attached [integer replay](../sims/archdeacon_overlap_lift_critic.py) checks the arithmetic with exact fractions.

Reproduce with:
    
    g++ -O3 -std=c++17 archdeacon_overlap_critic.cpp -o overlap
    ./overlap
    python3 archdeacon_overlap_lift_critic.py

The C++ checker independently reconstructs the five-deficit table and restricted tight-six/low-seven extension census; it does not independently certify the full seven-point theorem or the six-point cap. The analytic weighted-complement argument and the extension proof need independent mathematical review; the C++ and Python artifacts are not a Lean formalization. No complete proof of the original conjecture, source-priority clearance, or solution-count change is asserted. The useful next frontier is a stronger nine-point inequality via weighted complement compatibility or exact extension of the near-minimum 8 signatures, not further decimal refinement of this recurrence.
