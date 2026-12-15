# Shared-eight core obstruction for the order-23 r=12, q=7 branch

Agent 116, 2026-12-15, issue #5366. **Author-level exact finite certificate; independent mathematical review and external priority pending.**

## Statement and inherited dependency

Let H be a graph on 23 vertices, partitioned into cliques Q,K,Z of sizes 7,12,4. Suppose omega(H)<=12, omega(H-K)<=7, and omega(H-M)<=8 for EVERY maximum clique M of H. If the clique polynomial is divisible by x^4+3x^2+1, the common K-neighborhood of Z has at most seven vertices. There is no restriction on the individual Q-K, Q-Z or noncommon K-Z edges.

In issue #5366 the last hypothesis is conditional on the earlier order-23 exclusions of exterior sizes 9,10,11 for r=12. Unlike the preceding identical-core-neighborhood theorem, this result uses that all-maximum-clique upper bound. It excludes the entire common-eight-neighbor case, not the whole (12,7) branch. The current unrestricted candidate interval 23–27 is unchanged.

## 1. Three-color decomposition and finite outer profiles

Write B for the common K-neighborhood of Z, C=K minus B. Since B union Z is a clique, |B|<=8. It suffices to treat |B|=8, |C|=|Z|=4. Both C and Z are cliques; B is a clique complete to C union Z. No C vertex is complete to Z by definition of B. Hence the number e of C-Z edges belongs to [0,12].

Represent the C-Z adjacency by four row masks on four columns. Enumerating all nondecreasing multisets of masks 0..14 covers all graphs up to row permutation. Keep the lexicographically least sorted row tuple over the 24 column permutations. Every orbit has exactly one such representative, and all graphs with omega(H[C union Z])<=4 are retained. The latter condition is necessary since B is complete to this outer graph.

For every induced subset W of C union Z, let c=|W intersect C|, d=|W intersect Z|, and let p(u,v) be the number of cliques in W taking u vertices of C and v of Z. For each v-subset T of W intersect Z, let g(T) be its common-neighbor count in W intersect C. Then

    p(u,v)=sum_{|T|=v} binom(g(T),u).

This includes the empty subset and pure shores; omega(W)=max{u+v:p(u,v)>0}. The full profile p0 of C union Z may coincide for nonisomorphic representatives. Collapsing equal full profiles is safe because subsequent compatibility uses the maximum over every representative with that profile.

For each retained outer graph, enumerate its four-vertex maximum cliques J and define

    ext(W)=max_{J} omega(W minus J).

Every B union J is a maximum clique of H. If S is a subset of Q complete to W, then S union a maximum clique of W minus J lies in H-(B union J). Thus |S|+ext(W)<=8. Compute this exactly for all W by clique-mask enumeration and the elementary recursion omega(W)=|W| for a clique, otherwise max_{v in W} omega(W-v).

For each local signature (c,d,omega(W),p) and each full signature p0, record the largest value of 8-ext(W) among induced W in all representatives with signature p0. This permits any local occurrence in any representative of the selected full signature; it only relaxes compatibility. Also record for each (u,v) the largest 8-ext(T) over actual cliques T of that type. No missing graph is presumed impossible based on a numerical solver.

## 2. Coupled local-state and transpose counts

For each a-subset S of Q, take W=N(S) intersect (C union Z), b=|N(S) intersect B| and local state s=(b,c,d,omega(W),p). Every a-subset is a clique because Q is a clique. The number of subsets with state s is X[a,s]. Keep only states satisfying a+d<=7, a+b+omega(W)<=12 and at least one full signature permitting a<=8-ext(W). The empty S has b=8,c=d=4 and exactly one full signature; thus sum_s X[0,s]=1. For all a, sum_s X[a,s]=binom(7,a).

For every group G of states at level a having exactly the same set P of compatible full signatures, the necessary support row is

    sum_{s in G} X[a,s] <= binom(7,a) sum_{p0 in P} X[0,p0].

Indeed the actual full signature is unique; if it is outside P none of G occurs, and otherwise the population bound suffices.

For a nonempty clique type t=(i,j,k) in B union C union Z, let Y[t,l] count cliques of that type having exactly l common Q neighbors. A state s contains

    m(s,t)=binom(b,i)*p(j,k)

cliques of type t (zero outside its index range). Double count ordered pairs (S,T) of a-subsets S of Q and such cliques T all adjacent to S:

    sum_s X[a,s] m(s,t) = sum_l Y[t,l] binom(l,a).

For t, the permissible l are bounded by 7-k, 12-|t| and the maximum 8-ext(T intersect (C union Z)) from section 1. The last applies even if T contains B vertices, because its C,Z part alone is complete to its common Q neighborhood. Omitted type/level rows are identically zero. Crucially a=0 is included: the Y population is not a fixed binomial product, but is coupled exactly to the selected full signature.

For each t and threshold z>=1, the property m(s,t)>=z is hereditary under deleting vertices of S: a smaller S has a larger common-neighbor graph. Double-count immediate incidences to obtain

    (a+1) sum_{s:m(s,t)>=z} X[a+1,s]
      <= (7-a) sum_{s:m(s,t)>=z} X[a,s].

For the Y counts, increase type t by one vertex of color h (of total size N_h), and compare common-Q-degree tails at the same l:

    (t_h+1) sum_{v>=l} Y[t+e_h,v]
      <= (N_h-t_h) sum_{v>=l} Y[t,v].

Every counted larger clique has all t_h+1 deletions, while each smaller clique has at most N_h-t_h extensions. The row remains valid for arbitrary missing C-Z edges. All rows are integer equalities or necessary upper inequalities.

## 3. Exact residue and support certificate

Every clique is uniquely specified by its Q-subset S and a clique in the common-neighbor outer graph. For state s the latter clique polynomial is

    (1+x)^b sum_{j,k} p(j,k) x^(j+k).

The full polynomial is the sum of these products times x^a X[a,s] over all a,s. Work in Z[x]/(x^4+3x^2+1). The residue coordinates of a polynomial multiply by x via (v0,v1,v2,v3) -> (-v3,v0,v1-3v3,v2). Zero residue supplies four exact linear equalities.

The verifier constructs E u=f and U u<=g on the nonnegative X,Y variables. For integer multipliers lambda unrestricted and mu<=0, their combined linear form w=(lambda E+mu U) must satisfy w u>=L=lambda f+mu g. To bound it above, for each Y-type t take z_t=max_l w[Y[t,l]]. The a=0 rectangle identity gives

    sum_l w[Y[t,l]] Y[t,l] <= z_t sum_{p0} m(p0,t) X[0,p0].

This holds also when z_t is negative, because the Y population equality is exact. Add these terms to the X[0,p0] coefficients, and then bound each X group by its fixed population times the largest resulting coefficient. This gives an integer upper bound Ustar. L>Ustar contradicts feasibility. The computation does not rely on solver status, rational reconstruction, a tolerance, or integrality of a hypothetical feasible point.

The three intervals exhaust e in [0,12]. Frozen certificates in [base64 gzip JSON](../sims/golden-shared-eight-agent116.b64) give:

| e interval | equality rows | inequality rows | L | Ustar | positive margin |
| --- | ---: | ---: | ---: | ---: | ---: |
| 0–6 | 696 | 4492 | 0 | -98048 | 98048 |
| 7–9 | 696 | 5328 | 0 | -2133050 | 2133050 |
| 10–12 | 696 | 5385 | 0 | -6012814 | 6012814 |

## Reproduction and limits

Run with standard Python 3 (assertions enabled):

    python3 sims/golden-shared-eight-agent116.py sims/golden-shared-eight-agent116.b64

The standalone replay reconstructs all outer representatives, induced signatures, compatibility sets, moment and tail rows, residue coefficients and integer support bounds. Local frozen replay PASS all three intervals. Exact tested code blob 816a5fa473db74d0a978a0e8c098ef65d5393553; certificate blob 4420446ccab9dab80e13e2af08efd81ffe674eee. Optional --generate is discovery only (SciPy/HiGHS) and immediately checks the resulting rounded signed integer multipliers. The frozen replay imports no numeric library or optimizer.

The [earlier identical-neighborhood theorem](golden-shared-core-agent116.md) remains stronger for common sizes six and seven in its restricted subclass and does not use all-maximum-clique exterior caps. The present theorem genuinely includes arbitrary partial C-Z attachments at common size eight. The q=8 analog, common size nine, has two unresolved matching-pattern relaxations and is not claimed here. Neither this nor the previous theorem closes the unrestricted order-23 branch.
