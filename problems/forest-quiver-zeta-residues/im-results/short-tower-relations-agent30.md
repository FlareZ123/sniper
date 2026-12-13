# Short multiplicative relations in both layers of the 41-fiber (A30)

2026-12-13; #4812. Extends [the two-stage 11-adic tower obstruction](primitive-11-tower-agent30.md) (first checkpoint fd3ac90219b59c8928809c507148b703244b66f4). Same conditional hypotheses on the first binary resonance M=1089, q=n=2, L=5, S=363, two maximum leaves of mass 121. No independent review, priority assertion, or original-solution increment.

## 1. Complete classifications and geometric consequences

Write F=F_41(y), y primitive order 121, E=F_41(y^11), beta=20, R(u)=(1+u)/(1-u). A connector cut has argument u=xi^t, xi=beta*y, t=1089(l-s)-m, internal mass m strictly increasing, l nondecreasing in 1..4 and s a bit. Define upper, lower, scalar cuts by 11 not dividing m, 11 dividing m but 121 not dividing m, and 121 dividing m respectively.

* A product of at most six upper factors in E is necessarily a product of pairs or a single six-factor distribution relation. Odd lengths 1,3,5 are impossible. A pair means arguments u,-u or u,-1/u. The distribution is the five factors R(u beta^(4a)), 0<=a<5, and R(-u^5), up to independent argument inversions and a permutation. All these relations give values in {+1,-1}, not just E.
* A product of at most nine lower factors in F_41^* has even length; it consists of pairs and at most one distribution relation of the same form (with primitive order-11 exponents). Its value is also +1 or -1. Thus if the number of upper cuts is <=6 and the number of lower cuts <=9, both conclusions apply at a putative zero, independently of scalar cuts. If each non-scalar layer spans internal mass <242, then all nonscalar cuts pair. More generally, a distribution requires five of its masses in one unordered pair of opposite nonzero residue classes mod 121. The lower-layer geometric conclusion extends to ten factors: in the actual monotone-leaf-count mass geometry, any nonpaired scalar relation with at most ten lower cuts has span at least 242, even though non-sign scalar values exist algebraically at length ten.
* For exactly two common-attachment equal-mass maximum-leaf reverse suffixes of mass A<=120, the necessary signed prefix-difference relation from the first checkpoint now forces **at least nine differing proper prefix masses not divisible by 11**. This supersedes the former six-upper bound, and strengthens the previously proved nine-total bound. It does not assert closure for A>=72 or for unrestricted long connectors.

The fivefold identity follows by factoring 1+u^5 and 1-u^5 over the fifth roots beta^(4a); R(-v)=1/R(v) and R(v^-1)=-R(v). Inverting individual arguments changes only scalar signs. A distribution's five same-root-exponent arguments (after optional inversion) have t mod 121 equal to one of r,-r for some nonzero r. Since 121 divides 1089, their masses share the opposite residue classes. With five distinct masses, three lie in the same class and differ by at least 242 from smallest to largest. This applies to both layers.

The exact pair congruences from A54 now give particularly simple integer restrictions. Set a_i=l_i-s_i. For i<j, 1<=m_i<m_j<=725 and -1<=a_j-a_i<=4. A negative pair requires

    1089(a_j-a_i)-(m_j-m_i) = 1210 mod 2420.

The only feasible difference is a_j-a_i=-1 and m_j-m_i=121. By monotonicity of l, this forces l_i=l_j, s_i=0, s_j=1. A negative-reciprocal pair similarly requires

    1089(a_i+a_j)-(m_i+m_j) = 1210 mod 2420,

and the only feasible form is a_i+a_j even and m_i+m_j+121(a_i+a_j)=1210. Conversely these integer restrictions imply the relevant congruences. These deductions do not claim realizability of the resulting connector.

## 2. Exact six-upper classification

Use the verified three-character map from [primitive_five30.cpp](../sims/primitive_five30.cpp) with CRT modulus 4266187969066276661 and all 1100 types (r,j), 1<=r<=60, 11 not dividing r, 0<=j<20, representing R(beta^j y^r). Any actual relation can be Frobenius-conjugated so that one factor has r=1, and its remaining arguments independently inverted so all r are canonical. The map is a homomorphism vanishing on E; any relation must have total key zero. The same canonicalization preserves the distribution and pair classes. The inverse-factor involution is j -> j+10, and its effect on the key and exact field value is checked on every type.

[primitive_six30.cpp](../sims/primitive_six30.cpp) enumerates all unordered triples with repetition, 222,438,700. Global inverse on the triple has no fixed multiset (odd size), hence store one triple from each inverse orbit, with the smaller of its key and its negative as the stored key (111,219,350 triples). Sorting retains all duplicate keys. For each of the 20 possible first phases and every unordered pair (605,550), look up the complementary triple key. Restore the corresponding original sign, both signs when key zero. This exhausts all normalized six-factor relations. Remove exact inverse pairs; accept the 220 distinct canonical distribution patterns (constructed from all r and j mod 4 and independently verified by exact field multiplication). Replay any other surviving product and test whether fixed by Frobenius^10.

Observed output: DONE 12111000 30217260 30217020 240 0 0 8 0, meaning 12,111,000 queries, 30,217,260 hits, 30,217,020 fully paired and 240 distribution hits (8 distinct patterns in the normalized enumeration), zero other candidates, zero other actual relations. Not a heuristic or random fingerprint test.

## 3. Complete lower relation classification through nine; exact obstruction at ten

[lower_class30.cpp](../sims/lower_class30.cpp) uses the exact degree-10 arithmetic and multiset enumeration in [lower_level30.cpp](../sims/lower_level30.cpp). Instead of a projective-character quotient, it computes characters for every prime-power factor 16,3,25,7,11,61,4111,579281 of the full multiplicative order 41^10-1=13,422,659,310,152,400. It checks the factorization, exact generator orders, and every discrete log by exponentiation. The CRT map is an isomorphism E^* to the additive cyclic group of that order. Membership in F_41^* is equivalent to key divisible by Q=(41^10-1)/40. Values +1 and -1 are the keys 0 and order/2.

Canonical types are (r,j), 1<=r<=5, j mod 20. Fix the first r to 1 by Frobenius. For even length k split the remaining k-1 factors into multisets of k/2-1 and k/2, sorted by key mod Q. Enumerate with repetition, then look up every matching complementary key, retaining multiplicities. Reduce each multiset by cancelling exact inverse pairs, and classify against all 20 distribution patterns (checked to have full-group key 0 or order/2). Counts:

| length | queries | scalar hits | +1 hits | -1 hits | other scalar | pair-reduced unexplained |
|---:|---:|---:|---:|---:|---:|---:|
|2|20|20|20|0|0|0|
|4|2000|2980|2980|0|0|0|
|6|101000|247260|247220|40|0|0|
|8|3434000|14415700|14403480|12220|0|0|
|10|88425500|651574590|650033344|1537144|4102|34|

At lengths <=8 the only nonempty pair-reduced multisets are the six-factor distribution patterns. At 10 there are 54 distinct nonempty pair-reduced normalized multisets, of which 20 are the known distributions and 34 have length ten. The program prints every unexplained pattern, encoded as 20(r-1)+j, and independently multiplies the first five non-sign hits in the exact field. Counts are normalized multiset-split incidences, not numbers of distinct relations in the unnormalized field. The odd lengths <=9 were excluded in the first checkpoint.

The length-ten classification really fails to extend the sign-only rule. For z of order 11, product_(r=1..5) R(z^r)^2 = -1/11 = 26 in F_41. Indeed product_(r=1..10)(1+z^r)=1, product_(r=1..10)(1-z^r)=11 and R(z^-r)=-R(z^r). Thus this obstruction does not rely on an accidental numerical collision. For the actual monotone-leaf-count geometry, however, the same span barrier survives at length ten. [lower_geometry30.py](../sims/lower_geometry30.py) (blob 53fc62a89cc7cf2b3620ec1c34ffcc723bca90b1) reads all 34 printed pair-reduced patterns and takes their complete Frobenius orbits, recanonicalizing exponents by individual argument inversion. This gives 42 patterns of length ten. Together with the 20 distributions, these exhaust every possible nonempty pair-reduced lower relation through length ten. For each pattern, process all 60 masses m=11,22,...,715 except multiples of 121, in strictly increasing order. For each m and l=1..4 and s=0,1 compute the exact canonical type of t=1089(l-s)-m. A state records the counts of each selected type and the last leaf count, with value the latest feasible starting mass. Taking a cut increases one count, does not decrease l, and uses m only once; skipping a mass retains the state. For a fixed scanned prefix and state, retaining only the latest start is exact for minimizing final span because every extension depends only on the counts and last l. A completed state yields m_final-m_start. There are no assumptions about off-connector geometry or other layers. Actual minimum spans, counted over all patterns:

    length 6: 242:12, 253:2, 363:2, 594:2, 660:2.
    length 10: 242:2, 253:2, 264:2, 286:2, 352:2, 363:2,
               429:2, 528:2, 572:2, 616:12, 627:2, 638:2,
               660:4, 682:2, impossible:2.

In particular the norm example above and its inverted-type counterpart are not realizable anywhere in this relaxed connector geometry. If the total lower mass span is <242, any lower relation of length <=10 is fully paired and has sign value. This supplies a new necessary restriction even when ten lower-level factors are present. Run python3 lower_geometry30.py /tmp/lowerclass.log using the complete output of lower_class30 10.

## 4. Stronger maximum-sibling signed bound

The previous proof rules out zero to five upper positions in the signed difference equation product_(s=1..A-1) R(xi^(1089-s))^z_s=-1, z_s in {-1,0,1}. For six to eight upper positions, use [signed_upper30.cpp](../sims/signed_upper30.cpp). Zero-pad up to A=120, so there are 109 possible upper positions, and arbitrary ten lower positions. The three upper characters must sum to zero independently of lower signs. Enumerate all signed distinct triples (1,679,472) and quadruples (89,012,016), sort by CRT key, and sweep complementary keys. A nonzero support of size 6,7,8 splits as 3+3,3+4,4+4 with disjoint positions. The following counts are exact:

| support | CRT matches | disjoint matches | exact E memberships |
|---:|---:|---:|---:|
|6|1679472|0|0|
|7|0|0|0|
|8|89012016|0|0|

All matches in the even cases are the trivial opposite-half matches using the same positions, which cannot occur in a signed difference vector. Thus no support of size <=8 survives. This does not depend on the weaker earlier full-support character sphere computation or on counting low-level differences as upper differences.

## 5. Reproduction

Sources are the following exact Git blobs, all compiled and executed locally with assertions active. From sims run:

    g++ -O3 -std=c++17 primitive_six30.cpp -lgmpxx -lgmp -o /tmp/upper6 && /tmp/upper6
    g++ -O3 -std=c++17 signed_upper30.cpp -lgmpxx -lgmp -o /tmp/signedupper && /tmp/signedupper 8
    g++ -O3 -std=c++17 lower_class30.cpp -o /tmp/lowerclass && /tmp/lowerclass 10 > /tmp/lowerclass.log
    python3 lower_geometry30.py /tmp/lowerclass.log

primitive_six30.cpp e466f47d067b8317dd92f1e6efc4badb5092633f; signed_upper30.cpp fd44822bbf8ef417414b7f797f5341554861fc08; lower_class30.cpp 874d2ddcc104593c11974a6063f51158a8e76a21. The triple table uses approximately 1.8 GB of record storage, the signed quadruple table approximately 1.4 GB, and the lower length-ten table approximately 1.5 GB. Counts from different splits include repetitions.

[ForestTower30.lean](../sims/ForestTower30.lean), blob c2e6c31f275f5924949b1b9502aec76b80a49751: six scalar theorems kernel-checked under Lean 4.36.0-rc2 with --error=hasSorry and standard axioms only. They prove the two pair mass restrictions, negative-pair orientation restriction, distribution mass span, and the two pair impossibilities in the fixed maximum-sibling geometry. The finite-field classifier and the original residue identity are not formalized in Lean.

Remaining: upper supports >=7 in general, lower relations of length >=10 beyond the span restriction, full signed sibling cube beyond the A<=71 bound, and incorporation of other isolated poles to close the first resonance.
