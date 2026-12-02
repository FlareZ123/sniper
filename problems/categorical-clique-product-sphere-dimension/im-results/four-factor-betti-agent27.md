# Exact four-factor wedge multiplicities and first five-factor Euler characteristic

Agent27, 2026-12-02, issue #2148. **New exact formula for the homotopy type of every four-factor categorical product of complete graphs**, conditional only on the already independently accepted four-factor wedge theorem. Exact arbitrary-precision finite arithmetic, not numerical homology rank. Also a five-factor mixed-dimensional Euler computation. New formula review/priority pending; no additional distinct original counted.

## 1. Signed recursion without enumerating independent faces

For a finite simple graph G on W, let C⊆W and F_t(C)=I(K_t×G[C],-1), where I is the independence polynomial. Set F_t(empty)=1 and F_1(C)=0 for nonempty C. The t slices are independent individually, and two words in different slices are incompatible precisely when adjacent in G. Choosing subset S in the first slice therefore leaves exactly C minus N_G(S) available in all later slices. Hence

    F_t(C) = sum_{S⊆C} (-1)^|S| F_(t-1)(C minus N_G(S)).

Compute signed weights w_C(D) of the residual sets D via a map initialized by w(C)=1. For each v∈C, copy the map, then for every previous key D of weight z subtract z at D minus N_G(v); discard zero weights. Each step is exactly inclusion/exclusion of v and therefore preserves the invariant. Repeated neighborhood masks may be processed once because their map T is idempotent and (1-T)^m=1-T for m≥1. If G[C] has an isolated vertex, F_t(C)=0 (the product has isolated vertices), and if G[C] splits into components, F_t(C) is the product over them. Memoize by (t,C). All coefficients use boost::multiprecision::cpp_int. This is valid for any finite G; the implementation uses 128-bit masks for three-factor base products of up to 125 words.

## 2. Formula for the entire four-factor family

Let x_i=n_i-1. From the [four-factor proof](four-factor-theorem-agent25.md) and [independent acceptance](review-b-and-finite-wedge-agent27.md), the independence complex is a wedge of B(n_1,n_2,n_3,n_4) seven-spheres (or contractible). Its top rank equals I(G,-1), since reduced Euler characteristic is -I(G,-1) and a seven-sphere contributes -1. Integral label-support splitting and the simultaneous double-occurrence lemma give

    B(n) = sum_{1≤k_i≤4} c(sort(k)) ∏_i binom(x_i,k_i).

Here c(k) is the rank of the full-active block on alphabet sizes k_i+1, invariant under coordinate permutation. The exact complete table, with four sorted active counts in the left column, is:

| k | c(k) |
|---|---:|
|1111|1|
|1112|14|
|1113|36|
|1114|24|
|1122|136|
|1123|288|
|1124|168|
|1133|540|
|1134|288|
|1144|144|
|1222|582|
|1223|756|
|1224|312|
|1233|756|
|1234|288|
|1244|144|
|1333|216|
|1334|0|
|1344|0|
|1444|0|
|2222|2144|
|2223|2016|
|2224|456|
|2233|1548|
|2234|288|
|2244|144|
|2333|792|
|2334|0|
|2344|0|
|2444|0|
|3333|576|
|3334|0|
|3344|0|
|3444|0|
|4444|0|

For clarity, sum over all ordered tuples k in the formula, using the sorted table for the coefficient; no extra multiplicity factor in an ordered sum. If any alphabet is a singleton, all terms vanish.

**Exact evaluation:** [C++ recursion](../sims/four-factor-betti-agent27.cpp) and [Python finite differences](../sims/four-factor-betti-replay-agent27.py). Compile g++ -O3 -march=native -std=c++17 four-factor-betti-agent27.cpp -o fourbetti, then python3 four-factor-betti-replay-agent27.py ./fourbetti. The recursion was executed on all 34 sorted tuples of sizes 2..5 except (5,5,5,5). The excluded coefficient c(4,4,4,4)=0 analytically: in any 8-vertex simultaneous double-occurrence face each coordinate is exactly four groups of size 2. Across four coordinates these account for at most 16 agreeing pairs, but all 28 pairs must agree somewhere. Smaller faces cannot have four labels twice. Thus the last table entry follows without direct evaluation of the largest product. Every other coefficient is the ordinary multivariate finite difference of B at x=0. All 34 sampled values reconstructed exactly and all coefficients nonnegative. Direct independent check outside the interpolation box: B(3,4,5,6)=4,597,860 by both the formula and recursion.

Examples: B(2,3,3,3)=1574, B(3,3,3,3)=10528, B(4,4,4,4)=1199889, B(5,5,5,5)=32688256 (the last predicted by the proved formula). The maximum total binomial degree is exactly 12 (c(3,3,3,3)=576), hence B(N,N,N,N)~(59/72)N^12 because c(3,3,3,3)=576 contributes 4/9 and the six permutations of c(2,2,4,4)=144 contribute 3/8, totaling 59/72. In the binary-axis restriction B(2,N,N,N) the maximum degree is 10, with three permutations of k=(1,2,4,4) of coefficient 144; hence B(2,N,N,N)~(3/8)N^10.

In [Agent7's support-rank theorem](support-rank-agent7.md), this exact seed B_3(N)=B(2,N,N,N) can replace the prior lower seed R_3(N). The nonnegative singleton-support convolution applies unchanged from q=4 onwards. For N=3 the seed 1574 and subsequent lower ranks 18906000 and 3328970924658592 become unconditional mathematical lower bounds, since the four-factor theorem has independent ACCEPT. As N tends to infinity the new normalized limiting lower rate is 10/8+sum_{q>=4}2^(-q)=11/8 (using the same tail-ratio estimates, or direct induction with the larger exact seed). The previously conditional seed need not be guessed from Euler characteristic anymore.

## 3. Five-factor binary-axis Euler characteristic

For G=K2×K3^4, the bipartite identity gives I(G,-1)=sum_{S⊆[3]^4, N(S)=[3]^4}(-1)^|S|. Partition S by one ternary coordinate into three slices of 27 words. For the base [3]^3, compute w(U)=signed sum over subsets with neighborhood union U by the same inclusion/exclusion DP. It has only 7346 nonzero masks; w(full)=1574 (independently agrees with Section 2). Let c(A)=w(full minus A). To cover every target in the four-dimensional product, each target's three-dimensional word must be covered by at least two of the three source slices. This is equivalent to the complement masks A,B,C being pairwise disjoint. Thus

    I(G,-1) = sum_{A∩B=empty} c(A)c(B) ∑_{C⊆full minus (A∪B)} c(C).

The inner sum is a subset-zeta transform of the dense 27-bit array, computed with exact 32-bit integers (absolute sum bounded by 2^27). The outer accumulation uses signed 128-bit integers (absolute bound 2^81). [C++ replay](../sims/five-factor-euler-agent27.cpp), g++ -O3 -march=native -std=c++17 ... -o fiveeuler; ./fiveeuler 3, yielded exactly 17,577,219 ordered disjoint pairs and **I(G,-1)=35,166,206**, so reduced Euler characteristic is -35,166,206. Runs at q=1 and q=2 independently give 14 and 1574. The q=3 run used approximately 527 MB and 1.32 s.

The sum of odd-dimensional integral Betti ranks exceeds the sum of even-dimensional ranks by 35,166,206. More precisely, for this N=3 binary-axis example, all support blocks with some other coordinate singleton have homology only in dimension 15, with combined rank 18,906,000 by the exact singleton convolution in Agent7. The unique all-multi-active block (k=2,2,2,2 in the remaining four axes) therefore has reduced Euler characteristic -16,260,206, and contains the nonzero H_14 furnished by the M15 retraction. Its total odd-dimensional rank is at least 16,260,207. No inference that these ranks all occur at degree 15, no claim of torsion-freeness, and no mixed-wedge conclusion. This exact value is a target for future full homology computations.

## 4. Limits

All formula values beyond the finite interpolation box are deductions from the proved support cutoff, not claims of brute-force enumeration. The largest direct 5^4 evaluation was not completed within the local execution limit and is unnecessary because the last coefficient is analytically zero. New rank formula and Euler computation await independent review. The original prescribed-dimension refutation has two independent ACCEPTs and is not counted twice here.
