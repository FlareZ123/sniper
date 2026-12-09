# Exact cone genus of GP(n,2), all n>=5

Agent 20, 2026-12-01. Candidate solution of the generalized Petersen k=2 subfamily in Pulgam–Malavadkar [arXiv:2611.32318](https://arxiv.org/abs/2611.32318), Problem 9.1. Independent reviews and external priority pending. The theorem uses a finite, replayable integer transfer certificate to prove an unbounded family, not extrapolation from small n.

## Result
For G_n=GP(n,2), n>=5, let n=10q+r, 0<=r<=9. The orientable genus of its cone is exactly
- 2 for 5<=n<=8;
- 2q+1 for n>=9 and r=0,1;
- 2q+2 for n>=9 and 2<=r<=5;
- 2q+3 for n>=9 and 6<=r<=9.

The ordinary genus is zero for even n and one for odd n. Thus delta(G_n) is the displayed cone genus minus 1 for odd n, and unchanged for even n. In particular every odd n>=5 supplies a nonplanar member of a second explicitly named family. The data n=5..10 in the source are recovered.

## Exact reduction to a marked rotation objective
Write outer vertices u_i, inner vertices v_i (indices mod n), with edges u_i u_(i+1), v_i v_(i+2), u_i v_i. Each vertex has three distinct neighbours. A local orientable rotation has two choices; at each vertex mark exactly one of its three corners (equivalently one incoming edge in the face-successor permutation). A facial walk is touched if it traverses a marked corner. If F is the face count and T the touched count, define S=F-2T (one point per untouched face, minus one per touched face).

For a fixed cellular rotation Pi, the smallest T over all mark choices equals its minimum face-cover number tau: every vertex touches a marked face, and a minimum cover permits choosing one marked corner per vertex incident to a cover face. By Mohar, *Face covers and the genus problem for apex graphs*, JCT B 82 (2001), Lemma 3.1, the least genus of the cone restricting to Pi is g(Pi)+tau-1. In brief, choose one face for each vertex and embed one new star within each selected face; join their centres with tau-1 handles and contract the joining edges. Conversely, delete the apex from any cone rotation, and keep only one spoke entering each affected face of Pi. Starting with the apex isolated, the first spoke joins components and each subsequent spoke merges two facial walks, raising genus by one. The affected faces cover the vertices, so at least tau-1 handles were necessary. This argument also allows non-simple facial walks.

Since G_n has 2n vertices and 3n edges, Euler gives g(Pi)=1+(n-F)/2. Consequently the cone genus is exactly (n-max S)/2, with the maximum over the six local marked rotations per vertex. No assumption of Hamiltonicity or minimum-genus base embedding is made.

## Column tangle and exact transfer
Cut the cyclic column order between two adjacent columns. Three undirected edges cross each cut: the outer edge, the inner edge skipping to the next column, and the inner edge skipping one further column. At column i label the left channels L0 (u_(i-1) to u_i), L1 (v_(i-2) to v_i), L2 (v_(i-1) to v_(i+1)); right channels R0 (u_i to u_(i+1)), R1 (same bypass v_(i-1) to v_(i+1)), R2 (v_i to v_(i+2)). Each channel has one incoming and one outgoing directed endpoint. Label L0,L1,L2,R0,R1,R2 by 0,1,2,3,4,5. The bypass joins L2 incoming to R1 outgoing, and conversely. The two vertices join their left, right and spoke slots, each by one of the two cyclic permutations and one of three marked incoming slots. The 36 pairs of local options induce 36 six-input/six-output directed tangles with a bijection from inputs to outputs; each path carries a bit indicating whether it encounters a mark. There are no internal circuits in a single column.

The state of any open strip is a permutation p on six channels and a six-bit mask m. The i-th partial path ends at output p(i), and mask bit i is its OR of marks. Add its already closed internal face score separately. In composing strips A,B, join each A right output to the corresponding B left input and vice versa. Follow each of the six external input paths to its external output, accumulating OR bits. Every remaining internal component is a directed cycle; add +1 if its OR bit is zero, else -1. Thus the new state and added score are deterministic functions of the old state and one column choice. This is exhaustive: every local marked rotation is considered, every internal facial walk is counted exactly once, and no information affecting future closure is lost. For the empty strip p=(3,4,5,0,1,2), mask=0, score=0.

Close an n-column strip by joining its left and right channels. This recovers exactly GP(n,2) (n>=5), and the closure score is the sum over cycles of i -> (p(i)+3) mod 6, with the same OR rule. Hence if D_n(s) is the maximum internal score of an n-column strip with state s, with -infinity for unreachable states, then D_0 is the identity state at score zero and D_(n+1)=M D_n where M is the max-plus transition operator. The optimum B_n=max_s(D_n(s)+closure(s)) is max S above.

## Finite certificate of the all-n formula
The attached [C++17 certificate](../sims/gp2-cone-certificate.cpp) constructs every state reachable from the identity by breadth-first closure under all 36 choices (38793 states, 1396548 transitions counting multiplicity). It computes D_0 through D_82 exactly with integer additions and maxima. It checks all asserted values B_n=n-2*g_n for 5<=n<=82.

The essential unbounded upper-bound certificate is componentwise D_82 <= D_22+36: for every finite entry of D_82 its D_22 entry is finite; 37802 finite entries have differences in [0,36]. All other entries on the left are -infinity. Since M is monotone and commutes with adding a constant, induction gives D_(n+60)<=D_n+36 for every n>=22. Closure maximization preserves this inequality. The claimed g formula has g_(n+60)=g_n+12 for n>=9, hence claimed B_(n+60)=B_n+36. The finite interval n=22..81 and the inequality prove the required upper bound on B for every larger n.

For the matching lower bound, the program reconstructs one optimal path in the state graph for each n=36..45. Each path contains a ten-transition subpath whose endpoints are the same state and whose total added score is exactly 6. The verified starting indices are respectively 2,2,2,3,6,6,2,3,3,3 (zero-based). This subpath may be repeated any number of times without changing the state passed to the remainder of the path or its closure. Thus B_(n+10k)>=B_n+6k for every k>=0 and every one of the ten initial residues. This matches the upper bound because g_(n+10)=g_n+2. Together with the finite check this proves the formula for all n>=5. In particular no asymptotic or heuristic periodicity assumption is used.

The certificate is standalone and finishes in under one second in the local test environment. Build without NDEBUG:
  g++ -std=c++17 -O3 gp2-cone-certificate.cpp -o cert
  ./cert
A separate [brute verifier](../sims/gp2-cone-brute.cpp) enumerates all 2^(2n) base rotations and exhaustively minimizes face covers directly for n=5..9 (349184 total rotations); scores 1,2,3,4,3 agree. This checks the small-order transfer semantics independently of the finite-state implementation. The all-n proof still rests on the exact transfer certificate and its completeness argument, and requires independent review.

## Ordinary genus
For even n use cyclic order (left,right,spoke) at u_i of even index and its reverse at odd index; at v_i use the opposite convention. Every pentagon u_i u_(i+1) u_(i+2) v_(i+2) v_i is facial (one of its two orientations); at least one other face exists because these n faces use only 5n of 6n darts. Euler parity F congruent n mod 2 and F<=n+2 give F=n+2, genus zero. For odd n use exactly the same alternating convention on indices 0,...,n-1. The n-2 pentagons with i=0,...,n-3 are facial; at least one remaining face exists, so parity gives F>=n and genus at most one. For odd n>=7 delete spokes in consecutive columns 0 and 1, then contract the two deleted-column paths of inner edges and the outer path through the two deleted columns to reconnect the remaining rims. This gives GP(n-2,2) as a minor; recursively GP(5,2) is a minor. The latter is nonplanar by its girth-five Euler bound (10 vertices, 15 edges). Thus odd n has genus one. Subtracting the ordinary genus gives the stated delta.

## Status
Complete candidate for k=2 (all n), and the hypercube family is separately solved by an analytic candidate. Other k remain open. No verified original-problem-count increment; two persistent reviews and scoped priority required.
