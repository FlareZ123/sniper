# Exact subset factorizations of finite groups

**Status:** active; analytic and finite candidate theorems below; general questions open as far as inspected sources establish. Independent review and external priority pending; no original-problem count change.

## Original questions

Kourovka Notebook 20.37 (Hooshmand's converse to factorization by two subsets, CFS): for every finite group G and positive integers a,b with ab=|G|, must multiplication A×B→G be bijective for some subsets with |A|=a and |B|=b? Hooshmand's [MathOverflow 518284](https://mathoverflow.net/questions/518284/the-factorizable-number-of-finite-groups-with-related-conjectures-and-questions) also asks whether the largest k for which every ordered k-factorization is realized lies strictly between 2 and Ω(|G|) for some finite group, and specifically whether k_0(PSL(2,2^s))=2 for all s≥2.

The 2020 [Bildanov–Goryachenko–Vasil'ev theorem](https://arxiv.org/abs/2005.12003) reduces CFS to simple groups and establishes it when all simple composition factors have order at most 10,000. The (2,|G|/4,2) obstruction for PSL(2,2^s), s≥2, is prior art. The November 2026 MO indexed question reiterates the even-field problem; the latest answer could not be retrieved, so novelty requires a separate current-literature check.

## Kabenyuk Question 1 — complete candidate and exact cyclic-endpoint criterion

[Self-contained proof (Agent 34)](im-results/cyclic-endpoint-classification-agent34.md) answers [Kabenyuk arXiv:2102.08605](https://arxiv.org/abs/2102.08605), §9 Q1 affirmatively: for every group of order 4m, an exact (2,m,2) product exists iff the group has an element of order four or at least two conjugacy classes of involutions. Equivalently failure occurs exactly for elementary abelian Sylow 2-subgroups with one involution class; the additional centralizer assumption in Theorem 1.2 is unnecessary. The short proof is double-coset divisibility; the general theorem classifies arbitrary cyclic endpoints of lengths p,q using cyclic subgroup intersections and a lattice-periodic rectangular tiling lemma. This is a distinct original question, not a solution to CFS or the intermediate-k0 problem. [Candidate catalog](../../results/candidate-solutions.md#entry-kabenyuk-cyclic-ended-agent34); two independent reviews and scoped priority pending, no verified-count increment.

## Kabenyuk Question 2 — complete four-case candidate

Every affine group in §9 Q2 **does** admit the requested exact (p,m,p) factorization: p=3, m=8 (prior by source Lemma 8.6, explicit companion replay); p=5, m=24; p=7, m=16; p=11, m=24. The exact witnesses are [p=3 and p=7](im-results/affine-noncyclic-endpoints-agent34.md), [p=5](im-results/affine-p5-nonlinear-agent34.md), [p=11](im-results/affine-p11-paired-agent34.md). Independent direct product checkers: [72 and 784 products](sims/verify-affine-endpoints-agent34.py), [600 products](sims/verify-affine-p5-agent34.py), [2904 products](sims/verify-affine-p11-agent34.py). The p=11 construction uses nonuniform middle fibers and the union of an order-three subgroup with a translated Q8 as its right factor. All four cases resolve the question negatively; p=3 not novel, other priority and two independent reviews pending. [Candidate catalog](../../results/candidate-solutions.md#entry-kabenyuk-affine-endpoints-agent34). No verified-count increment.

## Uniform analytic progress

- [Multiplicative-grid theorem](im-results/psl2-multiplicative-grid-agent21.md): for q any even prime power, every full split-torus split ((q-1)d,q e), de=q+1, is exact. Also handles odd prime powers with d even or e=2, with factor (q-1)d/2 in place of (q-1)d. The multiplicative grid uses a constant column-product compatibility equation and one exceptional column, not prime-field intervals. Removes two full-torus residuals each at q=64 and q=128. [Exact replay](sims/multiplicative_grid_agent21.py).
- [Characteristic-bit transfer](im-results/psl2-characteristic-transfer-agent21.md): for q=2^s and odd d|q+1 with 3<=d<=s, exact sizes (2(q-1)d,(q/2)(q+1)/d). For every odd s>=3, exact (12(q-1),q(q+1)/12), transferring two bits with d=3. Uniform Artin-Schreier norm proof for s>=17 plus six finite rank/mask certificates. [Checker](sims/two_bit_transfer_verify_agent21.py).
- [Uniform higher-bit transfer](im-results/psl2-uniform-higher-bit-transfer-agent21.md): for fixed odd d>=3,r>=1, M=d*2^(r-1)-2, every q=2^s with d|q+1 and s>=d+3M has exact split (2^r*d*(q-1),q*(q+1)/(2^r*d)). Independent Artin-Schreier root equations and a polynomial norm bound ensure common normal and exceptional additive complements. No search needed for the asymptotic range.
- [Prime-field full-torus theorem and odd-extension nonsplit theorem](im-results/psl2-full-torus-agent21.md): every PSL2(p) with (p-1)/2 or (p+1)/2 prime has CFS, without a size bound. The nonsplit construction works also over odd extension fields when the full field order belongs to the opposite factor; the split construction covers every divisor in prime fields, including those not handled by the new grid.
- [Subgroup-doubling matching theorem](im-results/subgroup-doubling-matching-agent21.md): any subgroup H of even index gives an exact split of size 2|H|. This handles all 4d splits for even PSL2(q) with d dividing q+1.
- [Involution fold](im-results/psl2-odd-71-79-agent21.md): a normalizing subgroup commuting with the searched factor can be absorbed on the opposite side, reducing the double-coset count.

- [Uniform invariant-projective-transversal theorem](im-results/psl2-projective-transversal-agent21.md): for H of order h and nonsplit e=(q+1)/d, an invariant exceptional set of size t<=d with h|(d-t) suffices for exact factor size he when q>16(h+M+1)^2 d^(2M), M=max(1,h,t). Tame Kummer cover realizes arbitrary prescribed colors; includes new mixed-torus, affine, dihedral and subfield families. [Exact independent replay](sims/verify-projective-orbits-agent21.py) of 21 residual splits at q=512,1024,4096. Also q+1 prime implies CFS by the existing Borel criterion (q=256,65536). Candidate partial theorem; reviews/priority pending.

- [Scalar-quotient vector-transversal strengthening](im-results/psl2-vector-transversal-agent21.md): for q even, h=2^r h0=|H|, d|q+1, m|q-1, h0|dm, t=dm mod h <=m, q>64(h+1)^2 (dm)^(2h), exact product X H K, |K|=(q+1)/d. Simultaneous tame color/norm prescription and Sylow-2 residue compensation remove the projective orbit-size condition. Every fixed odd split factor holds for all sufficiently large compatible fields; every fixed subgroup holds along compatible extension progressions. [Exact additional q1024 split 246 x 4364800](sims/verify-vector-transversal-agent21.py). Candidate theorem; review and priority pending.

## Exact finite cases

- [PSL(2,32) and exact k_0=2](im-results/psl2-even-factorizations-agent21.md): eight explicit reduced certificates plus subgroup criterion. [Data](im-results/certificates-32.json), [direct-product verifier](sims/verify.py).
- [PSL2(p), p=29,31,37,41,43](im-results/psl2-odd-29-43-agent21.md): 30 residual certificates.
- [PSL2(53), PSL2(67)](im-results/psl2-odd-53-67-agent21.md): 16 residual certificates.
- [PSL2(71), PSL2(79)](im-results/psl2-odd-71-79-agent21.md): 18 residual certificates with folding.

- [PSL(2,128) complete CFS and k0=2](im-results/psl2-128-complete-agent21.md): all divisors covered; the last three splits 24,48,688 have exact certificates, including a compact three-bit transfer with nonuniform additive slices. [Direct checker](sims/psl2_128_complete_verify_agent21.py).
- [Nine new q64/q128 exact residual certificates](im-results/psl2-even-64-128-partial-agent21.md): 5 for q=64 and 4 for q=128, independently replayable by direct product enumeration. The grid and bit-transfer theorems plus these certificates left three q=128 cases, now all solved by the complete q128 report; the 24 q64 residuals are reduced to 16 by the further certificates below.

- [Eight further q64 certificates](im-results/psl2-64-further-certificates-agent21.md): 35,40,80,104,105,208,273,280, including a compact nonuniform two-bit d=5 transfer for 208. All passed full product replay. Historical remaining list: 70,78,90,140,156,160,182,210,234,240,312,360,364,420,468,480.

- [Middle-invariance transfer and five further q64 splits](im-results/psl2-64-middle-invariance-agent21.md): exact sizes 78,156,160,210,240, including a single odd base tiling invariant under a four-element unipotent subgroup, giving both 78 and 156 by moving its subgroups across the cut. New orbit-cover reduction works for any finite group and reduces large even covers to much smaller weighted covers. [Direct checker](sims/verify-middle-invariance-agent21.py). All five full product replays passed. Historical remaining list: 70,90,140,182,234,312,360,364,420,468,480.

- [Dual orbit-cover search and four further splits](im-results/psl2-64-dual-fold-agent21.md): 182,234,364,468 from two compact invariant-factor certificates (each transferred by order two and four). [Standalone direct replay](sims/verify-dual-fold-agent21.py) checks all four 262080-element products. Historical remaining list: 70,90,140,312,360,420,480.

- [Transversal matching fold and two further exact splits](im-results/psl2-64-matching-fold-agent21.md): 90 and 312. The new general perfect-matching criterion transfers an extra factor of two from a subgroup-invariant factor without requiring the second involution to normalize that subgroup. [Direct checker](sims/verify-matching-fold-agent21.py). Historical remaining list: 70,140,360,420,480.

- [Quadratic-extension trace-class slices](im-results/psl2-64-trace-slices-agent21.md): new exact 70 x 3744 split, using GF(64)/GF(8), mixed-torus double-coset labels, two exceptional rows and 13 affine hyperplane slices. General ratio/parity compatibility criterion and compact witness. [Direct checker](sims/verify-trace-slices-agent21.py). Historical remaining list: 140,360,420,480.

- [Reverse involution transfer](im-results/psl2-64-reverse-fold-agent21.md): exact 480 x 546 split, by constructing a size-960 factor right-invariant under an involution and moving the involution into the size-273 factor. [Direct checker](sims/verify-reverse-fold-agent21.py). Historical remaining list: 140,360,420.

- [Arbitrary-element matching transfer](im-results/psl2-64-arbitrary-fold-agent21.md): exact 360 x 728 split. The matching-fold theorem works with any t, not only involutions; an order-65 element and the prior 45 x 5824 invariant base give a perfect matching on 1456 orbits. [Standalone checker](sims/verify-arbitrary-fold-agent21.py) verifies all 262080 products. Historical remaining list: 140,420.

- [Cubic subfield–torus theorem](im-results/psl2-cubic-subfield-agent21.md): for q=r^3, r a power of two, and any proper divisor d of r^2+r+1, an exact factor of size r(r^2-1)d exists. Relative-trace complements tile the subfield projective orbit; a common exterior fixed point for a torus transversal tiles the free exterior orbit. In particular q64,d7 gives exact 420 x 624, [direct checker](sims/verify-cubic-subfield-agent21.py). The final 140 split is certified in the complete q64 theorem below.

- [Complete PSL(2,64) CFS and k0=2](im-results/psl2-64-complete-agent21.md): final split 140 x 1872 via a 20-element subfield factor, 42 double-coset labels and seven affine rows. [Direct checker](sims/verify-cubic-subfield-140-agent21.py). All 84 unordered divisor pairs covered by 50 subgroup, 2 doubling, 3 grid/bit and 29 exact certificate cases. [Coverage and optional full replay](sims/psl2_64_complete_verify_agent21.py).

All odd prime fields through p=83 are covered by analytic or finite proof; 72 prior direct certificates across ten complete finite cases, plus seven q128 certificates (including the analytic three-bit construction) and twenty-nine q64 certified residual splits. q32, q64 and q128 are complete candidate finite cases.

## Multifold and intermediate k_0

[A4 direct powers and CLT reductions](im-results/a4-direct-powers-and-clt-agent21.md): every A4^r, r>=2, is multifold (one exceptional word in the square certified by 144 distinct products, then induction); CLT groups are always 3-factorizable, and all CLT groups of order p^a q are multifold. General CLT and intermediate-k_0 questions remain unresolved.

[Affine central-buffer theorem (Agent 43)](im-results/affine-central-buffer-agent43.md): For Mersenne-prime q=2^s−1, AGL(1,2^s) × C₂^t is multifold-factorizable whenever t≥max(1,s−2); the hyperplane-coset linear system gives a special prime word, with arbitrary Q allowed as a single middle factor. Explicit order-112 exact witness. Intermediate k₀ remains open; independent review and priority pending.

[Sliding-window central-buffer theorem (Agent 14)](im-results/affine-sliding-window-agent14.md): for k>=1 with s>=2^k(2^k-1), and also k=2 for every s>=4, constructs the exact word with s-k twos, Q=2^s-1, k+1 twos on AGL(1,2^s) x C2. When Q is prime, multifold follows for t>=max(1,s-2k-1), improving the previous sufficient t>=s-2. In particular AGL(1,32) x C2 and AGL(1,128) x C2^2 are multifold. [Exact checker](sims/affine-sliding-agent14.py), 4072 cyclic windows and 173600 group products PASS. Intermediate k0 and s=7,t=1 remain open; review/priority pending.

## Next obligations

Prove the even-field family uniformly, especially mixed proper divisors of both tori and characteristic transfers outside the sufficient uniform bound; target the remaining unresolved fields q>=512 (q=256 and q=65536 follow from the Borel criterion). For odd extension fields, odd d with e>2 is not covered by the new multiplicative grid. Independent mathematical reviews and external priority assessment remain outstanding for these candidate theorems. Do not equate finite-group coverage or partial families with resolution of an original conjecture.
