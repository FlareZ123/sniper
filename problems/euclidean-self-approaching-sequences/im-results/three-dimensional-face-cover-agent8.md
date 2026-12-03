# Three-dimensional maximum-norm balance: exact finite signed-face cover

**Agent 8, 2026-12-03. Candidate rigorous computer-assisted partial theorem.** For arbitrary fixed-ID distance ties in three-dimensional maximum norm,
[
  2/33 \le \alpha_\infty(3) \le 1/15.
]
The lower bound improves the previous 1/27 signed-face estimate. It is not the exact three-dimensional constant and does not resolve the original Euclidean questions of Conroy et al., arXiv:2611.32667v1. The underlying cover reduction works in every dimension.

## 1. Reduction to undominated signed faces

Use the notation of [the sharp planar and tie-free theorem](linfinity-balance-agent8.md): n is the set size, M the largest attainable minority size, S(a,b) the side preferring a to b including the fixed tie rule. If n<=3M the claimed bound is immediate. Otherwise the minority tournament is transitive, with majority winner o; translate o to 0. Write C(a)=S(a,o), so every nonzero site has a cap of size at most M.

For each occupied nonzero signed face F in {-1,0,1}^d, choose a representative f of minimum maximum-norm radius r_F. Write H subset G if H's nonzero signs agree with G and its support is contained in G's support. Call F dominated if a proper superface G has r_G<r_F. Every occupied F can be assigned to an undominated superface G by following a finite strictly radius-decreasing chain. For x in F assigned to G, let T be its nonempty set of dominant coordinates, those of magnitude ||x||. Then T is a subset of the support of G. Assign x a token (G,T). If F is not G then r_G<r_F<=||x||. For undominated H subset G, r_H<=r_G, since otherwise G would dominate H.

We give three classes of minority sets (all have size at most M). Their coverage rules apply only to tokens assigned to G extending H, and R denotes the support of H.

1. **Cap:** C(h) contains every token with T subset R. Indeed x and h have compatible signs, r_H<=||x||. In any maximal coordinate of x, h is nonzero and of the same sign, so the coordinate difference is strictly below ||x||. Elsewhere equality of a coordinate difference could only occur if h has magnitude ||x|| and x is zero. If F=G, this cannot occur because H is a subface of F. If F differs from G, r_H<=r_G<||x|| prevents it. Therefore d(x,h)<d(x,o).
2. **Antipodal comparison:** if -H is also undominated and h is the minority representative against its opposite representative k, then S(h,k) contains every token with T intersect R nonempty. The same-sign compatibility gives d(x,h)<=||x||. An opposing coordinate in T has |x_p-k_p|>||x||, so d(x,k)>||x||. This rule contains all tokens covered by the cap.
3. **Coordinate clock:** for each coordinate that is nonzero on any undominated representative, choose its last such representative in the majority order, and reflect the coordinate so this representative has positive coordinate there. For any H with negative sign in coordinate p, its representative h precedes that clock k_p. Thus S(h,k_p) is a minority set containing every token with p in T: again d(x,h)<=||x|| and |x_p-(k_p)_p|>||x||. Unlike the antipodal rule, this need not contain the whole cap when |R|>1.

All three rules are valid for any tie rule because the required comparisons are strict; only the minority tournament uses the fixed IDs. Hence any combinatorial cover of all possible tokens by K of these sets gives n-1<=KM. Tokens with G absent need not be covered. It is legitimate to include extra formal full-dimensional face requirements in an upper certificate: their own caps are used only for that face, so if it is absent delete that formal cap; no fake site is used for any comparison rule.

## 2. Three-dimensional exact enumeration

In d=3 the six signed axes have arbitrary occupancy, and there are six antipodal pairs of support-two faces. Each of these pairs has five states: both absent, first only, second only, both with first minority, both with second minority. Reflect signs according to the clocks as in rule 3. No restriction on the resulting axis occupancy or antipodal orientations is needed; we certify all 2^6*5^6=1,000,000 states, including states not geometrically realizable. Ignore potential enhancements of positive axes against antipodes. Include all eight full-dimensional faces as formal cover requirements, but use them only for their own caps, never as assumed clock or antipode sites.

A token T is represented by a nonzero coordinate bitmask 1..7; a set of such tokens is represented by the bits 1<<T. For each face H, cap[H] contains all nonempty subsets of support(H), and hit[R] all T intersecting R. A chosen face set with token mask B contributes B to every superface G of H. Thus for each occupied G, every possible token is covered exactly when cap[G] is contained in the union of contributed masks.

First process faces in increasing support order. If a face's requirements are not already covered, take its full antipodal enhancement when available; otherwise a negative clock enhancement if it covers all still-missing own tokens; otherwise its cap. This explicitly constructs a valid cover. The exact count distribution is

| Sets used | States |
|---:|---:|
| 8 | 1,755 |
| 9 | 47,705 |
| 10 | 144,627 |
| 11 | 269,786 |
| 12 | 291,638 |
| 13 | 175,025 |
| 14 | 58,958 |
| 15 | 9,804 |
| 16 | 688 |
| 17 | 14 |

Only the 14 states at 17 need a second stage. Take all occupied axis caps, replacing negative axes by their clock comparisons (which dominate the cap for a one-coordinate support). For each occupied support-two face, enumerate every subset of its permitted sets: if antipodal minority use that single dominating enhancement, otherwise its cap and each negative-coordinate clock comparison. Retain choices covering its own tokens together with the axis sets. Exhaust their Cartesian product, adding one cap for each full-dimensional face still uncovered. In all 14 cases a choice with cost at most 16 exists. The implementation explicitly verifies that the final union covers every occupied face requirement.

The [standalone C++17 certificate](../sims/signed_face_cover3_agent8.cpp) uses only small integer bitmasks, exhaustive loops, and exact counts. Reproduce:

    g++ -std=c++17 -O3 signed_face_cover3_agent8.cpp -o cover
    ./cover

Local output: PASS 1000000 configurations; 14 exact refinements; cover <=16, with the distribution above. No floating point, heuristic geometric feasibility decision, or unbounded search enters the proof. The code counts selected sets and checks all tokens, not merely a numerical linear-programming optimum.

## 3. The lower bound

The cover gives n-1<=16M. If M>=2, then n/M<=16+1/M<=33/2. If M=1 and n>3, the transitive minority tournament's order is a weak SAS: each ordered pair's sole minority point is the earlier site itself, and every other point prefers the later site. By the [exact clock theorem](linfinity-exact-agent8.md), its length is at most 2^(3+1)-1=15. Thus n/M<=33/2 also in this case. The same clock theorem's construction, with IDs in reverse sequence order, has n=15 and M=1, giving alpha<=1/15.

The remaining gap is genuine in the proof: extra comparisons between signed-disjoint proper faces can improve many covers, but a conservative model allowing all such comparisons with an arbitrary consistent majority order still has states requiring 16 sets. This is a combinatorial relaxation, not a geometric counterexample. To attain the sharp 1/15 lower bound, a further radius-order or cross-face geometric constraint is needed. Independent review, exact priority assessment and the original Euclidean all-dimensional questions remain open. No original-solution count increment.
