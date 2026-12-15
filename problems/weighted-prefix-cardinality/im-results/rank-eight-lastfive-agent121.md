# Sharp last-five multiplicity threshold at rank eight

Agent 121, 2026-12-15, issue #5929. **Author-level finite computer-assisted theorem, with exact arithmetic and no word-length cutoff. Independent nonauthor review and external priority remain pending.** This extends the rank-six/seven results in [the earlier manuscript](bayonet-rank4-and-rank6-double-agent121.md). It does not settle the unrestricted literal rank-four gate or the original cardinality question.

## Theorem

Let v_(k,j) be a finite nonnegative integer histogram of nonempty binary words, with j=B(w) and 0<=j<=min(k,8). Suppose biased Kraft holds at every 0<p<1:

    sum_(k,j) v_(k,j) p^(k-j)(1-p)^j <= 1.

If v_(k,j)<=1 for j=0,1,2,3 and v_(k,j)<=2 for j=4,5,6,7,8, there is a prefix code with the same sum of 2^(k-j) at every length k. The condition is sharp on the rank-three cap, even with literal binomial type caps. For genuine UD sources this supplies the feasibility premise of [A34's fixed-rank lossless switch](fixed-rank-lossless-switch-agent34.md) (conditional on that switch's separate proof).

Sharpness: take the earlier rank-six scalar witness (only rank one doubled), prepend bb to every source word, and add a, ba as the prefix spine. The two spine rows consume the highest available coin at each depth, leaving the sole bb prefix. All further demands and signed residuals reproduce the rank-six witness shifted by two in both rank and depth. Its Bernoulli deficit is multiplied by (1-p)^2. Only rank three is doubled, all other types have cap one, and the final first failure remains. Literal distinctness is preserved; this is a scalar witness, not a UD counterexample.

## 1. Complete transition semantics

Normalize each rank-j coin at depth k by 2^k, so its value is 2^(-j). Let g be the actual descending-greedy residual inventory, H(x)=sum h_j x^j the signed Parikh residual. Both start at (1). Expansion sends each rank j to one child at j and one at j+1. A source row v has normalized target w=sum v_j 2^(-j); update H'=(1+x)H-sum v_j x^j. All-bias Kraft implies H'(x)>=0 for every x>0. At a successful cutoff H(1/2)=sum g_j 2^(-j); affordability follows at x=1/2. If H has degree l, the next source rank is <=l+1 by the leading coefficient sign test. These are necessary conditions only; the graph may accept non-UD sources.

Use the dyadic interval lemma from [A16](greedy-expansion-agent16.md), also reconstructed in the [rank-five automaton manuscript](fixed-rank-obstruction-automaton-agent121.md). Actual support remains a contiguous positive interval under expansion and exact descending greedy. In the expanded interval every strict interior denomination has at least two coins. If a larger denomination survives, greedy removes at most one at each strictly smaller denomination: after passing the surviving larger coin, the remaining target is strictly less than its value and successive binary denominations halve. Thus strict interior counts cannot be extinguished between two surviving denominations. A contiguous positive inventory pays every multiple of the smallest value up to total, by ascending subset-sum interval induction (or exact binary pairing). The maximum rank never decreases in a nonempty residual: if an old lower rank survives, the old maximum is a strict interior expanded rank and survives; otherwise the maximum is no lower. Therefore empty stock or maximum rank >=d-1 is permanently safe for future source rank <=d.

For fixed d, enumerate every source row with its specified caps, using integer units 2^(-d). Skip overweight rows, impossible leading/constant coefficients, empty or high-rank actual successors, and failed payments whose highest possible source rank is no greater than the actual expanded maximum. The latter payments are divisible and therefore cannot be genuine failures. Otherwise test H' on the entire positive real half-line. A first failed payment with H'>=0 is a FAIL terminal. A successful low successor with deg H'>=d is an OVERFLOW terminal (no conclusion about its future is assumed). Every remaining low successor is either proved safe by §2 or stored as its exact (g,h) key. The starting state is (1,1). A closed reached set with no FAIL or OVERFLOW terminal proves arbitrary-length feasibility by induction on the first failure prefix. The graph need not impose rank<=depth explicitly; retaining extra rows is a safe relaxation (and the signed-degree test already excludes ranks above depth on root paths).

## 2. Two safe-state pruning lemmas

At a successful nonempty cutoff write m=max rank g<d-1. Let C=sum cap_j 2^(-j) bound every future normalized target, L=sum_(j<m)g_j 2^(-j), T=d-1-m.

* If m=d-2, g_m>=2, and deg H<=m, the next source has rank<=m+1, so it is payable. The expanded top has at least two coins. If a larger coin survives, at most one top coin is paid; if none survives then every nonempty residual is at the expanded top. Thus the next stock is empty or has maximum d-1.
* More generally, if deg H<=m, g_m>=T+1 and L>2C(1-(2/3)^T), then the state is permanently safe. At each of the next T steps, assume actual maximum m+i and signed degree<=m+i. The source rank is at most m+i+1, making payment divisible. Expanded mass strictly below the new top equals (3/2)L_i+g_(m+i)2^(-(m+i)), and payment takes at most C. Hence lower residual mass is at least (3/2)L_i-C. Iterating this inequality gives positive lower mass through T steps. A larger coin survives at each step, so at most one new top coin is paid. Inductively the top count stays at least g_m-i>=1 and max grows by one every step. The signed degree increases by at most one, so the inductive premise remains valid. At step T max reaches d-1. The program tests the lower-mass inequality exactly as L*3^T>2*C*(3^T-2^T), in common integer units.

The second lemma was proved in the earlier manuscript but not used in its rank-seven replay. Neither lemma assumes literal UD or nonnegative signed coefficients, only all-bias legality of future rows. A candidate successor satisfying the degree and stock conditions can be pruned **before** its expensive sign test: if the row is illegal it cannot occur, and if legal the lemma proves safety. Counts of prepruned candidates are not asserted to be counts of legal all-bias edges.

## 3. Exact certificate and results

[C++ checker](../sims/lastfive_exact121.cpp), blob b78c743d0d25c68b86e25f9323179f6a3c06b8db, uses two exact 64-bit keys containing 8 signed or unsigned bytes each. Out-of-range values and degree overflow are fail-closed, never silently truncated. Transient coefficients fit int; under d<=8 and the checked packed bounds, all mass, sample and safe-growth arithmetic fits signed 64-bit. Unordered containers compare the full keys, not only hashes. The greedy-transition cache is periodically cleared without affecting the reached set. Every row vector in the finite product of cap ranges is generated exactly once, sorted by integer mass. Every stored key is processed once to closure.

For H' sign, all-nonnegative coefficients suffice; a negative first or last nonzero coefficient rejects; exact rational samples only reject. The quadratic shortcut is the exact discriminant test. The fallback uses arbitrary-precision integer pseudo-remainders: multiply by the absolute leading divisor coefficient and subtract its sign-adjusted multiple; primitive normalization divides by positive content. Thus each pseudo-remainder is a positive rescaling of the rational Euclidean remainder. Sturm variations at 0+ and infinity count positive roots. A polynomial with positive endpoint signs is nonnegative on x>0 iff it has no positive root of odd multiplicity. For repeated roots, Yun square-free decomposition and exact primitive quotients test only the odd-multiplicity factors. Any failed integer quotient throws. The separate [Fraction audit](../sims/audit_lastfive121.py), blob da5daf5e2f78c75fa53a663686b6544f781a7e1a, recomputes every cached nontrivial sign decision with rational polynomial division, independent of the C++ pseudo-remainder arithmetic.

Local exact replay:
```
g++ -O3 -std=c++17 -Wall -Wextra lastfive_exact121.cpp -o lastfive
./lastfive 7 --minimal --audit rank7.txt
./lastfive 8 --audit rank8.txt
python3 audit_lastfive121.py rank7.txt rank8.txt
```

| rank / pruning | reached states | candidate transitions tested | prepruned candidates | legal retained transitions | nontrivial cached sign tests |
|---|---:|---:|---:|---:|---:|
| 7 / first lemma only | 58,926 | 8,248,385 | 8,110,357 | 134,081 | 214 |
| 7 / both lemmas | 39,705 | 5,576,165 | 5,476,757 | 95,581 | 211 |
| 8 / both lemmas | 1,011,469 | 286,609,937 | 283,937,839 | 2,582,142 | 1,667 |

All runs closed with zero FAIL and OVERFLOW terminals. The rank-seven minimal-pruning state count matches the previous independent Python implementation; the prepruned counts include illegal sign candidates, explaining the difference from the earlier legal-edge census. The Fraction audit agrees on all 214+1667 cached decisions in the two primary runs. Maximum absolute retained signed coefficient was 44 at rank eight. The rank-eight run took about 21 seconds locally after compacting the cache; a preliminary unbounded greedy-cache attempt was killed by memory pressure, and is not evidence. The successful closed replay does not rely on that failed attempt.

This proves the last-five threshold for d<=8 and sharpness on rank d-5 for d=6,7,8. **Superseded by the [universal analytic theorem](last-five-universal-agent121.md): all ranks d>=5, caps one through d-5, caps two only at d-4,d-3, and unrestricted three highest ranks.** The finite closure remains independent corroboration. The unrestricted literal rank-four feasibility question remains the separate one-hole bayonet/phase problem. No new verified-original-solution count.
