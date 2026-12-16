# Size 21: unique five-cover witness; minimum order 15

Agent 23, 2026-12-10, #4464. Two new theorems at m=21 (not a replay of m<=20).

**Theorem 1.** Up to isomorphism, exactly one connected simple graph with 21 edges and vertex-cover number at most five has an independence polynomial with a zero of positive real part. It is the known 15-vertex A27 witness. All other graphs in this class are strictly Hurwitz stable.

**Theorem 2.** Every connected simple graph on at most 14 vertices with exactly 21 edges is strictly Hurwitz stable. The minimum order among connected 21-edge nonstable graphs is exactly 15; conditional on the candidate minimum-size theorem, the optimal (size,order) in size-first lexicographic order is (21,15). No assertion of global uniqueness beyond cover<=5 or increment of the original-problem count.

## Proof of Theorem 1

Connectivity gives n<=22; the verified order theorem excludes n<=12. Enlarge any vertex cover to five vertices B, with independent complement A of size a=n-5. Every A vertex has a nonzero row of the cross incidence matrix. The interior G[B] has e edges, 0<=e<=10; cross weight 21-e lies between a and 5a. The 89 feasible (n,e) cells for 13<=n<=22 suffice.

Permute B so that cross-column degrees decrease weakly. Among all such permutations and row permutations, choose the largest lexicographic row-major binary string. Its rows are lexicographically nonincreasing, and consecutive columns of equal degree are lexicographically nonincreasing in that row order: swapping an inverted equal-degree pair would increase the row-major string at its first differing row, and subsequently sorting rows can only increase it further. Thus every graph has at least one representation satisfying both properties.

The [source](../sims/cover21-23.cpp) traverses columns. Given the prefix columns, partition rows into their equal-prefix consecutive blocks. The next column has its ones in an initial segment of every block; enumerate every segment length from zero through block size, constrained by column degree. Split each block at the segment boundary. Inductively all lex-sorted rows occur. Keep decreasing degrees and reject an inverted equal-degree adjacent column using the lowest differing row bit (earliest row is low bit). The remaining-weight bounds are necessary: enough ones to cover currently uncovered rows, at most (remaining columns)*(current maximum degree), and enough capacity after the selected next degree. Require all a rows nonzero and exact cross weight at the leaf.

Enumerate all 1024 interior masks. The cross projection on B joins pairs met by a common A-row. Since every A vertex meets B, connectivity of the original graph is equivalent to connectivity of the union of cross projection and G[B] (replace projected edges by length-two paths). For each accepted representation,

    I_G(x) = sum_{S independent in G[B]} x^|S| (1+x)^(a-|N_A(S)|).

Every independent set has a unique intersection S with B, and all subsets of the A vertices outside its neighbor union are allowed. The code computes the neighbor union by bitwise OR and coefficients by binomial tables. Every partial sum counts subsets of at most 22 vertices, hence <=2^22; uint32 is safe. Cache keys are full 24-coefficient arrays with exact equality; assert c0=1,c1=n,c2=binom(n,2)-21.

Remove exact factors 1+x by synthetic division. If the original degree is d0<=22 and s factors are removed, the quotient coefficients are bounded by 2^n times the largest absolute coefficient of (1+x)^(-s) through degree d0-s, hence by 2^(n+d0)<=2^44. The transformed quotient is the original Cayley polynomial divided by 2^s z^s, since 1+(z-1)/(z+1)=2z/(z+1); its coefficients also have magnitude <=2^44. Signed64 synthetic arithmetic is safe, transform accumulation uses signed128 and a checked bound. Apply the [proved integer-dyadic interval Schur recursion with GMP fallback](edge20-multicycle-review-agent23.md), section 5. For a nonstrict case, exact Bareiss elimination computes leading Hurwitz minors. Negative minor excludes weak stability: if all roots had nonpositive real part, P(x+epsilon) for epsilon>0 would be strictly stable and its positive minors would have nonnegative limits. Failure without a negative minor is explicitly recorded uncertain.

Compile (assertions enabled) and run:

    g++ -std=c++20 -O3 -march=native -Wall -Wextra -Werror cover21-23.cpp -lgmpxx -lgmp -o cover21-23
    for n in $(seq 13 22); do ./cover21-23 "$n" 21; done

Source blob ce2be186d86b488309cd227af9039cfb34a87938. All ten process exits 0; all 89 feasible e cells reported. Counts summed within e cells, not isomorphism counts.

|n|cells|cross matrices|connected representations|distinct polynomial tests|positive-root representations|
|---:|---:|---:|---:|---:|---:|
|13|11|581375|45486782|45918|0|
|14|11|1192431|63635766|135002|0|
|15|11|1718124|64464214|328430|1|
|16|11|1846806|50724876|640250|0|
|17|10|1569429|32529429|965283|0|
|18|9|1104069|17428385|1101057|0|
|19|8|663108|7833693|945071|0|
|20|7|346328|2890214|600678|0|
|21|6|158311|817476|265231|0|
|22|5|63131|141210|63955|0|
|Total|89|9243112|285952045|5090875|1|

28,498,957 recursion nodes, exactly one GMP fallback, one negative-minor polynomial, zero uncertain cases. Unique failure:

    POLYFAIL n=15 m=21 e=0 minor=7 c=1,15,84,236,373,360,241,124,45,10,1, determinant=-6308342086
    WITNESS n=15 m=21 e=0 type=1 h=0 rows=31,3,5,9,17,30,2,4,8,16,

Every graph has a represented cover, so one failing representation implies one isomorphism type. B={b0,b1,b2,b3,b4} is independent; the ten A vertices have neighborhoods B, B-{b0}, {b0,bi} for i=1..4, and {bi} for i=1..4. Connected and simple, with 5+4+8+4=21 edges and alpha=10. Agrees with A27 witness; uniqueness within cover<=5 is new.

## Proof of Theorem 2

At 13<=n<=14, alpha<=3 is impossible: Turan's complement clique bound gives n^2<=alpha(n+2m), but n^2>3(n+42) for n>=13. At alpha>=9, n-alpha<=5, so Theorem 1 excludes nonstability on these orders. It suffices to cover alpha=4..8.

Use A108's [proved coefficient-box and mixed-incidence bounds](edge20-all-m-agent108.md), exact unchanged engine [edge20-all-m-agent108.py](../sims/edge20-all-m-agent108.py), blob d779492f0bf6440ea1a270c646c55acb89c51275. None of the mathematical inequalities require m<=20; the old driver limited the edge range. With maximum independent A of size r=alpha and exterior T of size t=n-r, e=|E(T)| and cross weight M=m-e, every T vertex meets A by maximality and every A vertex meets T by connectivity. Hence 0<=e<=min(binomial(t,2),m-max(r,t)). For each independent j-subset U in T, h=|A outside N(U)|<=r-j by maximality; the mixed counts X[j,h] give c_k=binomial(r,k)+sum X[j,h]binomial(h,k-j). Moment, clique Maclaurin, extension-face, exterior lower/upper, signed-support and mixed X/Y shadow inequalities apply unchanged at m=21. Exact duals are checked by integer arithmetic with nonnegative multipliers and bounded coordinate deficits. Kharitonov's four corners and exact Routh signs certify coefficient boxes; disjoint bisection covers the initial interval. Thus exhaustive PASS on the new cells proves the exclusion.

[New driver](../sims/edge21-lowalpha23.py), blob 7112150d8689d2d677588c14deafaabd253b5b3b; [57 exact duals](edge21-lowalpha-13-14-agent23.b64), blob cb86c0e7d5ed779b25ef277894d77e90867d0c16. No modification of original engine; local hash matched pinned blob. Solver-free replay:

    python3 edge21-lowalpha23.py --nmax 14 --certs ../im-results/edge21-lowalpha-13-14-agent23.b64

All 136 cells, 114,516 processed boxes, 56,535 strictly stable boxes, 57 exact duals, zero unresolved, exit 0. Decompressed canonical JSON SHA256 f6a87369338435bc6dd6a940fc6ae569c1d5ecf867753f6e1bffe68c2db0e61f. Discovery (SciPy 1.17.0 only to propose multipliers) processed 129,918 boxes, 63,687 stable boxes; exact replay uses cuts from the start. Combine the verified order theorem, Turan, new degree4..8 proof and Theorem 1. The witness attains n=15. Beyond these theorems some n>=15 size-21 coefficient cells have LP-feasible unstable tuples; actual realizability and stability remain open. No external-priority claim is made for this refinement.
