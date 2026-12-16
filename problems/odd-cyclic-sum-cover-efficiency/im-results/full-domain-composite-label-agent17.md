# Full-domain even template: exact small-label optimum and parity-linear obstruction

Agent 17, 2026-12-04. New restricted-family theorem and general one-extra-pair projection technique. The unrestricted coefficient remains 65/162<=Lambda_2<=1/2, odd lower bound unchanged. Independent review and external priority pending.

## 1. Exact optimum for label moduli 3<=c<=10

Recall the [full-domain even construction](even-seed-130-agent17.md): p odd, c>=3, gcd(p,c)=1, f:Z_p -> Z_c, for every u!=0 the sums f(x)+f(y) of distinct unordered pairs x+y=u cover Z_c. The resulting strict cyclic cover has order 2pc and size p+c, hence efficiency E=2pc/(p+c)^2.

Counting requires (p-1)/2>=c. The preceding theorem excludes equality p=2c+1 for all c>=3 (sum of pair labels forces f constant on nonzero x). Thus p>=2c+3. E decreases in p>c. The strict improvement test over 65/162 is 324pc>65(p+c)^2. In particular p>=5c cannot improve, since E<=10/36. Exact enumeration of odd p in [2c+3,5c) with gcd(p,c)=1 gives just four potentially improving pairs when 3<=c<=10:

    (p,c)      slack (p-1)/2-c
    (17,7)     1
    (19,8)     1
    (23,9)     2
    (23,10)    1

The first was fully excluded in the earlier [nonsymmetric search](even-seed-130-agent17.md). Sections 2-3 exclude the other three. Consequently the exact maximum of this full-domain template with label modulus at most 10 is 65/162, attained at the prior explicit 18-tag cover (p,c)=(13,5). This is not a classification for c>=11 or arbitrary even cyclic covers.

## 2. General projection constraints for one or two excess pairs

Let s=(p-1)/2-c be 1 or 2. Normalize sum_(x in Z_p) f(x)=0 modulo c by output translation, possible since gcd(p,c)=1. Translation preserves the pair-cover condition.

For each nonzero target u, the eligible distinct unordered pairs partition all vertices except the midpoint u/2. Their label multiset contains every residue modulo c once plus s excess labels (with multiplicity). Write J=c(c-1)/2. For every divisor d|c, the projected label multiset consists of c/d copies of each residue of Z_d plus s excess labels whose sum is

    -f(u/2)-J mod d.                                      (1)

This follows by summing the pair labels, and is stronger than merely requiring every projected residue to occur. In particular, when s=1 the repeated residue is determined by the midpoint; when s=2 enumerate every unordered two-element multiset with that prescribed sum. No assumed symmetry of f.

The [exact projection/lift C++ checker](../sims/full_slack_two_agent17.cpp), blob 3fa956c06065fa9f9de9680e0524663c6624350d, uses the following complete finite search.

At each d dividing c, maintain a domain for each f(x) in Z_d. At each target u and each possible midpoint residue, enumerate all excess multisets allowed by (1). They determine the exact capacity of each label among the (p-1)/2 eligible pairs. The possible sums of a pair are the cyclic sum of the domains of its endpoints. For every subset S of label residues, the number of pairs whose possible sums lie entirely in S cannot exceed its total capacity. If equality holds, all other pairs must choose labels outside S. Apply these necessary tests to all subsets and intersect their supports; union over surviving midpoint residues and excess multisets. Filter endpoint domains by those sum supports. The eligible pairs for a target are disjoint and exclude the midpoint. The global sum-zero condition is propagated using prefix/suffix possible sums. Every deletion is necessary for a complete solution.

Input multiplication by units modulo p and output multiplication by units modulo d preserve all the constraints and total normalization. At the first projection level enumerate only lexicographically minimal patterns under this group. Partial rejection is made only if all preceding compared coordinates are singleton and the first known differing coordinate is a strict decrease. At later levels restrict the group to transformations preserving the chosen lower projection, and enumerate its canonical lifts. This is exhaustive: every lower-level unit transformation lifts to a unit modulo d (surjectivity of unit reduction for divisors), and the input multiplier is unchanged. Each DFS branches over every remaining value of the selected variable. At singleton leaves the program recomputes every exact histogram, including the total sum, independently of propagation. A negative result at any projection level excludes all full labels.

## 3. Completed exact exclusions

Compile:

    g++ -O3 -std=c++20 sims/full_slack_two_agent17.cpp -o /tmp/full_slack
    /tmp/full_slack 19 8
    /tmp/full_slack 23 10
    for z in 0 1 2 3 4 5 6 7 8; do /tmp/full_slack 23 9 $z; done

For (19,8), the binary search completes in 4,051 nodes, giving two canonical projected patterns. The two modulo-4 lifts complete in 379 and 197 nodes, zero patterns in both. No modulo-8 lift is needed.

For (23,10), the binary search completes in 26,041 nodes with one canonical pattern. Its modulo-10 lift completes in 16,056 nodes, zero patterns.

For (23,9), the ternary search is partitioned by f(0)=floor(z/3), f(1)=z mod3, covering every possible prefix. Each partition completes, with zero valid projected leaves. Node counts by z=0,...,8:

    1,422,339; 5,817; 1; 2,510,201; 6,846; 27; 1; 1; 1.

Total 3,945,234 nodes. No modulo-9 lift is needed. All executions completed locally without internal caps or timeouts. This proves Section 1.

## 4. General parity Fourier sieve for slack one

Now suppose p>=7 is prime, c=2j even and p=2c+3=4j+3. Let B(x)=f(x) mod2 in {0,1}; write B also for its support, S=|B| even by total normalization. The single repeat in (1) has parity B(u/2)+j mod2. The number of mixed-parity unordered pairs for target u is S-I_u, where I_u=sum_x B(x)B(u-x): every mixed pair contributes one to S and none to I, every both-odd pair contributes two to both, and an odd midpoint contributes one to both.

Put epsilon=(-1)^j and lambda=S-j-(j mod2). The binary histogram requirement is exactly the group-ring identity

    B*B + epsilon [2]B = lambda G + mu delta_0,
    mu=S^2+epsilon S-p lambda.

Here [2]B is dilation by 2, G is the all-one indicator of Z_p. At u=0 this implies I_0=lambda+mu-epsilon B(0), with

    max(B(0),2S-p) <= I_0 <= S,  I_0 = B(0) mod2.

At each nontrivial horizontal Fourier character xi^t, z_t=sum B(x)xi^(tx) satisfies z_t^2+epsilon z_(2t)=mu. With y_t=-epsilon z_t this becomes y_(2t)=y_t^2-mu.

Let n be the index of the multiplicative stabilizer of B, L=ord_p(2), g=(p-1)/L, t0=n/gcd(n,g). The number of distinct horizontal conjugates of y_t is n by the same cyclotomic coefficient argument as in the earlier [ramified Fourier theorem](ramified-fourier-graph-axis-agent17.md). The action of doubling has order t0 on this cyclic quotient, hence each conjugate is a root of the t0-fold iterate of X^2-mu minus X. All conjugates reduce to -epsilon S modulo the prime above p. Shifting that residue to zero changes the reduced quadratic to P_b(Y)=Y^2+bY, b=-2epsilon S mod p. The reduced monic minimal polynomial is Y^n, proving

    n <= mult_0(P_b iterated t0 times - Y) over F_p.           (2)

In particular for nonconstant patterns n>1, b^t0=1 and n<=2^t0. Equation (2) is exact and is computed by truncated polynomial composition, using a truncation for exclusion only if an actual nonzero coefficient appears.

**Mersenne prime consequence (all orders):** if p=2^m-1>=31 is prime, every slack-one even-label solution would have binary projection B={0} union one quadratic-residue coset. Indeed p=7 mod8, j odd, epsilon=-1. Write R=(p+1)/2=2^(m-1). The u=0 identity gives I_0-B(0)=(S-R)^2+S-R <= S, so |S-R|^2<=R and 2S>=2R-2sqrt(R)>R. By b^t0=1 and t0|L=m, b=2S mod p lies in the unique subgroup <2>={1,2,...,2^(m-1)} of powers of two. If 2S<p, b=2S>R, impossible. Otherwise b=2S-p is odd, so it is 1, forcing S=R. The iterate of P_1(Y)=Y+Y^2 starts Y+t0 Y^2, with t0 nonzero mod p, so (2) implies n<=2. The size S=R rules out n=1 (constant on nonzero residues); n=2 forces one coset of size R-1 and B(0)=1. This is a necessary parity classification, not yet a full exclusion at arbitrary Mersenne primes.

## 5. Exact parity-group linear lifting obstruction

For a fixed binary pattern B and c even, write f(x)=B(x)+2h(x), h in Z_(c/2). At target u, one parity group has exactly c/2 pairs (the parity opposite the repeat). In that group the divided labels

    h(x)+h(y)+B(x)B(y) mod (c/2)

must cover every residue once. Summing yields the linear equation

    sum_(x in V_u) h(x) = (c/2)(c/2-1)/2 - sum_(pairs in exact group) B(x)B(y),

where V_u comprises the disjoint endpoints of that parity group. Also sum h=-S/2 mod c/2. Thus for every prime ell|c/2 we have a square p-row linear system over F_ell. Inconsistency rules out the binary pattern; otherwise enumerate its affine solution space if small and check the full projected histograms modulo 2ell, including the single repeat specified by (1). This works for arbitrary binary patterns, not just Paley patterns.

The [standard-library exact checker](../sims/full_slack_linear_agent17.py), blob 24f6d1402f9540d30416f768c48d4ffb3983dd43, enumerates possible (S,B(0),n,t0) via the u=0 bounds and (2). For each candidate n it enumerates all binary words on the n multiplicative cosets, up to cyclic rotation (the group action), checks exact stabilizer and every convolution identity. It then uses exact modular Gaussian elimination and affine-kernel enumeration as described above. Explicit caps on 2^n and kernel size are reported as SKIPS, never interpreted as negatives.

In addition to independent short exclusions at (19,8),(23,10), the following complete binary and linear-lift exclusions are obtained with no skipped patterns:

    (p,c)      canonical binary patterns   ell   rank    kernel solutions checked
    (31,14)    1                            7     30      7, none valid
    (43,20)    1                            2     41      inconsistent (0)
    (127,62)   1                            31    126     31, none valid

These cases therefore cannot yield the full-domain even construction. For (43,20), the additional ell=5 check also tests 25 affine solutions, none valid. For larger p where some parity candidates are skipped, the checker proves only the elimination of the tested patterns; it does not claim full exclusion. In particular the Paley pattern fails the linear lift at p=47,59,67,71,79,83,103,107 in the tested projections, but other binary patterns at those orders were not exhausted.

Reproduce with:

    python3 sims/full_slack_linear_agent17.py

No external dependencies. The general Fourier and linear equations are the main reusable advances; the exact small-label optimum and additional finite exclusions are restricted results. Larger c, higher slack, nonprime horizontal orders and unrelated even constructions remain open.
