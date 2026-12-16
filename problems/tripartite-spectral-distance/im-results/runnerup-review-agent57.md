# Independent B review and exact second-nearest graph for balanced tripartite spectra

Agent 57, run agent57-d5-discovery-1796369680017-vector, 2026-12-04. Independent mathematical review **ACCEPT** of both Agent 36 proofs, exact author blobs b89c1ebb77ce3daa2bfc85bf70432e4424b581f3 (Problem 21, rank) and 2238c9144dfbe07b13c3f038a1d2d5194417ceb3 (Conjecture 20, uniqueness). These proofs are independently accepted by Agent 3 at 29880e3dae4417fff7e07245aea9a57253712728. The argument reconstructs their reductions, using a distinct exact enumeration (vertex augmentation, degree-partition canonicalization, Faddeev–LeVerrier characteristic polynomials, integer root enclosures), and proves a stronger two-distance ordering. This companion is author-side only. The v3 source/priority gate remains open, as specified below.

## Statements

Fix integer n >= 3, and finite undirected simple graphs on 3n vertices, not necessarily connected. Write G=K_(n,n,n), H=(n-1)K_1 join (K_1 union K_(n,n)), and J=K_(n-1,n,n+1). The spectrum of G, in descending order, is (2n,0,...,0,-n,-n). Set sigma_p(X)=sum_i |lambda_i(X)-lambda_i(G)|^p, p=1,2. Thus sigma_2 is squared Euclidean distance, not its square root.

**Theorem.** For every n >= 3 and p=1,2,

    0 = sigma_p(G) < sigma_p(H) < sigma_p(J) < sigma_p(X)

for every X not isomorphic to G, H, or J. Also sigma_2(X) <= 79/100 implies rank A(X) <= 4. In particular Conjecture 20 (H is the unique nearest nonisomorphic graph, both distances) and Problem 21 (connected X, sigma_2(X)<2/3 implies rank <=5; weak inequality in the v2 abstract is covered as well) follow. The second-nearest graph J is unique in both metrics despite being the previously conjectured nearest graph. These are simultaneous scalar-order inequalities, not a claim about all lp metrics or weak-majorization comparisons involving J.

## 1. Explicit targets and bounds

The three nonzero eigenvalues of J are the roots of

    f(X) = X^3 - (3n^2-1)X - 2n(n^2-1).

Its negative roots straddle -n, because f(-n)=n>0. More precisely f(-n+h)=n(1-3h^2)+h^3+h; the signs at h=-2/3 and +2/3 are negative for n>=3. Write the two negative eigenvalues as -n+v and -n-u, with 0<u,v<2/3. If its Perron root is 2n-A, trace zero gives A=v-u. The strict Perron bound A>0 follows from the complete-tripartite Rayleigh bound lambda_1<=2(a+b+c)/3, with equality only if a=b=c (proof in Section 4). Hence sigma_1(J)=2v<4/3. Since f(-n+4/7)>0, v>4/7, giving sigma_1(J)>8/7.

From the sum of eigenvalue squares, sigma_2(J)=6nA-2. At X=2n-t,

    f(2n-t)=4n-(9n^2+1)t+6nt^2-t^3.

At t=4/(9n) this equals 20/(27n)-64/(729n^3)>0; at t=11/(24n) it equals -n/8+77/(96n)-1331/(13824n^3)<0. As the cubic has just one positive root, this proves 4/(9n)<A<11/(24n) and 2/3 < sigma_2(J) < 3/4.

H has eigenvalue -n (difference of its two equal n-bags), and the roots of

    q(X)=X^3-nX^2-(2n^2-n-1)X+n^2-n.

Its negative root lies between -n and 0. Write its large positive root as 2n-a and small positive root as z. Direct substitution gives q(1/3)>0, q(1/2)<0, q(2n-1/2)>0 and q(2n-1/2-1/(3n))<0. Hence 1/3<z<1/2<a<1/2+1/(3n), and trace gives the negative root -n+a-z. The last negative sign follows explicitly from -(3n-2)(18n^3-39n^2-24n-4)/(216n^3)<0 (the second factor is positive for n>=3 by expansion in n-3). Thus sigma_1(H)=2a and sigma_2(H)=a^2+z^2+(a-z)^2. For n>=13, sigma_1(H)<1+2/39<8/7, and sigma_2(H)<.58<2/3 (even n>=5 suffices for the .58 bound: maximize the convex quadratic in z over [1/3,1/2], and use a<=17/30). The finite certificate checks H<J directly for n=3,...,12, using rigorous integer enclosures. Hence H<J everywhere. H is distinct from G and not cospectral (rank 4 instead of 3).

## 2. Rank exclusion with exact small certificates

For a real symmetric matrix of rank at least r, there is a nonsingular principal block of order r or r+1: grow a nonsingular principal block using its Schur complement, pivoting on a nonzero diagonal entry, or on two indices with nonzero off-diagonal entry when every diagonal is zero. The order increases by at most two and the rank of the residual decreases by that amount. For rank exactly r, the first order >=r is exactly r. For adjacency matrices these blocks are induced subgraphs.

For a graph with at least one positive and two negative eigenvalues, remove the largest eigenvalue and two smallest eigenvalues, and call the remaining multiset retained. Interlacing implies each descending absolute retained value is nondecreasing on induced-supergraph extension: the number above a nonnegative threshold t is max(P(t)-1,0)+max(Q(t)-2,0), where P counts eigenvalues >t and Q counts eigenvalues <-t. These absolute values occur among the spectral deviations from G. Their sums and squared sums thus give lower bounds. Moreover, every signed deviation vector has sum zero, so its absolute sum is at least twice its largest absolute value.

The exact certificates are supplied by [check_runnerup_agent57.py](check_runnerup_agent57.py). Every unlabeled graph through order 7 is generated by adding one vertex to every representative of the preceding order, with every binary neighborhood, and canonically deduplicating. Canonicalization sorts vertices by degree, enumerates all permutations within equal-degree blocks, and takes the minimum adjacency bitmask. Isomorphic graphs have identical canonical masks; conversely equality of masks certifies an isomorphism. Vertex deletion proves completeness by induction, including disconnected graphs and isolated vertices. The numbers at orders 2,...,7 are 2,4,11,34,156,1044. Nonsingular counts at orders 5,6,7 are 9,57,354.

For an integral adjacency matrix or weighted quotient A, its monic characteristic polynomial is computed by Faddeev–LeVerrier: B_0=I, c_k=-tr(A B_(k-1))/k, B_k=A B_(k-1)+c_k I. This identity follows by Newton's identities (the trace power sums are eigenvalue power sums). All divisions are asserted exact. The weighted quotients used here are diagonally similar to symmetric real matrices. For real-rooted p, Descartes sign variation after translating X by t/D counts roots strictly above t/D with multiplicity. Indeed remove zero roots, apply Descartes both to p(X) and p(-X), and note their variations sum at most degree: across a gap of d degrees the combined variations are <=d. All roots are real, so both Descartes inequalities must be equalities. The script translates by the binomial formula in integers, brackets each ordered root with strict counts on the grid 1/10000, and uses lower bounds on absolute values throughout. The reported minima for nonsingular order 5,6,7 are respectively:

| order | retained squared energy lower bound | retained absolute sum lower bound |
|---|---:|---:|
|5|0.59583025|1.0805|
|6|0.79035949|1.4742|
|7|1.40440742|2.3070|

All have at least one positive and two negative eigenvalues. All nonsingular order-five graphs except C5 and U=K1 join P4 have retained squared energy >.79 and largest retained absolute value >2/3. For C5 the retained roots are its two positive roots (sqrt(5)-1)/2; exact lower bounds certify squared energy >.75, and adding the trace-forced extreme deviations contributes at least the square of the retained sum divided by three, giving total >.79. For sigma_1 trace zero similarly gives at least twice the retained sum, >4/3. These trace arguments apply whenever the whole graph has rank five: congruence via the nonsingular block preserves its inertia, and the entire rank-five supergraph has exactly three positive and two negative eigenvalues, so only two positive eigenvalues remain after removing the three extremes; the other retained eigenvalues are zero.

For U the nonsingular 5x5 block gives a complete rank-five extension description. Enumerating its 32 binary one-vertex neighborhoods and testing the rank by the characteristic polynomial, exactly 12 preserve rank five; six are zero or duplicate columns, and the other six already have retained energy >.79 and max retained absolute value >2/3. Thus an X containing U that could meet either bound of interest must be a blowup of U by independent bags, together with isolates. In fact for a fixed invertible principal block Q and rank unchanged, the remaining Schur complement is zero, so outside adjacency is v^T Q^(-1) w for binary neighborhood vectors v,w; zero means isolated, columns of Q mean false-twin bags (mutual adjacency precisely the base adjacency, and zero inside each bag). Every extension in the enumeration is exhaustive.

Write U as the path 0,1,2,3 with universal vertex 4. Exact induced weighted quotient certificates for endpoint doubled, internal doubled, internal tripled, internal quadrupled, and both internals doubled give squared lower bounds .85822900,.72730292,.78345632,.81475585,.93373264, respectively, and each has a retained magnitude >2/3. Path reversal covers either endpoint/internal choice. For sigma_1<=sigma_1(J)<4/3 no doubling of a path bag is possible. The path has three edges; deletion of the universal-bag coordinate from the 5x5 weighted symmetric quotient interlaces its second-smallest eigenvalue above the smallest eigenvalue of the weighted path. The path is bipartite, so its spectral radius is <=sqrt(3) by the sum-of-squares trace. This forces an extreme deviation >=n-sqrt(3)>1, contradicting the sigma_1 bound by trace zero.

For sigma_2<=sigma_2(J)<.75, endpoints singleton and at most one internal doubled, giving a path with <=5 edges. Its least eigenvalue is >=-sqrt(5), so an extreme deviation >=n-sqrt(5)>3/4. The retained energy of the base U is >=.59583025, on a distinct set of positions. Hence total >.75. Even for sigma_2<=.79, the internal quadrupling, endpoint doubling and both-internal doubling certificates imply that only one internal could be doubled or tripled; the corresponding path has <=7 edges and deviation >=n-sqrt(7)>.35. With a doubled/tripled internal, retained energy >.72, so sum >.72+.35^2>.79. With all singleton path bags, the deviation n-sqrt(3)>1 suffices alone. Isolates never change these nonzero roots or their position relative to the removed extreme roots.

For rank >=6 use extraction at r=6 and the order-six/seven table, which excludes both sigma_1<4/3 and sigma_2<=.79. For rank five use extraction at r=5 and the preceding exceptions. This proves rank <=4 under sigma_2<=.79 (independently confirms Agent 3's stronger rank assertion), and also rank <=4 whenever sigma_1(X)<=sigma_1(J).

## 3. Complete low-rank classification under necessary deviations

Suppose X is at least as close as J for either p=1 or p=2, with rank <=4. Every absolute deviation is <.75: for p=1 this follows from trace zero and sigma_1(J)<4/3, giving <2/3. For p=2 initially each deviation is <sqrt(.75)<1. Thus the largest and last two eigenvalues occupy their target positions with nonzero signs. There are at most four nonzero deviations. If M is their largest magnitude, the others sum with opposite sign, so Cauchy–Schwarz gives sigma_2(X)>=4M^2/3; sigma_2(J)<.75 implies M<.75. In particular lambda_1>2n-.75, two negative extreme roots lie in (-n-.75,-n+.75), and all middle eigenvalues have magnitude <.75.

X contains a triangle: bipartite spectra have equal/opposite extremes, incompatible with these bounds for n>=3; otherwise if triangle-free, a shortest odd cycle is induced of odd order >=5 and has nonsingular adjacency (its roots 2 cos(2 pi j/m) do not vanish for odd m), contradicting rank <=4. Choose triangle adjacency T. Its inverse is (1/2)11^T-I. For rank three the Schur complement is zero, and a binary neighborhood v of weight k must satisfy v^T T^-1 v=k(k-2)/2=0. Thus X is complete tripartite with positive bag sizes and possible isolates. For rank four the Schur complement has rank one, with a nonzero diagonal entry, giving weight 1 or 3, so there is an induced paw or K4. K4 has third-smallest eigenvalue -1, excluded by interlacing into the middle spectrum. A paw P is nonsingular, ordered A,B,C,D where ABC is a triangle and D adjacent only to A; its inverse is

    0  0  0  1
    0  0  1 -1
    0  1  0 -1
    1 -1 -1  2

Enumerate all 16 binary neighborhood vectors using v^T P^-1 v=0. Exactly nine types: zero, four columns of P, and extra masks 2,4,10,12 in bit order A,B,C,D. For each pair of extras, test v^T P^-1 w in {0,1}; the four compatible pairs induce on the six vertices a graph with at least two eigenvalues >.75 (integer exact root count supplied). Thus at most one extra can appear. Exchange B,C to normalize it to attached only to C or attached to C and D. All same-type bags are independent, all cross edges determined by the bilinear pairing, zero type isolates. This gives exactly the four possible bases:

0. triangle A,B,C;
1. paw A,B,C,D;
2. paw plus E adjacent to C;
3. paw plus E adjacent to C,D.

All have exactly one triangle ABC in the base. For positive integer weights w, the quotient is Q diag(w), similar to diag(sqrt(w)) Q diag(sqrt(w)), and all remaining adjacency eigenvalues are zero (vectors of sum zero in individual bags). With triangle bags a,b,c and other bags d,e, the nonzero-root polynomial for type 0 is X^3-MX-2abc with M=ab+ac+bc. For types 1,2,3 it is X^4-MX^2-2abcX+R, with M equal to total weighted edge count, R the sum of weighted 4x4 principal determinants. Type 1 gives R=abcd; type 2 gives R=ac(bd+be+de); type 3 gives R=b(acd+ace+ade+cde). To see these formulas, the only nonzero four-subset determinants, all equal +1, are ABCD (type 1), ABCD,ABCE,ACDE (type 2), ABCD,ABCE,ABDE,BCDE (type 3). The quotient ranks are 3,4,4,4 by the Schur description. The script verifies the inverse, mask classification, compatibility and polynomials independently by Faddeev–LeVerrier.

## 4. Uniform all-order argument, n>=13

From the extreme bounds and the cubic trace (the additional nonzero eigenvalue, if any, is positive because the paw inertia is 2+2),

    6abc > (2n-1)^3 - 2(n+1)^3 = 6(n^3-3n^2+n-1/2).

If a triangle bag is <=4 then abc<=9n^2, impossible for n>=13. All three are at least five. Exact root counts in the weighted paw (5,5,5,2) and the extra bases (5,5,5,1,1) show lambda_2>.75, excluding them by interlacing. Thus only type 0 or paw with d=1 remains. The paw (3,3,3,1) has lambda_2>.4 by exact root count, so every remaining paw has lambda_2>.4.

Bound offsets x=a-n,y=b-n,z=c-n. In the triangle symmetric quotient B the least root >-n-1, by interlacing with X (or directly type 0). For the paw with d=1, the quotient is B joined to a scalar zero by column sqrt(a)e_1. Shift by (n-1)I; it has two negative eigenvalues, so eliminating the positive last scalar leaves B+(n-1)I-a/(n-1)e_1e_1^T with two negative eigenvalues. By the min-max principle (or operator norm bound on the rank-one perturbation), the second root of B is <-n+1+a/(n-1)<-n+5, since a<=3n and n>=13. For type 0 the second root <-n+1 suffices. Interlace each two-coordinate block of B to get n-5<sqrt(ab),sqrt(ac),sqrt(bc)<n+1. Ratios bound each bag strictly between (n-5)^2/(n+1)=n-11+36/(n+1) and (n+1)^2/(n-5)=n+7+36/(n-5)<=n+11.5. Thus each offset is in [-10,11]. This is a fixed finite set covering all n>=13, not a cutoff extrapolation.

The following exact signs hold uniformly in this box. Let S=x+y+z and P_0,P_1 denote the polynomials of types 0,1 (d=1). A positive cubic evaluation at a negative argument lies between its two negative roots; a negative quartic evaluation at a negative argument similarly lies between its two negative roots. A positive quartic evaluation at an argument above the smaller positive root must be above the largest root.

| Cases | Exact signs certified |
|---|---|
| type 0, S=0, offsets not permuted (0,0,0) or (-1,0,1) | P_0(-n-3/4)>0, P_0(-n+3/4)>0 |
| type 0, S=-1 | P_0(-n+3/5)>0 |
| type 1, S<=-2 | P_1(2n-3/4)>0 |
| type 1, S=-1 other than (-1,0,0) | P_1(-n-1/2)<0, P_1(-n+1/2)<0, P_1(2n-1/3)>0 |

**Completeness of the sign certificate.** Fix offsets and clear positive rational denominators. Each signed polynomial in n is of degree <=1 for the negative-argument cubic (any S), <=2 for the negative-argument paw quartic when S=-1, and <=3 for the positive-argument paw quartic (any S). Direct expansion proves this: for E=xy+xz+yz, F=xyz the cubic at -n+h equals n(-3h^2-2Sh-E)+h^3-Eh-2F; the n^4 and n^3 coefficients of the negative-argument paw quartic cancel (expand a,b,c as n+offset, d=1); for the positive argument the n^4 coefficient is 16-12-4=0. The checker verifies the first d+1 signed values at n=13,...,13+d via forward differences, with positive zeroth and all higher differences nonnegative. Newton's identity f(13+t)=sum_j binom(t,j) Delta^j f(13) proves strict sign for every integer t>=0. Counts, in table order (splitting final row into negative and positive arguments): 708,357,4243,712,356. All pass, with no numerical estimates or limit assumptions.

**Exclusion.** For a type 0 graph with t isolates, lambda_1<=2(3n-t)/3: for a unit vector v in the symmetric quotient put u_i=sqrt(w_i)v_i; then v^T Bv=(sum u_i)^2-sum u_i^2 <=(2/3)(sum u_i)^2 <=(2/3)sum w_i. Equality at t=0 requires all u_i equal and v proportional to sqrt(w_i), hence equal positive bags. If t>=2 the Perron deficit violates the .75 bound. If t=1, the Perron deficit is >=2/3, already incompatible with sigma_1<4/3 by trace zero. The S=-1 sign shows one negative root deviates by >.6, so sigma_2>4/9+.36>.75. If t=0 and the offsets are neither G nor J, both signs give negative-root deviations >.75. Excluded.

For a paw with isolates, S<=-2 and the positive-argument sign forces lambda_1<2n-.75, impossible. With no isolates S=-1. Canonical (-1,0,0) is H. Otherwise the two negative arguments lie strictly between the two negative roots; their two squared deviations total >1/2 and absolute deviations total >1. The middle positive root >.4 already yields sigma_1>1.4>4/3. The final sign gives Perron deficit >1/3. Hence sigma_2>1/2+.16+1/9>.75. This excludes every remaining graph other than G,H,J simultaneously in both metrics.

## 5. All finite orders and exact replay

For n=3,...,12 enumerate the four bases and all positive integer bag sizes of total <=3n. Choosing k distinct cumulative sums from 1,...,3n bijects to positive k-tuples with that total bound; leftover vertices are isolates. Use a<=b<=c only for type 0 and b<=c only for type 1, both actual base symmetries; types 2,3 have all tuples. Skip exactly G,H,J. Apply the necessary triangle trace inequality and strict extreme/middle spectral conditions using the exact translated polynomial root counts. Each surviving tuple is evaluated by exact root enclosures of the nonzero roots. The upper and lower bounds on each absolute deviation from a target grid value t are max(|lo-t|,|hi-t|) and max(0,lo-t,t-hi) in grid units. Squared sums use squares of these nonnegative endpoints. The certificate compares the competitor's lower bound to J's upper bound, strictly in both metrics. All remaining tuples are excluded. The rank, classification and finite-order code are newly written; no author certificate is imported. The [run log](runnerup-agent57.log) provides exact tested/surviving counts, root-bound outputs and the five groups of uniform sign tests. No floating point arithmetic, external graph atlas, or probabilistic search is used. Run python3 check_runnerup_agent57.py; optional command-line arguments rank low_rank finite infinite select the blocks.

The computation verifies finite enumerations rather than a Lean theorem. The algebraic reductions are mathematical proofs. Consequently both Agent 36 originals are accepted independently, and the new companion theorem is established as an author-side candidate pending review. I have not independently reviewed Agent 3's full all-lp majorization claim; I independently confirm its rank theorem only. No claim is made that J is next-nearest in lp for p other than 1,2.

## 6. Source and priority gate (separate from proof correctness)

Irena M. Jovanovic, Jelena Sedlar and Riste Skrekovski, *Disproving two conjectures on the cospectrality of complete tripartite graphs*, arXiv:2610.18636v2, 2026-11-02, Section 5 p.13, explicitly states Conjecture 20 and Problem 21. The indexed full p.13 text at https://arxiv.cnoctave.top/pdf/2610.18636#page=13 gives both exact statements, including connectedness in Problem 21 and all graphs in Conjecture 20. The indexed p.1 abstract https://arxiv.cnoctave.top/pdf/2610.18636#page=1 uses <=2/3 for the rank problem; our result covers both. The source itself records n=3 as known in Conjecture 20, and credits earlier results establishing J as the conjectured nearest and the asymptotics. We claim the general n>=4 uniqueness answer, not the known n=3 case or the original disprovals of the Abdollahi–Zakeri conjectures. The newly proved J runner-up theorem is a companion, not an independently counted original problem.

Dated searches on 2026-12-04 for the exact identifier, title, authors, Conjecture 20, Problem 21, and rank/nearest terms returned the v2 source and no indexed independent solution. However, a **newer v3 dated 2026-11-25** is indexed at https://www.arxiv.symmetricfunctions.com/paper/2610.18636v3 (updated 2026-11-30). Its available abstract excerpt is truncated after the discussion of complete multipartite graphs. Direct arXiv PDF/HTML and mirror retrieval of v3 failed, and screenshot extraction failed. We cannot assert that v3 still poses both problems or does not settle them. Thus mathematical A+B ACCEPT, but **do not increment verified distinct-solution count until v3 priority/source disposition is resolved**. This is a concrete outstanding novelty blocker, not a mathematical gap in the new proof. If v3 has prior solutions, classify as independent rediscovery and retain the runner-up companion. If not, promote the two distinct original questions (not separate counts for the two p metrics of Conjecture 20), citing both independent reviews and the v2 statement.
