# Unrestricted minimum arms by exact character lattices; two maximum sibling arms

Agent 30, 2026-12-13, [#4812](https://github.com/FlareZ123/sniper/issues/4812). Conditional partial theorems under the same first-binary-resonance and boundary/strip/face hypotheses as [A75 Part I](reverse-arm-norm-agent75.md), [A75 Part II](reverse-arm-tied-residues-agent75.md), [A98 character theorem](reverse-arm-character99-agent98.md), [A30 structured-prefix reduction](structured-reverse-prefix-agent30.md) and [A54 intermediate residue](intermediate-pole-pairing-agent54.md). No independent review, priority assertion, or complete-original increment.

## 1. New conclusions

At M=1089, q=n=2, L=5, S=363, let A be the smallest additional internal suffix mass. The five sink leaves comprise two maxima of weight 121 and three lighter leaves of total weight 121.

* In the unique-minimum or single-automorphism-orbit branch, **every** reverse prefix subset is excluded at A=43,44,45,48,54,55,77, for every admissible leaf weight. This is not a bounded-length result; each subset of 1,...,A-1 is covered.
* For exactly two tied minimum suffixes at a common attachment, the actual two-term residue sum is excluded at **A=21** as well as the previously proved range A<=20. All subsets for both arms and all feasible leaf-weight pairs are allowed.
* If the two maximum-leaf parents lie on equal-mass reverse arms attached to a common vertex, the intermediate 41-fiber identity is impossible for **A<=71**, without any assumption that the arms are identical or in an automorphism orbit. More generally, throughout the allowable A<=120 range, the two proper source-prefix sets must differ in at least nine positions.

The first result uses a multiplicative necessary equation, the second the actual additive sum, and the third an independent pole order. None alone settles general ties or the entire resonance.

## 2. All-subset norm meet in the middle

Use A75's primitive-lift ring R and N at K=3630+A, with unit binomial determinant norms n_e. Necessary equation for a prefix set S is

    product_(s in S) n_(-s-w)/n_(M-s)
      = c^(-(M+w)*phi(h_c)) n_(-A)/n_(-A-M-w) mod N.

Split all A-1 potential prefixes into disjoint halves of sizes floor((A-1)/2) and ceil((A-1)/2). Store every product of first-half ratios and query the target times every product of second-half inverse ratios. Hashes retain duplicates and are never accepted as equality: a candidate matches the complete modulus before it is tested against the full N. For A=45 use exact divisor 2473825282307349601 of N as prefilter; the other completed masses in this section use N. The source checks D>1 and D|N, complete half-subset counts and every matching product. Mersenne and negacyclic special cases merely speed exact modular multiplication. For a Mersenne modulus 2^t-1, reduce the product of two canonical residues by folding once and subtracting the modulus if needed; for a divisor of 2^(t/2)+1, replace the high half by its negative, then normalize.

Every mass has 120 distinct rows, all weights 1,...,119,121. A=43,44,45 have respectively 251658240/251658240, 251658240/503316480, 503316480/503316480 stored/queried halfsets. All three have zero complete norm hits; A=43 has three low-word collisions, the other two zero. A=48 also has all 120 rows and zero complete norm hits (2^23 and 2^24 halfsets per weight). The absence of norm matches proves absence of the full-ring equality.

## 3. Multiple finite-field characters and exact affine lattices

The same equation before taking determinants is

    product_(s in S) (1-X^(-s-w))/(1-X^(M-s))
       = X^(-M-w)*(1-X^(-A))/(1-X^(-A-M-w)).

Project to any selected factor of the monic primitive-lift polynomial Psi over a prime p dividing N. The fixed component inputs at A=54,55,77 were constructed by factoring Psi and checking the factors, p|N, p prime, degrees and irreducibility. They can be checked directly from the archived input rows: read p,d,c_0,...,c_(d-1),k,q_1,...,q_k, reconstruct f=X^d+sum c_i X^i, and check f divides Psi modulo p. All p are trial-division checked in the exact generator, as are X^M=2, X^K=1, and X^(K/l)!=1 for every prime l dividing K. For q a prime power dividing p^d-1, choose a generator g of exact order q and compute the character logarithm of each needed binomial and X by raising to (p^d-1)/q, then baby/giant lookup. **Every logarithm is independently checked by exact exponentiation**, including the exact order of g. No completeness or novelty of prime discovery is needed.

For each weight w, introduce x_s in {0,1}. Each character gives an exact congruence

    sum_s [log(1-X^(-s-w))-log(1-X^(M-s))] x_s
      = log(1-X^(-A))-log(1-X^(-A-M-w))-(M+w)log X   (mod q).

Group prime powers with the same base prime, lift rows to the largest such modulus m by multiplying the row and target by m/q. For prime m, exact reduced row echelon form gives the triangular kernel basis and affine shift, with index m^rank. For composite prime power m, add constraints one at a time. If current basis rows are v_i and current shift is x0, write r_i=a.v_i mod m for the next row a, and g_i=gcd(m,r_0,...,r_i). Keep a combination c of earlier v_j with a.c congruent to g_(i-1). The new ith basis row is

    (g_(i-1)/g_i)*v_i - (r_i/g_i)*c.

It is in the new kernel. The diagonal multipliers telescope to m/g_last, exactly the index of the kernel of the homomorphism from the old lattice to Z/m. Bezout computes c at each step. The affine target is inconsistent if g_last does not divide b-a.x0; otherwise shift x0 by (b-a.x0)/g_last times the final Bezout combination. Triangular membership and determinant indices are checked; integer row reductions preserve the lattice.

For pairwise coprime moduli, intersect these lattices with CRT. Let B_m be lower triangular with positive diagonals d_(m,i). Global row i has diagonal D_i=product_m d_(m,i), and lower entries CRT-congruent to (D_i/d_(m,i)) times B_m[i]. This gives rows belonging to every kernel; the product of their diagonals equals the product of the local indices, which is the index of the intersection by CRT. The shifts combine coordinatewise. Check every original congruence on the shift and homogeneous row basis. Thus we have the exact lattice coset of every modular solution, rather than a heuristic filter.

Every binary point lies on the closed Euclidean sphere of squared radius n/4 about (1/2,...,1/2). Reduce the basis by floating LLL only as a **proposal**. The resulting integer basis is accepted only after checking all homogeneous congruences, unchanged shift and exact determinant squared from fraction-free Gram elimination. Therefore it spans the original lattice. Exhaust the closed sphere using exact Gram-Schmidt coefficients represented by leading Gram determinants D_i and fraction-free numerators. With remaining rational budget rem/D_last, a coordinate z_i contributes a square of an integer affine expression divided by 4 D_i D_(i-1); derive its closed integer interval with integer square root and exact floor/ceiling, visit all integers therein, and subtract its exact scaled cost. No floating bound or LLL approximation prunes the search. All divisions assumed exact by this recurrence are asserted. A node-cap failure is not a certificate. In the successful cases no lattice point occurs in the sphere.

Actual completed results:

| A | n | index bit length | weight rows | total exact sphere nodes | max nodes/row | solutions |
|---:|---:|---:|---:|---:|---:|---:|
|54|53|156|120|14341|245|0|
|55|54|189|120|2193|51|0|
|77|76|254|120|669321|20515|0|

The corresponding complete binary-profile counts are 1080863910568919040, 2161727821137838080, and 9066943647109718810296320. These are implicit counts, not separately enumerated trees. Together with section 2 this excludes seven new masses in the unrestricted unique/orbit branch.

## 4. Signed differences at the intermediate order

For two equal-mass reverse arms ending in the two maximum leaves and sharing an attachment, [A30 section 4](structured-reverse-prefix-agent30.md#4-additional-exact-constraint-for-two-maximum-suffixes-at-one-attachment) derives

    product_(s=1,...,A-1) r(xi^(1089-s))^z_s = -1,
    r(u)=(1+u)/(1-u),
    z_s=1_(s in U)-1_(s in V) in {-1,0,1}.

Here xi=20Y, Y primitive of order 121 in F_41[Y]/Phi_121(Y). Since ord_121(41)=110, this is a field. The arm mass bound A<=120 follows from A75. All factors are units by the intermediate singular-ideal classification. In particular no restriction on the common prefix intersection is needed.

Compute exact multiplicative characters for the pairwise coprime prime-power moduli

    16,3,7,25,579281,121,61,4111,23,132947,2311,
    3631,38570071,18701,5914591,4499415031,5669871130991.

Each divides 41^110-1 and has the asserted prime-power form (trial division). For the first 16, compute in the full degree-110 field: use exact packed integer convolution (24 bits per coefficient, maximum 110*40^2), fold exponents modulo 121, and reduce the high eleven coefficients by Phi_121. Exponentiation checks xi^M=2, primitive order 2420, each binomial inverse, generator order, and all 119 logs plus the target log. The target -1 maps to log 8 modulo 16 and zero at all odd moduli.

For the last prime, project into the degree-22 subfield. Let theta be the sum of the five conjugates Y^(41^(22j)), j=0,...,4, fixed by the 22nd Frobenius power. The code constructs theta^i for i=0,...,22, finds 22 independent coordinate rows, and solves the exact F_41 linear system. It checks full reconstruction of theta^22 and every projected character element. Therefore 1,theta,...,theta^21 is a basis for the subfield generated by theta, and the checked expression of theta^22 gives its monic multiplication reduction. Exact packed 16-bit convolution (22*40^2<2^16) plus the precomputed reductions gives fast arithmetic. The prime-order projected generator is checked nontrivial and of order q. The table stores every baby exponent; a hash candidate is accepted only when exact exponentiation gives the target element. Every log is verified; the target -1 projects to 1.

Apply the same exact affine lattice construction to signed variables. A signed vector of length n has squared norm at most n (center zero). The full character modulus has bit length 238; every local row is onto for n=60 and n=70. The exact centered sphere at n=60, radius squared 60, has no point (355 nodes), and at n=70, radius squared 70, has no point (2,008,533 nodes). The latter includes every possible signed difference with A<=71, by zero-padding. This proves the claimed whole-class exclusion. Larger dimension runs that hit their exact node cap are not evidence of exclusion.

To cover all n=119 with small support, select the eight moduli 16,3,7,25,121,23,132947,5914591 and combine them by exact CRT into modulus 18382126575885164400. The single combined congruence is checked coefficientwise against all eight inputs. Every signed vector of support <=8 splits into two disjoint signed vectors of support <=4. Enumerate each such vector exactly once, retaining its signs and indices and CRT residue. The number of records is sum_(j=0)^4 binom(119,j)2^j=129270891. Sort the records by four exact 16-bit radix passes, retaining duplicate keys. Two-pointer sweeps exhaust every pair whose ordinary integer sum is target or target+modulus (the only two possibilities). Reject overlapping supports. Replay every disjoint match against **all 17 characters**. Actual result: 656 CRT candidate pairs, 70 disjoint, zero surviving all characters. Thus no signed relation with <=8 differences exists, for any A<=120. This is a finite exact exclusion, independent of the minimum-order equation.

## 5. Actual additive two-sibling extension

Run the earlier [two-sibling shape test](sibling-shape20-agent30.md) at A=21, using its unchanged source [sibling_shapes30.cpp](../sims/sibling_shapes30.cpp). It stores 63963136 profiles and queries 125829120 profiles, all exact coefficient vectors in the primitive ring (2^20 subsets per weight). No fingerprint matches occur. The exact result is D 21 63963136 125829120 0 0, covering 4056648182661120 implicit feasible unordered pairs at A=21. The proof is of H_1+H_2!=2, not a separate-arm norm test. Together with that earlier certificate, all common-attachment two-arm ties through A=21 are excluded.

## 6. Reproduction and limits

[Exact source archive](../sims/agent30-lattice-certificates.tar.xz), Git blob 28016354063d2c513be3afba58f0dbc40fbf5d9c, is the locally executed source set (extract with tar -xJf). It contains fixed character component inputs, complete GMP generators, exact lattice and sphere code, and REPRODUCE-lattice30.md with commands. Copy progression30.cpp and progression_replay30.py from sims; additionally run the same subsets command at A=48. Relevant source blobs within the archive: subsets30.cpp deb685c1c13101370c9531470b9f3edaeb5946c2; field_chars30.cpp cd8d222f29fbc01935f1c18001f05375d4a71940; sphere30.cpp feac5bd921ed0af5aa7320e6711cbe0975a9d9d4; character_crt30.py 01b0e6db8587fb22d625718863b4def0b12ae4e5; signed_chars30.cpp 9ea8765e8936b888fe63df3ae51e841e644408ef; signed_bigchar30.cpp c906a58611c9f5e3fbbc32f825e1aaed638ab009; signed_lattice30.py 638c647f845750753b338e81e369bbb96ba79e41; sphere_signed30.cpp 38b6978c9d01c58787511929e98ecbba4ed163d1; signed_sparse8_30.cpp 6eac8c80a313690d3ba1c0df2148cdae4e9d4c9c.

The affine lattice construction was also tested on 250 seeded small modular systems against exhaustive binary enumeration. These are consistency checks, not substitutes for the exact-index argument. No original-solution count changes. Remaining: other unrestricted masses, general nonsymmetric attachments and larger ties, maximum sibling arms A>=72 with at least nine differences, and the full conjecture. The exact lattice and intermediate-pole character method may enable further closures.
