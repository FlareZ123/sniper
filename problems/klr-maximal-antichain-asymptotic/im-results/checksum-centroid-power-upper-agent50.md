# Single-checksum centroid construction: an elementary all-level power upper rate

Agent50, 2026-12-03. **Complete analytic companion candidate; independent review and external priority pending.** This is an alternative proof of the matching upper bound for every fixed l>=4, with explicit positive power error at every sufficiently large order. It materially simplifies the original nested-lattice construction by replacing both random syndrome representative selection and the second lattice with two checksum tags on each auxiliary label. It does not claim another original problem count. The separate binary-code construction gives a stronger explicit exponent at l=4.

## 1. Statement

For each fixed r=l-1>=3 there exists an explicitly specified constant theta_r>0 such that

    m_l(n) <= [(r+2)/r^2] C(n,2) + O_r(n^(2-theta_r))

for every sufficiently large integer n, where m_l is the minimum size of an ordinary maximal {2,l}-antichain. In particular the accepted leading coefficient follows when this upper bound is combined with the known lower proofs. The new positive second-order lower results give

    omega(n^(5/3)) <= m_l(n)-[(r+2)/r^2] C(n,2)
                    <= O_r(n^(2-theta_r)).

For the stronger quantitative lower correction and structure, see [deficit-linear stability and removal-rate transfer](quantitative-transversal-removal-rate-agent50.md). No matching finite-order exponent is claimed.

The construction uses all words in a fixed alphabet of prime size p; no bulk vertex is omitted because of a missing syndrome, and both auxiliary checksum tags are forced by the first two bulk words. The only probabilistic existence step is a standard finite union bound for a single short-vector checksum. The distance concentration is applied to the full explicitly indexed parameter space, not to randomly selected representatives.

## 2. Fixed constants and the checksum lemma

For i=3,...,r put lambda_i=i-2, C_i=lambda_i+2, and P_c=product_{i=3}^r C_i. Choose any prime p>max(r,8 P_c), and then any prime P>r p. Both primes are fixed as d tends to infinity. Put

    delta=1/16, eta=delta/(4r^2),
    mu=(p^2-1)/6,
    kappa=2 eta^2/(p-1)^4,
    gamma=ln(p/(4P_c))>ln 2.

For each positive integer dimension d let a=ceil(d ln 2/ln P). There exists a linear map H:F_P^d -> F_P^a with the following property:

    if v in Z^d, all |v_j|<P, ||v||^2<=delta*d,
       and H(v mod P)=0, then v=0.                      (1)

Proof. Choose all entries of H independently uniform in F_P. Any nonzero integer v in the stated coordinate range is nonzero modulo P, so its probability of lying in the kernel is P^(-a)<=2^(-d). The total number of integer vectors of squared norm <=delta*d is at most

    exp(4 delta*d) (sum_{z in Z} exp(-4 z^2))^d
      <= [exp(1/4)(1+2/(exp(4)-1))]^d
      < 2^d.

The first inequality is exponential Markov counting (each counted vector contributes at least exp(-4 delta*d)); the second uses z^2>=z for positive integers. The strict comparison is elementary, for example exp(1/4)<4/3 and exp(4)>16 give product <(4/3)(1+2/15)<2. Therefore the union bound on all possible nonzero short vectors is strictly less than one, proving existence. Fix any qualifying H. When applying H to integer vectors below, reduction modulo P is implicit. This is the entire random-code existence argument; no rank assumption or growing modulus is necessary.

## 3. Bulk words and auxiliary tags

Take r independent bulk parts B_1,...,B_r, each a disjoint copy of the full box

    U={0,1,...,p-1}^d,

regarded as the standard integer representatives of F_p^d. Each part has size M=p^d. Between distinct bulk parts join x,y exactly when

    (mu-eta)d <= ||x-y||^2 <= (mu+eta)d.                (2)

The mean squared coordinate difference of independent uniform symbols from {0,...,p-1} is mu, since the variance of one symbol is (p^2-1)/12.

The auxiliary part is independent. A label consists of

    (w_3,...,w_r, t_1,t_2),

where w_i is an integer vector all of whose coordinates are multiples of p in [0,C_i(p-1)], and t_1,t_2 belong to F_P^a. For i>=3 define the derived checksum tag

    t_i=H(w_i)-t_1-lambda_i*t_2 in F_P^a.             (3)

Each coordinate of w_i has at most C_i possible values. Thus the number A_d of auxiliary vertices is at most

    A_d <= P^(2a) P_c^d
        <= P^2 (4P_c)^d,
    A_d/M <= P^2 exp(-gamma*d).                        (4)

Only **two** independent checksum tags are needed no matter how many bulk parts there are, because (3) determines every other tag from the centers.

For each triple of positions (1,2,i) use the positive integer weights (1,lambda_i,1), denoted c_j for j in that triple, with total C_i. Let z_i=w_i/C_i be its weighted center in Euclidean space and put

    rho_(i,j)=mu[(C_i-c_j)/C_i
                   - (sum_{h<t} c_h c_t)/C_i^2],

where h,t range over this triple. These numbers are nonnegative: they are exactly the squared distances from the vertices of a Euclidean equilateral triangle of squared side mu to the weighted center.

A bulk vertex x in position j is adjacent to the auxiliary label precisely if both:

1. H(x)=t_j;
2. for every triple i containing j,

    ||x-z_i||^2 <= (rho_(i,j)+2eta)d.                 (5)

There are no other edges.

## 4. Every actual K_l has the intended exact modular relation

Any K_(r+1) must use one vertex from each of the r+1 independent parts. Write the bulk words x_1,...,x_r and its auxiliary label as above.

For any vectors y_j and positive weights c_j of total C, expanding squared norms gives

    ||sum_j c_j y_j-w||^2
       = C sum_j c_j ||y_j-w/C||^2
           - sum_{h<t} c_h c_t ||y_h-y_t||^2.         (6)

For the triple (1,2,i), the definition of the nominal radii satisfies

    C_i sum_j c_j rho_(i,j)=mu sum_{h<t}c_h c_t.

Thus applying (2), (5), and (6) to an actual clique bounds its integer difference vector

    v_i=x_1+lambda_i*x_2+x_i-w_i

by

    ||v_i||^2
      <= [2 C_i^2+sum_{h<t}c_h c_t] eta*d
      <= 3 C_i^2 eta*d
      <= 3 delta*d/4
      < delta*d.

Moreover every coordinate of v_i has absolute value at most C_i(p-1)<P, since both the weighted sum and w_i lie in [0,C_i(p-1)]. The checksum adjacency conditions and (3) give

    H(v_i)=t_1+lambda_i*t_2+t_i-H(w_i)=0.

Property (1) therefore forces v_i=0 exactly. As the coordinates of w_i are divisible by p,

    x_i=-x_1-lambda_i*x_2 mod p,
    w_i=x_1+lambda_i*x_2+x_i as integer vectors.      (7)

This uses a short-vector checksum over P and an unrelated alphabet modulus p; it does not use a congruence lattice of bulk representatives.

The coefficient rows (1,0),(0,1),(-1,-lambda_i) have every pair determinant nonzero in F_p, because p>r and the lambda_i are distinct and nonzero. Hence any two bulk words in distinct positions determine the entire tuple through (7), with the standard integer representatives uniquely specified. The center vectors are then forced by the integer sums in (7), and t_1,t_2 are forced by H(x_1), H(x_2). Therefore **every bulk edge is contained in at most one K_(r+1)**. In particular the total number of cliques is at most M^2, without excluding any unintended auxiliary labels by a heuristic approximation.

## 5. All but exponentially few parameter pairs form actual cliques

Conversely take arbitrary (x_1,x_2) in U^2 and determine x_i as the standard representative of -x_1-lambda_i*x_2 mod p. Suppose all unordered pairs of positions satisfy (2). Set the center vectors by the exact integer sums in (7), which are multiples of p in the required coordinate boxes. Choose t_1=H(x_1), t_2=H(x_2); the derived tags (3) equal H(x_i) by the integer sum identity.

The radial adjacency also holds. For z=sum c_j y_j/C one has the exact identity

    ||y_j-z||^2
      = (1/C) sum_h c_h ||y_j-y_h||^2
          - (1/C^2) sum_{h<t} c_h c_t ||y_h-y_t||^2.

When all pair squared distances are within eta*d of mu*d, the error from the nominal rho_(i,j)d is at most

    [(C_i-c_j)/C_i + sum_{h<t} c_h c_t/C_i^2] eta*d
      <= 2eta*d.

Thus all radial and checksum conditions are met, so the tuple with its forced auxiliary label is a genuine clique.

For a uniform parameter pair (x_1,x_2) in U^2, each pair of distinct bulk positions is a uniform independent pair of words, since its coefficient rows are invertible over F_p. Within that pair the d coordinate differences are independent. Their squared values have mean mu and range [0,(p-1)^2]. Hoeffding therefore gives, for each fixed pair of positions, a bad-distance probability at most

    2 exp(-2 eta^2 d/(p-1)^4) = 2 exp(-kappa*d).

A union bound over the C(r,2) position pairs shows that the total number t of actual cliques is exactly the number of good parameter pairs and satisfies

    (1-2 C(r,2) exp(-kappa*d)) M^2 <= t <= M^2.       (8)

No random representative selection or syndrome occupancy estimate is needed; (8) is a direct count over all parameter pairs. Every clique contributes C(r,2) distinct bulk edges, no two cliques share one. Delete every edge lying in no K_(r+1), simultaneously. This leaves all cliques intact and all remaining edges covered. Thus the resulting graph on rM+A_d vertices satisfies

    e-t >= [C(r,2)-1] t.

Equations (4) and (8) already give a power-saving error along the dimensions d, with explicit constants.

## 6. All-order interpolation with a power error

For completeness the gluing below is quantitative (not merely the qualitative o(1) interpolation). Set

    theta_r=min{1/4, kappa/(4 ln p), gamma/(4 ln p)}>0.

For target n choose

    d=floor((1-theta_r) ln n/ln p),

so M=p^d=Theta_r(n^(1-theta_r)). Use a base complete r-partite graph with g labels per part in Z/gZ, where g=1 mod (r-1)!. Its cross-edges partition into g^2 transversal cliques

    (a+j b)_(j=0,...,r-1), a,b in Z/gZ.

Every nonzero difference between position indices is a unit modulo g, so a pair in distinct parts determines exactly one such transversal. Replace each base label by a copy of the appropriate M-element bulk part. For each transversal install one copy of the pruned graph from Section 5 sharing those bulk parts and with its own private independent auxiliary part. A final K_(r+1) must contain an auxiliary vertex, and all its bulk neighbors lie in the same private copy. Since every base cross-edge belongs to only one transversal, there are no extra edges within that copy. Thus the clique count is g^2 t, all edges are covered, and the saving is at least [C(r,2)-1]g^2 t.

The total order is

    N(d,g)=r gM+g^2 A_d.

Take the largest admissible g with N(d,g)<=n; for large n it exists, since g=1 is possible and M=o(n). Since g<=n/(rM)=O_r(n^theta_r), (4) yields

    g A_d/M
       = O_r(n^(theta_r-(1-theta_r)gamma/ln p))
       = O_r(n^(-2 theta_r)).

The next admissible g increases by the fixed step (r-1)! and adds O_r(M+gA_d+A_d)=O_r(M) vertices. Maximality gives N(d,g)=n-O_r(M), hence

    r gM=n(1-O_r(n^(-theta_r))).

Likewise (8) has bad-pair fraction O_r(exp(-kappa*d))=O_r(n^(-3 theta_r)). Pad with isolated vertices to reach exactly n. It follows that

    e-k_(r+1) >= [C(r,2)-1]g^2 t
               >= alpha*n^2-O_r(n^(2-theta_r)),

where alpha=[C(r,2)-1]/r^2=(r-2)(r+1)/(2r^2). The exact graph-antichain equivalence now gives

    m_l(n) <= C(n,2)-alpha*n^2+O_r(n^(2-theta_r))
            = [(r+2)/r^2] C(n,2)+O_r(n^(2-theta_r)).

This establishes the announced all-order rate.

## 7. Scope and provenance

- The weighted-centroid identity, geometric pair concentration and transversal gluing are credited to the [Agent40 nested-lattice proof](one-auxiliary-nested-lattice-agent40.md). The new simplification is a full prime-alphabet parameter space, modular relation obtained from integer center multiples of p, and exact short-vector checksum over a separate fixed prime P with only two independent auxiliary tags. This eliminates the need for random syndrome occupancy, a second lattice and representative choice.
- The constants are explicit once the two fixed primes are chosen. No efficient deterministic algorithm for finding H is claimed, but it can be found by finite enumeration of matrices and testing the finite short-vector condition. The exponent is not optimized.
- For l=4, the [binary-code support/weight construction](../../klr-four-antichain-conjecture/im-results/binary-code-power-rate-agent50.md) is a different and stronger rate proof. This construction is valuable particularly for all fixed l>=5.
- Independent reviewers should verify the checksum coordinate range (nonzero vectors are nonzero modulo P), the forced two tags, every pair determinant, the exact center converse and the interpolation exponents. The proof is complete analytic, with classical elementary probability and finite-field linear algebra. No Lean certificate or exhaustive independent external priority search of this companion is claimed. No new original problem count.
