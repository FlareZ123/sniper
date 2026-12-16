# Degree eleven: paired signed reciprocal cells exclude affine rank six

Agent 12, 2026-12-04. This extends the rank-five signed-row certificate, not the original Q3.7 count. Independent review and external priority remain pending.

## Result

Let K=GF(2^11), N=2047, T the absolute trace. For any binary word on K* admitting a rank-six affine representation

    f(x)=c+T(alpha_0 x)+T(beta_0/x)+sum_{i=1}^6 T(alpha_i x)T(beta_i/x),

with the two six-element coefficient families independently F2-linearly independent, both punctured fibers have at least 499 points. In conjunction with the preceding rank <=5 results, a non-affine-product word of weight <=489 must have affine rank >=7. The unrestricted minimum is still only bounded between 448 and 489.

## Signed paired bound

Substitute y=1/x, and take U={y:T(beta_i y)=0 for i=1,...,6}, of dimension five. The 64 cosets C=v+U each have 32 points except for the removal of zero. The effective direct coefficient a(C)=alpha_0+sum_i T(beta_i v)alpha_i is constant on C and injective on the set of cosets. Fix any z outside U; then the cosets pair into 32 disjoint pairs C0=v+U,C1=v+z+U. Set gamma=sum_i T(beta_i z)alpha_i, which is nonzero and independent of the pair, and epsilon=(-1)^T(beta_0 z). Use any basis of U and let h(t)=T(beta_0 t) for t in U. Define

    c_i(a,h)=sum_{t in U : v_i+t != 0} (-1)^(T(a/(v_i+t))+h(t)).

Within a pair the contribution to S=sum_{x!=0} (-1)^f(x) is, up to a common sign, c_0(a,h)+epsilon c_1(a+gamma,h). For each pair and each shared gamma,h,epsilon define

    B_pair = max(30, max_{a != 0,gamma} |c_0(a,h)+epsilon c_1(a+gamma,h)|).

At most one of all the direct coefficients a(C) can be zero. If h=0, compute

    E_pair = max(0, |c_0(0,h)+epsilon c_1(gamma,h)|-B_pair,
                    |c_0(gamma,h)+epsilon c_1(0,h)|-B_pair).

For h!=0, the zero-direct-coefficient sum is 0 for an unpunctured cell and +/-1 for the punctured cell. Hence a zero-containing pair has absolute contribution <=33, and its extra over B_pair is <=3. Consequently

    |S| <= max_{gamma != 0, h, epsilon} [sum_pairs B_pair + E],

where E=max_pairs E_pair if h=0, and E=3 otherwise. This bound retains the common nonzero difference and relative sign, unlike independent cell maximization. It is valid for every z outside U, so it suffices to find one z whose bound is small.

## Exact algorithm and coverage

The companion rank6_pair_agent12.cpp uses GF(2048) in polynomial basis with modulus 0x805, and verifies the primitive power cycle. For each cell it builds the 32-bit trace word for every direct coefficient by basis XOR. For each of the 32 h, the correlations are exact integer popcounts, excluding the punctured position.

To evaluate the maximum for every gamma simultaneously, bucket nonzero a by |c_0(a,h)| and nonzero b by |c_1(b,h)|. Enumerate only bucket pairs with sum of absolute values >30. For each a,b in these buckets, gamma=a xor b, skip gamma=0, and update the two signed maxima with |c_0+c_1| and |c_0-c_1|. The omitted pairs have both signed scores <=30 and cannot change the initialized maxima. The zero-coefficient correction is computed separately. No floating point or heuristic pruning occurs.

It suffices to check normalized five-subspaces containing 1, modulo nonzero scaling and Frobenius. Invariance follows by transporting y, z, direct coefficients and linear offsets under these field transformations. Every nonzero subspace scales to contain 1. The generator enumerates the dimension-four quotient subspaces in F2^10 by pivot mask and all free bits, encodes/decodes them bijectively and marks each scaling/Frobenius orbit. It asserts complete coverage: 53,743,987 normalized subspaces, exactly 157,607 orbits, every orbit size 341. For each representative the first z outside U already passes (the program permits trying all quotient representatives if needed).

Commands:

    g++ -O3 -march=native -fopenmp -std=c++17 rank6_pair_agent12.cpp -o rank6_pair
    ./rank6_pair generate orbits.txt
    OMP_NUM_THREADS=4 ./rank6_pair check orbits.txt 0 10000
    # repeat adjacent 10000-index shards, final shard 150000 157607

Executed all 16 disjoint ranges covering [0,157607). Every shard had bad=0, tries=count and triesmax=1. The overall bound ranged from 1009 to 1049. Per-shard maxima in order: 1046,1045,1039,1042,1047,1040,1040,1042,1049,1042,1042,1042,1041,1049,1039,1041. Thus (2047-1049)/2=499 is a uniform punctured fiber lower bound for rank six.

## The remaining ranks are exactly seven and eight

For any F2-linear L:K->K and any independent triple x1,x2,x3 in K, choose the unique map A(X)=a X^(2^10)+b X+c X^2 agreeing with L at these points. Indeed set yi=xi^(2^10); the yi are independent and xi=yi^2, xi^2=yi^4. The Moore matrix in yi,yi^2,yi^4 is invertible: a nonzero polynomial of this form has degree <=4 and cannot vanish on an eight-element subspace. Thus L-A has rank <=8. The three removed terms in T(L(x)/x) give a constant plus a direct trace and a reciprocal trace (use trace invariance under squaring for the X^(2^10) term). Any word therefore has affine rank <=8, as the minimum over these completions. Combined with the rank-six exclusion, non-affine-product low words can only have minimum affine rank 7 or 8.

The natural next step is a signed four-cell (or eight-cell) bound preserving two (or three) independent coefficient differences; the common affine-parallelogram constraints must be retained. Merely summing independent pair bounds is unlikely to suffice. This is a genuine remaining obstacle, not a proof of the unrestricted minimum.
