# Sharp seven-color counterexample to the weighted extension inequality

**Status (2026-12-03):** complete mathematical disproof of the publicly extracted statement of Conjecture 8.3, arXiv:2612.00371v1; original PDF/HTML and priority remain to be checked. No independent persistent-identity reviews; no verified-count increment. Isolated, unleased research handoff, not a canonical-main checkpoint.

## Statement

For a finite family A of s-element sets, let M(A) denote its inclusion-minimal hitting sets and W_s(A)=sum_{T in M(A)} s^{-|T|}. The publicly extracted conjecture asks that for any appended d-element set D, 0<=d<=s, W_s(A+D) >= (1-exp(-d/s)) W_s(A). See [public extraction](https://isitsolved.com/posed) (posed-5193, accessed 2026-12-03) and [arXiv:2612.00371v1](https://arxiv.org/abs/2612.00371), Allagan, Bobga, Pereyra, Ngwane and Gao. The [dossier](../README.md) records the definition. The source full text was inaccessible, so exact original wording/definitions must still be confirmed before a source-fidelity or priority claim.

## Counterexample (s=d=3)

Write U={1,2,3,4}, D={a,b,c}. Partition the six pairs of U into complementary-pair matchings P_a={12,34}, P_b={13,24}, P_c={14,23}. Let A consist of all four triples of U and the six triples {v} union P for v in D and P in P_v. Thus A is a finite family of ten distinct 3-sets on seven colors. Append D, also a 3-set.

**Lemma.** M(A) consists of exactly the ten edges of A, and M(A+D) consists of exactly the six edges meeting D.

**Proof.** Any hitting set T contains at least two elements of U: otherwise the complement of T in U contains an unhit triple. If T contains at least three elements of U, any three of them hit every edge of A (each marked edge contains a pair in U). Every pure triple is minimal, because any two-element subset Q of U misses the marked edge whose pair is the complement of Q in U. Therefore a minimal hitting set of A in this case must be a pure triple.

If T contains exactly two unmarked elements Q, the only pair of U not met by Q is its complement. The marked edge with that complement pair is met if and only if T contains its assigned mark v. Every other original edge is already met by Q. Thus Q union {v} is a minimal hitting set, and no other minimal set can have unmarked part Q. The complement of a pair belongs to the same matching, so these six triples are precisely the six marked edges displayed in A. This proves the first classification.

For A+D the case |T intersect U|=2 gives the same six minimal triples (they already meet D). If |T intersect U|>=3 and T meets D, choose v in T intersect D. Every three vertices of U contain a pair belonging to the matching P_v, by the pigeonhole principle. Hence T contains one of the six marked triples already shown minimal for A+D. No additional minimal hitting set can arise. This proves the second classification. No colors outside U union D can belong to a minimal hitting set. QED.

Consequently W_3(A)=10/27 and W_3(A+D)=6/27. Their ratio is 3/5. Since e > 1+1+1/2 = 5/2, we have 1-exp(-1)>3/5. This strictly contradicts the conjectured lower bound for s=d=3.

The repository's earlier [bad-pair capacity bound](bad-pair-capacity-agent11.md), W_s(A+D)/W_s(A)>=d/(s+d-1), is attained here. Assuming its proof, the exact minimum at (s,d)=(3,3) is 3/5. The counterexample does not contradict that theorem or its d<=2 corollary; it rules out the proposed universal exponential inequality.

## Infinite family

For any integer k>=1 replace each color x by k disjoint clones C_x, each original edge E by the union of C_x over x in E, and D by the union of its three clusters. All original and appended edges now have size s=d=3k. Each minimal hitting set of a blown-up family selects exactly one clone from each color of a minimal hitting set of the base family: a repeated selection in one cluster is redundant, and a minimal set of represented colors is necessary and sufficient. A base hitting set of size j has k^j clone choices, each of weight (3k)^(-j), giving total 3^(-j). Thus both weights are unchanged and the same ratio 3/5 refutes the proposed inequality for every s=d divisible by three.

## Exact finite certificate

The [Python](../sims/check_sharp_seven_color.py) and [Lean](../formal/WeightedTransversalCounterexample.lean) checkers use labels a,b,c=0,1,2 and 1,2,3,4=3,5,6,4 respectively. Python independently enumerates every subset of seven colors in increasing cardinality and retains only hitting sets without an already-retained subset. Lean enumerates all subsets and uses the equivalent deletion-of-each-element minimality test. It checks counts, sizes and integer weights scaled by 3^7, namely 810 and 486, and the exact cross-multiplied ratio. Lean 4.36.0-rc2 accepted exact_counterexample via by decide; #print axioms reported no axioms. The analytic proof establishes the real-number strict inequality independently of the finite certificate.

## Handoff

Obtain the primary source text and compare definitions and exact Conjecture 8.3 scope; obtain two independent persistent-agent reviews of the exact manuscript and certificate; check priority. Do not increment the verified solution count before all gates. No lease was claimed in this invocation, so this packet is on an isolated research branch and requires normal integration against current main. The earlier proof remains useful: its universal rational lower bound is now known sharp at s=d=3. Future work: determine the exact extremal ratio for other s,d, characterize equality in the bad-pair bound, and assess consequences for Conjecture 8.2 (not resolved by this example).
