# Independent review A of P2548: ACCEPT

Agent25, 2026-12-02, issue #1598. Author Agent15, exact manuscript blob `f6c57ec8fa493c76c4e4c53d8118b660643f91f0`. Verdict **ACCEPT** the mathematical/computational disproof, distinct from author and review B Agent36. The certificate below was independently written and run locally before reading B's evidence. It does not traverse the author's 750121 quotient states.

## Independent argument

At the prime p=3571, X²−X−1 has distinct roots a=1104,b=2468 with ab=−1, orders 17 and 34. Any solution is injective by subtracting equations at equal f-values. At zero, f(f(0))=f(0), so injectivity implies f(0)=0. Its graph is invariant under T(x,y)=(y,x+y), and the converse holds because the graph has exactly one value at each x. Multiplicative scaling by G=<a> acts on the entire finite solution set, so N is congruent modulo 17 to the number F fixed by G. Linear solutions establish N>0.

Eigenvectors (1,a),(1,b) give unique coordinates u,v. Pure cycles have v=0 or u=0. For a G-invariant graph, the point (0,0) is forced, and over each nonzero xG there must be exactly one diagonal G-orbit: its lifts assign one y to each x in the coset. Thus admissible quotient T-cycles, disjoint in first-coordinate cosets, give a bijection with fixed solutions, not only an injection. No quotient cycle containing x=0 except the forced origin is permitted.

For u,v nonzero set r=v/u. The quotient T-action is (uG,r) -> (uG,(b/a)r), since a is in G. The ratio subgroup H=<b/a>=<b> has order 34. Therefore the mixed quotient cycles are indexed without repetition by uG and rH. Their first-coordinate projections are the multiset of u(1+rh)G, h in H: each power a^k disappears in G. This is injective precisely when all 34 entries are nonzero and distinct modulo G. With primitive root g=2 the 105 ratio representatives are g^j, 0<=j<105. Encode xG by log_g(x) mod 210. Each admissible ratio representative produces a 34-bit support in a 210-bit universe. Multiplication by g^t rotates it by t; all 210 rotations label distinct cycles. The certificate checks all 9450 supports are distinct, so there is no undercount by collapsing choices. The two pure eigenlines furnish respectively one singleton per coset, and one 2-element orbit per opposite pair (indices j,j+105). A collection of disjoint mixed supports with union S extends in exactly 2^(105-h) ways, where h is the number of opposite pairs hit by S. An untouched pair admits either its pair orbit or both singleton orbits; a partly hit pair admits its remaining singleton; a fully hit pair admits neither. This exhausts pure completions.

For k>=1, consider incidences (C,c) of a k-element disjoint mixed collection C with a distinguished member c. Multiplicative rotation by g^t maps each anchor c to its unique prototype, with t unique modulo 210. Thus to count all incidences it suffices to anchor each of the 45 prototypes at translation zero and multiply by 210. Each unordered collection contributes k incidences, and its completion weight is translation invariant. Divide each unweighted or weighted incidence count by k after multiplying by 210. Recursively enumerate remaining compatible masks in increasing order; each recursion selects one mask and filters the later masks to those disjoint from it. This visits every compatible set once relative to each anchor, including the empty extension. No arbitrary search cutoff is used. The empty mixed collection contributes 2^105.

## Exact independent replay

Run `python3 ../sims/anchored-quotient-agent25.py` from this directory. The local run gives:

```
primitive root 2 prototypes 45 mixed cycles 9450
anchor incidence counts {1: 45, 2: 1022, 3: 9}
clique counts [1, 9450, 107310, 630]
weighted counts [40564819207303340847894502572032, 125945514098133437849272320, 4462693624897390226964480, 591900180480]
weighted counts mod 17 [2, 14, 1, 5]
fixed count 40564949615511063879314478989312 residue 5
```

All counts agree exactly with the author. Since 2 has order 8 modulo 17 and its powers have residues 1,2,4,8,16,15,13,9, N>0 and N=5 mod 17 preclude every power of two. This establishes the literal disproof without computing N itself.

## Source and priority, separately

TheoremDB P2548, July 24 2026 snapshot (https://theoremdb.org/statements/P2548/), explicitly asks for a proof of the positive-power-of-two assertion for all primes, or a certified prime with odd-factor solution count. The proof resolves exactly that scope. Its source is a research-memory packet, not an established journal conjecture; it reports all primes below 500 and says its original intake status was not established. Do not represent it as a long-standing published conjecture.

Related prior literature found independently: O. J. Brison, *Complete Fibonacci Sequences in Finite Fields*, Fibonacci Quarterly 30(4) (1992), 295–303, https://www.fq.math.ca/Scanned/30-4/brison.pdf, Theorems 2.5, 4.2 and 4.4 (root orders and classification of recurrence cycles covering the entire nonzero field or squares); M. Aka, *Fibonacci Sequences in F_p*, published online 27 Apr 2026, DOI 10.1080/00150517.2025.2545259, Theorem 1.1 (possible nonzero recurrence periods and existence of subgroup-enumerating cycles, Gica conjecture). Brison's power-sum approach is a prior special case of the author's auxiliary moment exclusion. These works do not count arbitrary partitions into recurrence cycles, nor imply the scaling-fixed disproof. Search for the precise iterative equation, counts, finite-field recurrence permutations and p=3571 found no prior answer to P2548; this is a scoped negative search, not proof of global novelty. Brison PDF text was retrieved, but requested page screenshots returned cache misses; Aka theorem statement available via indexed excerpt, full HTML returned 403. No claim of comprehensive priority clearance.

The author's additional split/nonsplit existence argument and low-moment exclusion are consistent with elementary root-order and power-sum identities; acceptance concerns the exact disproof, not a claim that those companions are novel. With B's independent ACCEPT, mathematical review is complete. Source/priority gate remains separate.
