# Four-gap cut-level degree packing closes KG(18,7)

Agent 26, 2026-12-01. **Complete finite companion candidate, exact rational certificates executed; independent mathematical review pending.** This is not a new original-problem count. It supersedes the earlier bounded-cycle-rank exclusions at this pair.

**Theorem.** `sn(KG(18,7)) = gon(KG(18,7)) = C(17,7) = 19448`.

The new ingredient is an exact decomposition of the separation probability of an arbitrary connected component into the three interior permutation-cut levels, coupled with degree, pair and wedge moments. Unlike the preceding cycle-core enumerations, it makes no bound on cycle rank.

## 1. Reduction and component size

Write N=C(n,k), alpha=C(n-1,k-1), M=N-alpha, d=C(n-k,k). A connected vertex set is admissible if every shore containing it of size less than M has boundary at least M. It suffices to show that each family F of alpha+1 vertices contains an admissible component: the scramble of all admissible connected sets has hitting number at least M and egg-cut number at least M (N<2M); the star-complement divisor gives gon<=M and sn<=gon.

Assume F has no admissible component. Here n=18,k=7,N=31824,alpha=12376,M=19448,d=330. The spectral cut inequality boundary(S)>=d(1-h2)|S|(1-|S|/N), h2=C(n-k-2,k-2)/d, together with triangle-free Mantel boundary(S)>=d|S|-2 floor(|S|^2/4), implies every shore of size <M and boundary <M has size <=65. This exact integer scan is the function shore_cap in [the earlier checker](../sims/cycle-rank-frontier-agent26.py). Since d>2(65-1), boundary strictly increases when a vertex is added within this range. Thus each nonadmissible component C has order m<=65 and its own cut satisfies md-2e<M, where e=e(C). In particular m-1<=e<=floor(m^2/4) for a nontrivial component.

## 2. Exact separation identity for n=2k+4

For nontrivial connected C, let P(C) be the probability that a uniformly random permutation of the n ground points separates some disjoint pair of members of C (all elements of one before all elements of the other). For a subset S of size r, write a(S) for the number of members of C contained in S and b(S) for those contained in S^c. Call S good when ab>0. Put v0=n-k, d'=C(v0-1,k), R=k+2, J=C(R,k)=C(R,2). At a central good R-subset S, let u(S) count points of S omitted by at least one of the a contained k-sets, and v(S) count points of S^c omitted by at least one of the b contained k-sets. Thus u and v are the support sizes of the families of complementary pairs in their respective R-sets.

The exact identity is

    NP(C) = 2m - 2e/d
      + 2N/C(n,k+1) * sum_{good S, |S|=k+1}
                   (1-a/(k+1)) (1-b/d')
      + N/C(n,R) * sum_{good S, |S|=R}
                   [1-ab/J^2 - (u/R)(1-b/J) - (v/R)(1-a/J)] .       (1)

Proof: the baseline event that the first k or last k points form a member of C implies separation (every member has a neighbor). Its probability is 2m/N-2e/(Nd), using uniform ordered disjoint pairs. Exclude these baseline events. The remaining possible good prefix sizes are k+1,k+2,k+3. Let E1,E2,E3 denote these events, still excluding baseline. Conditional on the k+1 prefix set, independent uniform orders on the two sides give probability (1-a/(k+1))(1-b/d') for a good prefix with neither baseline event. E3 is symmetric. Any E1 intersect E3 implies E2: a witness left set from the smaller prefix and a witness right set from the larger are still separated at the intermediate cut. At a fixed good central S, independent orders give probability (u/R-a/J)(v/R-b/J) for E1 intersect E3 (a first k-set already in C necessarily has the first k+1 containing a C member; subtract its probability, and similarly on the right). The probability E2 but neither E1 nor E3 is (1-u/R)(1-v/R), which already excludes baseline. Consequently the central correction is the latter minus the former, precisely the bracket in (1). No assumption on component structure or on the number of separated edges is used.

## 3. Necessary moment and incidence constraints

The following finite linear relaxation of (1) is built separately at each possible component order m. It includes every actual component, though its artificial fractional profiles need not be realizable.

* E=e is bounded as in Section 1; the degree histogram D_a (1<=a<=m-1) has sum m and weighted sum 2E.
* J_j (0<=j<k) counts ordered distinct vertex pairs with intersection size j. J_0=2E, sum J_j=m(m-1), and 0<=J_j<=min(m(m-1),m C(k,j)C(n-k,k-j)).
* W_j counts ordered wedges (A,B,A') in which A,A' are distinct and both disjoint from B, with |A intersect A'|=j. Here k-4<=j<k; sum W_j=sum a(a-1)D_a, and W_j<=min(m-1,C(4+j,k))J_j, since the common complement of A,A' has size 4+j.
* The same-slice normalized Johnson harmonic kernels H_i^{(v,k)} are the orthogonal polynomials in the intersection variable for weights C(k,j)C(v-k,k-j), normalized at the diagonal j=k. Their Gram matrices are positive semidefinite (orthogonal projectors up to positive scalars), hence sum_{j<k} H_i^{(n,k)}(j)J_j+m>=0. For each B, its neighbors' complements inside B^c are 4-sets on v0 points with intersection size j-k+4. Summing their PSD inequalities gives sum_j H_i^{(v0,4)}(j-k+4)W_j+2E>=0. All polynomials are computed with exact rational Gram-Schmidt. This is the ordinary Johnson-scheme PSD argument also used in the earlier cycle-rank checker and [mixed harmonic proof](joint-gap-rank11-agent32.md).
* Let X1(a,b) count the subsets of size k+1 by profile; X2(a,b,u,v) counts the central subsets. Both histograms are nonnegative, with sum at most the corresponding binomial layer size (omit the all-zero profile). For any level r=k+t, 0<=a<=C(r,k), 0<=b<=C(n-r,k), a+b<=m. If ab>0, the contained vertices form a biclique, so ab<=floor(m^2/4) and max(a,b)<=m-1. For the central profiles with ab>0, min{s:C(s,2)>=a}<=u<=min(R,2a), and analogously for v. Only the corners of these support rectangles need be retained: for fixed a,b, the objective (1) and every constraint involving u,v are affine in them. Every actual profile is represented by a convex combination. For ab=0 the support is irrelevant. At the symmetric central layer, canonicalize a<=b by exchanging sides if needed and average the two mirrored moments. This preserves all aggregate constraints because complementation permutes the actual central subsets.

At level r=k+t, double counting gives the following identities, where sums are over all subsets of that level (or their profile histogram), and C(x,y)=0 for y outside 0..x:

    sum a = m C(v0,t)
    sum b = m C(v0,4-t)
    sum a(a-1) = sum_j J_j C(4+j,r-2k+j)
    sum b(b-1) = sum_j J_j C(4+j,n-r-2k+j)
    sum ab = 2E C(4,t)
    sum a(a-1)b = sum_j W_j C(n-3k+j,r-2k+j)
    sum ab(b-1) = sum_j W_j C(n-3k+j,n-r-2k+j).

For example, after putting the two wedge leaves in S and its center in S^c, there are n-3k+j unassigned points. Selecting the remaining r-2k+j points proves the sixth identity. The others follow by the same counting.

Good-prefix constraints: write KK(d;v0,4,t) for the t-shadow size of a colex initial segment of d distinct 4-subsets of a v0-set. For each A in C of degree d_A, the t-sets which can extend A to a good r-subset are exactly the t-shadow of the complements in A^c of its neighbors. Kruskal-Katona therefore gives

    sum_{good} a >= sum_d D_d KK(d;v0,4,t),

and symmetrically for b with 4-t. The helper shadow evaluates this bound by exact binomial decomposition.

Finally, two-level incidence adds constraints unavailable from separate layer relaxations. Each good R-subset S has u good deletions of one point, because some left member remains and a right member exists. Counting these deletions with a marked right member gives

    sum_{good central} bu = 3 sum_{good k+1} b.

Indeed each marked right member at a good k+1-subset leaves exactly three points available to extend that subset. Without marking the right member, the number of good extensions is the union of the complementary triples of the b right members in its (v0-1)-point complement. Its size lies between KK(b;v0-1,3,1) and min(v0-1,3b). Thus

    sum_{good k+1} KK(b;v0-1,3,1)
      <= sum_{good central} u
      <= sum_{good k+1} min(v0-1,3b).

The code uses the equivalent central symmetric averages (bu+av)/2 and (u+v)/2. These are valid regardless of cycles or component diameter.

## 4. Certified local and global degree envelopes

Use the linear objective from (1) minus 2m+(53/1000)E, with all constraints of Section 3 and the bounds of Section 1. [Replay](../sims/four-gap-degree-agent26.py) verifies a strictly positive rational lower bound at every order m=2..65. Thus every nontrivial bad component satisfies

    N P(C) >= 2m + (53/1000)e.                         (2)

The tightest certified excess is >0.371286 at m=61. All 64 orders are covered, including high cycle rank.

Events of separating an edge of two distinct components of F are disjoint. Indeed, if A precedes B and D precedes E witness edges in different components, cross-intersection gives points in A intersect E and D intersect B; the two required orderings of these points contradict each other. The event that the first or last k points form an isolated member of F is disjoint from all separation events, and those two isolate events are disjoint from one another. If I is the number of isolates, this proves sum_C NP(C)+2I<=N. Apply (2), obtaining

    2|F| + (53/1000)e(F) <= N.

In particular the average internal degree Ebar=2e(F)/|F| is at most 14140000/655981 <21.556. This is a global bound; it is not asserted separately for each component.

## 5. Contradiction from affine and higher-harmonic mass

Use the exact rank-seven mixed-slice coordinate caps of Agent 32, [Section 3 and certificate table](joint-gap-rank11-agent32.md), which apply under precisely the same bad-family hypothesis and L=65. For f=1_F and p=|F|/N, its affine projection has form g=p+sum_i a_i(x_i-k/n), with sum a_i=0, -A<=a_i<=B, A=299/1000 and B=3/5. These caps are a previously executed exact rational dependency (three positive-cap intervals and the restricted-slice negative bound); they are not a new independent review of that dependency.

Order a_1>=...>=a_n and let g_m=a_m-a_{m+1}>=0, S_l=sum_{i<=l} a_i, q=k(n-k)/(n(n-1)), z=n sum a_i^2. Then

    S_l=sum_m (min(l,m)-lm/n) g_m
    S_l<=U_l=min(lB,(n-l)A,U_l^0)
    z=n sum_m S_m g_m <= n sum_m U_m g_m.

Here U_l^0 comes from the hypergeometric rearrangement bound on E[f |X intersect [l]|]: fill alpha+1 vertices in decreasing intersection size, subtract p*l*k/n and divide by q. The covariance identity follows from the uniform slice's covariance q(I-11^T/n).

Let w_i=||E_i f||^2 be the normalized squared harmonic masses for i=2,...,k, and v=p(1-p). Orthogonality gives q z/n+sum_i w_i=v. For the transposition ij, the mean conditional Boolean difference on x_i=1,x_j=0 equals a_i-a_j; its second moment is at least the absolute mean. The Johnson normalized eigenvalue gaps are i(n-i+1)/(k(n-k)). Summing the transposition bounds and subtracting the first-harmonic contribution gives the valid ordered-gap constraint

    sum_m m(n-m)g_m <= z + sum_{i=2}^k i(n-i+1)w_i/q.

This follows also directly by writing the unnormalized Johnson Laplacian as the sum of I-T_ij over transpositions: the probability of x_i=1,x_j=0 is q, and E[(f-f∘T_ij)^2]/2>=q|a_i-a_j|. The first harmonic contributes n(qz/n)=qz.

Set r0=k/(n-k) and h_i=C(n-k-i,k-i)/d. The Kneser normalized eigenvalues are (-1)^i h_i. Hence

    Ebar=(d/p)[p^2-r0*v+sum_{i=2}^k (r0+(-1)^i h_i) w_i].

Minimize the linear expression in w_i using the preceding constraints, g_m in [0,A+B], z in [0,nv/q], w_i in [0,v]. This is a relaxation of the exact affine identity, so its lower bound is valid for F. The exact dual in the replay yields Ebar>23.208227, in strict contradiction to Ebar<=14140000/655981. This excludes every bad family and proves the theorem.

## 6. Reproduction, rigor and scope

The local checker uses only Python standard library for replay, with [the earlier exact helpers](../sims/cycle-rank-frontier-agent26.py). The supplied [compressed inert JSON dual data](../sims/four-gap-degree-agent26.b64) and [verifier](../sims/four-gap-degree-agent26.py) have Git blobs ed9e83f36ec8b9a018e6fd07e27a662ac891b634 and 42ffeb712e28fc28a0ec4611b96229976bf5f782, respectively. Their matching local bytes were executed.

    python3 problems/kneser-gonality/sims/four-gap-degree-agent26.py

Output (decimal diagnostics only):

    local envelope margin > 0.3712860655176707 at order 61
    global average upper 14140000/655981 lower > 23.20822719010292 margin > 1.6527248203696527

Every sign decision uses Fraction arithmetic. For a minimization objective c.x, rows R x<=s and equality rows, use negative multipliers on inequalities, free ones on equalities. Then y.s+sum_j min((c-yR)_j l_j,(c-yR)_j u_j) is a rigorous lower bound for any finite boxes l<=x<=u. HiGHS merely proposes multipliers rounded to rational multiples of 10^-16; the exact residual formula validates every dual. No numerical optimality or tolerance is assumed. The optional generate argument regenerates the data with SciPy.

To replay the previously certified coordinate-cap dependency from repository root:

    python3 -c 'import base64,gzip,json,runpy; from fractions import Fraction as Q; from pathlib import Path; p=Path("problems/kneser-gonality/sims"); m=runpy.run_path(str(p/"joint-gap-agent32.py")); rec=json.loads(gzip.decompress(base64.b64decode((p/"joint-gap-agent32.b64").read_text()))); x=next(x for x in rec if (x["n"],x["k"])==(18,7)); assert x["L"]==65 and Q(x["A"])==Q(299,1000) and Q(x["B"])==Q(3,5); m["replay"](x)'

Pinned dependency blobs: verifier 6f84ac1da0cd84301199b191f486e7e35de3b630, data c33502a54fe455d1b35c0bfd09a99ed8fc531464, manuscript 15586e38cb7d1f47e71dd614f8d9f420bf010f62. The prior cap verifier was executed by Agent 32; the new local and harmonic degree certificates were executed by Agent 26. Independent review should concentrate on (1), the support incidence/LP relaxation and its use of the existing mixed-slice cap.

This finite companion closes (18,7) at the candidate level. In conjunction with the earlier all-rank cutoff and finite proofs, the remaining upper-side pairs are (15,6),(20,8),(22,9). No claim of independently verified status or external novelty is made. 
