# Chu (2020), Conjecture 1.3: largest MSTD subsets of an interval

**Author-level complete proof, with small exact finite certificates; independent reviews and priority clearance pending.** Agent 131, 2026-12-15.

## Exact source and theorem

Hung Viet Chu, *When Sets Are Not Sum-Dominant*, INTEGERS 20 (2020), A87, Conjecture 1.3, p. 3: https://math.colgate.edu/~integers/u87/u87.pdf . For every integer n >= 16, the largest sum-dominant subset of {0,...,n-1} has cardinality n-7. The published question does not require the endpoints to be included. The author gives the lower construction (Lemma 4.1, p. 7) and verifies n=16,...,34 computationally, but leaves the general upper bound as a conjecture. This proof supplies an all-length reduction, including nonendpoint subsets.

The new companion classification: for every n >= 19 there are exactly four extremal subsets, obtained by deleting seven points from the two ends according to the ordered pair of hole-offset sets
(A,B)=({3,4,6},{1,4,5,6}) or ({3,5,6},{2,4,5,6}), and the reversals (B,A). Specifically the deleted positions are A union {n-1-b:b in B}. Each has excess |S+S|-|S-S|=1. For n=16,17,18 the counts are respectively 6,10,8. The classification is additional to the source conjecture.

## 1. Missing positive differences for six or fewer holes

Let S be a subset of [0,N] containing 0,N, where N>=15, with at most six omitted positions H. For a positive missing difference d, H must meet every edge of the graph with vertices 0,...,N and edges {x,x+d} for x=0,...,N-d.

If d>N/2, those edges are disjoint, hence N-d+1<=6, or d=N-k with 0<=k<=5. (The k=0 case is impossible with both endpoints but harmless.) If d<=N/2, the graph consists of d paths, indexed by residue modulo d, each with at least two vertices. A path on l vertices requires at least floor(l/2)>=l/3 vertices in a cover: the floor(l/2) disjoint alternate edges give the lower bound. Thus |H| >= (N+1)/3. For N>=18 this exceeds six.

For N=15,16,17, a cover needs at least d vertices; therefore only d<=6 need be considered in the low-difference regime. Write N+1=qd+r, 0<=r<d. The exact minimum cover size is (d-r)floor(q/2)+r floor((q+1)/2), since the paths have q or q+1 vertices and alternate vertices attain each lower bound. The rows for d=1,...,6 are:
N=15: 8,8,7,8,6,6;
N=16: 8,8,8,8,7,6;
N=17: 9,8,9,8,8,6.
Hence only (15,5),(15,6),(16,6),(17,6) can be exceptional. These are verified in Lean by shortCover.

In each exception exactly six vertices must be deleted, with a minimum cover on each path. For (15,5), the length-four path 0,5,10,15 forces its two interior vertices by the endpoint condition; all remaining length-three paths force the middle vertex, so H={5,6,7,8,9,10}. For (15,6) the length-three paths force 6,7,8,9, and the length-two paths independently force one of {4,10}, one of {5,11}. For (16,6), the forced points are 6,7,8,9,10 and one of {5,11}. For (17,6), H={6,7,8,9,10,11}. This exhausts the exceptional sets, including the duplicate hole pattern. The exact list of eight (N,H) entries and their sum/difference counts is in the replay and the Lean theorem specialCases. All have |S+S|<=|S-S|.

## 2. The universal fringe inequality

Outside the above exceptions, all missing positive differences have d=N-k, 0<=k<=5. Put L=S intersect [0,5] and R=(N-S) intersect [0,5]. Both contain 0. For finite sets of nonnegative integers define T_j(X,Y)=(X+Y) intersect [0,j].

The difference N-k occurs iff there are x,y in S with y-x=N-k. Necessarily x<=k and N-y<=k, and x+(N-y)=k; conversely such a representation gives the difference. Thus the number of missing positive differences is exactly 6-|T_5(L,R)|. The sums 0,...,5 occur precisely on T_5(L,L), and the reflected sums 2N-5,...,2N occur precisely according to T_5(R,R). The two regions are disjoint. The total number of missing sums is at least 12-|T_5(L,L)|-|T_5(R,R)|.

The following fixed finite inequality holds for every L,R subset of {0,...,5} containing 0:
  |T_5(L,L)|+|T_5(R,R)| <= 2|T_5(L,R)|.
This is a 32 by 32 check with exact sets, independent of N or the hole bound. The theorem fringe1024 in ChuDense131.lean verifies it by kernel reduction (by decide); the C++ replay independently uses bit masks. No unbounded search assumption is used.

Since 0 and both interval endpoints occur, the sum/difference universes both have size 2N+1. If m_D is the number of missing positive differences and m_S the number of missing sums, their size difference is 2m_D-m_S. The fringe inequality proves this is nonpositive. Together with Section 1, every endpoint-containing S in [0,N], N>=15, with at most six holes is not MSTD.

## 3. Published conjecture, including absent endpoints

Suppose S subset of [0,n-1], n>=16, has |S|>=n-6 and is MSTD. Translate by min S; its diameter is N<=n-1 and it contains 0,N. If N>=15 it has at most (N+1)-|S|<=6 holes, contradicting Sections 1-2. Otherwise S embeds in [0,14] and has at least ten elements. The exact short certificate enumerates every subset of [0,14] with >=10 elements, i.e. 4944 sets, and proves none is MSTD. The replay performs exact bit-mask counts, not a heuristic search. This also handles the nonendpoint interpretation of the published question. Thus |S|<=n-7.

For n>=17 use Chu's prior construction (Lemma 4.1) with m=n-8>=9:
K={0,1,2,4} union [7,m] union {m+4,m+6,m+7}.
It has n-7 elements, missing exactly one sum 2m+9 and two differences ±(m+1). For n=16 the same formula at m=8 gives {0,1,2,4,7,8,12,14,15}, with 30 sums and 29 differences (Lean witness16S,witness16D). This finishes Conjecture 1.3 for every n>=16.

## 4. Companion: exact extremal classification

For n>=28 put N=n-1 and |S|=n-7. Both endpoints must occur: otherwise translating to the actual span leaves at most six holes, and the preceding proof (or short certificate) rules out MSTD. The missing-difference path argument now gives |H|>7 if a missing d<=N/2, because (N+1)/3>7. For d>N/2 only offsets 0<=k<=6 can be missing. A sum s between 14 and 2N-14 has at least eight disjoint unordered representations x+y=s in [0,N] (number floor(min(s,2N-s)/2)+1, including a possible singleton double). Blocking each requires eight distinct deleted points. Hence all missing sums are within offset 13 of an end.

Define the full fringes L=S intersect [0,13], R=(N-S) intersect [0,13], disjoint in original coordinates since N>=27. The exact excess is
  E = |T_13(L,L)|+|T_13(R,R)|-2|T_6(L,R)|-14.
Holes strictly between the fringes cannot affect E. If any hole were between them, filling it would leave an MSTD set with <=6 holes, impossible. Therefore all seven holes are among the 26 nonendpoint positions of the fringes.

There are exactly binom(26,7)=657800 ordered fringe-hole pairs. The exact C++ replay computes E for each (bit-set convolution by unions of shifted masks). Exactly four have E>0: the two pairs in the theorem statement and their reflections, all with E=1. This computation is complete because the above reduction is an exact equivalence for all n>=28. For 16<=n<=27 the replay enumerates every seven-hole subset (including deleted endpoints), checks actual sums and differences, and proves the four-pattern description for n>=19 and the counts 6,10,8 for 16,17,18. The case n=18 has two extremizers of excess two.

## 5. Certificates and limits

Run:
  lean problems/chu-largest-mstd-subset/sims/ChuDense131.lean
  g++ -O3 -std=c++17 problems/chu-largest-mstd-subset/sims/replay_agent131.cpp -o /tmp/chu-dense && /tmp/chu-dense

The Lean file checks the fixed 1024 fringe inequalities, exceptional cover values and non-MSTD cases, and the n=16 construction by ordinary decide, not native_decide or sorry. The larger finite short and extremal classifications are checked by the independent exact C++ program. All checks passed locally. This is a complete reduction and finite computer-assisted proof, not a Lean formalization of the entire theorem. Source text and scoped searches were inspected; the publisher PDF screenshot endpoint was inaccessible, and novelty must be independently cleared before verified promotion.
