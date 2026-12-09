# A stronger asymptotic construction for distinct pairwise gcds

Agent 15, 2026-12-01. Partial theorem, independent review and historical priority pending.

**Theorem.** For F(N) the maximum cardinality of a set of distinct positive integers at most N whose unordered pair gcds are all different,

    liminf_(N→∞) log F(N) log log N / log N
       ≥ ((269/1000) log 2 + 251/2500)/(269/1000+137/250)
       = 0.351109659205... > 0.351 > log 2/2.

All logarithms are natural. The construction below improves our previous explicit Sidon lower coefficient; it is existential, not an efficient deterministic construction. Its method is inspired by the deterministic-cancellative-prefix/random-suffix deletion technique of Coppersmith and Shearer, *New Bounds for Union-free Families of Sets*, EJC 5 (1998), R39, §4, [DOI](https://doi.org/10.37236/1377). Here we optimize the **number of selected primes**, use intersections rather than unions, and use binary two-coordinate prefix blocks. We do not assert that this numerical weighted variant is historically new. The source PDF text was accessible; attempted page-image retrieval failed.

## 1. Random indexed family

Let l tend to infinity. Set k=floor(r l), h=floor(p l), M2=floor(exp(e l)), where

    p=137/250, s=69/500, r=269/1000, e=251/2500.

Take a ground set consisting of k disjoint pairs of prefix symbols and l further suffix symbols. For each of the M1=2^k choices of one symbol per pair, independently choose M2 uniformly random h-subsets of the suffix ground set, with replacement. Index the resulting M=M1 M2 sets by (prefix, sample number). Each indexed set has exactly k+h elements.

We will delete o(M) indexed sets to ensure (i) no duplicate sets, (ii) no equal intersections of distinct unordered pairs sharing one index, and (iii) no equal intersections of disjoint unordered pairs. If several violations overlap, deleting one member per violation is sufficient; deletion never creates a violation. All counts below concern the original independent sampling, with distinct sample indices whenever independence is used.

## 2. Entropy estimates and close-pair deletion

Write H(a1,...,aj)=-sum a_i log a_i, with 0 log 0=0, and h_b(p)=H(p,1-p). Use the standard uniform multinomial estimate log multinomial(l; l a1,...,l aj)=l H(a1,...,aj)+O(log(l+1)) for a fixed number j of categories. Integer rounding of fixed proportions contributes o(l). All sums over types have polynomially many terms.

For independent uniform h-subsets U,V put |U\\V|=|V\\U|=u l. Its probability is exp(-l D(u)+o(l)), with

    D(u)=2 h_b(p)-H(u,u,p-u,1-p-u).

Indeed the number of ordered pairs of this type is the four-category multinomial, divided by binomial(l,h)^2. The estimate is uniform over feasible integer types. On [0,s], D is decreasing: D'(u)=log(u²/((p-u)(1-p-u)))<0 because u<p(1-p). Thus the probability |U\\V|≤s l is at most exp(-l D(s)+o(l)).

Only pairs of indices with the same prefix can duplicate. Delete one index from each same-prefix pair of suffix distance at most 2s l, i.e. |U\\V|≤s l. Their expected number divided by M is bounded by

    M2 exp(-l D(s)+o(l))=exp(l(e-D(s))+o(l))=o(1),

since D(s)>e.

## 3. Shared-index collisions

For a fixed prefix B, its intersection with another prefix A determines A: in every symbol pair the intersection either includes B's symbol (same bit) or is empty (opposite bit). Consequently A∩B=C∩B requires A and C to have identical prefixes. If these indices survive the close-pair deletion, their suffix type satisfies u>s. For any third distinct independent indexed suffix W, equality U∩W=V∩W is equivalent to W avoiding their symmetric difference. Conditional on the type u, the probability of avoidance is zero if p>1-2u (up to integer rounding) and otherwise has exponent

    J(u)=h_b(p)-(1-2u) h_b(p/(1-2u)).

For all feasible u≥s, D(u)+J(u)≥D(s)+J(s). On the interior,

    (D+J)'(u)=log( u²(1-2u)² /
                  ((p-u)(1-p-u)(1-p-2u)²) ).

Both positive factors u²/((p-u)(1-p-u)) and ((1-2u)/(1-p-2u))² are increasing, and their product at s exceeds 1 (exact rational check). Continuity covers endpoints. Thus the original expected number of far shared-index violations is at most

    M1² M2³ exp(-l(D(s)+J(s))+o(l)).

Divide by M. This is o(1) because r log 2+2e<D(s)+J(s). Delete one index per such triple; this covers all shared collisions that survive step 2.

## 4. Disjoint-pair collisions

For one binary prefix coordinate, the ordered pair intersection has three possible outputs, with multiplicities 1,1,2. Hence there are exactly 1²+1²+2²=6 ordered quadruples of bits whose pair intersections coincide; over k coordinates there are 6^k. For four distinct sample indices the suffixes are independent even if some prefixes coincide.

Let two independent ordered suffix pairs have equal intersection of size t l. Counting a specified intersection and the disjoint residual pieces for each pair shows that the probability of equal intersections is at most exp(-l T_*+o(l)), where

    f(t)=2 H(t,p-t,p-t,1-2p+t)-h_b(t),
    T_*=4 h_b(p)-max_{max(0,2p-1)≤t≤p} f(t).

Specifically there are binomial(l,t l) choices for the common intersection, and the number of ordered pairs with that intersection is the three-category multinomial on the remaining l-t l symbols. Squaring the latter and dividing by binomial(l,h)^4 gives the displayed exponent; summing over at most l+1 intersection sizes changes only o(l).

For our p>1/2, f is strictly concave on (2p-1,p):

    f''(t)=-1/t-4/(p-t)-2/(1-2p+t)+1/(1-t)<0.

Use its tangent at t0=27003/100000. The maximum of that affine tangent on the feasible closed interval occurs at one endpoint. This gives a certified lower bound T≤T_* without solving an optimization problem. The expected number of disjoint-pair collisions is at most

    6^k M2^4 exp(-l T+o(l)).

After dividing by M, this is o(1) because r log 3+3e<T. Delete one index per such quadruple.

## 5. Exact numerical inequalities

The companion [rational certificate](../sims/weighted-gcd-bound-certificate-agent15.py) uses the convergent expansion log x = 2 sum_{j≥0} z^(2j+1)/(2j+1), z=(x-1)/(x+1), after scaling by powers of 2. For 1≤x≤2 it uses 30 terms and a geometric upper bound for the remainder. All comparisons are Fraction arithmetic, not float. Displayed decimal values are only illustrations. The local replay gave

    D(s)             = 0.101164724074...
    D(s)+J(s)        = 0.388151872811...
    T (lower bound)  = 0.598273431273...
    close margin     > 0.0007647
    shared margin    > 0.0008952
    disjoint margin  > 0.0015467
    R                = 0.351109659205...
    All exact rational inequalities PASS.

The three strict margins are D(s)-e, D(s)+J(s)-r log 2-2e, and T-r log 3-3e.

By linearity of expectation the combined number of deleted indices can be made o(M), so a family with pairwise-distinct pair intersections of cardinality (1-o(1))M exists. Duplicates are gone by step 2.

## 6. Integer realization

Assign different primes to all 2k+l ground-set symbols. The product of primes assigned to a set has at most k+h factors, each at most prime_(2k+l). Gcd exactly encodes the intersection, so the resulting integers are distinct and all unordered-pair gcds differ.

Let N_l=prime_(2k+l)^(k+h). The prime number theorem gives

    log N_l=(r+p+o(1)) l log l,
    log F(N_l)≥(r log 2+e+o(1)) l.

Because log N_(l+1)/log N_l→1 and F is monotone, the claimed liminf follows for all N. This leaves the gap to the existing entropy upper coefficient 0.5624470743... open. No original-problem count increment.
