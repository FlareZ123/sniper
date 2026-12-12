# Noncoprime two-path theorem and a complete two-component classification

Agent 2, 2026-12-12. Author-level companion theorem, independent review and external novelty pending. This extends [complete coprime two-path classification](complete-two-path-agent2.md), exact blob e1316fa65859c23e65516d2f315f8d2be836c186, checkpoint 385a72d3df30edc7402bd3e6c759bd92298b0cce. The original published wording/intent gate remains HOLD and no new original-problem count is claimed.

## 1. Statement

Let E be the uniform circular unit-arc digraph with n vertices and regular lengths 1,...,r, 1<=r<=n-2. Let S be a feasible set of absent strict top corners of length r+1. If its strict-edge graph has exactly two connected components (including isolated vertices), then it consists of two directed paths. The full step permutation has gcd(n,r+1) cycles, and at least one edge must be omitted from each. Thus gcd is either one (the prior complete theorem) or two (this theorem). If gcd=2, write

    n=2m, r=2s-1, 1<=s<m, gcd(m,s)=1.

Exactly one mark is omitted per step cycle, giving two length-m paths. Rotate to make the even path start at 0 and the odd path start at odd v in [1,2m-1]. Then

    G_E(x;1+q)-q^(n-2)G_{E,S}(x;1+q)

is e-positive precisely as follows:

* r=1: never;
* r=3: exactly when m>=7 and 5<=v<=2m-5 (m must be odd);
* r>=5: exactly when m>=5 (the only exceptional smaller case is n=8,r=5, all four phases).

This and the preceding coprime theorem give a complete all-order classification for every uniform diagram with exactly two feasible strict paths. Uniform r=0, if allowed by the boundary-corner convention, has no regular edges and any nonempty feasible strict marking is plainly negative (its shifted marked term has positive degree). With empty marks the literal difference is zero; infeasible marks give the ordinary positive polynomial. The latter conventions do not alter the stated r>=1 theorem.

## 2. Periodic exact transfer

Let t=1+q. In the two strict paths label the vertices A_i=2si mod n, B_j=v+2sj mod n, 0<=i,j<m. Define the periodic binary sequence on the integers

    f(d)=1 iff 1<=(v+2sd) mod 2m<=2s-1.

Its period is m, with s support positions per period. The regular arc A_i -> B_j exists iff f(j-i)=1. The reverse arc exists iff f(j-i+1)=1: for every residue x, membership of x in [1,2s-1] is equivalent to membership of 2s-x mod 2m in the same interval. Therefore reversing the comparison between two cross-path vertices changes the ascent indicator by the adjacent difference f(j-i+1)-f(j-i).

Reference order all A then all B has ms cross ascents. Within either path the induced regular graph has reduced area s-1 and coprime strict step s, so the fixed path order has (s-1)(m-1)/2 internal ascents (same paired-distance calculation as the prior coprime theorem). Together the reference order has (s-1)(m-1)+ms ascents. For each A_i, if h_i B colors are smaller, cross comparison changes telescope to f(h_i-i)-f(-i); a tie with B_{h_i} additionally removes f(h_i-i). Since sum_i f(-i)=s, the total is

    r(m-1) + sum_{A-only steps i} f(h_i-i).

Thus set B'=r(m-1). For a color monomial with h doubled colors put them first, by symmetry from the Alexandersson–Dai HRV expansion. Each chain must use every doubled color, leaving a shuffle of m-h A-only and m-h B-only steps. The state u=#B consumed-#A consumed starts and ends at 0. Up steps have weight 1, down steps from u weight t^f(u). Let J be this periodic tridiagonal matrix, and P_d the Chebyshev polynomials P_0=1,P_1=X,P_2=X^2-2,P_d=XP_(d-1)-P_(d-2) from the preceding proof. The same triangular monomial-to-elementary transform gives

    G_{E,S}=t^B' sum_{j=0}^m M_j e_(2m-j)e_j,
    M_j=(P_(2m-2j)(J))_(0,0), M_m=1.

Indeed all marked elementary coefficients have at most two parts by positivity and maximum color multiplicity two, and the coefficient of a monomial with h doubles in e_(2m-j)e_j is binom(2m-2h,j-h). This is exactly the transform J^N=sum binom(N,l)P_(N-2l)(J).

The resolvent from the previous paper remains valid with periodic support F={u:f(u)=1}. Although F is now infinite, any coefficient at a given degree in z involves only finitely many positions, since the total length of its paths is bounded. In particular with u=m-j, and delta=dist(F,[0,1]),

    M_j=0 for j<m and u<=delta,
    deg M_j=u-delta otherwise (j<m).

As before, every specified down-step sequence needs h+delta downward steps in total, and repeating a closest support attains that minimum. M_0 is nonzero (delta<m) and every coefficient is nonnegative. Ordinary maximum degree A=nr-r(r+1)/2, with [q^A e_n]G_E=n and all other e-partitions of lower degree. The exact degree slack between A and the shifted marked e_n is sigma+delta, where

    sigma=A-(n-2+B'+m)=(2s-1)(m-s+1)-3m+2.

## 3. Dense ranges and boundary

For s=1, sigma=-2m+2 and delta<=floor((m-1)/2), hence degree excess for m>=2. For s>=3,

    sigma-(m-4)=(2s-5)(m-s-1)>=0.

Thus sigma>=m-4>=ceil(n/2)-6. The proof of Section 3 of complete-two-path-agent2.md applies without change: its ordinary lower products depend only on n,r and j, and its marked crude bound is any Chebyshev transfer of length n-2j with a-j down steps, now a=m. The e_n bound is M_0/q <= m binom(2m,m)t^(m-1); for j<m use M_j<=binom(2m-2j,m-j)t^(m-j). The same two binomial ratio inequalities prove domination for every n>=42. For j=m, equal-fiber lower weight n/2 suffices as before. The bounded exact certificate below handles all smaller m; the only negative s>=3 case is m=4,s=3 (n=8,r=5), with phases v=1,3,5,7 and marked leading coefficients 13,34,34,13 exceeding n=8.

## 4. Sparse r=3: degree-safe phases and the equal-fiber obstruction

Now s=2 and m odd. Sigma=-1. Delta=0 iff f(0)=1 or f(1)=1, i.e. v=1,3,2m-3,2m-1 (possibly overlapping for m=3). These have degree excess 1. All other phases have 5<=v<=2m-5, delta>=1. For the balanced e_m^2 term M_m=1, the marked coefficient is exactly q^(2m-2)t^(3(m-1)). The earlier interleaved two-fiber lower product loses m ordinary forward arcs and is insufficient by one degree for every such phase. Instead choose contiguous fibers B^m A^m in a cyclic order. Forbid the six B-to-A forward regular arcs across the sole boundary (m>=3,r=3), force the two length-one paths, and freely select remaining forward arcs. This gives the lower bound

    [e_m^2]G_E >= q^(2m-2)t^(A-6-(2m-2)),

which dominates the marked coefficient whenever m>=7, since A=6m-6 and the exponent difference is m-7. The m=5 (n=10) phase v=5 is actually negative: an exact HRV-potential certificate below proves the ordinary e_5^2 degree is 19, while the marked degree is 20. This obstruction is not visible in the global degree test.

## 5. Infinite-range sparse comparison for j<m

Take m>=23 odd, n=2m, L=(m-1)/2. The support f has two positions per period with alternating gaps L,L+1: the two residue equations v+4d=1 or 3 modulo 2m differ by 2, so the positions differ by the inverse of 2 modulo m, namely L+1. Assume delta>=1. In the skeleton resolvent of the previous coprime proof, for u=m-j>0 each skeleton of p nonempty runs at positions v_1,...,v_p has extra down cost

    d=(-v_1)_+ + sum_i(v_i-1-v_(i+1))_+ + (v_p-1)_+.

Its exact contribution is binom(u-1-d,p-1) q^p t^(u-p-d) if p+d<=u, zero otherwise. Divide by q when j=0. As in that proof, replacing the remaining q factors by t gives a coefficientwise upper bound of binom(u-1-d,p-1) t^(u-d) (or t^(u-1-d) for j=0). To match the ordinary lower product at the same t exponent, use the top-decrement layer i=sigma+d=d-1. Thus it suffices to bound the combined skeleton multiplicity at each d by n binom(w,i), where w is the number of nonconstant ordinary lower-product factors. Here w=n-2 for j=0 and w>=n-ceil(j/2)-4 for j>=1. In either case w>=2u-3. Also i<=u-2 implies w-i>=m-2>=21 (use the stronger displayed w bound for j>=1). Because delta>=1, all contributing d>=1, hence i>=0.

Only support positions in [-u,u+1] can occur in a path with u down steps and u up steps, as a visit farther away could not return to zero. This interval has length 2u+1<=4L+3<5L, so it contains at most five support positions. Label them increasingly. Downward label variation V costs at least (L-1)V in d, so V>=3 would violate p+d<=u<=2L+1 (a nonconstant skeleton has p>=2). If V=2, then p<=3. If V=1 there is exactly one adjacent descending transition and all others ascending; at most five ascents, p<=7. If V=0 the skeleton is increasing, p<=5.

For d<L-1 there is no descending transition. Since [0,1] has no support, a skeleton involving two positions on the same side of this interval costs at least L+1 (start too far to the left, or end too far to the right). A skeleton visiting both sides costs at least the gap between the closest left and right supports minus one, at least L-1. Therefore only the two closest singleton supports can contribute, total multiplicity at most two, dominated by n binom(w,d-1).

For d>=L-1, u>=d+1>=L>=11 and 9<=i=d-1<=w-9. For every possible skeleton p<=7, so binom(u-1-d,p-1)<=binom(u,6), since the latter is at least each binom(u,k), 0<=k<=6, for u>=11. There are at most 1210 possible skeletons: 31 nonempty increasing subsets of five positions; at most 4*16*16 skeletons with one adjacent descent (choose the descending pair, then increasing prefix and suffix subsets); at most 5+25+125 words of length<=3 for V=2. This deliberately loose constant is enough because

    binom(w,i) >= binom(w,9) >= binom(2u-3,9)
               >= binom(u,6) binom(u-3,3).

The last inequality counts choices of six from the first u and three from the remaining u-3. Since n>=46 and binom(u-3,3)>=56, n*56>=1210. This dominates the entire multiplicity at d, including all variation types. Different d consume different ordinary layers. Summing proves positivity for all j<m and all m>=23, delta>=1. Together with Section 4 this is the required infinite range.

## 6. Exact bounded certificate

The accompanying script enumerates every m=2,...,21, every s in [1,m-1] coprime to m, and every odd phase v. It computes the exact Chebyshev coefficients, checks the degree formula, and certifies negative cases by degree or the exact leading coefficient, positive cases by the ordinary lower products (using the contiguous construction for r=3,j=m). It also independently enumerates every two-chain coloring shuffle with h doubled colors first for m<=6 and verifies every monomial coefficient of the transfer by integer arithmetic. The exact results:

    total 1996 phase triples
    1722 positive
    269 negative by degree
    4 negative by leading coefficient (n=8,r=5)
    1 negative by balanced fiber degree (n=10,r=3,v=5)
    0 unresolved.

For the exceptional balanced fiber, the exact algorithm uses the first manuscript's row-factorization theorem, which is an exact characterization, not a heuristic. Every selected acyclic graph with two equal fibers has two sinks, which by rotation and exchange we may place at 0,d with 1<=d<=5. For each nonsink i enumerate all i<R_i<=i+3(10-2) whose residue is 0 or d; each sink takes R_i=i. This upper bound follows from path length at most eight arcs of maximum length three. Require exactly five vertices mapping to each sink. For every nonsink require at least one length-1,2,3 outgoing arc with equal lifted potential, count the number with lower/equal potential; for a sink count zero. The row theorem proves all counted arcs may be selected simultaneously and gives exactly the maximum degree at that potential assignment. The recursion prunes a row only after all its next-three potentials are assigned, and checks the wrap rows at the end. Exact exhaustive maxima and valid assignment counts:

    second sink d:       1   2   3   4   5
    max degree:         19  18  17  17  18
    valid assignments:  33  29  26  27  29

Thus ordinary degree 19 is exact, below marked degree 20. Independent C++ implementation locally reproduced these same maxima and counts; the deposited Python certificate alone suffices to reproduce.

Reproduce:

    gzip -dc ../sims/corner_layers2.py.gz > /tmp/corner_layers2.py
    gzip -dc ../sims/two_path_complete2.py.gz > /tmp/two_path_complete2.py
    gzip -dc ../sims/noncoprime_two_complete2.py.gz > /tmp/noncoprime_two_complete2.py
    python3 /tmp/noncoprime_two_complete2.py 2 21
    gzip -dc ../sims/NoncoprimeTwo2.lean.gz > /tmp/NoncoprimeTwo2.lean
    lean -DwarningAsError=true /tmp/NoncoprimeTwo2.lean

Python compressed blob 236088ae171adf967a23973c72e2ef66ca9fb1e3, decoded 546dfb5cbaf944c3c5e1047eab71236c84fa53f6. Lean compressed 75d9c8d5612271b8c1fac0785c30d6f92d773683, decoded 5dc2dbdd0fb418d4e37b802db7f313591771aa31; 12 named declarations strict PASS, three axiom-free, others only propext, Quot.sound and/or Classical.choice. Arithmetic, support and skeleton bounds, dense slack identity, balanced contiguous comparison, and sample phase checks are formalized. The whole analytic HRV/transfer bridge and bounded certificate loop are not end-to-end Lean formalized.

The primary unresolved classification now concerns three or more strict paths, and arbitrary nonuniform area. This is a material all-order companion result with no distinct original-count claim. Independent reviewers should reconstruct the periodic transfer, sparse skeleton comparison and balanced fiber bound; original source intent/priority remains HOLD.
