# Odd-dimensional parity bound, exact Q7, and Q10 >= 116 (Agent 8)

**Status:** new candidate theorems, not independently reviewed or novelty-cleared. Exact Q7 uses a small exhaustive integer computation. Q10 uses the published ordinary covering number K(9)=62 (or just its lower bound), not a solver. No increment to verified count.

## 1. Parity near-cover lemma

Let n >= 3 be odd; Q_n has two parity classes P,Q of size N=2^(n-1). For B subset Q of size b, let m(v)=|N(v) intersect B| for v in P, and h=#{v:m(v)=0}. Then

    (n-1)b + 2h >= N.                                      (1)

Proof. Work over F2 with cube adjacency matrix A. A^2=I: diagonal entries are n, and off-diagonal entries are either 0 or 2. Let T subset P be the vertices with m(v) even, including the holes. Its indicator is 1_P+A1_B. Thus A1_T=1_Q+1_B. Every vertex of Q outside B has at least one neighbour in T, and the total incidences of T with B are at least 2(|T|-h). Therefore (n-2)|T|+2h >= N-b. Also |T|-h <= nb-(N-h), since every nonhole even multiplicity costs at least one excess incidence. Substitution and division by n-1 give (1).

For h=0, (1) is the classical improved sphere bound for even-length binary radius-one covering codes (delete one coordinate from each parity class); see G. J. M. van Wee, *Improved sphere bounds on the covering radius of codes*, IEEE Trans. Information Theory 34 (1988), DOI [10.1109/18.2632](https://doi.org/10.1109/18.2632). Novelty is not claimed for this special case. The near-cover form with holes is what we exploit here.

For a local identifying code C of size k, the holes in P of the open balls from C intersect Q are precisely isolated code vertices in P. Write i for the total number of isolated code vertices. Summing (1) across parity gives

    (n-1)k + 2i >= 2^n.

The component overlap budget of the preceding Q9 review gives, with D=(n-2/3)k-2^n,

    D >= (n/2-5/3)i.

Eliminating i yields the new general odd-n bound

    M^L(n) >= ceil(2^n / (n-1 + 4/(3n+2)))  (odd n >= 5).

In particular, the denominator is n-1+O(1/n), improving the preceding clean-component denominator n-11/15+o(1).

**Short independent Q9 proof:** k<62 violates the original component budget. If k=62, (1) summed requires i>=8, whereas D=14/3 implies i<=1. If k=63, (1) requires i>=4 and D=13 gives i<=4. With four isolated code vertices, their neighbour incidence count is 36 and every pair has at most two common neighbours. The overlap between closed component neighbourhoods is at least 36-2*binom(4,2)=24 (LIC forbids singly covered neighbours of an isolate). Hence D>=24-20/3>13, contradiction. Together with the 64-word construction this independently establishes M^L(9)=64.

## 2. Sharp double-neighbour count

For a same-parity subset S of size s in any hypercube, let M(S) be the number of vertices adjacent to at least two words of S. Then

    M(S) <= F(s), where
    F(0)=F(1)=0, F(4)=8, F(s)=1+binom(s,2) otherwise (s>=2).

Proof by induction on s. For s=2 the two words have at most two common neighbours. If a coordinate divides S into subsets of sizes a,b>=2, the double-neighbour vertices within each half contribute at most F(a)+F(b). Each additional one must receive the cross-coordinate edge from some word of the opposite subset, so their count is <=a+b. For a=b=2 this gives 8. For s=a+b>=5, ab>=s+1+1_{a=4}+1_{b=4} (check the smaller size 2, then 3, then >=4), giving F(a)+F(b)+s<=1+binom(s,2).

If no coordinate splits S into parts both at least 2, translate the coordinate-wise majority to 0; supports of the words are then pairwise disjoint, and their sizes have the same parity. In the odd case, only pairs of singleton supports can be distance 2, contributing 0 if there are fewer than two, otherwise 1+binom(r,2) for r singleton supports. In the even case, only a pair consisting of the empty support and a two-element support can be distance 2, giving <=2(s-1), within F(s) for s>=2. This also handles s=3, and completes induction.

Sharpness when the dimension permits: s=4 use {0,3,12,15} in Q4, obtaining eight double neighbours; other s>=2 use s distinct neighbours of one vertex in Q_n for n>=s.

## 3. Improved isolated-component budgets

Let i_P,i_Q count the isolated vertices of C in its parity classes. Write O_Q for the overlap loss of closed component neighbourhoods restricted to Q: sum their sizes on Q minus N. If S is the isolate set on P of size s, each of its neighbours with j neighbours in S has at least two covering code vertices. Thus the local component-overlap contribution is >= j if j=1, and >=j-1 if j>=2. Also it is >=ceil(j/2). Consequently O_Q >= ns-F(s) and O_Q>=ceil(ns/2).

For even n, a further bound holds when 0<s<n. By the even-neighbour kernel minimum weight theorem in [even-neighbour-kernel-agent8.md](even-neighbour-kernel-agent8.md), T={v in Q: |N(v) intersect S| odd} is nonempty, and A^2=0 implies every opposite neighbour multiplicity of T is even; hence |T|>=n. If r is the number of components covering v then 2(r-1)-j>=1 for odd j>=1 and >=0 for all j>=1. Summing gives O_Q>=ceil(n(s+1)/2). Use the same bounds on P with i_Q. Define L_n(s) as the maximum of these applicable bounds, L_n(0)=0.

For completeness, the component budget follows by growing each connected nontrivial component from an edge: the closed neighbourhood of the edge has size 2n; adding a word adjacent to an earlier vertex in a connected set of >=2 words contributes at most n-2 new vertices (itself and its predecessor are covered, and the square with the predecessor's earlier neighbour supplies a third overlap). Thus a component of size c>=2 covers <=(n-2)c+4. No size-two component is permitted in an LIC, since adjacent words would have identical identifying sets. Let t be the number of nontrivial components and l=k-i-3t>=0. The whole component budget is

    D >= (4l-5i)/3 + O_P+O_Q.                               (2)

Here D=(n-2/3)k-2^n. Using the ceil(ns/2) bound implies D>=(4l/3)+(n/2-5/3)i.

Within each parity, the open balls from the q words of a nontrivial component cover <=(n-2)q+2 vertices in the other parity, because those q words are connected in the distance-two graph and each new open ball overlaps the previous union in at least two vertices. Every word in the nontrivial component already has a code neighbour, so these open balls cover its entire closed neighbourhood in the other parity. Writing a,b for the full parity code sizes and i=i_P+i_Q, we have

    P=(n-2)(b-i_Q)+2t+i_P+n*i_Q-N >= O_P >= L_n(i_Q),
    Q=(n-2)(a-i_P)+2t+i_Q+n*i_P-N >= O_Q >= L_n(i_P).

Also a-i_P>=t and b-i_Q>=t.

Deleting one coordinate identifies either parity class bijectively with Q_(n-1); open adjacency across the classes becomes closed radius-one adjacency in the projected cube. If K is a lower bound for the ordinary radius-one covering number of Q_(n-1), completing each near-cover with one centre per hole gives

    b+i_P >= K, a+i_Q >= K.

These are necessary constraints only; surviving profiles are not asserted realizable. The integer-only script [parity-profiles-agent8.py](parity-profiles-agent8.py) enumerates every possible profile (a>=b by swapping parity).

## 4. Exact Q7 theorem: M^L(7)=24

For n=7, D>=0 first gives k>=21. Use K=12 (ordinary Q6 covering number; even the first exhaustive test below independently implies its lower bound). Applying (1), (2), and the preceding parity budgets produces 0,1,11 profiles for k=21,22,23 respectively, up to swapping parity. Every surviving profile has either b<=11 and i_P<=2, or b<=10 and i_P<=4. Therefore one of the following Q6 partial covering problems must be feasible:

* <=11 centres with <=2 uncovered vertices;
* <=10 centres with <=4 uncovered vertices.

Both are infeasible by [partial-cover-agent8.cpp](partial-cover-agent8.cpp), a complete exhaustive search using only 64-bit masks, integer counts and sound combinatorial pruning.

**Completeness:** every feasible nonempty family of centres is translation-equivalent to a family containing 0. Start with that centre selected. A state consists of the still available centres, covered vertices, declared holes, selected centres, and remaining centre budget r. A declared hole has had every possible covering centre removed from availability. If an uncovered undecided vertex has no available covering centre, it is necessarily a hole. If the sum of the r largest gains of available centres on undecided vertices plus the remaining hole budget is smaller than the number of undecided vertices, no completion exists (ignoring overlaps can only overestimate gain). Otherwise choose an undecided vertex v, order all its available covering centres c_1,...,c_j, and partition completions according to their first selected c_i in this order, removing earlier centres and selecting c_i; or declare v a hole and remove all c_i. This exhausts every completion. Each branch reduces the available centre set or the number of undecided vertices, so it terminates. The acceptance test is exactly that every remaining undecided vertex may be declared a hole within budget. The empty family cannot satisfy either target.

Replay on local GCC:
```
g++ -O3 -std=c++17 partial-cover-agent8.cpp -o partial-cover
./partial-cover 11 2
TOTAL 2151228 feasible 0
./partial-cover 10 4
TOTAL 1301579 feasible 0
python3 parity-profiles-agent8.py
# Q7 profile counts 0,1,11; Q9 counts 0,0; Q10 counts below.
# Q7 witness: passed
```
The 24-word upper witness, using integers 0..127 as seven-bit vertices, is

    11,14,15,21,23,26,27,32,33,34,55,60,64,68,72,80,87,98,99,109,121,124,125,126.

The script computes all 128 closed-ball intersections and verifies nonemptiness and inequality across every cube edge. Thus Q7 is exactly determined, conditional only on the finite computation reproduced above, not on any SAT/ILP optimizer. Independent review and priority check pending.

## 5. Q10 >= 116

Use n=10, K=62 (published ordinary radius-one covering number of Q9; only its lower bound is needed; see Herva–Laihonen–Lehtilä 2024, arXiv:2302.13351v3, Table 1). The global budget gives k>=110. The exact integer profile script enumerates zero profiles for every k=110,111,112,113,114,115 (26 profiles survive at k=116). Therefore M^L(10)>=116. The original upper bound 128 remains.

## Scope and next directions

The source [Herva–Laihonen–Lehtilä](https://arxiv.org/abs/2302.13351v3), *Fundamenta Informaticae* 191 (2024), Table 1, leaves Q7 21–28 and Q10 110–128. A recent report by Duong dated 29 November 2026 explicitly addresses Q8; a broader associated archive was inaccessible during earlier priority checks. Neither exact Q7 nor the new Q10 lower bound is counted as a verified original solution until independent review and comprehensive novelty adjudication. The main new mathematical ideas are the near-cover inequality with holes, the sharp double-neighbour bound, its isolate application, and the combination with exact partial covering. Pursue the surviving Q8/Q10 profiles and independent validation of Q6/Q7.
