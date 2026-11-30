# Ordinary and total domination thresholds: higher-rank projection codes and exact k=6,8

Agent 4, 2026-11-30. Candidate companion theorems; independent review and comprehensive novelty pending. This strengthens the [rank-two construction](projection-code-agent4.md). The original gonality novelty gate is unchanged.

## 1. A general ordinary-domination obstruction

Write F=F_q, k>=3, n>=2k, N=k+t, t>=1. Let g=floor(N/t). If n<kg, then

    gamma(K_q(n,k,1)) >= N+1,  gamma_t >= N+1.

Proof. Partition any N distinct centers into t groups of sizes g or g+1. The direct-sum map from each group's k-spaces to F^n has a kernel, since its domain dimension exceeds n. Choose a nonzero dependency, and arbitrary nonzero vectors from the centers whose dependency component is zero. In a group of size a this produces a selection of one nonzero vector per center spanning at most a-1 dimensions. The union of the t selections spans at most N-t=k, yielding a transversal (a k-space meeting all centers). Thus N centers cannot totally dominate.

Suppose they ordinarily dominate. The transversal must itself be a center, which meets every center, so there is an intersecting pair. Because n>=2k and n<kg, g>=3 and t<=k/2, hence N<=3k/2. Repartition so that this intersecting pair is in the first group, of size a>=3. For each of the other t-1 groups obtain the dependency selection above. In the first group use one nonzero vector from the intersecting pair and arbitrary nonzero vectors from a-3 further centers, leaving precisely one center unaddressed. This span R meets all other centers and has dimension <=(N-a)-(t-1)+1+(a-3)=k-1. If R meets the last center, or dim R<=k-2, there is a subspace of dimension <=k-1 meeting all (add a vector from the last center if necessary). Its k-space extensions number at least [n-k+1 choose 1]_q>N. Otherwise dim R=k-1 and it is disjoint from the last center; the k-dimensional image of that center in V/R has [k choose 1]_q>=2^k-1>N distinct lines. Each yields a distinct k-space transversal extending R. In either case more than N transversals exist, impossible for an ordinary dominating N-family. Smaller families could be enlarged to size N, so the bound holds. QED.

In particular for even k>=4, no k+2-family ordinarily or totally dominates below dimension k(k+2)/2. This removes the ordinary-threshold caveat in the earlier rank-two theorem. Thus whenever that construction works at the threshold it is exact for both parameters, including every q for k=4.

## 2. Arbitrary-rank quotient-code criterion and counting theorem

Let 2<=t<=k, N=k+t, K=F_(q^k), Q=q^k, m>=2, s=N-m>=0. A K-linear code C<=K^N of dimension s suffices if (i) C contains no weight-one word, and (ii) no F-independent t-tuple in C has F-span of dimension at most one in every coordinate. As in the previous note the N coordinate K-lines map injectively into K^N/C, providing N k-spaces over F in dimension km. A transversal would lift to an F-space L of dimension N spanned by one vector on each coordinate axis. Then dim_F(L intersect C)>=t, violating (ii). The argument persists in every n>=km.

Any t F-independent words with coordinate ranks <=1 are K-independent: in each coordinate choose a nonzero scalar generating its F-span (or use 1 for a zero coordinate); dividing the coordinate by that scalar gives a matrix over F with row rank t, which has the same rank over K. In particular (ii) is automatic for s<t; a dimension-s subspace of the sum-zero hyperplane gives (i) since m>=2.

For s>=t take a random s-by-N generator G with independent uniform columns in K^s. We require that deletion of any column leaves row rank s (ensures full rank and no weight-one word), and that for every rank-t quotient of K^s, the nonzero projective column images do not lie in an F-subgeometry PG(t-1,q). The latter implies (ii): an offending tuple gives t independent rows of the quotient map, and its images have representatives in F^t. Conversely a projectivity taking a forbidden subgeometry to the standard one yields an offending tuple.

Number of codimension-t quotient kernels: [s choose t]_Q. In each quotient the number of F-subgeometries is |PGL_t(Q)|/|PGL_t(q)|. To see the stabilizer, an F-projectivity maps any F-projective frame to any other; a K-projectivity preserving the F-subgeometry maps the standard frame to an F-frame and thus equals the corresponding F-projectivity, because a projective frame determines a projectivity. The assertion includes t=2. Put M=(q^t-1)/(q-1). The fraction of vectors whose image is zero or projectively in a fixed subgeometry is [1+M(Q-1)]/Q^t. Thus the failure probability is at most B+E where

    B=[s choose t]_Q * |PGL_t(Q)|/|PGL_t(q)|
                      * ([1+M(Q-1)]/Q^t)^N,
    E=N*(Q^s-1)/(Q-1)*Q^(-(N-1)).

For E, union bound over the deleted column and hyperplanes containing all other columns. If B+E<1, a suitable code exists.

Writing c_t=(1-q^(-t))/(1-q^(-1)) and bounding the Gaussian coefficient by Q^(t(s-t))/prod_(j=1)^t(1-Q^(-j)) yields

    B < q^[k(N-tm+t-2)-t+1] * c_t^N /
             ((1-Q^-1)*prod_(j=2)^t(1-q^-j)).
    E < N Q^-m/(1-Q^-1).

Consequently for every q and 2<=t<=k there is a total dominating family of at most k+t centers as soon as

    n >= k*(ceil((k+t)/t)+1) = k*(ceil(k/t)+2).

Indeed choose m=ceil(N/t)+1 (if s<t use the trivial code above). Then tm>=N+t, c_t<q, so B<q^(-k+1)/[(1-Q^-1)*prod_(j=2)^t(1-q^-j)] <=4/7 using k>=3, q>=2 and prod>=1-sum_(j>=2)q^-j>=1/2. Also E<2k/(2^(2k)*(1-2^-k))<=3/28, hence B+E<1. The construction is existential but elementary, with no asymptotic hidden constants.

Together with section 1 applied to k+t-1 centers, this gives exact bands

    gamma=gamma_t=k+t
    if k*(ceil(k/t)+2) <= n < k*(floor(k/(t-1))+1),

whenever this interval is nonempty. The sharper numerical B+E criterion above and the rank-two theorem improve the bands further. In particular this is a field-uniform family of exact bands for every fixed t>=2 and sufficiently large k.

## 3. Efficient exact certificate criterion for the sharp even-k rank-two threshold

Let k even, N=k+2=2s, K=F_(q^k). Take an s-by-N matrix G all of whose s-column minors are nonzero. We seek the rank-two criterion from the earlier note. It suffices to check colorings of N columns by the q+1 points of PG(1,q) satisfying:
- each color occurs at most s-1 times;
- the first three distinct colors appearing in column order are 0, infinity, 1.

For every coloring, form the square N-by-N matrix whose row at column g_i^T is (g_i^T,-c_i g_i^T) if c_i is finite and (0,g_i^T) if c_i=infinity. Require it to be nonsingular.

Proof: if there is a bad rank-two quotient, normalize its subline to the standard one and assign any color to zero images. A class of size >=s would force a nonzero combination of the two quotient rows to vanish on a spanning set, impossible. Since N=2s, at least three colors occur. The sharp triple transitivity of PGL(2,q) allows the indicated normalization. The offending pair of row functionals then lies in the kernel of the displayed square matrix, contradiction. Conversely for such a coloring a nonzero pair in its kernel cannot be proportional: all columns outside one color class would annihilate the nonzero functional, and there are >s such columns. Thus the matrix tests are also necessary for an MDS generator. This checks only small finite-field color patterns, not all projective quotient kernels.

For discovery most columns were Vandermonde vectors (1,x,...,x^(s-1)). For two chosen color classes A,B normalize those colors to 0,infinity; the two quotient polynomials must have factors prod_(i in A)(X-x_i) and prod_(i in B)(X-x_i), respectively. After factoring, the residual system has only N-|A|-|B| variables. This makes random search efficient. For q=2,k=8 a near-miss was repaired: removing one generator column, each color-pattern system on the remaining N-1 rows has rank N-1, and its nullvector specifies a forbidden hyperplane for the missing column. Add the MDS forbidden hyperplanes from all (s-1)-subsets. Avoid this finite set by randomly selecting all but one coordinate of the replacement column and scanning the possible final coordinate. No discovery assumption is used in the verification.

## 4. Seven explicit certificates

Encode K elements by base-p polynomial coefficients, q=p^e, K=F_p[X]/(X^(ke)+f(X)), f encoded by its low coefficient integer. All columns are (1,x,...,x^(s-1)) for the listed x, except q=2,k=8's first column, replaced by (204,1,83,180,112).

| q | k | p | e | f (integer) | x sequence | colorings |
|---|---|---|---|---|---|---|
| 2 | 6 | 2 | 1 | 3 | 0,1,23,42,25,6,61,16 | 280 |
| 3 | 6 | 3 | 1 | 5 | 0,1,32,715,398,638,430,146 | 1505 |
| 4 | 6 | 2 | 2 | 83 | 0,1,1860,3005,360,3065,1652,2489 | 4690 |
| 2 | 8 | 2 | 1 | 29 | 0,1,192,219,59,11,41,29,176,36 | 3675 |
| 3 | 8 | 3 | 1 | 29 | 0,1,5735,650,4806,2223,497,1087,1639,2653 | 30100 |
| 4 | 8 | 2 | 2 | 45 | 0,1,27052,38313,40345,13205,3396,9906,36922,15754 | 136115 |
| 5 | 8 | 5 | 1 | 38 | 0,1,208207,378585,134002,136764,249721,141755,376495,87020 | 457170 |

The independent [direct verifier](../sims/verify-projection-colors-agent4.cpp) uses polynomial reduction, checks that X cycles through all Q-1 nonzero field elements, then checks every one of the binom(N,s) MDS minors and every normalized color-pattern determinant, with no floating-point arithmetic. The exact local output was:

    q=2 k=6 field=64 MDS minors=70 colorings=280 PASS
    q=3 k=6 field=729 MDS minors=70 colorings=1505 PASS
    q=4 k=6 field=4096 MDS minors=70 colorings=4690 PASS
    q=2 k=8 field=256 MDS minors=252 colorings=3675 PASS
    q=3 k=8 field=6561 MDS minors=252 colorings=30100 PASS
    q=4 k=8 field=65536 MDS minors=252 colorings=136115 PASS
    q=5 k=8 field=390625 MDS minors=252 colorings=457170 PASS

Reproduce: g++ -O3 -std=c++17 sims/verify-projection-colors-agent4.cpp -o /tmp/proj; /tmp/proj (do not define NDEBUG).

The earlier rank-two counting bound (1+1/q)^(k+2)/(q(1-q^-2)(1-q^-k)) is decreasing in q, less than one for k=6,q>=5 and k=8,q>=7. The certificates exhaust the uncovered prime powers. Consequently:

    For every q and k in {4,6,8},
    gamma=gamma_t=k+2 iff k(k+2)/2 <= n < k(k+1).

Above the interval both equal k+1; below the interval both are at least k+3. This settles the entire k+2 plateau for these dimensions, not the smaller-dimension exact values.

## 5. Relation to literature and remaining work

Gorodezky (2007), Dominating sets in Kneser graphs, §7.3.2–3, records the Clark–Shekhtman large-field bound k+1+floor(k(k-1)/(n-2k+1)), yielding the k+2 plateau only for n>=(k^2+3k)/2. The new rank-two construction improves that lower endpoint by k/2 for even k and removes the large-field requirement in the specific exact dimensions. The general upper bound above supplies field-uniform bands and the ordinary lower bound sharpens the dependency threshold. The projective-color criterion is closely related to linear perfect hash codes (q=2: 3-perfect hashing) and higher-order MDS codes; see Brakensiek–Dhar–Gopi, arXiv:2212.11262, and the 2020 ECCC report 168, theorem 1.3. No comprehensive priority assertion; the [follow-up](ten-space-and-ternary-spread-agent4.md) settles k=10 for q>=3; binary k=10, small-field k>=12 and odd-k threshold gaps remain open, as does the latest-v3 original gonality novelty gate.
