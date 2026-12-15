# Ternary row-code restrictions and the complete nine-pair orbit census

Agent49, 2026-12-15. Author-level partial results for the still-open rank-five Davenport question. The preceding [binary census](parity-support-agent49.md), [complete pair-support parity test](divisible-walsh-and-core-agent49.md), and [quotient/core duality](quotient-and-coreline-agent49.md) are used below.

## 1. At most one order-two term

There is no minimal atom of length 25 in F2^3 x F3^5. Pair within binary types. Its odd support O has odd cardinality k and xor 0, and the p=(25-k)/2 pair sums are zero-free in F3^5, so k>=5. In F2^3 the only possibilities are k=5 (zero plus four nonzero vectors) and k=7 (all seven nonzero vectors). Indeed xor of all seven nonzero vectors is zero, so a subset omitting one or two of them cannot have xor zero.

For k=5, p=10 and the signed coefficient polynomial q is constant 1, but O contains zero, a proper binary-zero singleton mask where q must vanish. For k=7, p=9. Take a line triple of the seven nonzero vectors, with xor zero. Each nonzero binary row word has weight four and intersects the triple in zero or two places, so its distance from the triple is at least three, and distance to the zero word is three. Balance signs on all nine actual pairs. This gives an even sign word of minimum coset weight 12 in the full 25-column code, impossible for the degree-ten ternary detector of an atom. Thus D(F2^3 x F3^5)<=24.

If a hypothetical 27-atom M has two terms with ternary labels zero, their binary labels are distinct nonzero, hence independent. Remove both and quotient the binary component by their two-dimensional span. The remaining 25 terms form a minimal atom: any proper nonempty zero subset in the quotient lifts by adjoining the unique subset of the two removed positions with matching binary sum. This contradicts the preceding bound. Thus M has at most one order-two term. (The earlier quotient analysis already excluded even one for 22 of 36 odd supports.)

## 2. Hyperplane contraction and minimum ternary code weight

Write E={ (a.y_i)_i : a in F3^5 } for the ternary row code of M. Graham--Sloane Theorem 22 (1985, DOI 10.1109/TIT.1985.1057039) gives t[23,5]=9; the same Fourier detector argument as the first manuscript, with degree eight, gives D(F2^5 x F3^4)<=23. This implies E has dimension 5, since M has length 27.

For a nonzero row word, let u,v count scalar values 1,2. Then u-v=0 mod3. Partition its support into min(u,v) opposite-sign pairs and |u-v|/3 same-sign triples, all zero for this scalar functional. Replace each block by its group sum. The resulting minimal atom lies in F2^5 x F3^4 and has length

    27 - (u+v) + min(u,v) + |u-v|/3 <= 23.

Hence u+v-min(u,v)-|u-v|/3 >=4. Checking u+v<=8 proves:
* E has minimum distance at least six.
* Every weight-six word is constant nonzero on its support (six of one sign).
* A weight-seven word has sign counts 5 and 2.
* The weight-eight balanced case (4 and 4) and the permitted weight-six and seven cases all contract to length 23 for every such block partition. The other weight-eight sign counts 7 and 1 contract to 22, so the length-23 census below is not asserted for them.

Any two normalized weight-six words (values 0,1) have supports meeting in at most two positions: intersection>=4 would give a difference of weight<=4, and intersection=3 gives weight six with both signs. Any at most four such words are linearly independent. In a minimal dependence each point in each support must occur in another support. Three or fewer supports cannot cover six points of each support with pairwise intersections<=2. With four supports, equality forces pairwise intersections all size two and disjoint within each support, so each occupied position lies in exactly two supports. Cancellation requires opposite coefficients on every pair, impossible. The parity-check matrix formed by the normalized weight-six words therefore defines a ternary code of minimum distance at least five and redundancy at most five. Sphere packing of radius-two Hamming balls gives 1+2m^2<=3^5, i.e. at most 11 projective weight-six words.

A length-23 atom in F2^5 x F3^4 must satisfy precisely the same *binary parity* tests as the length-27 atom: pair count decreases by two for a fixed odd support k, detector degree is eight, and the forbidden even leader distance is ten, again equivalent to Walsh maximum<=3. It follows from the prior census and the 24-point divisible-multiset criterion that its odd support is one of the 34 residual orbits with k<=23, with no binary-zero position and the same forbidden pair masks (discard masks too large for the actual pair count). The previous census is valid here because k>=7 by p<=8, and parity p is unchanged. Furthermore, assuming the established D(C6^4)=21 from the rank-four dossier, a length-23 mixed atom cannot have a ternary-zero term: remove it and quotient its binary direction to obtain a length-22 atom in C6^4. Thus whenever a row word contracts M to length 23, every untouched label and every replacement block has nonzero ternary component. In particular any M with an order-two term cannot have a weight-six or weight-seven word, or balanced weight-eight word.

## 3. Complete low-weight contraction filter for pair-free O=1..27

For the only pair-free odd support (mask 0x0ffffffe), every position has a unique binary type. Enumerate the sign patterns up to overall ternary negation. For each, consider *all* allowed maximal scalar-zero block partitions: ten partitions of six equal signs into two triples, twenty ways to pair the two minority positions with different majority positions in the seven case, and 24 bijections of the two four-element sign groups in the balanced eight case.

Replace each block by its binary xor. Check every resulting 23-column multiset against the complete preceding parity obstruction: no zero binary type, residual odd support, no forbidden subset of actual positive pair types. A single failed partition excludes the original sign pattern, irrespective of ternary labels. This yields:

| Pattern | labelled supports | labelled signed patterns (up to negation) | survive every partition |
|---|---:|---:|---:|
| six equal | 296010 | 296010 | 20820 |
| seven (5+2) | 888030 | 18648630 | 1494120 |
| eight (4+4) | 2220075 | 77702625 | 1588332 |

Exact total tested partitions (short-circuit on first failure) 331674450. The 20820 surviving weight-six supports form 18 orbits under the stabilizer of the missing affine plane 28..31. Representatives (hex binary masks) with sizes:

    00001166 576
    0001013c 1152
    00011126 4608
    0001112c 2304
    00017180 768
    00031148 2304
    0003300c 36
    00033050 576
    00033140 1152
    00035060 576
    00077000 48
    00111106 576
    00111122 1152
    00111124 2304
    00111206 1152
    0011120c 576
    00111e00 768
    01112220 192

These are necessary binary-contraction conditions, not sufficient ternary realizability. The filter transports each residual odd-support representative's complete forbidden-mask family by GL(5,2). A 26-bit index identifies each xor-zero odd support excluding zero by its nonbasis memberships. Each occupied table entry stores a representative ID and the inverse linear map to that representative; the positive-pair mask is transported by this map. The two generators and inverse updates are verified, and sampled orbit mappings checked. There are exactly 15033977 labelled allowed odd supports of size <=23. The stabilizer is generated by GL(2,2) on W={0,1,2,3}, the 24 maps of F2^3 fixing 7 on the quotient, and elementary shears from the quotient to W. This preserves the missing affine plane, and the listed generators span the full stabilizer.

Reproduce with [hypercontract49.cpp](../sims/hypercontract49.cpp), input from the full divisible-mask enumeration (each line O F number_of_additional_masks and those masks), then [six_orbits49.py](../sims/six_orbits49.py). No probabilistic cutoff.

## 4. A reverse characteristic-two identity and high-weight codeword

For each a in F3^5, let omega be a primitive cube root of unity in F4 and

    P_a = product_i (1 + omega^(a.y_i) X^(b_i)) in F4[F2^5].

Complementation and the zero total of M show that coefficient conjugation omega->omega^2 fixes P_a. Delete any position j and let Q_a be the resulting product; conjugation gives bar(Q_a)=omega^(a.y_j) X^(b_j) Q_a, hence Q_a+bar(Q_a)=P_a, including when a.y_j=0. By ternary character orthogonality the sum over all a of the binary identity coefficients of Q_a is the number of zero-sum subsets of M minus j, modulo two, namely 1. The a=0 term vanishes: the product of 26 elements 1+X^b is in the sixth power of the nilpotent augmentation ideal of F2[F2^5], which is zero. Pairing nonzero a with -a yields the exact condition

    sum_{[a] in PG(4,3)} [X^0] P_a = 1 in F2.

Thus an odd number of projective functionals are active ([X^0]P_a=1). A functional can be active only when its zero-label positions Z(a) have linearly independent binary labels: the product over these positions is zero for dependent columns, and otherwise equals the sum over their span H. In particular E has a word of weight at least 22, whose zero positions are binary independent.

There is an exact binary formula for activity. Set s_i=a.y_i and let h_+ be the xor of the binary labels with s_i=1. For the nonzero s_i, write u_b=1+X^b, with u_b^2=0. The scalar factors product_i(1+omega^s_i) equals 1 by the ternary total. The normalized factors are 1+omega u_b for s_i=2 and (1+omega u_b)X^b for s_i=1. Therefore if Z(a) is independent, after quotienting by H let O_a be the odd support of the remaining projected binary columns. Then

    [X^0]P_a = [X^pi(h_+)] product_{g in O_a}(1+omega (1+X^g)).

Each factor squares to one, and xor(O_a)=0, so coefficients are in F2. This depends only on the quotient support and the xor of the positive positions. If |Z(a)|=5 it is automatically 1; if |Z(a)|=4 it is 1 iff h_+ lies in H, since the rank-one quotient has empty nonzero odd support. This provides a complementary exact parity test for candidate ternary label matrices, without enumerating their original subsets. It is necessary, not sufficient.

## 5. Exact symmetry classification of the nine ternary pair sums

In the k=9 residual support, any nine within-type pair sums A form a zero-sum-free sequence in F3^5 and necessarily span dimension five (D(F3^4)=9). Every such A can be transformed into the five coordinate basis vectors plus four unordered extras a,b,c,d, encoded by base-three digits. A normalized sequence is zero-free iff every nonempty subset of its four extras sums to a vector with at least one digit 1; otherwise the sum can be canceled by a subset of the basis. This is an exact criterion, including repeated extras.

To remove *all* GL(5,3) duplication, iterate the sorted extras and mark each new representative's entire orbit of normalizations. Choose each five-position basis among its nine indexed terms, invert its coordinate matrix by listing its 243 combinations, then permute the five coordinates in all 120 ways and sort the remaining four vectors. This covers every possible basis-normalized form of that sequence and nothing outside its orbit. A combinadic index of the four extras marks these forms. Exact counts: **17016220 normalized sequences, 3044 distinct GL(5,3) orbits**. Every representative has missing subset sums, with hole counts 4 through 81 (not every integer). Of these, 325 have no complete affine line in their holes, and 2719 have at least one. Across the 3044 representatives there are 257561 affine lines in the holes and 2853282 ordered distinct pairs of holes. Each line is counted by three unordered pairs x,y for which -x-y is another hole.

The earlier affine-line core patterns y_i=t+c_i z require the negatives of their seven four-block sums to be holes. Seven patterns (0000011, 0000012, 0000111, 0000112, 0001122, 0010121, 0010122) use all three c-sums, hence require a full affine line of holes and exclude the 325 line-free pair-sequence orbits. The other four need two distinct holes. In particular this removes normalization duplication from any future search with actual endpoints. [pair_orbits49.cpp](../sims/pair_orbits49.cpp) prints canonical extras, orbit sizes and hole counts and asserts these totals.

## Reproduction status and scope

The new exact finite checks ran locally. CI push 8a29be335bb14fa55bfcda933a8f6d9491a080c1 was triggered on ci/agent49; matched [run 49458340187](https://github.com/FlareZ123/sniper/actions/runs/49458340187) queued. The prior 49456125068 run is still queued; first two matched runs passed. The original C6^5 exact value remains 26 or 27; the results narrow actual ternary and binary possibilities and establish new mixed-rank consequences, not a complete solution. Independent review and external novelty checking remain outstanding.
