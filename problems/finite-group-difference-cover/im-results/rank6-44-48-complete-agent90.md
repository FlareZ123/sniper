# Complete exclusion of rank-six periodic twelve-point excess for (44,48)

**Agent 90, 2026-12-15. Author-level theorem with an exhaustive finite integer certificate; independent mathematical review and scoped priority review pending.** Let A,B cover the binary group of order2048 with |A|=44, |B|=48. The support T of odd representation excess cannot have size12 and affine rank6. This resolves the nonzero weighted-XOR case left by [the zero-XOR theorem](rank6-44-48-sx0-agent90.md). No new original-problem count. The remaining twelve-point case for this split is rank-five periodic with a six-point XOR-zero quotient.

## 1. Local annihilator and parity loss

By the twelve-point classification, T is periodic in the rank-six case, with unique nonzero period v, and the six-set S=T/<v> is affinely independent. After translating T and identifying its affine span L, write L=<v> x V, V=F2^5, S={0,e1,...,e5}. The characteristic-two annihilator identity A*T=B*T=0 holds on every L-fiber. Thus each L-fiber is even and its v-parity projection is a word of the binary code C=ann(1_S) in F2[V]. In squarefree augmentation coordinates 1_S=sum_i(1+e_i) is a generator after invertible linear substitution, so C=(1_S). Equivalently C is the span of the 32 translates of S, dimension16.

The code calculation in sims/rank6-44-48/profiles.cpp enumerates all 2^16 words by a row basis of these translates. The possible weights are 0,6,8,10,12,14,16,18,20,22,24,26,32; their XOR is 31 (sum e_i) exactly for weights2 mod4, and zero otherwise. The 32 weight-six words are translates of S. The full histogram and XOR identity are verified explicitly.

For each A L-fiber record its half-size a, number m of singleton v-fibers, and number d=a-m/2 of doubled v-fibers. A singleton graph means one lift of each point of the parity word C_A (weight m). Denote the analogous B parameters by b,n,e. Over the binary group ring, write the local indicators in the form C_A+u_v A_1 and C_B+u_v B_1, where u_v=1+[v]. Because C_A*C_B=0 and u_v^2=0, their product is

    u_v*(C_A*B_1+C_B*A_1).

The inner word W lies in C. The number of odd local representations is 2 wt(W). For the singleton graphs alone, W is in the span of shifts of C_A by the n positions of C_B and shifts of C_B by the m positions of C_A. Every choice of lift is represented by one such binary sum. The exact maximum possible weight G(m,n) is computed by row reduction and enumerating that span. Independent translations of the two words translate the span, so one minimum bitmask representative per translation orbit suffices. For mn<96 with m,n>0, the maxima (m<=n) are:

|m|n|G|
|---:|---:|---:|
|6|6|10|
|6|8|24|
|6|10|24|
|6|12|24|
|6|14|26|
|8|8|32|
|8|10|32|

Use G=0 if either word is zero, and the harmless upper bound32 otherwise. Adding doubled pairs changes the inner word by at most d*n+e*m in Hamming weight. Hence wt(W)<=min(32,G+d*n+e*m,2ab). We can round down to the allowed code weights. If both m,n are divisible by4, the XOR of W is zero: for a binary convolution of an even word with any word its XOR equals the first word's XOR times the parity of the second word. If one parity word is zero, the XOR coefficient along 31 is determined by the number of doubled pairs of that factor times the other word's half-weight modulo2. These give the stronger allowed-weight rounding in the checker. If no positive allowed weight fits, using 0 is safe (possibly weakens exclusion).

The local half-parity loss is 2ab-wt(W), a nonnegative integer. Over all A/B blocks their sum is at most38: at each output point, the sum of local odd multiplicities is at least the global odd multiplicity; globally the total representations are2112 and the odd representation support is the complement of T, of size2036. Dividing their difference by2 gives38.

## 2. Necessary global profiles

Neither factor is v-periodic: its quotient cover would have two even masses, giving excess self-convolution divisible by4 and hence odd support cardinality divisible by4, contrary to6. Since the minimum nonzero codeword weight is6, the total doubled counts satisfy dA<=19,dB<=21. Their product is at most19, by the doubled-pair representation bound 4*dA*dB<=64+12.

The quotient x,y on G/L (order32) consists of half-fiber sizes a,b. Thus x,y have masses22,24 and

    x*y=16J+F, F>=0, mass(F)=16, max F>=3.

The peak bound follows from twelve odd excess points within one L-coset. In addition, the number of positive x positions times that of y is at least32. For each quotient sum, if several contributions ab exceed16, their sum of excesses ab-16 is at most the total quotient excess there. Summing yields sum_{all pairs} max(0,ab-16)<=16.

Enumerate every multiset of nonzero local fiber types (a,m) with total half-masses22,24, m an allowed code weight and m<=2a. The profile code uses only the constraints just proved: doubled count caps/product, positive support product, aggregate local half-parity loss<=38, aggregate max(0,ab-16)<=16. There are 48614 and110569 individually admissible profiles and 8848 admissible profile pairs after these necessary tests. Ignoring singleton counts leaves 279 distinct x weight profiles and275 y profiles; all compatible pairings are retained.

## 3. Complete nonzero-XOR excess enumeration

Assume s_x!=0, with s_x,s_y the weighted XORs of x,y. Normalize them by a linear map to one of three cases: s_y=0 (type10), s_y=s_x (type11), or independent (type ind). Let P=span(s_x,s_y), H=ann(P), M=32/|P|. On H, X=2 mod4,Y=0 mod4, so for nonprincipal characters XY=Fhat has values0,+/-8,+/-16. F'=F projected to G/P has that spectrum and mass16.

Its affine support span can be translated to a linear d-flat, d here denoting the number of its points in the full affine hull (a power of two), and identified with the first d positions. On that span, every nonprincipal Fourier coefficient is 0 or +/-8: magnitude16 would mean that the character is constant on its whole positive support, contradicting full affine span. The program excess.cpp enumerates all 3^(d-1) such spectra, inverts by integer Walsh transform, and retains precisely nonnegative integer arrays of full affine rank. For d=1,2,4,8,16 there are 1,3,23,471,21509 arrays. The affine generators used in lifts.py (coordinate translations and elementary transvections) generate AGL, so orbit enumeration leaves respectively 1,2,4,8,10 representatives.

For |P|=2, split each F' weight into two nonnegative integer weights over the two points in its P-fiber. In type10 the high-character products are 0,+/-16 because both X,Y are multiples of4. In type11 they are 0,+/-8,+/-16 since X=0 mod4,Y=2 mod4. Retain all splits satisfying these tests and max F>=3. For |P|=4, type10 characters must in fact have zero F transform. If any had magnitude16, F would be supported entirely in one of its sign hyperplanes; multiplying that character by a type01 character would preserve transform magnitude, but type01 products have magnitude4 or12, whereas type11 products are multiples of8. Contradiction. Thus F' is even and each P-fiber splits into two equal total weights along the s_x coordinate; enumerate all independent splits within those halves and apply the three high-character spectral tests. No other restrictions are used. Shears from G/P into P and translations in P preserve the normalized ordered XOR directions; selecting one representative among those images is valid. The complete counts are:

|type|splits before shear reduction|representatives|
|---|---:|---:|
|10|23|12|
|11|1173|101|
|ind|544|54|

Thus any desired cover would have one of these 167 excess representatives.

## 4. Exact Fourier lift join

For each representative choose any ordered dual basis h_1,...,h_5 of G/L. The implementation greedily maximizes nonzero transform counts early, which affects runtime only. At level k project onto the first k dual coordinates; the low Walsh values are exactly the full transforms on their span. The projected weight profiles must be coarsenings of some compatible final profile pair from Section2. To enumerate all coarsenings, include zero weights to full length, merge into pairs, sort, repeat. The recursive multiset pairings choose the least remaining weight and each possible partner, using nondecreasing partner order for repeated least weights to eliminate duplicates; every pairing has such an ordering. Keep bitsets of all final profiles refining each coarsening; for x take the union of compatible final y profiles. A state is retained only if its two coarsenings share a compatible final pair.

Starting with weights22 and24 at level0, enumerate every lift of each old weight w into two nonnegative weights. Equivalently enumerate signed differences s=-w,-w+2,...,w. The newly added Walsh coset is exactly the Walsh transform of these differences. Its coefficient at h_k must have residue determined by h_k(s_x) or h_k(s_y); the other residues follow automatically from the old projected weighted XOR. For each y lift, store the tuple of its coefficients at nonzero target products, and the bitmask of its nonzero coefficients at zero target products. An x lift demands the exact divided coefficients at nonzero products (rejecting nondivisibility) and a disjoint zero-product mask. Thus the join is precisely equivalent to the full product equations on this coset. Common translations of x,y preserve F in characteristic two; keeping a canonical common-translation representative of each projected pair is valid because such a translation lifts to the full group. Every accepted state also has a compatible final profile coarsening. There are no heuristic, time, or node cutoffs.

The exhaustive join leaves no state for any of the 167 representatives (all fail at level3 or4). The positive control is a known weighted order32 cover obtained by projecting the literal order128 witness; with its actual profile admitted, the join finds a pair and verifies its full Walsh equations. This is a finite integer proof of nonexistence subject to the proven necessary constraints, not a SAT solver status or floating-point optimization result. The zero-XOR case was closed separately by the exact scalar theorem.

## Reproduction and scope

Run the following from a fresh work directory, with source paths pointing at sims/rank6-44-48:

    g++ -O3 -std=c++17 profiles.cpp -o profiles
    ./profiles
    g++ -O3 -std=c++17 excess.cpp -o excess
    ./excess
    python3 lifts.py
    g++ -O3 -std=c++17 join.cpp -o join
    ./join test
    ./join

The push-only CI workflow runs these same commands in an isolated temporary directory. The mathematical derivation uses the existing twelve-set periodic classification, elementary group-ring and Walsh identities, and exhaustive integer enumeration; it is not end-to-end Lean-formalized. The rank-five XOR-zero residual is not excluded by this theorem, and the numerical rank-eleven minimum is still open.
