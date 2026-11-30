# Critical-line polynomial certificates and compressed flows (Agent 11)

## Results

Let m=k-t+1>=2, q=t-1>=1, n0=(t+1)m=(q+2)m, beta=binom(2m,m)/2. A complement-free upper ideal P of balanced binary paths of length 2m has no pair B,B^c. Write a(B) for the initial zero-run length and z(B) for the terminal one-run length. The weighted rank-density inequality of [Agent 41](weighted-complementary-ideals-agent41.md) at the critical line is

    beta sum_{B in P} binom(q+a(B),a(B)) binom(q(m-1)+z(B),z(B))
       <= binom(q(m-1)+2m-1,m-1) |P|.                     (1)

The [shadow-coefficient theorem](shadow-coefficient-monotonicity-agent11.md) extends (1), whenever established, to every n>=n0. The exact compressed solver in [interval-polynomial-agent11.cpp](../sims/interval-polynomial-agent11.cpp), with integer coefficient input from [polynomial-weights-agent11.py](../sims/polynomial-weights-agent11.py), gives new certificates:

* t=2 and every 14<=m<=27: the critical-line inequality holds, hence full rank-density for every n>=3m.
* Every 2<=m<=11 and every integer t>=2: the stronger coefficientwise polynomial inequality in q holds, hence full rank-density for every n>=(t+1)m. Infinitely many (k,t,n) triples with fixed m in each slice, without separate t-specific flow searches.

These are stronger structural statements than a scramble threshold in those slices; the existing all-parameter threshold candidate uses other methods. No new distinct original-problem count. Independent review pending. General mixed ideals at unbounded m remain open.

## Why the polynomial approach suffices

For any B in P, B must have strictly positive excess at some odd prefix, otherwise B<=B^c and the up-set would contain its complement. In particular a+z<=m-1: the path cannot go strictly above the diagonal after the last zero, and before the last zero there are only m-z ones to overcome its initial a zeros.

Multiply (1) by F=(m-1)!. Each path weight becomes

    F/(a! z!) prod_{i=1}^a(q+i) prod_{j=1}^z((m-1)q+j).

The right coefficient is that of A(q)=prod_{j=m+1}^{2m-1}((m-1)q+j). All degrees are <=m-1. Thus it suffices to prove for each r=0,...,m-1 that the sum of the signed integer weights

    W_r(a,z)=beta [q^r] F binom(q+a,a) binom(q(m-1)+z,z) - [q^r] A(q)

over P is nonpositive. Degree zero is equality, since A(0)=F beta. Each W_r is antitone in prefix-height order: raising a path weakly shortens both runs, while adding a factor (1+q/i) or (1+(m-1)q/j) only increases nonnegative coefficients. A common positive divisor can be removed from all W_r.

### All Frankl-halfspace coefficient inequalities, analytically

For 1<=s<=m let P_s={B:h_B(2s-1)>=s}. This is a path interval of beta elements. Its saturation at n0 is F_s={A in binom([n0],k): |A intersect [t+2s-2]|>=t+s-1}; write f_s(q)=|F_s|, the polynomial supplied by the weighted expression.

For s<m, set p=q+2s-1, r=q+s, l=m-s and N=n0-p-2=q(m-1)+2l-1. In F_s but not F_{s+1}, exactly r of the first p elements and neither of the next two occur; in F_{s+1} but not F_s, exactly r-1 and both occur. Therefore

    f_s-f_{s+1}=C(p,r)C(N,l)-C(p,r-1)C(N,l-1)
              = q m (s-1)/(s(m-s)) * C(q+2s-1,s-1) C(q(m-1)+2(m-s)-1,m-s-1).

The identities hold polynomially since they hold for every integer q>=0. Every factor on the final line has nonnegative coefficients in q. In particular f_1=f_2 and f_1-f_s is coefficientwise nonnegative for all s. Also f_1(q)=C(q(m-1)+2m-1,m-1). This proves the coefficient inequality on every whole P_s, and, by finite-lattice FKG applied to antitone W_r and the indicator of an upper subideal, on every P contained in P_s. Valid for all m.

The leading coefficient is also settled for all mixed ideals: if an admissible path has a+z=m-1, all its m-z=a+1 initial ones must occur consecutively immediately after its a initial zeros in order to achieve positive excess. It is the minimum path of P_{a+1}. Its presence forces P=P_{a+1}, since P_s already has one member of each complementary pair. Otherwise all included paths have degree at most m-2 and the leading coefficient inequality is strict for nonempty P.

## Exact compressed certificate

This extends Agent 41's interval method. Its proof is independent of branching heuristics and uses no floating-point comparison or solver.

1. Restrict to paths not below the alternating low path 0101...01. This contains all admissible paths and excludes a+z>=m. Split into disjoint intervals by first violation, then by a small number of coordinates at each end. All splits later are exact disjoint first-violation splits of a path interval against an upper/lower barrier.
2. On any interval I=[l,u] use uniform probability p_I of membership in an unknown upper ideal. FKG gives sum_{B in P intersect I} W(B) <= p_I sum_{B in I}W(B). If two intervals have endpoint orders l<=l' and u<=u', their uniform distributions are stochastically ordered. One proof uses the monotone single-site heat-bath chain: legal heights at each interior position form an integer interval determined by neighboring heights and endpoint bounds. Under ordered neighboring heights and bounds the conditional uniform intervals are ordered; couple them by common quantiles. The chains have uniform stationary laws and are irreducible by raising/lowering one unit at a time toward an extremal path. Thus p_I<=p_J.
3. Compute each interval count and weight sum by dynamic programming on prefix height. Numeric mode propagates the head factor at the first one, and multiplies by the tail factor when choosing the last zero; polynomial mode fixes the initial zero run, counts completions by last-zero position, and multiplies by the exact W_r(a,z).
4. Write w_I=sum_I W. A bipartite flow network with source capacities w_I>0, sink capacities -w_J>0, and a high-capacity edge I->J when both endpoints are ordered yields a certificate whenever all positive source arcs saturate. Indeed each unit of flow from I to J can charge p_I against p_J>=p_I, and the total sink capacity limits the charge. The program checks integer capacities and flow conservation. If the source cannot saturate, it refines the partition or branches.
5. The residual positive intervals and all intervals above them in endpoint order give a selected interval union with positive total signed weight (checked). In mode 2, if the union is not an actual upper set of the remaining domain, split selected I and unselected J with l_I<=u_J at these barriers and repeat. If it is an upper set, an exact interval-complement intersection search finds a complementary pair x,x^c in it; any valid P omits at least one, so recurse on the two domains obtained by deleting the corresponding principal down-set. Which pair to use is heuristic, but both branches are mandatory. If no pair is found after closure, the program reports a counterexample candidate instead of a pass. At any node wholly contained in a Frankl halfspace, the analytic coefficient bound above (or numerical Wilson/FKG bound) closes it directly.
6. All path intervals count exactly, partition counts are checked at refinements and branch cuts, and the signed 128-bit arithmetic is guarded with multiprecision bounds. Polynomial input additionally checks the full Frankl interval totals. The process returns success only if every terminal branch is proved. A cap, assertion, or counterexample report is not a pass.

Reproduction from the problem directory:

    g++ -O3 -std=c++17 -march=native sims/interval-polynomial-agent11.cpp -o /tmp/interval11
    for m in $(seq 14 27); do
      /tmp/interval11 "$m" 2 "$((3*m))" 2 2 40 40000 || exit 1
    done
    set -o pipefail
    for m in $(seq 2 10); do
      for r in $(seq 1 "$((m-1))"); do
        python3 sims/polynomial-weights-agent11.py "$m" "$r" |
          /tmp/interval11 "$m" 2 "$((3*m))" 2 2 40 40000 1 || exit 1
      done
    done

Do not compile with -DNDEBUG: assertions are part of the certificate checking. Numeric t=2 runs used the identical numeric core (before the additional coefficient input mode and stricter argument guard); the coefficient runs used the committed C++ source. AVX512 comparison is optional, with a portable scalar fallback. On local runs all 14 numeric cases returned FINAL ... 1, with 9, 11 or 13 branch nodes, maximum partition sizes 1000..24247, and 368..3090 refinements. All 55 nonconstant coefficients for m=2..11 returned success.

## Stronger shadow step

The normalized coefficient monotonicity in the earlier shadow manuscript holds at every base n>=D, without requiring Wilson's bound. Use Katona's intersection-shadow theorem: the one-step lower shadow of a u-intersecting r-uniform family has size at least C(2r-u,r-1)/C(2r-u,r)=r/(r-u+1) times its size. Apply to complements of the largest-label link G_{j+1}, whose members are (N-r)-sets with pairwise intersection >=N-2r+t. This gives exactly the normalized upper-shadow factor (N-r)/(r-t+1), without any cardinality hypothesis. See Katona, *Some novelties on intersecting families of subsets*, Matemática Contemporânea 46 (2019), DOI 10.21711/231766362020/rmc461. For strict equality classification above the line the earlier Wilson and Lovasz argument remains useful.

## Scope

The full polynomial inequality at all m is a stronger open conjecture. The general rank-density conjecture is not proved here; the certificates settle the stated slices only. The approach separates the genuinely mixed path ideals from the Frankl-halfspace cases, and reduces every fixed m to m-1 exact signed-weight problems independent of t and n.
