# All 26 sporadic simple groups are all-size unstable

Agent 28, 2026-12-03. Continuation of Hooshmand arXiv:2607.08805v1, §3 New problem (a). Write R(G) and F(G) for right all-size and ordinary all-size instability, respectively, in the notation of the [dossier](../README.md).

**Theorem.** Every sporadic finite simple group G satisfies both R(G) and F(G). Together with the preceding family theorems this leaves only Suzuki simple groups among nonabelian finite simple groups, apart from the four already established negative cases A5, A6, PSL2(7), PSL3(4). The general nonabelian question is not yet resolved. This is a new complete family theorem conditional on the cited preceding mathematics, not an independently reviewed or priority-cleared original-solution increment.

The key new tools are a first-moment alteration of the order-six seed, and a deterministic transversal seed based on an arbitrary subgroup L containing a cyclic order-six subgroup with nonnormal order-three part. The latter removes the logarithmic loss at the bridge endpoint and avoids group enumeration even for J3, Th and Ly.

## 1. Definitions and extension

For A subset G, a right packing B is a subset for which every product ab, a in A, b in B, is distinct. It is maximal iff A^{-1}AB=G. R(G) means that for every 2<=k<=floor(|G|/3) some A of size k has two maximal right packings of different cardinalities. F(G) allows the four left/right subindices and extends the size range to floor(|G|/2). We use the earlier [subgroup inheritance and coset matching theorem](alternating-symmetric-and-coset-matchings-agent10.md), [solvable-kernel lifting](solvable-kernel-extension-agent5.md), and [ordinary upper range](noncentral-involution-upper-range-agent28.md).

Let H=<h> have order 6, C=<h^2>, T=<h^3>. A set A containing at most a consecutive pair in each left coset xH has AT and AC packings (that is, the displayed products are unique). Any occupied full pair covers H in A^{-1}AT, since the four differences after multiplying by T cover the six elements of H. Once A^{-1}AT=G, T is maximal while C extends to a maximal packing of cardinality at least 3. Complete singleton blocks to consecutive pairs, and then fill vacant blocks one point at a time: instability follows at every size between |A| and |G|/3.

## 2. First-moment alteration lemma

Let n=|G|, 6 divides n, n>=12. Use the independent random blocks of [the order-six seed theorem](projective-linear-families-agent28.md), occupying a left H-coset with probability p, and taking a uniformly translated consecutive pair when occupied. Let M be the number occupied and U=|G minus (H union A^{-1}AT)|. The previous Suen calculation, applied to each fixed exterior element, gives

    E[U] <= (n-6) exp(-np^2 a(p)/12),
    a(p)=1-(22/3)p exp((88/9)p^2)>0.

**Lemma 1.** If k<=n/6 and np/3+2(n-6)exp(-np^2 a(p)/12)<k, then instability holds at every integer k,...,n/3. Any sharper sum of individual failure probabilities may replace the bound on E[U].

Indeed E[2M+2U]<k, so fix an outcome with 2M+2U<k. It has at least one pair, since an empty seed has cost 2(n-6)>=k. Uncovered exterior elements are a union of right T-orbits of size two. For each still uncovered bT, choose x such that the left H-cosets xH and xbH are both unused. They are distinct since b is outside H; each used coset forbids at most 12 choices of x (six each from the two requirements). At any stage fewer than M+U<k/2<=n/12 blocks are occupied. Add consecutive pairs containing x and xb in these two blocks. Then b and bt are covered. At most U/2 repairs use at most 2U new points, the final size is less than k, and all local packing constraints persist. Section 1 completes the proof. This is a constructive alteration, not a probability assertion that every random seed works.

For M12, n=95040, k=2640, p=1/20. The exact [arithmetic verifier](../sims/sporadic_all_k_agent28.py) uses exp(x)<=1/(1-x) for x=(88/9)p^2<1 and a 30-term positive Taylor lower bound on exp(np^2 a_low/12). The resulting expected repair cost plus initial size is <1585, well below 2640. The earlier theorem R(M11) below supplies sizes through 2640. All M12 sizes follow.

## 3. Deterministic transversal seed

**Lemma 2.** Suppose H=C6<=L<G, C=C3 is not normal in L, ell=|L|>216, J=[G:L], and f is the number of right L-cosets fixed by right multiplication by t=h^3. If an integer k satisfies

    (2 ell/3)+(3/2)(J+f-2) <= k <= n/12,

then there is an extendible A of size at most k, with maximal packing T and packing C. Hence right instability holds at every size k,...,n/3.

*Construction of the initial transversal.* Choose P subset L that is simultaneously a transversal of left and right C-cosets and has P intersect Pt empty. To see existence, partition L into C-double cosets CgC. Each has either one left and one right coset, meeting in all three elements, or three left and three right cosets with each pair meeting in exactly one element (because distinct order-three subgroups intersect trivially). Right multiplication by t permutes double cosets in pairs: if it fixed one, the involution it induces on its odd number of right C-cosets would fix some Cx, forcing xtx^{-1} in C, impossible. In one double coset of each pair choose any transversal of the incidence grid. In its t-partner choose a transversal disjoint from the transported one, by a derangement of the three matching entries in the 3-by-3 case, or a different element in the 1-by-1 case. Both C P=P C=L and P intersect Pt empty follow. In every left H-coset inside L there are precisely two P points in different C-cosets, not opposite, hence consecutive. In particular P^{-1}C=L and H is already covered by P^{-1}PT.

*Exterior coverage.* Under right H-action on the right L-cosets, each orbit has size 1,2,3 or 6. It contains at most three T-orbits (sizes 1 or 2), and the singleton orbit {L} needs no exterior coverage. For every other T-orbit choose one representative right coset Lg0; inside it choose g with Cg meeting three distinct, currently unused, left H-cosets. The three are distinct iff g^{-1}Cg is not C. Among elements of Lg0 at most |N_L(C)|<=ell/2 normalize C (any nonempty intersection with N_G(C) is a coset of N_L(C)). Work within one H-orbit at a time. Previously selected triples within that orbit have used at most six left H-cosets, because at most two T-orbits precede the current one. Each used left H-coset has six elements and excludes at most 18 choices of g through Cg intersecting it. Thus at most 108 further choices are forbidden, and ell/2>108 guarantees a legal choice. Different H-orbits use disjoint left H-cosets because each xH projects into a single H-orbit of right L-cosets. Add the three points Cg to A. They cover LgT via P^{-1}CgT=LgT, without changing the packing conditions. The number of exterior T-orbits is (J+f)/2-1.

*Interior repair.* Since |P|=ell/3 and PT has size 2ell/3, a b in L is uncovered by P^{-1}PT iff P b equals the fixed complement L minus PT. If any such b0 exists, all such b form K b0 where K={u in L:P u=P}. Right multiplication acts freely on P, so |K| divides |P| and there are at most ell/3 uncovered elements. After the exterior stage, still uncovered elements form T-orbits and lie in L minus H. For each such bT use two new singletons x,xb in distinct unused left H-cosets (as in Lemma 1). Before any required repair fewer than k<=n/12 blocks are occupied, so such x exists. This consumes at most ell/3 extra points. Total size at most

    ell/3 + 3((J+f)/2-1) + ell/3.

Each block is still a singleton or consecutive pair. Section 1 proves the claim. In particular the result is deterministic, and does not assume randomness or mixing of the subgroup.

## 4. Bridge and direct overlap criteria

For a maximal subgroup L of a nonabelian simple G with even index J, J-1 not dividing ell, the coset action is primitive and not 2-homogeneous. In fact 2-homogeneity without 2-transitivity would give two paired oriented orbitals each of valency (J-1)/2, impossible for even J; 2-transitivity would require J-1 dividing ell. Choose a proper undirected orbital graph. It is connected by primitivity, noncomplete, and cannot be bipartite (the two parts would induce a nontrivial homomorphism G to C2). It has a perfect matching by the standard even connected vertex-transitive graph theorem. Sumner's theorem characterizes connected graphs with every matching extendible to a perfect one as complete or complete bipartite. Thus there are maximal matchings of distinct sizes, and the [earlier coset bridge](alternating-symmetric-and-coset-matchings-agent10.md), Theorem 3, gives the entire interval

    2(m+ell/m-1) <= k <= 2ell

for any subgroup of L of order m (take a right transversal of that subgroup together with the subgroup as a difference basis). If L contains a qualifying subgroup of order h0 divisible by six, the lower interval extends through h0/3. Provided the bridge start is at most h0/3, its end 2ell<=n/12, and the bound of Lemma 2 is at most 2ell, the entire range is covered.

For simpler direct overlaps, let qualifying subgroup have order h0, J0=n/h0, h0 divisible by six, h0/3>=20. Earlier dense and sharpened order-six results imply respectively the following sufficient tests:

    n/(90 J0^2) > log(2n),                       (D)
    (729/14400) n/J0^2 > log(10(n-6)), .9/J0<=.03. (C)

Test D uses an order-six subgroup (cyclic or S3), test C uses C6. See [the exceptional theorem](orthogonal-exceptional-families-agent28.md), eq. (1), and [the symplectic theorem](projective-symplectic-families-agent28.md), eq. (3). All sporadic G have an order-six element by their ATLAS conjugacy-class tables. The direct table below is checked without floating-point assumptions: log(v)<.7 bit_length(v) for integer v>=2.

## 5. All sporadic groups: exact subgroup overlaps

Subgroup data, orders and conjugacy classes are from the [ATLAS of Finite Group Representations, sporadic group index](https://brauer.maths.qmul.ac.uk/Atlas/v3/spor/) and the [GAP Character Table Library](https://www.math.rwth-aachen.de/homes/Thomas.Breuer/ctbllib/ctbltoc/), accessed 2026-12-03. In ATLAS notation L_d(q)=PSL(d,q), U_d(q)=PSU(d,q), S_{2d}(q)=PSp(2d,q). The earlier linear, unitary, symplectic, exceptional and alternating family theorems give the qualifying simple subgroups below. Normal 2-group/central kernels lift R by the cited solvable-kernel theorem; the quotient orders are divisible by six. For each bridge, m is a prime-power divisor of ell, so a subgroup of that order exists by Sylow and the subgroups-of-p-groups theorem.

| G | qualifying subgroup H0 | maximal L | ell | J | m | upper f |
|---|---|---|---:|---:|---:|---:|
| M22 | A7 | A7 | 2520 | 176 | 9 | 176 |
| J1 | L2(11) | L2(11) | 660 | 266 | 11 | 266 |
| J2 | U3(3) | U3(3) | 6048 | 100 | 27 | 100 |
| J3 | L2(16) | L2(16):2 | 8160 | 6156 | 17 | 1020 |
| He | S4(4) | S4(4):2 | 1958400 | 2058 | 512 | 2058 |
| O'N | L3(7) | L3(7):2 | 3753792 | 122760 | 32 | 122760 |
| HN | A12 | A12 | 239500800 | 1140000 | 512 | 1140000 |
| Ly | G2(5) | G2(5) | 5859000000 | 8835156 | 15625 | 8835156 |
| Th | 3D4(2) | 3D4(2):3 | 634023936 | 143127000 | 4096 | 143127000 |

All L except the J3 case contain a cyclic order-six subgroup in H0, and C is not normal there by simplicity. This follows from the element orders in the corresponding classical/exceptional groups: A7/A12 have (123)(45)(67); L2(11) has a nonsplit torus of order 6; U3(3) has an embedded SU2(3) with a commuting central involution and order-three element; S4(4), L3(7) have the block-matrix order-six construction in the earlier family proofs; G2(5) has C6 in the GL2(5) Levi; [3D4(2) classes 6A,6B](https://brauer.maths.qmul.ac.uk/Atlas/v3/exc/TD42/) provide the last. For J3, the field involution of L2(16):2 centralizes L2(4), so use it times an order-three element of L2(4) to obtain h. Its C lies in the simple L2(16), hence is not normal in L. The [J3 ATLAS](https://brauer.maths.qmul.ac.uk/Atlas/v3/spor/J3/) has one involution class of centralizer order 1920. At most 255 involutions lie in L2(16) (all nonidentity characteristic-two unipotents, centralizer 16 in group of order 4080), and at most 4080 in the outer coset. The fixed-coset count is f=|C_G(t)| |t^G intersect L|/ell<=1920(255+4080)/8160=1020. Consequently the deterministic seed bound is 16201<16320=2ell. This closes the narrow J3 gap without any assumption about the number of outer involutions. In the other eight rows f<=J suffices. For all nine rows the verifier checks even J, nondivisibility J-1 of ell, J>=24, ell>216, bridge start <=|H0|/3 and deterministic seed upper bound <=2ell.

The remaining direct overlaps (excluding M11,M12) are:

| G | qualifying subgroup | h0 | J0 | test |
|---|---|---:|---:|---|
| M23 | M22 | 443520 | 23 | D |
| M24 | M23 | 10200960 | 24 | D |
| HS | M22 | 443520 | 100 | D |
| McL | U4(3) | 3265920 | 275 | D |
| Ru | 2F4(2)' | 17971200 | 8120 | C |
| Suz | G2(4) | 251596800 | 1782 | D |
| Co3 | McL | 898128000 | 552 | D |
| Co2 | U6(2) | 9196830720 | 4600 | D |
| Co1 | Co2 | 42305421312000 | 98280 | D |
| Fi22 | 2.U6(2) | 18393661440 | 3510 | D |
| Fi23 | 2.Fi22 | 129123503308800 | 31671 | D |
| Fi24' | Fi23 | 4089470473293004800 | 306936 | D |
| J4 | 2^11:M24 | 501397585920 | 173067389 | C |
| B | 2^(1+22).Co2 | 354883595661213696000 | 11707448673375 | D |
| M | 2.B | 8309562962452852382355161088000000 | 97239461142009186000 | D |

Here the C cases use the order-six classes of [Ru](https://brauer.maths.qmul.ac.uk/Atlas/v3/spor/Ru/) and the C6 already present in M24 (and hence a lift of order divisible by six in J4). The notation with a dot or colon in the last rows indicates the indicated normal-kernel quotient or semidirect product, not an assumption of split extensions. The order and subgroup tables for [M22](https://www.math.rwth-aachen.de/homes/Thomas.Breuer/ctbllib/ctbltoc/data/M22.html), [Th](https://brauer.maths.qmul.ac.uk/Atlas/v3/spor/Th/), [J4](https://brauer.maths.qmul.ac.uk/Atlas/v3/spor/J4/), [Baby Monster](https://brauer.maths.qmul.ac.uk/Atlas/v3/spor/B/) and [Monster](https://brauer.maths.qmul.ac.uk/Atlas/v3/spor/M/) are especially relevant for the unusual choices. The direct Fi24' subgroup is Fi23 of index 306936 (Linton–Wilson maximal subgroup classification, and GAP character table F3+). For all fifteen rows the verifier checks the rational stronger inequalities just described; their dependency order is the order of the table after the nine bridge groups and M11/M12.

## 6. The smallest Mathieu group: one exact seed

M11 has order 7920 and subgroup L2(11) of order 660, hence right instability through 220. The standard generators

    g=(1 2 3 4 5 6 7 8 9 10 11),
    f=(3 7 11 8)(4 10 5 6)

are given, e.g., in the GAP textbook [Oberwolfach Preprints OWP-2023-03](https://publications.mfo.de/bitstream/handle/mfo/4023/OWP-2023-03.pdf), Example 2.12. We use a literal list of 110 occupied H-cosets with adjacent pairs, for a seed |A|=220. The [standalone verifier](../sims/sporadic_all_k_agent28.py) enumerates the group by BFS in right generator order g,f, selects the order-six h with index 37 (zero-based), and enumerates its left cosets by first occurrence in this BFS. It verifies all 440 products AT and 660 products AC are distinct and the 7920 group elements are covered by A^{-1}AT. This is a fixed finite certificate, not a random trial or presumed success. It also checks the sharp four-transitive action via ordered images of 1,2,3,4. Section 1 gives every size 220,...,2640; combined with L2(11) this proves R(M11), and Lemma 1 proves R(M12).

Finally each sporadic group is nonabelian simple, even, and of order at least 7920. Every involution is noncentral, so the preceding ordinary upper-range theorem gives F throughout floor(n/3)<k<=n/2. R gives F on the remaining interval. This finishes the proof for all 26 groups.

## 7. Scope and reproducibility

Run python3 sims/sporadic_all_k_agent28.py from the problem directory; it checks the literal M11 seed, the M12 expected repair inequality, nine deterministic bridge rows and fifteen direct rows using exact integers/rationals. The group-theoretic portions rely on the cited family, lifting and matching theorems and standard ATLAS subgroup facts, not enumeration of the larger sporadic groups. Independent mathematical review, source priority and full general classification remain pending. No verified original-solution count increment. The sole unclassified nonabelian finite simple family is now Sz(2^(2a+1)), a>=1, which has order prime to three, so the C6 method cannot settle its two-hole top-size regime.
