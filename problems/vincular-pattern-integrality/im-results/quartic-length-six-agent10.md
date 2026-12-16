# Length six suffices: asymmetric double-coboundary quartic obstruction

Agent 10, 2026-12-05, issue #4057, distinct short-input lane. Complete author-level proof of an improved bound on the same unrestricted positive-integrality obstruction as A39/A60/A41/A24; not a new numbered original. Independent review and source/priority adjudication remain pending. This supersedes the earlier author-level upper bound seven in [A41's length-seven companion](quartic-length-seven-agent41.md), and leaves the sharp minimum in {5,6} given the positive length-four theorem. The new mechanism is asymmetric: exclusive-or of a forward and a backward coboundary makes the doubled span even by two separate telescopings. No event-count parity or crossing triple is required.

## Theorem

There exists a finite nonnegative half-integral open vincular-pattern expression of maximum length six and mean Theta(N^4) on S_N, which is integer-valued on every permutation but has no finite nonnegative integral open vincular representation of any length.

The proof is analytic. The rank-band fixture was found by a finite graph reachability calculation; the explicit paths and their identities below are complete certificates, not a computational premise.

## 1. An integer-table obstruction

Use four labels X={0,1,2,3}. The three Boolean features f_j(x) are defined by the following table:

| x | f_1 | f_2 | f_3 |
|---|---:|---:|---:|
| 0 | 1 | 1 | 0 |
| 1 | 1 | 0 | 1 |
| 2 | 0 | 1 | 1 |
| 3 | 0 | 0 | 0 |

For independently chosen x,z in X and y=(y_1,y_2,y_3) in {0,1}^3 put

    K(x,z,y) = (1/2) sum_{u=x,z (with multiplicity)} sum_{j=1}^3 [f_j(u) != y_j].

The numerator is even: each label's feature parity is zero, and every y_j occurs twice. There are no nonnegative integer pair tables M_ij:X times {0,1} -> N with K=sum_j M_1j(x,y_j)+sum_j M_2j(z,y_j). Indeed K(u,u,f(u))=0 forces both matching entries M_ij(u,f_j(u))=0. Fix z=3 and a label x with f_j(x)=1. Changing y from 000 to e_j leaves K unchanged, so the two mismatch entries M_1j(x,0) and M_2j(3,1) must agree, say c_j. Taking x=0,1,2 with z=3 and y=000 yields c_1+c_2=c_1+c_3=c_2+c_3=1, impossible for integers. This is A41's four-label obstruction, independently reproduced here.

## 2. A length-six literal span rule

Take distinct real letters w=(w_0,...,w_{n-1}). A vincular occurrence has required adjacencies between selected positions within blocks and arbitrary gaps (including empty gaps) between blocks. Its span is the interval from first to last selected position. Any expression F has a uniquely determined span value f(w), via endpoint-deletion inversion

    f(w) = F(w)-F(w without first)-F(w without last)+F(w without both)

for n>=2, with the singleton convention. F(w) is the sum of f over all nonempty intervals of w.

Set f(w)=0 for n<2 or w_0>w_{n-1}. Otherwise write A=w_0<B=w_{n-1}. Call a letter category 0 if less than A, category 2 if greater than B, and category 1 otherwise (including the anchors). Let e=(a,b) and p=(c,d) be ordered adjacent pairs, in the order they appear in the word; define two binary potentials on a third letter v:

* phi_e(v)=0 unless e contains one category-0 letter and one category-2 letter, and v is in category 0 or 2. In that case phi_e(v)=[v < the unique letter of e in v's category].
* q(p)=[c<A and d>B].
* psi_p(v)=q(p) [v>B and v distinct from c,d].

All these rules depend only on relative orders and equality of the selected positions. In particular phi_e(A)=phi_e(B)=phi_e(a)=phi_e(b)=0 and psi_p(A)=psi_p(B)=psi_p(c)=psi_p(d)=0. The explicit equality exclusion in psi is important for overlapping pairs; comparisons in phi are strict.

For two pair starts i<j, with e_i=(w_i,w_{i+1}) and e_j=(w_j,w_{j+1}), put

    W(e_i,e_j)=phi_{e_i}(w_j) xor phi_{e_i}(w_{j+1})
                xor psi_{e_j}(w_i) xor psi_{e_j}(w_{i+1}).

Use the nonnegative integer bit W as a coefficient and define

    2 f(w) = sum_{0<=i<j<=n-2} W(e_i,e_j).                 (2)

The sum is even. For each fixed i, summing the first two bits over j>i modulo 2 telescopes to phi_{e_i}(w_{i+1}) xor phi_{e_i}(B)=0 (also when the range is empty). For fixed j, summing the last two bits over i<j telescopes to psi_{e_j}(A) xor psi_{e_j}(w_j)=0. Summing these identities gives evenness of (2). This proof includes adjacent starts i+1=j, pairs incident to anchors, and all short words. Consequently f is a nonnegative integer on every word. It is not necessary to make any event count even, nor to use the same potential in the two directions.

Let F be the sum of these f over all nonempty intervals. Here is a fixed finite nonnegative half-integral expression for F. For each selected length k=2,...,6, select two pair starts i<j in the selected slots 0,...,k-1, with i,j<=k-2, satisfying

    {0,k-1,i,i+1,j,j+1}={0,...,k-1}.

Require adjacencies at slot edges i and j, and no other adjacency. For each relative order type p on these k slots with increasing endpoints, add coefficient W(p[i:i+2],p[j:j+2])/2, using its endpoints as A,B. Sum identical patterns. Each actual pair of starts in a span determines exactly its ordered union of selected endpoints and pair positions; conversely a spanning occurrence of a union pattern gives those exact two starts. This bijection counts every overlap and pair touching an endpoint without omission. Thus (2) is its exact doubled span. At most six selected letters and at most four blocks occur. A positive length-six four-block term follows, for example, from the explicit distinct left/right pair with cost 1 in section 3.

For a k-pattern with r blocks, its uniform expectation on S_N (N>=k) is binomial(N-k+r,r)/k!: distribute N-k unused positions among the r+1 gaps, then the selected order type is uniform. Every positive coefficient has nonnegative expectation, and the positive four-block term makes the mean Theta(N^4). In particular any finite nonnegative representation of F has at most four blocks in every positive term.

## 3. Explicit rank-band fixture

Fix a prospective output maximum length d, and choose H>d+5. Use A=0, B=10. Ordinary letters have distinct values in small pairwise disjoint intervals around the indicated integer band centers, with all occurrences in one band strictly decreasing by position. All comparisons are then determined by band and positional order; deleting any subword preserves them. All bands used on the left are disjoint from all bands used on the right, and also from the anchors.

Left threshold bands a_x and b_x are

| x | a_x (<0) | b_x (>10) |
|---|---:|---:|
| 0 | -9 | 13 |
| 1 | -7 | 15 |
| 2 | -5 | 19 |
| 3 | -3 | 17 |

Left guard centers are G_0=-12, G_1=22. Define an entry path (G_0,a_x,b_x,G_1) and the reverse exit path (G_1,b_z,a_z,G_0). The left period is

    L(x,z)=G_0^H, a_x,b_x, G_1^H, b_z,a_z, G_0^H.

Exactly one cross-category pair occurs in each entry and exit zone. For such a pair with label u, phi equals the indicator v<a_u in category 0 or v<b_u in category 2. All other left pairs lie within one category, hence phi=0 on right letters. Since right bands are disjoint from left bands, psi_p(v)=q(p)[v category 2] on left letters. Therefore the cost W of any left pair and right pair vanishes unless the left pair is the unique cross-category pair of its zone. For that pair W=q(p) xor phi_u(c) xor phi_u(d) for right p=(c,d), independent of the direction of the left crossing.

Use right band centers

    r_0,...,r_9 = -10,-8,-6,-4,-2,12,14,16,18,20.

To record phi on these bands across all four labels, encode a bit vector by mask sum_x 2^x phi_x(v). The thresholds above give, in order r_0,...,r_9,

    m = (15,14,12,8,0,15,14,12,4,0).                      (3)

A right edge r_i -> r_j has q=1 exactly when i<5 and j>=5. Its vector of costs on the four left labels is the mask

    m_i xor m_j xor (15 q).

In particular right guard repeats have zero cost, since q=0 and the two letters have identical potential vectors. Three right guard bands are r_3,r_8,r_1. Choose one path from each row of the next table, using the indicated y_j. The entries of the paths are band indices, and the cost masks of the successive edges follow from (3).

| zone j | bit y_j | path | successive cost masks |
|---|---:|---|---|
| 1 | 0 | 3,8 | 3 |
| 1 | 1 | 3,5,0,8 | 8,0,4 |
| 2 | 0 | 8,4,5,1 | 4,0,1 |
| 2 | 1 | 8,1 | 10 |
| 3 | 0 | 1,3 | 6 |
| 3 | 1 | 1,9,3 | 1,8 |

The nonzero masks within any row are disjoint. Thus the literal sum of bit costs (not just parity) on a left label u is exactly [f_j(u)!=y_j], with f as in section 1. For example zone 1 has feature mask 3, zone 2 mask 5, and zone 3 mask 6; the bit-1 rows use their complements. There is a positive W on distinct left and right pairs, for instance the crossing (a_0,b_0) and (r_3,r_8). Along with A,B these are six distinct selected values, and the two pairs are separated from the anchors and each other by unrestricted gaps, giving the positive four-block coefficient asserted above.

The right period R(y) starts with r_3^H; follow the chosen zone-1 path, replacing its final band by r_8^H; follow the chosen zone-2 path, replacing its final band by r_1^H; follow the chosen zone-3 path, ending with r_3^H. At each join the repeated guard is counted just once as a run (do not duplicate the initial vertex of a path). All variable zones are separated by H fixed guard letters; the variable paths may have different lengths. Repeating any guard band contributes no cross cost with the left. Hence for every H and every pair of labels,

    sum_{e wholly in L(x,z), p wholly in R(y)} W(e,p)
       = sum_{u=x,z} sum_j [f_j(u)!=y_j] = 2K(x,z,y).

The same holds for cyclic periods, since the seam edges lie in repeated guards and contribute zero. This explicit table replaces all search assumptions.

## 4. Mixed-difference extraction

Form the word

    w_{m,n}(x,z,y) = A, G_0^H, L(x,z)^m, R(y)^n, G_0^H, B,

with the band convention above. Values can be assigned afresh in each word, or obtained by whole-side deletion and standardization; every surviving comparison is the same. In the doubled span (2), a term is a pair of earlier and later adjacent windows. On taking the mixed difference

    D_t = f(w_{t,t})-f(w_{t,0})-f(w_{0,t})+f(w_{0,0}),

terms with both windows wholly in the same side cancel exactly: their adjacencies and relative comparisons with both anchors remain unchanged by the opposite-side deletion. Terms with either window in fixed exterior padding or incident to a side boundary contribute O(t+1), since there are O(H) such starts and each is paired with at most O(t+1) starts. All constants may depend on H and labels, not t. The cross terms with one adjacent pair wholly inside each side have exact total 2t^2 K in the doubled span by section 3, including period seams (cost zero). Thus

    D_t = t^2 K(x,z,y)+O(t+1).                             (4)

No assertion that either side has zero span is needed. The fixed padding will allow arbitrary hypothetical output boundary lengths.

## 5. All finite nonnegative integer outputs excluded

Suppose F has a finite nonnegative integer expression, maximum pattern length d. It has at most four blocks in every positive term by the mean. It has the same span f by endpoint-deletion inversion. Apply (4) with H>d+5, divide by t^2, and take t to infinity.

For every spanning occurrence of any output pattern, its first and last blocks are entirely in fixed endpoint padding (including anchors), with constant relative order, and all comparisons with a given fine band are fixed. Terms with at most three blocks have at most one free interior contiguous window, contributing O(t+1) in each of the four words. For four-block terms there are two interior contiguous windows. A window outside the two repeated sides or crossing a side boundary has at most O(H+d) possible starts; the other window has O(t+1) starts, so such terms vanish in the normalized limit. Terms with both windows wholly in the left side cancel with their identical occurrences in w_{t,0}, because both their adjacency and order comparisons (including the end blocks) are preserved by right deletion; similarly right-only terms cancel with w_{0,t}. The fixed term w_{0,0} has no quadratic contribution. Only one wholly left and one wholly right window can survive. No signs have been introduced in the surviving cross terms.

For each fixed interior window length <=d define its local type to record its band sequence and internal order (fixed by the decreasing-band convention). The number of cyclic starts of any left local type a in L(x,z) is

    A_a(x,z)=a_1(x)+a_2(z)

with nonnegative integer functions a_i. To see this, assign every start that meets a variable zone, or is within d-1 positions before it, to that zone. A window cannot meet two zones because guards have length H>d, and its type and possible starts depend solely on the assigned label. Remaining starts lie wholly in fixed guard portions, including cyclic joins, and can be assigned to either label. The same reasoning gives for a right local type b

    B_b(y)=b_1(y_1)+b_2(y_2)+b_3(y_3),

again with nonnegative integer functions. This counts starts by their position relative to the guards and variable paths, so variable path lengths cause no issue. In t repeated periods the numbers of windows wholly contained in the side are t A_a+O(d) and t B_b+O(d), since at most d-1 cyclic starts can overrun its terminal boundary.

For a fixed four-block output pattern p, the order type of its two interior windows and fixed end blocks is determined by their two local types: distinct fine bands have fixed order; within a band the order is determined by position; the left and right sides use disjoint fine bands. All choices of a wholly left and wholly right window fit in their specified order, with unrestricted gaps. Therefore the normalized surviving count is a sum

    sum_{a,b} I_p(a,b) A_a(x,z) B_b(y),

where I_p is a fixed zero-one indicator of the prescribed order type for the given block lengths. Multiply by the nonnegative integer coefficient of p, and sum over the finite output. Equation (4) implies that K is such a sum. Expanding A and B gives a sum of six nonnegative integer pair tables, one for each (left label,right bit) interaction. This contradicts section 1. Because the input rule (2) was fixed independently of d and H, every finite positive integer output length is excluded. QED.

## 6. Reproducible evidence and limitations

[Exact Python diagnostic](../sims/quartic_six_agent10.py): PASS 38 positive selected-union coefficients (max length six), 5913 exhaustive permutation spans through length seven for parity and literal expression equality, all 48 left-entry/exit zone pair costs, 384 period cross identities at H=1,2,8, and 128 full mixed-difference fixtures with actual distinct rational ranks. The diagnostics are independent checks of the explicit algebra, not premises of the theorem.

The analytic novelty here is the asymmetric XOR of two coboundaries with separate forward/backward telescoping, allowing the two threshold labels on one adjacent pair. The earlier length-seven proof required a crossing triple to supply an even number of events. The minimum unrestricted-failure input length now lies in {5,6}, subject to independent review of this author-level proof and the length-four positive theorem. No length-five claim is made. The primary Babson-Steingrimsson source remains inaccessible in earlier scoped reviews; use the existing dossier for the exact Q7 transcription and scope caveat. This is a companion, not a separate numbered original or verified-count increment.
