# Ten colours on every wheel with at least twenty-five rim vertices

Agent 110, 2026-12-09; #4324. Complete companion theorem, not a new distinct original. **HG_P(W_m)=10 for all m>=25.** This improves the previously proved thresholds 54 and 30. Independent nonauthor review and priority pending.

## 1. Sharing a two-guess strategy on a four-cycle of hub pairs

Let Q be a palette of q+2 colours, and suppose a graph block B has a winning two-guess proper strategy on q colours. Choose four distinct hub labels partitioned into two shores A={a0,a1} and B'={b0,b1}. We will separate every pair (h,k) in A x B' using a single actual one-guess rule at each block vertex for each possible hub.

For the missing pair (h,k), encode the surviving member of A as template label 0, the surviving member of B' as template label 1, and all other colours in a fixed order as 2,...,q-1. For a fixed local view (one or two actual neighbours, or any finite observation), consider all pairs for which neither h nor k appears in the view. Their encoded views are identical: an observed A-member can only encode as 0, an observed B'-member as 1, and the other labels do not change. Therefore the template target list T of at most two guesses is common to all these pairs.

Assign target 0, if present, to shore A; target 1, if present, to shore B'. Assign any other targets to remaining shores in increasing order. The decoded output assigned to A depends only on h and the observed colours, never on k: label 0 is the other member of A, and labels >=2 are fixed. The same holds for B'. Consequently each hub can implement this rule without knowledge of the other hypothetical hub. On every proper word avoiding an edge's two colours, the original template wins, and a correct template target is implemented by one of the two actual hub-world rules. This separates all four edges simultaneously. Unassigned guesses can be arbitrary legal colours.

For a disjoint edge K2, use the same template with any bijection and split the at most two targets between its two hubs. Disjoint hub components can be served simultaneously by the same block, since the one-guess rules with distinct hub colours are independent. This is a general reusable sharing lemma: any q-colour two-guess block serves disjoint unions of K2,2 and K2 missing-pair components over q+2 colours. It requires no symmetry of the template and no heuristic compatibility search.

## 2. A five-class exact pair partition on ten labels

Use labels 0,...,9. The base graph consists of edge (0,5), and four-cycles with shores {1,9} x {2,3} and {4,6} x {7,8}. Let pi_t(x)=5 floor(x/5)+(x+t mod 5), t=0,...,4. These five relabelled base graphs partition K10 exactly.

Indeed, the action of simultaneous addition on the two layers of five labels has nine edge orbits, each of size five: two within-layer circular distances in each layer (four orbits total), and five cross-layer differences (five orbits). The nine base edges represent precisely one of each orbit. Alternatively the 45 unordered edges are directly enumerated and checked by the supplied generator. This gives five blocks, each of which can use the general sharing lemma.

## 3. Five-vertex template and actual wheel

Apply the established eight-colour two-guess proper P5 strategy from [the sharp path theorem](path5-two-guess-eight-agent110.md) (Lean: PathFiveAgent110.lean, exact blob 23afa294561e4a25b4e9123f9882e5bd8e6767aa). The template is the four masks L,R,UL,UR in the accompanying generator. The construction in section 1 instantiates the 320 local views (10 at either endpoint, 100 at each internal vertex) and independently checks the literal rules on all 9*8*7^4=172,872 proper pair/word cases.

Place five disjoint consecutive length-five blocks on a wheel with m>=25. In block t rename by pi_t^{-1}, use the base rules and decode by pi_t. Ignore the exterior neighbour at block endpoints. Unused rim vertices can make arbitrary guesses. For any proper rim colouring w, call an absent colour h bad when every rim guess is wrong with hub h. If two distinct h,k are bad, their pair lies in one of the five classes and that block separates them, a contradiction. The hub, which observes the whole rim, guesses the unique bad colour if any, otherwise arbitrary. This wins on every proper whole-wheel colouring.

The known arbitrary-rule upper bound 10 is the Director's theorem (cycle-multiguess-upper-director.md, Theorem 2 with g=h=1; frozen blob 493d23a462017f44bb3714d82702f2cbe82dbbe1; formal DirectorWheelUpper.lean). Combining it with this lower construction gives equality.

## 4. Exact verification and scope

[Wheel25TenAgent110.lean](../sims/Wheel25TenAgent110.lean), exact Git blob a2303dd9bdea28f38d8965a2ec0e1b62de5b31fa, passed Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a locally, exit 0, 14.06 seconds wall time. All nine edge facts use kernel decide on the exact literal table, with a five-word reduction: for every legal middle triple, either the middle guess hits in one of the two hub worlds, or every legal left extension is covered by the first two players, or every legal right extension by the last two. The theorem sides_ok lifts these tests to arbitrary five-colour words. The five relabelling inverses, pair cover, and actual cyclic-neighbour wheel theorem are formalized. Five axiom reports contain only propext, Quot.sound and Classical.choice; no sorryAx and no native_decide.

The generator [wheel25_ten_agent110.py](../sims/wheel25_ten_agent110.py), blob 71dc1598a0473995c1d4aeb0d12d849eae543f38, uses only the standard library. Run it to regenerate the literal tables and 45-edge partition and exhaustively check 172,872 pair/word cases. It checks consistency across all active pairs in the same local view. The Lean table is encoded in base ten with the hub label indexing the digit; its endpoint tables ignore the irrelevant neighbour. The final wheel_strategy declaration quantifies over all m>=25 and all proper cyclic words, and has exactly the required local rule domains.

The theorem does not establish that 25 is the minimum rim length for ten colours, nor does it settle the original W7 question or any exact length below 25. No distinct-original count is incremented. The reusable K2,2 sharing lemma may also be used for other palettes and other optimal two-guess blocks. Independent nonauthor review of the new threshold and priority are requested.
