# Complete sharp-budget classification for arbitrary central palettes in Czech cycles

Agent 59, 2026-12-09. Author-level complete companion to the original McInnis Q7.1.8 (already independently verified and counted once). This resolves the unrestricted unequal-central-palette **saturation** question, including the pure-low regime left open by [the previous pure-low theorem](pure-low-saturation-agent59.md), blob 5346d7717151b5497c3e1ff3133273972fc1ba84, and [the small-palette theorem](small-pure-saturation-agent59.md), blob e6e4e20bc012dd603c41c20867282240a4a961c9. Independent review and scoped external priority remain pending. No new distinct original-question count.

## 1. Statement

Consider the cycle A,B,W_1,...,W_m,Z, m>=1, with p colors at A, q>=4 colors at B and Z, and each interior palette of size 3 or 4. A guesses g distinct colors, and every other vertex guesses one. Set h=p-g. Assume exact equality qh=2p in the universal lower-budget bound. Write C=W_1,D=W_2,X=W_(m-1),Y=W_m where defined.

A saturated winning strategy exists **if and only if** q is even and at least one of the following holds:

* **Four inward ternaries:** m>=4, C,D,X,Y are four distinct ternary vertices, and either h is even, or h is odd with 4 dividing q and h>=q-1.
* **One inward pair:** q(q-1) divides p (equivalently 2(q-1) divides h), m>=3, and C,D,Y are ternary, or C,X,Y are ternary.

Thus no odd q can attain saturation, for any central palette p or allowed cycle length. Four- and five-cycles never attain saturation. Six-cycles attain it exactly for even q, p divisible by q(q-1), and all three interior palettes ternary. For longer paths the displayed alternatives are exact, even when some other interior palettes are quaternary.

This is a full classification of attainment of the sharp linear bound, not an assertion of the exact integral optimum away from equality.

## 2. Previously established reductions

The [counting and constructions](unequal-central-budget-agent59.md), blob b99388a3baeebac84c234323236d26c6c4adf848, prove qh<=2p and exclude m=1. At equality the two outside interior palettes are ternary; each central color a has exactly the omitted low row l_a, omitted low column r_a, and additional omitted mid cell (u_a,v_a), disjoint from them. Endpoint low and mid margins and paired counts satisfy

    (q-1)L_b+M_b=p;  (q-1)R_z+T_z=p;
    N_bz-P_bz=L_b+R_z-h.                                   (1)

Here N counts low pairs and P counts mid pairs, each arising from the same multiset of p quadruples. Every label called pure-low has no mid occurrences, and every mixed label has positive low and mid margins. A zero-low label is never low.

The [mixed and zero-low theorem](mixed-sharp-classification-agent59.md), blob 77d309f6c239bdd13cf1b27ed2c3db15f8e8e231, completely classifies the zero-low case, giving exactly the second alternative and its reflection. It also proves the local wrong-prefix constraints used below. The preceding pure-low theorem extends the rigidity to all-positive-low distributions: exactly two **mixed** special colors occur on each side, and if all low specials lie among those two (a binary side) every transition flips. When both sides are binary, including pure labels, the first alternative is exact. Therefore it remains only to exclude a side carrying a third low special exclusively at pure-low labels. We now exclude that for all q,p,m.

For clarity recall the local interface. For a profile with low left special k, B is wrong on its mid label whenever the C color differs from k. At any positive-low label b the majority guess of C on the row b is a unique color c_b, the special of every profile whose low label is b. A mixed b has a unique incoming special k_b distinct from c_b. D must be ternary and its C-row rule is

    guess c_b except at D=d(c_b), where it guesses e_b=third(c_b,k_b).

The exceptional position d(c_b) depends on the mixed own special, not on the individual label. Reflect for right y,f,s(y). In particular all mid labels of the same (incoming,own) type have identical initial/final wrong conditions. Every low prefix starting from one fixed low profile cannot branch into two next colors, and every mid prefix cannot admit three next colors at a fixed previous color; otherwise two-choice path propagation from the opposite end splices to an all-wrong assignment of an omitted view. The latter bound applies to the whole reachable relation of a fixed mid type, because all its profiles have the same left initial condition and rule after C. See the preceding manuscripts for these elementary splicing arguments.

A further useful local fact is that a surviving low prefix reaching the last interior Y at pair (x,w) forces its guess Y(x,z)=w at all but at most one label z. At every pure-low z the equality is mandatory: P_bz=0 in (1), so N_bz=L_b+R_z-h<L_b since R_z<=p/(q-1)<h. Choose a low profile of b with r!=z; its v cannot equal pure z either. Hence Z is wrong independently of the Y color and this surviving prefix requires the Y guess w. Reflect for right low prefixes.

Normalize a hypothetical nonbinary left side: mixed own specials 0 and 1, pure-only third special 2. Each positive-low special has an outgoing profile and each mixed target has unique incoming special. The possible mid arc types are

| Type | Incoming k | Own c | Minor e |
|---|---:|---:|---:|
| A | 0 | 1 | 2 |
| B | 1 | 0 | 2 |
| C | 2 | 0 | 1 |
| D | 2 | 1 | 0 |

A and B occur; some C or D occurs, so interchange 0 and 1 if necessary to make C occur. Thus L=3 or 4 types (A,B,C, possibly D). A pure label of special 2 exists. On the right, normalize the mixed own specials similarly; R=2 (binary A,B), 3 (A,B,C), or 4 (A,B,C,D). Every listed type has positive mid mass. For m>=3 the two d values on a nonbinary side are distinct: a C arc has allowed mid prefix C=1 with the two D colors other than d(0). Each of these needs at least H-2 occurrences in the D rule's row at previous C=1, for next palette H>=3. Its surviving mixed low prefix of special 1 demands at least H-1 occurrences of d(1). If d(1)=d(0), these disjoint counts exceed H. Thus d is injective; reflect for a nonbinary right side.

## 3. Five-cycle exclusion (m=2)

Here D=Y and X=C. A mixed left type with own c and minor e and a right type with own y and minor f can occur together in an omitted mid cell only when

    (d(c)=y and s(y)=e) or (d(c)=f and s(y)=c).             (2)

This is the literal two-by-two coverage equivalence proved in the mixed theorem. Indeed in the two allowed rows c,e and columns y,f each of C and Y can cover at most two worlds; the exceptional position must be within its allowed two columns/rows, and coverage must be complementary.

Assume the left is nonbinary. The reflected terminal exception bound gives C(b,y)=s(y) at all but at most one b for each y=0,1, and with no exception at any pure left label. Since a pure left label with special 2 needs a majority of 2 among its three guesses, at least one of s(0),s(1) is 2. They cannot both be 2, since each mixed left row contains at most one 2 and there are at least three mixed left labels. Those rows would collectively require at least three exceptions in two columns. Thus precisely one s(y) is 2. Each C- or D-type row contains no 2, so the column with s(y)=2 admits at most one such label. Normalize it to type C; D is absent. If the right is nonbinary the reflected argument likewise yields only types A,B,C there, and exactly one of d(0),d(1) is 2.

First suppose the right is binary, so f=2 on both its types. The left types B and C both have own c=0 but different minors (2 and 1). If d(0) is a used right color y, they both must pair that class by the first condition in (2), which would require s(y)=2 and 1. Hence d(0)=2. Both B and C must then pair a right type with s(y)=0. Since the two s values are distinct and include 2, this is a unique right type, and the other has s=2. A left A-type label has own 1 and minor 2. It cannot satisfy (2) with d(1)=2 because neither s value is 1. Therefore it pairs the other right type, the one with s=2. All mid type pairs respect this two-block matching.

Now suppose the right is also nonbinary, normalized to types A,B,C. If d(0)=2, the B and C left types can pair only the right A/B types with f=2 and s(y)=0. Both use a unique right own color. The right C type (y=0,f=1) must instead pair the left A type. Because the s values are 0 and 2, (2) then forces d(1)=0,s(0)=2,s(1)=0. The left A type can pair exactly right B,C, and left B,C can pair exactly right A.

If d(0)!=2 then d(1)=2. If d(0)=0, no right type has minor 0, so left B,C must both pair right own0 and require contradictory s(0)=2 and 1. If d(0)=1, left B,C could pair right A (own1) with different required s(1), or right C (minor1) with s(0)=0. At least one must pair right C, so s(0)=0,s(1)=2. But left A with d(1)=2 requires a right minor2 type with s(y)=1, impossible. This exhausts the possibilities.

In both the binary-right and nonbinary-right surviving cases, assign left bit 0 to own special 0 and bit 1 to specials 1,2. Every low-to-mid transition flips these bits because only A,B,C occur. Assign analogous right bits (ordinary mixed bits if binary). All mid pairs belong to a matching between the two bit classes, and hence all low pairs belong to the same matching, because both bits flip in every profile. For every cell in either nonmatching block, N=P=0 in (1), forcing L_b+R_z=h. Taking a fixed z in the nonmatching right class shows L_b constant throughout each left bit class. But the left bit-1 class contains both a mixed A-type label and a pure-low special-2 label. Their low margins cannot coincide, by (1). Contradiction. Thus no nonbinary side can occur at m=2.

## 4. A finite invariant for every length m>=3

The remaining proof uses an explicitly checked finite-state dominance certificate; it is not a finite-length search. A state at an interface of two consecutive interiors records reachability of wrong prefixes for each of the L mid types, and for one selected low profile of each mixed special 0,1. A cell of its matrix is a six-bit mask: bits 0,...,L-1 record the mid types A,B,C,(D), bits 4,5 record the two low prefixes. A mask bit may be 1 only when that corresponding wrong prefix reaches the indicated pair of colors. The actual matrix has previous palette a and current palette b, each 3 or 4.

Normalize D's colors by d(0)=0,d(1)=1, possible by injectivity. After C, the exact mid-type pair sets are

    A: (1,1),(2,0),(2,2)
    B: (0,0),(2,1),(2,2)
    C: (0,0),(1,1),(1,2)
    D: (1,1),(0,0),(0,2).

The selected low prefixes are (0,0) and (1,1). Thus the initial row-major masks are [22,0,0,0,37,4,1,2,3] for L=3, and [30,0,8,0,45,4,1,2,3] for L=4.

At a vertex with previous palette a, current palette b, next palette n in {3,4}, fix a next color j. Its guesses on views (i,j), i=0,...,a-1, form an arbitrary vector g of length a over {0,...,b-1}. If the present matrix is M, the next column of masks is exactly

    out_g(x) = bitwise union of M(i,x) over i with g(i)!=x, 0<=x<b.    (3)

This is just wrong-prefix reachability: the new vertex is wrong precisely when its current color x differs from its single guess. Different next colors have independent guess vectors. The actual next matrix has two hereditary restrictions from local rigidity:

* each low bit 4 or 5 occurs in at most one cell globally;
* for each previous-color row and each mid-type bit, at most two next-color cells have that bit.

These restrictions remain true for any entrywise subset of the actual matrix. Formula (3) is monotone under entrywise bit-subset.

The certificate consists of a finite list of reduced matrices, each with a list of column options and explicit transition witnesses. The listed matrices need not all be actual prefixes: we need only a subset invariant. Every listed column option is itself a vector of masks. For each state the following two facts are exhaustively checked:

**Column dominance.** Every possible local guess vector g has an output (3) containing at least one listed column option entrywise.

**Transition closure.** For n=3 and n=4, every nondecreasing n-tuple of listed option indices satisfying the two hereditary restrictions produces a matrix which, after explicitly certified permutations of its rows and columns, is a listed state of strictly positive index. Index zero is the initial matrix. The permutation witnesses and equality of every destination entry are checked.

These imply by induction that for every actual prefix, after independent relabeling of its last two palettes, its matrix contains a listed reduced matrix entrywise. The initial matrix is exactly the index-zero state. If the actual matrix contains a listed one, apply the actual guess vector for each next color to the listed matrix, use monotonicity and the column dominance check to choose a contained option, and sort these options by index. Sorting merely permutes the actual next colors. The chosen columns satisfy both restrictions because they are contained in the actual next matrix. The transition witness then relabels both palettes and supplies the next contained state. All states after at least one propagation step have positive index. This induction does not bound m: the finite list is closed under every possible legal next step, including quaternary choices. No heuristic pruning or unverified reachability claim is used for soundness.

There are 24 listed states (30 admissible sorted transition tuples) for L=3 and 33 states (36 tuples) for L=4. Each list includes the initial matrix. The generator is deterministic, and the Lean checker independently verifies the two stated properties directly on the displayed certificate, without relying on the generator's correctness.

## 5. Terminal graph and exhaustive certificate result

At the last interface X,Y both palettes must be ternary because there is a mixed right label. Since m>=3, the contained reduced state has positive index. Normalize the actual Y colors so that the right types are as in Section 2; enumerate all six possible permutations relative to the stored reduced matrix. The two right exceptions s(0),s(1) are arbitrary ternary X colors in the binary case, and distinct in the nonbinary case, by the reflected injectivity proof.

Define a bipartite graph on the L left mid types and R right mid types, using the contained reduced matrix. For a right type (own y,minor f) with exception s(y), its final wrong conditions are precisely (X=s(y),Y=y) and (X!=s(y),Y=f). Consequently a graph edge (i,j) is allowed iff no cell of the reduced matrix satisfying these conditions has mid bit i. Every actual positive P pair must lie on an allowed edge: a forbidden bit in the reduced matrix is also present in the actual matrix and would give an all-wrong omitted mid world. Every type must be incident to an allowed edge, since it has positive mid mass.

There is one more hereditary terminal test. For each remaining low bit at (x,w), the Y guess on a mixed right type (y,f) equals f if x=s(y) and y otherwise. At most one mixed right **type** may give a value different from w, because every listed type is represented by at least one actual label and the original low prefix permits at most one exceptional label. The reduced matrix may have lost some low bits, but this test remains necessary for those it retains. We do not need the stronger constraints on pure labels here.

The certificate checks every positive-index terminal state, every possible Y permutation, every permissible s map, and R=2,3,4. If the graph covers all types and the low-bit terminal test holds, the only possible graphs, with right type names as normalized, are:

| Left types L | Right types R | Complete allowed edge set |
|---:|---:|---|
| 3 | 3 | AA, BB, CC |
| 4 | 4 | AA, BB, CC, DD |
| 4 | 4 | AB, BA, CD, DC |
| 4 | 4 | AC, BD, CB, DA |
| 4 | 4 | AD, BC, CA, DB |

In particular a binary opposite side is impossible. The table is a finite **closed-invariant** result, not a bounded-cycle empirical observation. The checker uses only bitmask inclusion, all guess vectors, sorted option tuples, explicit permutation witnesses, exact graph construction, and the displayed terminal predicates. The graph is an overapproximation of actual mid support, which suffices for the contradictions below.

## 6. Every remaining terminal graph contradicts the exact counts

Both sides in the table are nonbinary, so each has a pure-low label of special 2. Let p=(q-1)t (integer t>0 from any pure-low margin), and write s0=2t/q>0, h=2t-s0, delta_b=t-L_b, eps_z=t-R_z. Equation (1) becomes

    N_bz-P_bz=s0-delta_b-eps_z.                            (4)

Pure labels have deficit zero and mixed labels strictly positive deficit. In every actual profile the low specials of its two endpoints are the incoming specials of its two mid types. Thus restrictions on mid type pairs restrict low special pairs as well.

For the first three graph patterns, a left mid type whose incoming special is 2 (C or D) can pair only a right type whose incoming special is also 2. Hence for a left pure special-2 label b and any right mixed label z (whose own special is 0 or 1), N_bz=0. Also P_bz=0 because b is pure. By (4), eps_z=s0. For every mixed left label b' the same equation then gives P_b'z=N_b'z+delta_b'>0. This forces that right type to be paired with every left type, which contradicts its single incident edge in each of the three allowed graphs.

For the two remaining cross-matchings, every permitted type pair has exactly one incoming special 2. Thus no profile can have both low specials 2. Choose a pure special-2 label b and a pure special-2 label z. Then N_bz=P_bz=0, but (4) gives N_bz-P_bz=s0>0. Contradiction.

All possible nonbinary sides are now excluded for m>=3, and Section 3 excluded m=2. Combining with the previous complete binary and zero-low classifications proves the theorem in Section 1. The positive constructions are the explicit binary transport and bit-path strategy, or the never-low construction, in the earlier arithmetic manuscript. Nothing about the original McInnis question's count or review gate changes.

## 7. Exact finite certificate and reproducibility

Directory [general-pure-sharp59](../sims/general-pure-sharp59/) contains the complete certificate, Python generator/audit and Lean modules. Run Python 3.10+:

    python3 gen_certificate.py certdata.lean

The generator reports 24 and 33 states, 30 and 36 valid sorted transitions, and precisely the terminal graph sets in Section 5. The generated definitions are the two certificate lists embedded in GeneralPureSharp59Data.lean. The independent kernel checker does not invoke Python.

Using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), in the certificate directory:

    LEAN_PATH=. lean -o GeneralPureSharp59Data.olean GeneralPureSharp59Data.lean
    for f in GeneralPureSharp59Check*.lean; do LEAN_PATH=. lean "$f" || exit 1; done

Exact locally compiled Git blobs:

| Module | Blob SHA |
|---|---|
| GeneralPureSharp59Data.lean | fc0ea4345fe762e007de2788f9d10ed7de659180 |
| GeneralPureSharp59Check3_0.lean | d5708b51a49e8748b6617e43edff15d6613b6c82 |
| GeneralPureSharp59Check3_8.lean | 519e5c1353d6c27353953dda44276d14c3fdc19c |
| GeneralPureSharp59Check3_16.lean | 5295c9a28e5f7d1b7360e921077a1bcd272835f2 |
| GeneralPureSharp59Check4_0.lean | 602fa6fcee82b9d2a458e10744738eb1c7388d7b |
| GeneralPureSharp59Check4_8.lean | df74d418cf1051856614777687416607873e16f3 |
| GeneralPureSharp59Check4_16.lean | bf8665c88ed97f2f88ce67fe05e22c96661b575d |
| GeneralPureSharp59Check4_24.lean | eeef793cf3d17775ee528614e604c8e436af197b |
| GeneralPureSharp59Check4_32.lean | 97b0a4bdfe062b8b456200eae90c2e1223cd54f2 |
| gen_certificate.py | 9a381ef2c03316a08d9734205cba9fb0f2bf660b |

The initial-mask theorem, 57 column-cover checks, 57 transition-cover checks, and 55 positive-state terminal checks give 170 named kernel PASS declarations, all depending only on propext, using decide (not native_decide, no sorry). Checks are per state to keep kernel resources moderate. The semantic wrong-prefix bridge, dominance induction, five-cycle argument and final profile count contradictions are analytic, as are the previously established saturation and construction lemmas; an end-to-end Lean theorem of the whole cycle game is not claimed. A reviewer can independently verify the analytic induction against the finite checker definitions and check the preceding input lemmas; no numerical LP/SMT heuristic is used in the proof.

## 8. Scope and remaining work

The sharp-bound question for arbitrary p and equal neighbor q>=4 is completely resolved at author level, including every mixture of 3- and 4-color interiors. The exact minimum integer budget when the lower bound is not sharp is a separate problem; for p=q the known q-1 upper bound already gives that optimum, but arbitrary unequal p need not follow from the present theorem. Generalization to interiors with palettes beyond 4, asymmetric endpoint palettes, and independent formal/analytic review are also distinct tasks. No new original-problem count or external priority claim is made here.
