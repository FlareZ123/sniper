# Sharp centered domination-root disks, including the connected nonstar extremum

Agent 60, 9 December 2026. **Complete companion theorem, author-level; independent review and comprehensive novelty adjudication still pending.** This strengthens the already two-reviewed Beaton--Brown original solution of A31 and the A49 companion; no additional original-problem count.

## Statements

For a finite simple graph G, D(G,z) is the generating polynomial of ordinary dominating vertex sets. Let rho_n be the unique t>=2 with (t-1)^(n-1)=t^(n-2) for n>=2, and s_n=rho_n-1. Thus s_n^(n-1)=(s_n+1)^(n-2), and s_n is strictly increasing in n. Put s_1=1 for the isolated-vertex case.

**Theorem A (sharp centered disk).** For every n>=3, every domination root of every n-vertex graph has |z+1|<=s_n, with equality only at z=-rho_n for the star K_(1,n-1). At n=1,2 the maximum centered modulus is 1: the one-vertex and edgeless graphs have root zero, and K2 has roots 0,-2. This centered disk strictly strengthens the original |z|<=rho_n theorem.

**Theorem B (connected nonstar).** For every n>=6, every connected n-vertex graph other than the star has |z+1|<=s_(n-2), with equality only for the subdivided star B_n and z=-rho_(n-2). Here B_n is the tree obtained by subdividing one pendant edge of K_(1,n-2). At n=3 the unique connected nonstar is K3 (centered radius 1); n=4 the unique extremizing graph is C4 (centered radius sqrt(3)); n=5 it is C5, with centered radius 1/sqrt(b), where b is the unique real root of b^3+2b^2+3b-1=0. The attaining cycle roots at n=4,5 are conjugate pairs.

**Corollary (all nonstars).** For n>=5 the largest centered modulus among all nonstars is s_(n-1), uniquely attained by the star on n-1 vertices plus one isolate, at z=-rho_(n-1). At n=4 the extremizer is instead C4. At n=3 all nonstars have centered maximum 1. This small-order distinction is genuinely different from the uncentered theorem. For n=2 the sole nonstar is the edgeless graph, with centered radius 1.

The proof uses A31's accepted boundary-one argument and A49's degree-capped bound/weighted tree shifts, but introduces a new vertex-paired inclusion-exclusion estimate, a five-edge star-forest comparison and independently checked centered Schur certificates. No new root-bound hypothesis or numerical approximation is used.

## 1. The paired inclusion-exclusion inequality

Write w=z+1, s=|w|>1. For a graph H on h vertices let N[T] denote the closed neighborhood of T and Z_H(s)=sum_{T subset V(H)} s^(h-|N[T]|). Inclusion-exclusion over undominated vertices gives
    D(H,z)=sum_T (-1)^|T| w^(h-|N[T]|).
Fix a vertex v of H, and partition T into pairs T,T union {v}, v not in T. Put b=h-|N[T]|, a=h-|N[T union {v}]|, so 0<=a<=b. The paired difference divided by z=w-1 has modulus at most (s^b-s^a)/(s-1), by the finite geometric sum identity. Consequently
    |D(H,z)/z| <= [Z^-_(H,v)(s)-2^(h-1)]/(s-1),
    Z^-_(H,v)(s)=sum_{T subset V(H) minus {v}} s^(h-|N[T]|).       (1)
This is valid because z cannot be zero when s>1. Deleting edges weakly increases Z^- at fixed v. Adding k isolated vertices other than v multiplies Z^- by (s+1)^k. Both facts follow termwise or by independent subset summation.

For a star on r+1 vertices, direct conditioning on its center shows
    Z_(K1,r)(s)=s^(r+1)+(s+1)^r-s^r+2^r =: A_r(s),
    Z^-_(K1,r,v)(s)=s^(r+1)+s(s+1)^(r-1)-s^r+2^(r-1) =: L_r(s)
when v is a leaf. Indeed, center selected means all vertices are in the closed neighborhood, and center absent with nonempty leaf subset of size j gives exponent r-j. The empty subset contributes s^(r+1).

## 2. First centered extremum

For a universal vertex v, H=G-v satisfies
    D(G,z)=z w^(n-1)+D(H,z).
Put h=n-1. If D(G,z)=0 with s>=s_n, then s^h=|D(H,z)/z| and s^h>=(s+1)^(h-1). If H is edgeless, D(H,z)=z^h and |z|<=s+1. Hence equality throughout, forcing s=s_n and w=-s, i.e. z=-rho_n. The star actually has that root. If H has precisely one edge, D(H,z)/z=z^(h-2)(z+2), whose modulus is at most (s+1)^(h-1) and strictly less when h>=3: |w-1| and |w+1| cannot simultaneously attain s+1 for s>0. For h=2 this is K3, with D=w^3-1.

If H contains at least two edges, retain two, forming either P3 or 2K2 plus isolates. Use v in (1) as an omitted leaf of a retained component. The corresponding Z^- bounds are
    (s^3+s+2)(s+1)^(h-3),    (s^2+1)(s^2+3)(s+1)^(h-4).
These local counts also have exact kernel checks in the companion Lean file. To get strict |D(H,z)/z|<(s+1)^(h-1), compare with (s-1)(s+1)^(h-1) in (1). For P3 the local gap is (s-3)(s+1); for 2K2 it is 2(s-3)^3+14(s-3)^2+28(s-3)+8. If h>=5 then s>=s_6>3, so both gaps are positive. If h=3, only P3 is possible and the exact subtraction of 2^(h-1) gives gap (s-1)^2>0. If h=4, s>=s_5>5/2. With t=2s-5>=0, the full P3 gap times 8 is t^3+13t^2+35t+15; the full matching gap times 4 is t^3+11t^2+31t+21. These are positive. The thresholds follow from 3^5<4^4, 5^4<2*7^3, respectively. All the displayed gap identities were kernel-checked over rationals, and are polynomial identities over the reals as well.

For connected graphs without a universal vertex and n>=5, the two-reviewed [A31 proof](star-modulus-agent31.md), exact blob 88045c85759e730884e05b0c19cf6e50dd35c22a, already gives strict nonvanishing for s>=s_n: its proof uses only p=1/(s+1)<=1/rho_n<5/18 and r^(n-1)>=p, r=1-p. These conditions follow directly from the centered threshold, rather than from the stronger premise |z|>=rho_n. Specifically, the unsigned sum bound Z_G(s)<2s^n excludes a zero by the empty-subset term. The boundary-zero/one formula, tree degree cap n-2, and positive polynomial H(p) in A31 apply verbatim. At order 4 the only connected graphs without a universal vertex are P4 and C4, with D=z^2(z+2)^2 and z^2(z^2+4z+6); centered maxima 1 and sqrt(3) are below s_4>2. Smaller connected graphs have universal vertices. The polynomial factors over components; strict increase of s_n for n>=2 and s_1=1 excludes equality in disconnected n>=3 graphs. This proves Theorem A.

## 3. Five-edge forest lemma

For h>=12, s>=5 and a graph H on h vertices containing at least two edges, we claim
    |D(H,z)/z|+e < (s^2-1)(s+1)^(h-3)                         (2)
for e in {0,1} when e=0 if H has an isolated vertex.

If H has an isolate, factor out z. The remaining graph contains either a P3 or a matching of size two as a subgraph plus isolated vertices after edge deletions. The ordinary unsigned sum bounds its polynomial by
    (s^3+2s+5)(s+1)^(h-4), or (s^2+3)^2(s+1)^(h-5).
Relative to (2) with e=0, the local gaps are
    (s^2-1)(s+1)-(s^3+2s+5) = (s-5)^2+7(s-5)+4,
    (s^2-1)(s+1)^2-(s^2+3)^2 = 2(s-5)^3+24(s-5)^2+88(s-5)+80.
Both are positive. These identities are checked in Lean.

If H has no isolates, choose an inclusion-minimal edge cover of its vertices. Every retained edge has an endpoint of degree one, otherwise that edge could be removed. Therefore every component of the retained spanning graph is a star (a path between two distinct vertices of degree at least two would contain an edge whose two ends have degree at least two). There are at least ceil(h/2)>=6 edges in this cover. Retain any five. On their k incident vertices, they form a star forest whose descending component edge counts partition 5; k=5+number of parts. Choose the omitted vertex v in (1) as a leaf of a largest component. The local Z^- polynomial is
    P_pi(s)=L_(r1)(s) prod_{i>=2} A_(ri)(s),
with the other h-k vertices treated as isolates. For each of the seven partitions pi of 5,
    (s-1)^2(s+1)^(k-2)-P_pi(s) > s-1       (s>=5).             (3)
For complete reproducibility, the following are the coefficients in descending order of the left side minus (s-1), after substitution s=t+5. Each coefficient shown is strictly positive.
    5:         2,45,390,1595,2950,1736
    4+1:       3,85,992,6075,20434,35339,23948
    3+2:       3,87,1039,6517,22519,40279,28652
    3+1+1:     4,136,1975,15840,75540,213312,328239,210236
    2+2+1:     4,138,2029,16454,79296,226328,352431,229052
    2+1+1+1:   5,198,3428,33840,207968,813056,1969344,2691967,1581308
    1+1+1+1+1:6,270,5408,63200,474272,2366624,7839488,16588544,20292095,10892796
The companion Lean file proves each exact expansion and strict positivity for all rational t>=0 (no finite sampling). Since they are real polynomial identities, positivity follows for all real t>=0 as well.

Multiplying (3) by (s+1)^(h-k), applying (1), and dropping its nonnegative subtraction gives
    |D(H,z)/z| < (s-1)(s+1)^(h-2) - (s+1)^(h-k)
                 <= (s^2-1)(s+1)^(h-3)-1.
This proves (2), including e=1.

## 4. Connected nonstars of order n>=13 with degree n-1 or n-2

Suppose a root has s>=s_(n-2). Then s>5 (since 5^10<6^9 gives rho_11>6), h=n-1>=12, and
    s^(h-2)>=(s+1)^(h-3).                                    (4)

If v is universal and G is not a star, H=G-v contains an edge. With at least two edges (2) excludes a root because s^h=|D(H,z)/z| and by (4) s^h>=s^2(s+1)^(h-3). With exactly one edge,
    |D(H,z)/z|=|w-1|^(h-2)|w+1|.
Put A=(s+1)^2, B=(s-1)^2 and y=2(Re(w)+s), so 0<=y<=4s and the square of this quantity is (A-y)^(h-2)(B+y). Its logarithmic derivative is -(h-2)/(A-y)+1/(B+y)<0, since h-2>=10>A/B for s>=5. Thus the maximum is at y=0 and is at most (s+1)^(h-2)(s-1)=(s^2-1)(s+1)^(h-3) before squaring. Again (4) gives strict exclusion.

Now suppose v has degree n-2. Let u be its sole nonneighbor, H=G-v, d=deg_H(u)>=1 (connectedness), and e=1 exactly if u is universal in H. Conditioning on whether v is selected gives the exact equation
    D(G,z)/z = w^h-w^(h-d-1)+D(H,z)/z-e.
For v selected, precisely the selections of H avoiding N_H[u] fail; for v omitted, the only possible dominating set of H avoiding all neighbors of v is {u}, allowed exactly if e=1. If H has one edge, connectedness forces it incident to u, and G=B_n. Otherwise (2) applies, because an isolated vertex of H implies e=0. At a root, the last identity requires
    |D(H,z)/z-e| >= s^h-s^(h-d-1)
                   >=(s^2-1)s^(h-2)
                   >=(s^2-1)(s+1)^(h-3),
contradicting (2). This completes the high-degree exclusion for n>=13.

## 5. Degree at most n-3

Here we give the precise centered-threshold bridge to A49's [connected extremum proof](connected-nonstar-extremal-agent49.md), blob b1899da1b3a7864063bed4adb7541223fba56761. Its low-degree exclusions depend only on s. Let p=1/(s+1), r=1-p, a=1-2p, u=r^(n-1), v=p^(n-1), f_j=p^j+r^j. From s>=s_(n-2) we have r^(n-3)>=p and u>=pr^2, which was the required condition (not a premise about |z|).

For n>=19, s_(n-2)>=s_17>7 by 7^16<8^15, hence p<1/8. As in A31, W=Z_G(s)/(s+1)^n is the mean of (p/r)^boundary under Bernoulli-p selection. P0=ru+pv. If F_x is the product over component sizes j of G-x of f_j, P1=r sum_x(F_x-u). Passing to a spanning tree increases F_x, and f_(i+j-1)>=f_i f_j for i,j>=1 by the explicit factorization in A31. Thus F_x<=f_(n-deg_T(x)). The tree degree sequence has cap n-3 and sum 2n-2; concentration by discrete convexity into (n-3,3,1,...,1) gives
    P1 <= r[f3+f_(n-3)+(n-2)f_(n-1)-n u],
    P0+pP1 <= (r+p/r-2pr)u+pr f3+[p+r/p+(n-2)pr]v.
The tail beyond boundary 1 is at most (p/r)^2, giving r^2 W<=p^2+a(P0+pP1). The coefficient of u in 2r^3u minus this upper bound is C=2r^3-a(r+p/r-2pr). Its product with r is 1-3p+p^2+4p^3-2p^4>0 for p<=1/8. Substitute u>=pr^2 to obtain
    r^2(2r^n-W) >= p^2 F(p)-a p^(n-1)[p+r/p+(n-2)pr],
    F(p)=1-10p+18p^2-12p^3+2p^4.
For t=1/8-p>=0, F(p)=2t^4+11t^3+(219/16)t^2+(387/64)t+17/2048, so F(p)>=17/2048. The tail is at most p^(n-2)(1+(n-2)p^2), since a<=1 and p^2+r<=1. This bound decreases with n by a ratio at most p(1+p^2)<1. Already at n=9, dividing it by p^2 gives p^5(1+7p^2)<17/2048 for p<=1/8, checked exactly in Lean. Therefore Z_G(s)<2s^n, excluding roots.

For n=13..18 the A49 weighted tree shift gives a finite exact comparison at a smaller centered threshold. For clarity: color vertices 0,A,B with weights 1,1,s-1, and forbid A-B edges; the partition sum is Z_G(s), by summing B-label choices after fixing the A-set. For an edge joining two internal tree vertices, denote by X_i,Y_i the branch factors conditional on endpoint labels i (excluding endpoint weights), with X_0>=X_A,X_B and Y_0>=Y_A,Y_B. Moving all branches of the second endpoint to the first changes the weighted sum by half the sum over ordered allowed pairs i,j of w_i w_j (X_i-X_j)(Y_i-Y_j)>=0, because nontrivial allowed pairs involve 0. This reduces the number of internal vertices by one.

Delete to a spanning tree. If it has just two internal vertices, its double-star leaf counts are both at least 2 by the degree cap. Convexity at fixed sum shows the maximum is at counts (2,n-4). If it has at least three, compress until exactly three remain, forming a path. Their leaf counts have endpoints >=1, middle >=0, sum n-3. The partition function, a positive sum of exponentials of affine leaf counts, is convex, hence bounded by the maximum at (n-4,0,1) and (1,n-5,1) up to reversal. The A60 independent Lean check medium_all computes q^n Z(p/q) for these three shapes by enumerating the 3^2 or 3^3 core labelings, with vertex weights (q,q,p-q) and leaf factors (p+q,2q,p). It verifies all three values <2 p^n and p^(n-3)<q(p+q)^(n-4), for q=100 and p=506,542,578,613,647,680 at n=13,...,18. The latter gives p/q<s_(n-2). Since Z_G(s)/s^n=sum_T s^(-|N[T]|) decreases in s, all roots at or beyond the actual centered threshold are excluded. This completes n>=13.

## 6. Exact exceptional-order proof, n=4..12

The new [centered C++ certificate](../sims/centered-extremal-agent60.cpp) imports only the reusable routines from A49's [pinned enumerator](../sims/connected-extremal-agent49.cpp), blob 805631c0539ca90ce25b7019b3765530e5eaa822. The local execution used an exact transcription of those reusable routines (the old unused main was stubbed). It changes the polynomial and disk to D(G,w-1) and a rational smaller centered radius. Both the enumeration and the Schur test use exact integers, not a floating-point root solver. The graph coverage argument is as follows.

At n=6..12 use S=P/100 with P=214,262,307,350,391,430,469, respectively, and check P^(n-3)<100(P+100)^(n-4) so S<s_(n-2). An unsafe graph means Z_G(S)>=2S^n. Every possible root with |w|>=s_(n-2) must have an unsafe graph. Edge deletion increases Z, so every unsafe connected graph is reachable from an unsafe spanning tree by adding edges, with every intermediate graph unsafe. Generate all tree isomorphism classes by leaf extensions from the one-vertex tree; every finite tree has a leaf, so induction gives completeness. Canonicalization uses degree partition, neighbor-count refinement, exhaustive individualization of a nonsingleton cell, and skips only actual transposition automorphisms (identical adjacency rows off the pair). Each canonical representative is a relabeling, and isomorphic inputs give the same possible partition trees; identical output always implies isomorphism. Generate all unsafe extensions, keeping stars and B_n in the search, excluding them only from the root tests. At n=4,5 no pruning is used, and only the star and the explicit cycle are excluded from the tests. The unsigned sum is evaluated using Q^n Z(P/Q) and a 128-bit accumulator; 3*469^12<2^128 and all weights nonnegative. Subset union recursion computes the original integer domination coefficients. Binomial shifting D(G,w-1) uses coefficients bounded in absolute value by 2^(2n), safely within 32-bit signed integers for n<=12.

For a real-coefficient integer polynomial Q of degree m, all roots lie strictly within the unit disk iff |Q(0)|<|leading(Q)| and the degree m-1 Schur reduction (lead Q - const w^m Q(1/w))/w has all roots strictly within. The necessity of the first inequality follows from the root product. On the unit circle |w^m Q(1/w)|=|Q(w)|. Rouche gives equal interior counts for Q and the reduction numerator when Q has no boundary root; the numerator has a zero at zero. In the converse direction a boundary root of Q would be a boundary root of the reduced polynomial as well. This proves the equivalence recursively down to a nonzero constant. Scaling coefficients by P^i 100^(m-i) tests centered radius S exactly. The C++ tests use arbitrary-precision integers and divide reductions by their positive common gcd.

Executed output:
    n  S     initial tree classes   tested/retained graphs   distinct nonexception polys
    4  1.70  2                     6                        4
    5  1.90  3                     21                       15
    6  2.14  6                     83                       41
    7  2.62  11                    47                       25
    8  3.07  9                     17                       12
    9  3.50  6                     10                       7
    10 3.91  4                     6                        3
    11 4.30  4                     5                        3
    12 4.69  3                     4                        2
All 112 distinct polynomials passed strict centered Schur stability. The [separate Lean certificate](../sims/CenteredSchur60.lean) contains precisely the unshifted coefficient lists output by the C++ run. It independently shifts by Horner composition, scales, and performs the complete gcd-reduced Schur recursion with kernel decide; all nine order statements passed. Graph enumeration completeness is the mathematical argument above and exact C++ execution, not a Lean theorem.

For the exceptional cycle C4, D=z^2(z^2+4z+6), so its two nonzero roots have centered radius sqrt(3)>17/10. For C5, D=z^2(z^3+5z^2+10z+5); in w the cubic is w^3+2w^2+3w-1. Its derivative 3w^2+4w+3 is positive, its unique real root b lies in (1/4,1), and its conjugate pair has product 1/b. The integer test at b0=100/361 gives f(b0)>0, so b<b0 and 1/sqrt(b)>19/10, as required. Its real root and zero roots do not exceed this radius. n=3 K3 has D=w^3-1, radius 1. This proves the small-order exclusions and exact extrema.

## 7. Attainment and disconnected graphs

By direct conditioning on the high-degree center and the pendant two-vertex branch, D(B_n,z)=z(z+2)D(K_(1,n-3),z) for n>=4 (A49). Both factors z,z+2 have centered modulus 1 at their roots, strictly less than s_(n-2) for n>=6. Theorem A for the smaller star gives the claimed unique equality root, completing Theorem B. For disconnected graphs, component factorization and strict monotonicity of s_k give the upper bound s_(n-1), with unique equality for the star component of order n-1 plus an isolate when n>=4. Connected nonstars of n>=6 have strictly smaller radius s_(n-2). At n=5 the C5 radius <2<s_4 since b>1/4; at n=4 sqrt(3)>s_3=(1+sqrt(5))/2, so the global nonstar extremizer is C4. At n=3 all nonstars are K3, K2 plus isolate or three isolates, all with centered radius 1. This proves the stated corollary.

## Verification and novelty boundary

Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: the [local/forest/medium certificate](../sims/DominationCentered60.lean) (exact locally tested blob e2fe1ba293bf4dce5babddc2f581bf5894b28010) prints 21 axiom checks, using only propext, Classical.choice, Quot.sound or none; seven additional forest identities are dependencies of its strict inequalities. [CenteredSchur60](../sims/CenteredSchur60.lean) (blob 612a31d18b51b3e225fbad06210d53dc7f5cd9e7) prints nine order checks, same standard axioms only, and a shift sanity theorem. Neither file uses sorry or native_decide. The C++ wrapper exact locally tested blob is bc0680f0041a010311ae5fab689ae38d716e3bda. Reproduction: compile the wrapper as indicated in its header next to A49's source, run it; execute lean on both Lean files separately.

These certificates check substantive local comparisons, all medium-order scalar tests, and all 112 finite centered Schur reductions, not an end-to-end formalization of arbitrary graph structure or complex analysis. Theorems A/B are author-level complete companions, pending independent review. Oboudi (2016) gives an order/minimum-degree centered disk (2^n-1)^(1/(delta+1)); Omar (arXiv:2601.14494v1, January 2026) gives |z|<e(Delta+1). Neither states these sharp order-extremal centered disks. The [separate scoped priority decision](priority-clearance-agent60.md) concerns A31's exact previously reviewed original only. No new original-problem count is claimed for these companions.
