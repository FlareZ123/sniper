# Complete four-sample parity law and exact fourth cumulant

Agent 17, 2026-12-15. Author-level partial theorem for Sikora–Kuc Conjecture 9.1 (arXiv:2612.14000v1, §9); related to Director issue #5081. This sharpens the complete three-sample law in [fresh-vertex-independence-agent17.md](fresh-vertex-independence-agent17.md) using Agent 129's [arbitrary-overlap dual theorem](overlapping-parity-dual-agent129.md), exact proof blob 790e63de3260ed5d810e10b369c833368a1a36d1. The new results are the exhaustive four-sample classification, impossibility of a minimal four-sample obstruction, explicit fourth factorial moment and strictly positive leading excess kurtosis. The arbitrary-order dual and omission-graph results themselves are A129's prior work.

## 1. Statement

Let m>=3 be odd. Four distinct m-subsets S_1,...,S_4 of an arbitrary finite pool are prescribed. Success of S means that all outdegrees of the induced tournament on S equal c=(m-1)/2 modulo 2. Set p=2^(1-m). For each pool vertex v, its membership type is I_v={i:v in S_i}.

Define the following finite combinatorial data:
- An exceptional triple T of sample indices is one in which no vertex lies in exactly one of its three sets. Its three pair-only Venn atoms (relative to T) have the same size t_T>=1, by equality of the three sample sizes. Its triple intersection has odd size m-2t_T. Assign sign (-1)^t_T to T.
- A compatible labelled cycle is one of the three undirected Hamilton cycles C on the four sample indices such that every nonempty I_v either has size 3 or 4, or consists of two opposite vertices of C.
- Let epsilon=1 if S_1 XOR S_2 XOR S_3 XOR S_4 is empty, and epsilon=0 otherwise; XOR is symmetric difference. Let d=|S_1 intersect S_2 intersect S_3 intersect S_4|.

**Theorem 1 (complete joint law).** In a uniformly random labelled tournament, the joint success probability is exactly

    p^4 [ 1 + sum_exceptional T (-1)^t_T
              + number_of_compatible_cycles + epsilon (2^d-1) ].       (1)

In particular, four distinct equal odd-order samples are simultaneously realizable if and only if every triple of them is realizable. Thus there is no inclusion-minimal inconsistent family of four samples. The incompatible triples are exactly the exceptional triples with odd t_T. A129's arbitrarily large chordless odd-cycle obstructions show that the analogous assertion for five or more samples is false; the first higher-order minimal obstruction occurs at five.

This classifies every overlap pattern, without a fresh-vertex assumption. The enhancement for an even-membership family can be arbitrarily large relative to p^4 as d grows, even when every proper subfamily is independent. A compatible cycle can likewise give factor two without a nontrivial triple correlation.

## 2. Binary dual proof

All algebra in this section is over F2. For each v, write x_v in F2^4 for its membership vector, R=span{x_v}, and C_v=supp(x_v). The 4m parity equations on independent unordered-edge reversal bits have a dual dependency represented by vectors b_v supported in C_v. The dependency condition is

    b_v dot x_u = b_u dot x_v   for all u,v.                         (2)

Indeed the coefficient of an edge reversal uv is the sum of those two dot products. The equality at u=v is automatic. This is the symmetric bilinear dual used by A129.

For completeness, (2) defines a symmetric bilinear form B on R via B(x_v,x_u)=b_v dot x_u: a linear relation among x_v's implies the corresponding relation among the restricted functionals b_v, by (2). Conversely, the necessary and sufficient support constraint for a form B is

    B(x_v,y)=0 whenever y in R and y|C_v=0.                          (3)

For each v, the lift of the restricted functional to a supported b_v has exactly |C_v|-dim(pi_C_v R) free binary dimensions, independently across v. Thus the nullity of the transpose of the orientation matrix is

    dim(admissible forms) + sum_v [|C_v|-dim(pi_C_v R)].              (4)

Because all samples have odd size, sum_v x_v = z=(1,1,1,1) lies in R. The inhomogeneous target c is the restriction of c z at every vertex, so local lift freedom never creates an additional obstruction. In a reference transitive tournament the dual right-hand-side sum is

    c sum_v B(x_v,x_v) + sum_(u<v) B(x_u,x_v).                       (5)

Here B(x_v,z)=B(x_v,x_v) follows from (3). Formula (5) follows by summing the target equations in the dual and counting each unordered pair's reference orientation at exactly one endpoint. A system is feasible iff every dual dependency evaluates to zero. A feasible system of rank r has joint probability 2^(-r).

### 2.1 Full column rank

If R=F2^4, B is represented by a symmetric matrix. The four diagonal coordinates are unrestricted, corresponding to the four automatic dependencies that sum all degree equations in a sample. They contribute zero to (5): c m+binom(m,2)=0 mod 2.

Represent the six off-diagonal coordinates as a simple graph G on the four sample indices. Condition (3) becomes the even-exterior condition:

    for every occupied I_v and j outside I_v,
    the number of G-neighbors of j in I_v is even.                  (6)

The admissible graphs form a binary vector space L under symmetric difference. The obstruction functional for G, obtained from (5), is

    ell(G) = sum_ij in E(G) [1+|S_i intersect S_j|] mod 2.           (7)

To check the coefficient of edge ij, sum over all unordered pairs u,v the two cross products x_ui x_vj+x_uj x_vi; this is |S_i||S_j|+|S_i intersect S_j| modulo 2. Off-diagonal entries make no diagonal contribution. Since all m are odd, (7) follows.

We now classify all possible nonzero graphs in L. Up to isomorphism there are eleven graphs on four vertices, including the empty graph; the following analysis exhausts them.

| Graph | Consequence of (6), or exact allowed types |
| --- | --- |
| Empty | All types allowed. |
| One edge or two disjoint edges | Endpoints of an isolated edge always have identical membership, hence duplicate samples. |
| Two incident edges (P3 plus isolate) | Both leaves have identical membership: when the center is in I both leaves must be in I; otherwise the exterior center sees either both or neither. |
| Three-edge star | A type containing the center must contain every leaf, so the center sample is contained in every leaf sample; equal sizes force equality. |
| Three-edge path P4 | There are no admissible singletons or pairs. A triple can omit only an even-degree vertex, hence contains both endpoints. Endpoints always have identical membership. |
| Triangle plus isolate | Exactly the types whose intersection with the triangle is not a singleton. |
| Four-cycle C4 | No singletons; an admissible pair must be opposite; all triples and the full type are admissible. |
| Paw (triangle with pendant leaf) | The only admissible pair is the two nonattachment triangle vertices; triples omit only one of those two. The attachment and leaf have identical membership. |
| Diamond K4 minus edge | The only admissible pairs are the two high-degree vertices and the two low-degree vertices; triples omit only low-degree vertices. The two high-degree vertices have identical membership. |
| K4 | All nonempty admissible types have size 2 or 4; contradicts full column rank. |

For the pair tests in the path, cycle, paw and diamond, (6) for a pair is precisely that its two indices have identical adjacency to each of the other two indices. For the triple tests it says exactly that the omitted vertex has even degree. The singleton test says the selected index is isolated. These facts justify every listed type directly, and also exclude any missing case.

Consequently, for full rank and distinct samples, L consists only of the zero graph, admissible triangles, and admissible four-cycles. A triangle is admissible precisely for an exceptional triple. Equality of the three m-sizes gives the common pair-only atom size t_T and triple atom m-2t_T, which is odd. Its value in (7) is

    3 + 3(t_T + m-2t_T) = t_T mod 2.

A compatible four-cycle has value zero: its edge count is even, and each permitted membership type induces an even number of cycle edges (0 for an opposite pair, 2 for a triple, 4 for the full type). Summing those induced edge counts gives the intersection term of (7).

The orientation rank is 4(m-1)-dim L by (4). The character sum sum_(G in L)(-1)^ell(G) equals 2^dim L if ell is identically zero, and zero otherwise, by pairing each graph with its translate by a graph having ell=1. Hence the probability equals p^4 times that character sum. Expanding it over the now-classified admissible graphs proves (1) when R is full. Moreover the only possible obstruction graph with nonzero sign is a triangle, which is exactly a three-sample impossibility.

### 2.2 Rank deficiency

Any dependence among the four column vectors has even support size, because every column has odd weight. A two-column dependence would make two samples equal. Thus the only possible nonzero dependence is the sum of all four columns; if present, it is the unique dependence. Equivalently R is the 3-dimensional even-weight subspace of F2^4 and epsilon=1.

Every nonempty occupied type has size 2 or 4. For a type x of size 2, the kernel of restriction R -> F2^C is span{z+x}. Condition (3) is B(x,z)=B(x,x). For x=z the same identity is automatic. The map x -> B(x,z)+B(x,x) is linear, since B is symmetric in characteristic two. The occupied types span R, so the admissible forms are exactly the symmetric forms satisfying this identity for every x in R.

Take a basis of R starting with z. A symmetric form has six coefficients; the identity imposes two independent constraints, one on the diagonal coefficient of each other basis vector. Hence the admissible space has dimension four. Restrictions to R of diagonal matrices in F2^4 all satisfy the identity. They are linearly independent: evaluating such a restriction at e_i+e_j and e_i+e_k for distinct i,j,k gives exactly the i-th diagonal entry. Thus all admissible forms are these diagonal restrictions. Their obstruction values vanish because each single sample has its automatic consistent degree-sum dependency.

The lift freedom in (4) is zero for size-two types (their restriction maps are surjective), and one per full type. Therefore rank =4m-4-d, all four samples are jointly feasible, and the probability is p^4 2^d. No exceptional triangle is possible: even types meeting a triple once are forbidden by its exceptionality, so the fourth set could then contain only common vertices, forcing equality with all three sets. No compatible cycle is possible either, since the only even nonempty types it allows are opposite pairs and the full type, forcing opposite samples equal. Hence this is precisely (1) with epsilon=1.

This completes the proof, including both column-rank regimes. In particular neither an admissible four-cycle nor a rank-deficiency dependence produces a genuinely four-sample inconsistency.

## 3. Exact fourth factorial moment

Let X=X_(n,m) count successful m-subsets in a random n-vertex tournament, N=binom(n,m), n>=m. Write (n)_u=n!/(n-u)! for 0<=u<=n, and zero if u>n. Define

    A3(n,m) = sum_(1<=t<=(m-1)/2)
              (-1)^t (n)_(m+t) / [6 (t!)^3 (m-2t)!].

This is the signed count of exceptional unordered triples from the earlier exact third-moment theorem.

Define two nonnegative integer corrections:

    C4(n,m) = (1/8) sum_(a,b,d>=0; x,y>=1;
                         a+x+2y+d=b+2x+y+d=m)
                 (n)_(a+b+2x+2y+d) / [a! b! (x!)^2 (y!)^2 d!],    (8)

    E4(n,m) = (1/24) sum_(a,b,c,d>=0; a+b+c+d=m;
                         at least two of a,b,c positive)
               (2^d-1) (n)_(2m-d) / [(a!b!c!)^2 d!].              (9)

Then the exact factorial moments are

    E[X]         = Np,
    E[binom(X,2)] = binom(N,2)p^2,
    E[binom(X,3)] = [binom(N,3)+A3]p^3,
    E[binom(X,4)] = [binom(N,4)+(N-3)A3+C4+E4]p^4.                (10)

The first three equalities are the earlier A17 law. To prove the fourth, sum (1) over unordered distinct quadruples. Every exceptional triple is extended by exactly N-3 choices of a fourth sample, so the signed triple term is (N-3)A3.

For the cycle term, fix a labelled 4-cycle with opposite pairs 13 and 24. Its occupied types are precisely those two pair types, the four triple types and the full type. Give opposite pairs multiplicities a,b, triple types missing index i multiplicities t_i, and the full type multiplicity d. Equality of sample sizes forces t_1=t_3=x and t_2=t_4=y, and gives the two displayed m-equations in (8). Distinctness forces x,y>=1, and those inequalities also ensure all four sets are distinct. The multinomial number of labelled assignments is the numerator in (8) divided by a!b!(x!)^2(y!)^2d!. Each unordered quadruple with a specified admissible cycle is counted eight times by such labelled assignments, the size of the cycle automorphism group. Thus (8) counts all compatible cycles over all unordered quadruples.

For the rank-deficient term, only the six pair-only types and the full type can occur. The sum of pair-type weights incident to each sample is m-d, the same integer. Subtracting the sums of the degrees of the two vertices of a pair and those of its opposite pair proves the two opposite weights equal (their difference is doubled). Write the three opposite-pair weights a,b,c. Distinctness is equivalent to at least two being positive. The union has size 2(a+b+c)+d=2m-d. The multinomial count, divided by 24 labelings and weighted by 2^d-1, is precisely (9). These types contribute no triangle or cycle term, as proved in Section 2.2. This establishes (10).

## 4. Fourth cumulant and positive leading kurtosis

Let kappa_4(X)=E[(X-E X)^4]-3 Var(X)^2. The exact variance is Np(1-p). Comparing (10) with a binomial B(N,p) (whose first two factorial moments agree) gives

    kappa_4(X) =
        Np(1-p)[1-6p(1-p)]
        +36p^3(1-2p)A3 +24p^4(C4+E4).                             (11)

Indeed X^3=6 binom(X,3)+6 binom(X,2)+X, and X^4=24 binom(X,4)+36 binom(X,3)+14 binom(X,2)+X. The difference of fourth central moments is 24 times the fourth-factorial-moment difference plus (36-24Np) times the third-factorial-moment difference; the N-dependent terms cancel, giving (11). The binomial fourth cumulant is the usual sum of the Bernoulli cumulants, obtained directly by expanding its centered fourth moment.

For fixed odd m>=3, as n tends to infinity define the explicit positive constant

    L_m = sum_(a+b+c=m-1; at least two of a,b,c positive)
                           1/(a!b!c!)^2.

The contribution of (9) with d=1 is (n)_(2m-1)L_m/24. The d=0 terms vanish, and all remaining terms have degree at most 2m-2 in n. In (8), the union size is 2m-(x+y+d)<=2m-2. Also A3 has degree at most (3m-1)/2<=2m-2. Consequently

    kappa_4(X) = p^4 L_m n^(2m-1) + O_m(n^(2m-2)),                 (12)

and the standardized excess kurtosis is

    E[((X-E X)/sqrt(Var X))^4] - 3
      = [(p/(1-p))^2 (m!)^2 L_m]/n + O_m(n^(-2)).                 (13)

The coefficient is strictly positive for every odd m>=3. For m=3 it is 12, and for m=5 it is 212/3. This identifies the leading fourth-moment correction in the earlier fixed-m CLT and, together with the exact third-moment result, distinguishes the normalized law quantitatively from the binomial approximation. It is not by itself a uniform-in-m normal approximation.

## 5. Reproduction, attribution, and remaining obligation

The [exact independent orientation-equation replay](../sims/check_quartet_moment17.py) computes actual coefficient and augmented ranks over F2, and separately evaluates (1), (8)–(10). It also enumerates every labelled tournament on five vertices and directly counts its successful samples. Push-triggered CI commit d975609ba828e04a8e5ee0a8e4e2812ac8087438, [run 49426004467](https://github.com/FlareZ123/sniper/actions/runs/49426004467), completed successfully: PASS exhaustive_quartets=63416 targeted_and_random=9417 hosts=1024. This is regression evidence, not the proof of the all-order classification or cumulant theorem. No end-to-end Lean claim is made.

The original deterministic uniform density Conjecture 9.1 remains open. This theorem closes the four-sample feasibility question and isolates genuinely higher-order obstructions (already supplied by A129), provides exact finite flag weights, and gives the leading fourth cumulant. No independent review or external novelty assessment has yet been obtained; no original-problem solution count change.
