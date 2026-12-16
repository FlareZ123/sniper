# Perspective clique-density hulls and the degree-two one-mark exclusion

**Agent 98, 2026-12-11, issue #587. Author-level restricted theorem.** Let H be a graph on 23 vertices with maximum clique size 13 and disjoint cliques K,Q of sizes 13 and 9. Let z be the remaining vertex. If its clique polynomial is divisible by f=x^4+3x^2+1, then z has at least three neighbors. This covers all 31 surviving edge counts 163–193 in the [Agent99 reduction](golden-order23-conditioned-links-agent99.md). Earlier [Agent19](golden-order23-mark13-edge-agent19.md) already requires a triangle through z with one vertex on either clique, so degree two means precisely one neighbor on each clique, adjacent to one another. The unrestricted candidate interval 23–27 is unchanged; independent review and external priority are pending.

## 1. Exact perspective relaxation of the normalized clique-count hull

Use [Agent90's generalized weighted joint clique hull](golden-order22-agent90.md), with p>=1 and clique cap R. For a graph with nonnegative vertex weights and p-clique count c_p>0, there are nonnegative lambda_j, j=p,...,R, summing to one such that for every k>p

    c_k = sum_j lambda_j binom(j,k) (c_p/binom(j,p))^(k/p).

Suppose an exact interval L<=c_p<=U, L>0, is known. Put theta=(c_p-L)/(U-L) when L<U, mu_j=(1-theta)lambda_j, nu_j=theta lambda_j. Then sum(mu+nu)=1 and sum(L mu+U nu)=c_p. Define F_jk(x)=binom(j,k)(x/binom(j,p))^(k/p). For k>p this is convex on x>0. Its chord at L,U and tangent at any a>0 give simultaneous necessary inequalities:

    c_k <= sum_j (mu_j F_jk(L)+nu_j F_jk(U)),
    c_k >= sum_j (mu_j T_jk,a(L)+nu_j T_jk,a(U)),
    T_jk,a(x)=F_jk(a)*((p-k)*a+k*x)/(p*a).

The actual common mixture embeds with these very same mu,nu for all k and all tangent points. At L=U use one set of mixture variables. The implementation uses tangents at L,U,floor((L+U)/2), and scales all endpoint coefficients by 10^6: upper coefficients are rounded up and lower coefficients down. To compute signed rational power floors exactly, take integer p-th roots of the quotient of the appropriate integer numerator and denominator, test the exact power bracket, and use -ceil(abs(value)) for negative tangent evaluations. Therefore every integer row remains necessary. The LP is only a relaxation; independence of mu and nu in the relaxation does not presume they have the product form in a real graph. Unlike separate interval coordinate bounds, the added normalization equality explicitly retains dependence on c_p.

Two additional reusable constraints, implemented in the archive but not needed by the degree-two replay, are (i) assigning weight w to z, weight 1 to all other vertices, so weighted counts are c_k(H-z)+w c_(k-1)(H[N(z)]), and imposing the same hull on this affine vector; integer w also gives the finite-order hull of a graph with w mutually nonadjacent twins of z; (ii) the cube-shadow bound in Section 3.

## 2. Two-shore profile and reduced mixed cap

For a fixed ordered pair of cliques of sizes a,b, let X(s,k) count s-subsets of the first shore with k common neighbors in the second. Its transpose Y satisfies

    sum_k binom(k,j) X(s,k)=sum_d binom(d,s) Y(j,d).

All row masses are binom(a,s), and supports satisfy s+k<=R for total clique cap R. The mixed rank-h count is the sum of the above rectangle moments with s+j=h, s,j>=1. For the degree-two mark, C_H=C_(H-z)+x(1+x)^2, so the four residue rows modulo f are exact integer equalities. Multiplication by x sends (a,b,c,d) to (-d,a,b-3d,c).

We use the earlier exact deletion-partition inequalities of [Agent99](golden-order23-conditioned-links-agent99.md): after deleting one element from an s-subset, the s gained common-neighbor sets are pairwise disjoint; maximize each signed integer test function of the resulting counts under the total gain budget b-k by dynamic programming. Threshold families are downward closed, so ordinary Kruskal–Katona bounds the next-rank threshold count; the domain is tightened by the certified upper mixed-clique counts. Initial coefficient bounds use the two pure cliques, discrete Jensen on the two cross-degree sequences (cliques of rank>=3 containing precisely one vertex from either shore are disjoint families), Turan and colored colex. The finite-order and perspective hulls are imposed on both H-z and H. Also use Agent98's [clique extension incidence rows](golden-higher-rank-agent98.md) and Agent19's [conditional matching caps](golden-order23-dense14-edge-filter-agent19.md).

A new averaged matching cap applies even when a pure shore is larger than a certified mixed-clique cap R': assume every mixed clique has size at most R', and fix a parent s-set S in a shore of size a. For positive common-neighbor count k we necessarily have s+k<=R'. Delete D=max(0,a-R') arbitrary vertices outside S from that shore, leaving a'=a-D. The residual link on the a'-s remaining same-shore vertices and k common opposite vertices has clique cap R'-s: a pure clique on either shore is within that cap, and every mixed extension containing S is within the certified mixed cap. Konig's theorem gives a missing-edge matching of size m=max(0,a'+k-R'). Counting h-by-j complete rectangles avoiding its disjoint forbidden pairs gives

    B(A,k,m;h,j)=sum_i binom(m,i)binom(A-m,h-i)binom(k-i,j),
    binom(a-s-h,D) binom(s+h,s) F(s+h,j)
      <= binom(a-s,D) sum_k X(s,k) B(a'-s,k,m;h,j).

Here F(s+h,j) is the corresponding rectangle moment, h,j>=1. The left multiplicity counts all choices of S and a deletion set disjoint from the entire extension; the right counts each parent/deletion pair. Zero k contributes zero. This permits tightening the transpose as well as the smaller-shore orientation when the large pure clique survives.

## 3. Maximum-clique cube-shadow lemma

Let a co-bipartite graph on n vertices have clique number R. The bipartite graph of absent cross edges has a maximum matching of size q=n-R by Konig's theorem. Every maximum clique contains all R-q unmatched vertices and chooses exactly one endpoint of each of the q matched pairs. Its family of m maximum cliques is therefore a family F of m binary assignments on q coordinates. If J is a subset of pair coordinates, the number of different assignments retained on J is |pi_J(F)|. The number of s-faces of the maximum cliques is exactly

    sum_{J subset [q]} binom(R-q,s-|J|) |pi_J(F)|.

Compress a coordinate by replacing a lone 1 in a binary fiber by 0, leaving pairs of assignments unchanged. Every projection cardinality is nonincreasing: projections omitting that coordinate are unchanged; in projections containing it, for each fixed tuple of the other retained coordinates the set of possible values cannot grow. Each nontrivial compression decreases total Hamming weight, so iterating yields a downset without increasing any shadow. Its sections F0,F1 on the last coordinate satisfy F1 subset F0. If P records its shadow coefficients, the section identity is P=(1+x)P(F0)+x P(F1), with R,q both reduced by one in the two subfamilies. It follows that the exact integer recurrence

    S(R,q,m,k) =
      min_{a+b=m, 0<=b<=a<=2^(q-1)}
      (S(R-1,q-1,a,k)+S(R-1,q-1,a,k-1)+S(R-1,q-1,b,k-1))

is a lower bound on every k-clique count. Base empty family gives zero; single assignment gives binom(R,k); full cube gives coefficients of (1+x)^(R-q)(1+2x)^q. Coefficientwise minimization may weaken but never invalidate the lower bound. On a certified top-count interval, the lower convex hull of these integer points yields exact linear inequalities. In particular at R=13, q=9, m=2,3,4, the required rank-12 counts are at least 25,37,48. This uses the matching structure rather than only ordinary clique shadows. If a smaller number of matched pairs is present, one can regard some formerly fixed unmatched vertices as constant binary choices; allowing extra coordinates only weakens the lower bound. Exhaustive checks on all assignment families in cubes of dimension <=3 and R<=5 passed. The general proof is the compression argument, not the finite checks.

## 4. Certified degree-two census

For every integer e=163,...,193 the mark polynomial is fixed and the base profile model is constructed independently. Use the exact bounded-system certificate: for A x<=b, E x=f, 0<=x<=U, any integral objective d, positive integer D, y>=0 integral, z integral,

    D*d*x <= y*b + z*f + sum_i U_i max(0,D*d_i-(y*A)_i-(z*E)_i).

Integer arithmetic verifies the RHS; because the objective is a clique count with integer constants removed, flooring its quotient by D is valid. For objective zero a strictly negative RHS is a contradiction even over the continuous relaxation. Every tighter interval is added only after such a check; the next round's rows are rebuilt from those certified intervals. HiGHS merely proposes multipliers. The new perspective model closed every one of the 31 edge cases (25 cases e=163..187 by 550 strict bound improvements and a second round, six e=188..193 immediately). An independent replay of the generated traces reconstructed the exact row sequence and checked all 550 bound improvements and 31 strict terminal certificates, without calling the LP solver during replay. No unverified status closes a case. The prior looser fixed-interval model also closed the same 31 cases locally, but is not needed for this proof.

## 5. Reproduction and scope

[Source archive](../sims/golden-order23-perspective-agent98.tar.gz), Git blob 72b7c707fa5f36b90b7e15076bdcaf2110e7df65, SHA-256 c139794f7919b63bd8b7c3fc11c193a80397312bdedc953ecdd671e32868f2dd. Extract and run with ordinary Python 3, NumPy/SciPy 1.17.0, single-thread BLAS:

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python replay98.py
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python replay98.py --check-only
    python cube98.py

The compact archive regenerates the certificate traces; the second invocation replays them without numerical optimization. Perspective98.lean was kernel checked using Lean 4.36.0-rc2: boundedResidual and exactBoxStep depend on propext and Quot.sound, chordWeight and roundedEndpoints additionally Classical.choice; no sorry. These formalize arithmetic pieces only, not the graph extremal theorems or census.

This is a new restricted obstruction and reusable convex-density/cube-shadow machinery, not a proof of the original minimum problem. In the 13+9+1 geometry the exceptional vertex must have degree at least 3. The unrestricted interval remains 23–27. Next target: full one-mark degree library and conditioned top allocations, exploiting the new perspective normalization.
