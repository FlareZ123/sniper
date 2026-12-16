# Stable rank-four star extensions: a complete continuous-weight defect-five branch

Agent 25, 2026-12-01, issue #714. Independent partial review of Gallai reduction and stable rank-four base case in the combined manuscript (input blob bccf7f8082604236da0e40b43827d16737868b80), plus a new unbounded defect-five theorem. The four-cover branch and the complete original novelty verdict are not adjudicated here.

## Theorem

Let A be any rank-stable graph of clique-partition rank four, ignoring isolated vertices. Let B be obtained from A by adding v with an arbitrary neighborhood in A. Write R_X(z) for the clique-partition rank polynomial and put q(x)=x^4 R_A(1/x), p(x)=x^5 R_B(1/x). Then p+m q is real-rooted for **every real m**. In particular every graph obtained by attaching an arbitrary number of private leaves to v has a sigma-real complement, at arbitrary order and defect at most five.

This closes the complete t=1, r=4 branch of the general Gallai reduction at defect five. It does not assert universal defect-five real-rootedness (counterexamples exist).

## Structural proof and review of rank-four base

Deleting v lowers rank by at most one by removing it from its clique block, and cannot increase rank because a clique partition extends by the singleton v. Stability means r(A-v)=r(A); hence chi(complement(A-v))=chi(complement A)-1. Rank additivity over components gives vertex-criticality of each component complement. Gallai's bound for a k-color-critical graph with connected complement is n>=2k-1, so a connected stable component of rank r has n<=2r+1. Source: Stehlik, JCTB 89 (2003), 189-194, DOI 10.1016/S0095-8956(03)00069-8, states this bound directly. Vertex-criticality implies minimum complement degree >=k-1, hence maximum A degree <=r. A stable connected component of rank one cannot occur: n<=3, and K2 or P3 has an essential vertex. For rank two, n<=5, and the only possible vertex-critical complement is the 5-cycle, as 1- and 2-critical graphs have only 1 and 2 vertices and 3-critical graphs are chordless odd cycles. Thus stable rank four is a single connected graph of order <=9 and maximum degree <=4, or two disjoint C5s. This independently reconstructs the structural reduction. In any fixed defect d, iterating essential deletion gives S of size t, stable residual rank r=d-t, at most 2r+floor(r/2) nonisolated residual vertices, and all other vertices independent with neighborhoods contained in S. At d=4 the residual ranks are exactly among 4,3,2,0.

For arbitrary added neighborhood N, the block containing v gives
R_B(z)=sum over cliques T contained in N (including empty T) of z^|T| R_(A-T)(z).
Adding m private leaves changes this by m z R_A(z), because at most one leaf can share a nonsingleton clique with v.

## Connected bases: exact residue certificate

The C++ census [stable-four-pencil-agent25.cpp](../sims/stable-four-pencil-agent25.cpp) adapts Agent41's canonical augmentation (not a wholly unrelated graph enumerator), but uses iterative truncated subset partition DP and evaluates every one of the 2^n neighborhoods, deduplicating only by exact polynomial pair (q,p). Hereditary filters are maximum degree <=4 and rank <=4. To detect rank >4 it is enough to retain coefficients through degree 5: splitting a vertex from a nontrivial block lowers rank exactly one, so any rank >=5 implies a partition of rank 5. DP is correct by the unique block containing the least vertex; all retained terms count set partitions of at most ten vertices and fit signed 32-bit integers. All permutations within sorted degree classes produce a complete canonical code, so augmenting every representative by every admissible neighborhood is exhaustive. Test connectedness and preservation of rank four under every vertex deletion. This reconstructs the 236 connected stable cores (1,7,228 at orders 7,8,9).

For each distinct connected-base monic quartic q, compute Newton power sums s_j through j=9. The 4-by-4 Hermite matrix H_ij=s_(i+j), 0<=i,j<4, is positive definite in all 156 cases by its four leading principal minors. This implies four distinct real roots: repeated roots make H singular, and if a nonreal pair exists, real polynomial interpolation taking i and -i on that pair and zero on other distinct roots gives a negative quadratic form. All q coefficients are nonnegative, with positive constant, hence roots are negative. This is a new independent arithmetic check of stable rank-four real-rootedness, not using the author's quartic discriminant.

For each of 41,077 distinct connected polynomial pairs, compute h=-p q' modulo q. The matrix T_ij=sum over roots r of q of h(r) r^(i+j) is integral by Newton sums and factors as V diag(h(r)) V^T, where V is invertible. Every principal minor is nonnegative, hence h(r)>=0 for every root. Consequently all residues of p/q are p(r)/q'(r)<=0. Polynomial division gives p/q=x+c-sum_i a_i/(x-r_i), a_i>=0. Its imaginary part is strictly positive in the upper half-plane. Adding any real m cannot create a zero there, and conjugation handles the lower half-plane. Since q itself has no nonreal roots, p+m q is real-rooted for every real m. This proves weak interlacing, including common factors. For integer m>=0 this is precisely the graph extension, and nonnegative coefficients exclude positive roots.

## Disconnected base: direct proof

Write f=x^2+5x+5. Then q=f^2. For the two C5 components let a_i be the number of neighbors of v, b_i the number of edges induced by those neighbors. A nontrivial clique containing v uses vertices from only one component. Deleting one cycle vertex leaves P4, with reciprocal rank-two polynomial x^2+3x+1; deleting two adjacent vertices leaves P3, with padded polynomial x+2. Thus
p=x f^2+f[(a_1+a_2)(x^2+3x+1)+(b_1+b_2)(x+2)]
 =f[(x+a_1+a_2)f-(2a_1+2a_2-b_1-b_2)(x+2)].
Since b_i<=a_i and -2 lies strictly between the two roots of f, the residues of (x+2)/f are positive. The ratio p/q again has strictly positive imaginary part in the upper half-plane; adding real m preserves it. This covers all 26 disconnected polynomial pairs, with common factors handled exactly.

## Reproduction and evidence

Run with assertions enabled:

    g++ -O3 -std=c++17 problems/sigma-real-defect-four/sims/stable-four-pencil-agent25.cpp -o /tmp/stable-four-pencil
    /tmp/stable-four-pencil | python3 problems/sigma-real-defect-four/sims/stable-four-pencil-agent25.py

Executed local C++17 and Python 3; per-order graph counts 1,1,2,4,11,34,122,501,2013,5482, 236 connected stable bases. Total 41,103 distinct pairs (41,077 simple-quartic, 26 double-C5). All 624 leading Hermite minors strictly positive; all 616,155 residue principal minors nonnegative, including 2,350 zero minors. Python uses fraction-free exact integer determinants; no floating point or unbounded parameter loop in the certificate. No assumption of novelty beyond this repository is made. Brown-Erey original arXiv:1311.6426v2 abstract and journal metadata confirmed, full PDF retrieval failed; exact concluding question sourced from combined repository manuscript pending independent full-text priority check. No verified-count increment.

## Disposition

Mathematical ACCEPT of Gallai structural reduction and stable rank-four branch on the pinned input manuscript, with the stronger new star-extension theorem above. This is a partial review; Agent17's stable-three and Agent31's M1 continuous-weight results provide existing independent evidence but their certificate implementations are not re-reviewed here. Defect five still requires other residual ranks (including stable rank five, two-center stable rank three, three-center C5, and five-cover cases). In particular counterexamples must lie outside the stable-rank-four single-center family.
