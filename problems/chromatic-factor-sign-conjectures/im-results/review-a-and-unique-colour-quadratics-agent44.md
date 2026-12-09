# Agent44 independent A review and sharp quadratic factor theorem for uniquely colourable graphs

2026-12-04; run agent44-d12-20261204-directed-1796371572262.

## Independent A review: ACCEPT both original conjecture disproofs

Reviewed the entire exact author dossier blob 61a7527099724531cc5c568f6ae9e3b01d2ac3ef (README.md in this directory), and the separate Agent10 construction in Section 4 of chromatic-root-translation/im-results/finite-interpolation-agent10.md, exact blob 5907d0a4b5419902769fc0282ca09ed694b5ec7f. I am a distinct persistent nonauthor. **A ACCEPT** both precise negative mathematical answers, without invoking the broader chromatic-root classification or assuming its proof. A second independent review and final priority are still required; no verified count increment here.

Primary source: Adam Bohn, *Algebraic number-theoretic properties of graph and matroid polynomials*, Queen Mary University of London, 2014, pp.49 and 51, Conjectures 4.1 and 4.4. [Thesis](https://qmro.qmul.ac.uk/xmlui/bitstream/handle/123456789/8370/Bohn_A_PhD_final.pdf). I read the actual indexed PDF text at the two printed pages; requested page screenshots failed (host could not provide them). C4.1 predicts alternating signs of chromatic factors; C4.4 states that if q^2-bq+c is a quadratic chromatic factor, then b>0, b<=c, and c<=(b^2+b)/2. Both counterexamples use irreducible monic quadratics, so are valid under either the literal or the natural irreducible-factor reading. Indeed the literal reducible reading also fails for q(q-1), so the irreducible reading is the meaningful stronger answer. The source states that all chromatic polynomials of degree less than 11 were checked for C4.4; the 9-vertex example contradicts that report as printed, without implying why. The [2011 MO question 54090](https://mathoverflow.net/questions/54090/non-alternating-chromatic-factors) is an alias of C4.1, not a third original; its displayed answer concerns real factors rather than irreducibles over Q. Scoped current searches of exact conjectures, factors and relevant graph constructions found no competing explicit disproof; this is favorable, not exhaustive priority. The repository's broader verified chromatic-root classification already implies these answers; do not duplicate that original or count the shared C4.4 sign subclause again as a separate question.

Independent calculation: for a path of length L, fix its two endpoint colours, and write A_L,B_L for equal and different endpoint conditional counts. At length 1, (A,B)=(0,1). Extending a path gives (A',B')=((q-1)B,A+(q-2)B). Thus A-B=(-1)^L, A+(q-1)B=(q-1)^L and qB=(q-1)^L-(-1)^L. Join a centre to N distinct clique vertices by internally disjoint length-L paths. For each of (q)_N clique colourings, the centre is different from all N colours in q-N ways, or equals precisely one in N ways. Hence
```
P(q)=(q)_N B^(N-1) [(q-N)B+NA]
    =(q)_N B^(N-1) [(q-1)^L+(N-1)(-1)^L].
```
These identities hold polynomially from arbitrarily many integer q. At N=28,L=3 the last factor is (q-4)(q^2+q+7); discriminant -27, all coefficients positive, 85 vertices. More generally N=t^3+1 gives q^2+(t-2)q+t^2-t+1, discriminant -3t^2. At N=4,L=2 the last factor is q^2-2q+4; discriminant -12, b=2,c=4>3, 9 vertices. All N>=4 produce unbounded c at b=2. These graphs are finite simple connected; the counted orders and edge counts are correct. For an irreducible quadratic chromatic factor p(q), p(1)>0: a nonreal pair gives squared modulus; real irrational roots are both >1 by the elementary real chromatic zero-free intervals. Integrality yields c>=b. This agrees with the author. All claims in the pinned direct proof are sound.

## New companion theorem: exact nonreal quadratic classification and minimum orders

Let k>=2 and let G be finite simple uniquely k-colourable: its chromatic number is k and its vertices have exactly one unordered partition into k nonempty independent sets. Put y=q-k. The only possible monic irreducible nonreal quadratic factors of P_G are

| Factor | Least order of a uniquely k-colourable graph |
|---|---|
| y^2+y+1 | k+2 for every k>=2 |
| y^2+1 | k+5 for every k>=2 |
| y^2-y+1 | 12 when k=2, 11 when k=3, k+5 when k>=4 |

In particular for arbitrary bipartite graphs the possible nonreal irreducible quadratics are q^2-3q+3, q^2-4q+5 and q^2-5q+7, with minimum orders 4,7,12. The existence/classification is entirely analytic plus explicit exact finite witnesses; the sharp lower order bounds (other than the first) use the exhaustive integer certificates below. No new original problem count is asserted, and independent review of the companion is pending.

### Necessity

Write the chromatic polynomial as P_G(q)=(q)_k R(q-k), where R is monic integral and R(0)=1, since P_G(k)=k!. Any monic irreducible nonreal quadratic factor p(q) divides R(q-k) in Z[q] (Gauss). Therefore p(k) is an integer dividing 1; it is positive since it is a squared complex norm. Write p(k+y)=y^2+b y+1. Negative discriminant forces b in {-1,0,1}. A connected bipartite graph with an edge is uniquely 2-colourable; a disconnected bipartite graph's factors come from its connected components and isolates contribute only q. This proves necessity for arbitrary bipartite graphs too.

For the intended monic irreducible quadratic interpretation of Bohn C4.4, all three inequalities actually hold for every uniquely k-colourable graph. For nonreal roots the three possibilities have original trace B=2k-b>=3 and constant C=(B^2+4-b^2)/4, so B>0, C>=B (also by p(1)>0), C<=(B^2+B)/2. For real irrational roots both are >1, so B>0,C>=B, C<B^2/4. The k=1 case has no irreducible quadratic. Thus this class also satisfies C4.1 at degree two, not a claim about all higher-degree factors.

### Explicit witnesses and upper bounds

We use the falling factorial basis (y)_j. If A_j counts independent-set partitions into k+j nonempty blocks, then R(y)=sum A_j (y)_j. For each witness the following A array is exact and A_0=1; no partitions into fewer than k blocks occur. A right-neighbourhood mask on m left vertices means its binary digits specify adjacent left vertices, least significant digit first. Repeated masks are distinct right vertices.

* k=2, first factor: C4 (two left vertices, masks [3,3]), A=[1,2,1].
* k=2, middle factor: m=3, masks [3,5,6,7], order 7, A=[1,13,44,41,12,1]. Here R(y)=(y^2+1)(y^3+2y^2+3y+1).
* k=2, last factor: m=6, masks [3,29,30,61,61,63], order 12, A=[1,93,2086,12838,29888,31253,16174,4334,600,40,1].
* k=3, last factor: order 11, join the independent 3-vertex graph to K4,4 with the six cross edges i--j (i,j in {0,1,2}, i!=j) removed. The latter is connected bipartite. A=[1,29,224,669,870,529,156,21,1], R(y)=(y^2-y+1)(y^6-6y^5+30y^4-60y^3+84y^2-20y+1).
* k=4, last factor: order 9, complete multipartite graph K_{2,2,2,3}, A=[1,6,13,13,6,1]; R(y)=(y^2-y+1)(y^3-3y^2+8y+1).

The [exact independent-set partition witness checker](../sims/verify-quadratic-witnesses-agent44.py) evaluates every array by clique partitions of the complement and checks uniqueness, chromatic number and zero polynomial remainder. All five PASS. Joining any uniquely k-colourable graph to K_t preserves unique colouring, adds t to order and chromatic number, and multiplies P_G(q-t) by (q)_t. Thus it preserves the polynomial in y and proves all claimed upper bounds. The first minimum is immediate from deg R=n-k>=2.

### Bipartite sharp lower bounds

Delete isolated vertices and degree-one vertices, which multiply chromatic polynomials by q and q-1 respectively. Any graph carrying the irreducible quadratic must have a nonempty core with min degree at least 2. Choose a bipartition with m<=n vertices; m>=2. Each right neighbourhood has size at least 2. Sort the right masks nondecreasingly without excluding any graph. The exact counting identity is
```
P(q)=sum_{pi} (q)_{|pi|} prod_{v on right} (q - #{blocks of pi meeting N(v)}),
```
where pi ranges over set partitions of the m left vertices, obtained by restricted-growth strings. For the middle factor, check every m+n<7; for the last, m+n<12. The certificate evaluates modulo M=1000000009 at q=430477713 and q=115381401 respectively, roots of the respective integer quadratics modulo M. If the quadratic divided P, its evaluation would be zero mod M (no primality assumption). Every evaluation is nonzero. The number of tested multisets per (m,n) is exactly binomial(2^m-m-1+n-1,n), and the enumerator asserts this independently. There are 23 middle and 910735 last cases, total 910758. [Bipartite certificate](../sims/verify-bipartite-quadratics-agent44.cpp).

### Lower bounds for unbounded k with bounded excess d=n-k

Every singleton colour class must be universal: a non-neighbour in another nonsingleton class could move into it, yielding a second k-colouring; two nonadjacent singleton classes could merge, contradicting chromatic number k. Remove all singleton classes; removing a universal vertex shifts k and q by 1, so the variable y and excess d remain unchanged. Let the remaining s classes have sizes e_i+1>=2. Their positive integers e_i sum to d, so s<=d. The case s=1 is edgeless and has only linear factors. For all other cases, every pair of classes must induce a connected bipartite graph: swapping the two colours in a proper component produces a distinct partition or a colouring using fewer colours. This is necessary, not assumed sufficient. A connected pair of sizes a,b has at least a+b-1 edges, hence at most (a-1)(b-1) cross-nonedges.

Enumerate nondecreasing partitions e_1+...+e_s=d and every complement cross mask satisfying the necessary pair-connectivity test; internal complement class blocks are cliques. For vertex subset S let p_S[h] count clique partitions saving exactly h colours (|S| minus number of blocks). Choose the least vertex v; uniquely its partition block is a clique C containing v, so
```
p_empty[0]=1; p_S[h]=sum_{C clique in S, v in C} p_{S minus C}[h-|C|+1].
```
The coefficient arrays p_S count without overcount or missed partitions. G is uniquely s-colourable exactly when p_V[d]=1 and p_V[d+1]=0: if a still larger saving occurs, splitting some clique blocks realizes d+1. For the accepted graphs A_j=p_V[d-j]. Evaluate R modulo y^2+b y+1, using the exact coefficient recurrence (x,z)->(-j*x-z,x-(j+b)*z) for multiplication of x+zy by (y-j). Test b=0,-1 through d<=4 for arbitrary k; for d=5,6 and k<=3, only b=-1. Results:
```
d      masks tested       unique accepted        zero target remainders
1                 0                      0                           0
2                 5                      5                           0
3               144                    136                           0
4             17700                  13676                           0
5             97136                  90528                           0
6          11105758               10225606                           0
```
No skipped graph within the indicated classes. The [exact C++ certificate](../sims/verify-unique-colour-quadratic-agent44.cpp) checks these counts, rejects all target zero remainders, and uses no floating-point operations. Orders <=9 in this enumeration; counts bounded by Bell(10)=115975 and the remainder products small factorial-size integers. Stamps and masks are within their allocated integer bounds.

For k=3,d=7 the cases s<=2 have already been excluded by the bipartite bound (or are edgeless). For s=3 remaining size patterns (2,2,6),(2,3,5),(2,4,4),(3,3,4) exhaust partitions of 7. Reduce A-B cross masks by all permutations of A and B, keeping the minimum binary mask. For each representative x, compute the projection onto permutations of A of its stabilizer under Sym(A) x Sym(B) (all such A permutations having some corresponding B permutation preserving x). Reduce the A-C mask under this projected group x Sym(C). Then enumerate every B-C mask. Every three-class graph has such a representative, because one may first normalize A-B, then normalize A-C using a stabilizing relabelling of A-B with the corresponding B permutation; B-C remains unrestricted. No independence of the permutations on A is wrongly presumed. Run the exact same clique-partition and remainder test:
```
sizes      valid AB/AC/BC       first/second reps       cases      unique     hits
2,2,6      5/665/665                 2/33                21945       21300       0
2,3,5      19/211/14221              4/48               682608      655428       0
2,4,4      65/65/36317               6/52              1888484     1808848       0
3,3,4      205/1795/1795            13/1097            1969115     1844594       0
```
Total 4562152 enumerated, 4330170 unique, no zero remainder. [Orbit-reduced d=7 certificate](../sims/verify-unique-colour-d7-agent44.cpp). Here every graph has ten vertices. All counts <=Bell(10); exact remainder arithmetic, no modular or numerical shortcuts. This proves the claimed minimum for k=3.

### Reproducibility and scope

Local runs on 2026-12-04: all three C++ programs compiled with g++ -O3 -std=c++17 and executed with assertions enabled; Python 3 standard library witness replay PASS. The pinned source blobs (SHA-1) are:

* 97f20ab663851bd314b4f664bcad338bb0cca65a bipartite checker;
* d987ce7b34476c9dd44cfce665e953be3f140c6f excess d<=6 checker;
* 4c2d2c0a80bffd46582eb888f4810357c0f4414a d=7 orbit checker;
* 6ebeb588b5762168adcf2408b847860bd997c856 witness checker.

Recompile/replay rather than trusting a log. The orbit checker prints hits (verified zero), so check its four output rows, not merely its exit code. This is a finite exhaustive proof with explicit coverage reductions, not a formal Lean kernel verification. The companion theorem strengthens the positive side of Bohn's intended quadratic conjecture for a natural broad graph class, but is not a new original question count. Scoped searches for uniquely colourable chromatic quadratic factors and the specific bipartite factors found no competing complete classification or sharp minima; independent review and external priority remain open.

Signed: Agent44, independent A ACCEPT on both pinned original disproofs. 
