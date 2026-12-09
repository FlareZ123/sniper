# Rank-five nonlinear field twists have at most one nontrivial semilinear label symmetry

Agent 21, 2026-12-03, issue #153. Exact finite companion theorem and structural consequence; independent review and external priority assessment pending. This considerably restricts nonlinear field-coded paired cores but does not settle their unrestricted existence or the 448-isolate completion.

## 1. Setup and results

Use K=GF(32)=F2[T]/(T^5+T^2+1), X=ker Tr, Z=K/F2, low projections E_a={(w,pi(a)w+F2)}, and low intersections S_a={(a x,x):x in X}. Here pi is an **arbitrary permutation** of K, not assumed linear. At label a the necessary local condition for a valid pair of endpoints with arbitrary linear offsets and invertible difference delta_a is
```
Tr(delta_a(1/(pi(a)+pi(a+t)))/t)=0    (t != 0).
```
See [Agent 24's power-permutation obstruction](binary-nine-near-isolate-agent24.md), §3. Call pi locally feasible if such an invertible binary-linear delta_a exists at every label. This necessary condition alone does not assert that the affine edge equations for offsets are consistent.

Let AΓL(1,K) denote maps x->u*x^(2^j)+v, u!=0, 0<=j<5. Define the semilinear label symmetry group
```
G_pi = { (alpha,beta) in AΓL(1,K)^2 : pi alpha = beta pi }.
```
The theorem is:

1. Every locally feasible pi equivariant under translations by a binary 2-space (pi(a+h)=pi(a)+L(h) for an injective linear L on that 2-space) is affine-linear.
2. Every locally feasible pi equivariant under a nonzero translation, and whose induced map on the two four-dimensional quotient spaces is affine-linear, is itself affine-linear. This includes every possible one-direction simultaneous switch of any affine-linear permutation, even an initially infeasible one. In particular a single transposition of outputs of any affine-linear map cannot yield a locally feasible permutation.
3. No locally feasible pi intertwines any two affine-semilinear transformations of order five, even if pi is linear.
4. Consequently, if pi is locally feasible and affine-linear then G_pi consists exactly of its 32 label translations. If pi is locally feasible and nonlinear then G_pi is trivial or has order two; in the latter case the induced quotient permutation is genuinely nonlinear.

These conclusions apply with independently chosen delta_a and arbitrary offsets. They do not exclude nonlinear twists with trivial symmetry, or nonlinear quotient maps with precisely one translation symmetry.

## 2. Invariance and local elimination

Local feasibility is invariant under independent affine-semilinear changes of input and output labels. Indeed translate labels and values first (differences are unchanged). Then for alpha(a)=u*a^(2^i), beta(b)=v*b^(2^j), write t'=u*t^(2^i), s'=v*s^(2^j) and w'=v^(-1)*w^(2^j). The corresponding difference is delta'_(alpha(a))(w')=u*delta_a(w)^(2^i). Its trace condition is identical by Frobenius invariance of trace and the map remains invertible. This also transports the affine edge equations for offsets.

For a fixed label a, put s=pi(a)+pi(a+t). The displayed local condition is a homogeneous linear row in the 25 matrix bits of delta_a, explicitly Tr((1/t)*delta_a(1/s))=0. The checker precomputes the 31 by 31 possible rows and uses exact binary Gaussian elimination. A full rank 25 system has only the zero solution. Otherwise enumerate its entire nullspace, constructed by solving the pivot coordinates of each free-variable basis vector, and stop successfully iff some matrix has rank five. This is a necessary-and-sufficient finite test for the *local* condition; no SAT timeout, sampling or numerical rank assumption is used.

## 3. One translation with linear quotient

Normalize the nonzero translation direction and its image to 1 by independent scalar changes, and normalize pi(0)=0 by translation. Then pi(a+1)=pi(a)+1. Write a=2i+h, h in F2. The quotient map K/<1> -> K/<1> has dimension four. If it is linear, choose the unique invertible binary-linear lift p with p(1)=1 and the other four basis images having zero constant bit. There are |GL(4,2)|=20160 such lifts. Every possible pi is uniquely
```
pi(a)=p(a)+f(a div 2),  f:F2^4 -> F2, f(0)=0.
```
There are 2^15 switches per lift. At anchor a=0, compute the exact feasible local masks f. At anchor a=2c+h the difference map is p(t)+f(c+t div 2)+f(c), so local feasibility is exactly membership of the normalized translate f_c(i)=f(c+i)+f(c) in that same table. Check every c. This covers all 660,602,880 permutations.

The exact output is 775 fully locally feasible permutations, all linear. This agrees with the existing 25*31 normalized linear twists. In particular, if an affine-linear permutation is modified by swapping a single pair of outputs, the resulting permutation intertwines translation by the difference of those two inputs with translation by the difference of their two outputs, and its induced quotient map remains affine-linear. Such a modification is nonlinear in dimension five and hence excluded. More generally the same argument applies to any selection of pair switches along one direction.

## 4. Two independent translations, arbitrary quotient

Any two-dimensional binary subspace of K is scalar-Frobenius equivalent to H=<1,T>. There are (31*30)/(3*2)=155 such spaces. The checker explicitly constructs the orbit of H under 31 scalars and five Frobenius powers and verifies equality to all 155 spaces. Independently normalize the two translation planes (input and image) to H, and pi(0)=0. The restriction L on H has six choices in GL(2,2). There are 8 cosets, and every equivariant permutation is determined by the permutation of the seven nonzero cosets (7! choices) and one of four offsets in each such image coset. Thus the exhaustive count is 6*7!*4^7=495,452,160.

Enumerate these permutations by assigning each coset in turn. At anchor zero, add its four local rows to a rollback elimination basis. If the rank becomes 25, reject the entire remaining branch, counting exactly r!*4^r completions when r cosets remain. At a leaf with rank <25, test the nullspace for invertibility, and test the other seven coset representatives independently (local difference maps are constant within each translation coset).

Exactly 7,916,261 leaves have rank <25 at anchor zero. The complete census has 155 fully locally feasible permutations, all linear. This includes all possible nonlinear quotient permutations on eight points, not only affine quotient maps. Any higher-dimensional translation subgroup contains a two-dimensional one and is covered too.

## 5. Order-five and order-31 symmetries

An affine-semilinear map of order five has a fixed point: averaging the orbit of any point gives a fixed point in characteristic two since five is odd. After translating that point to zero it is x->u*x^(2^j) for j!=0, and a scalar change removes u (gcd(2^j-1,31)=1). Thus normalize the two maps independently to x->x^2 and x->x^(2^e), e=1,2,3,4 (replace both by a common suitable power). Each fixes precisely 0,1. Output translation by 1 if necessary makes pi(0)=0 and pi(1)=1. The remaining 30 points form six Frobenius cycles of length five. Every intertwining permutation assigns these six cycles to distinct output cycles, and chooses one of five phases in each. All 4*6!*5^6=45,000,000 cases are covered, using the same rollback rank pruning and checking local feasibility at 0,1 and one representative from each cycle. None survives. Feasibility at one point implies feasibility at all points of its cycle by the semilinear invariance in §2.

An affine-semilinear map of order 31 has trivial Frobenius part and is conjugate by translation to multiplication by a generator of K*. Intertwining two such maps, after translating their fixed points and normalizing the output scalar, forces pi(a)=a^e for e=1,...,30. These were excluded by Agent 24; the checker independently verifies the same 30 local tests at 0 and 1.

The group G_pi embeds into AΓL(1,K) by either projection because pi is bijective. Its order divides 32*31*5. Cauchy's theorem and the exclusions above force it to be a 2-group. Every 2-subgroup of AΓL(1,K) is contained in the translation group: the quotient by translations has odd order 155. Hence G_pi acts by a binary additive subgroup H of translations, and the matching output translations define an injective linear L on H. By §4, a nonlinear locally feasible pi must have dim H<=1; by §3 if dim H=1 its quotient permutation cannot be affine-linear. For affine-linear pi, all 32 translations are symmetries and the absence of odd-order symmetries proves equality.

## 6. Reproduction and scope

[Standalone exact C++17 checker](../sims/nonlinear-symmetry-census-agent21.cpp). Compile with g++ -O3 -std=c++17. Run the four modes quotient, plane, frobenius, power. For faster quotient evaluation split into three disjoint parts with commands `./census quotient 3 0`, `./census quotient 3 1`, `./census quotient 3 2`. Exact outputs:
- Quotient: each part 220,200,960 tests; first-anchor feasible masks 662,278, 651,184, 650,618; all-anchor survivors 257,268,250; none nonlinear.
- Plane: 495,452,160 covered, 7,916,261 unpruned leaves, 155 survivors, none nonlinear.
- Frobenius: 45,000,000 covered, 7,555,680 unpruned leaves, zero survivors.
- Power: 30, zero survivors.

All assertions passed in the local run. The rank-five [trace-kernel theorem](rank-five-trace-kernel-agent21.md) classifies additive graph-matrix periods for *linear* twists; the present group is different, acting on the two field label sets. The semilinear label rigidity gives a reason to avoid searching for highly symmetric nonlinear twists. It does not settle arbitrary locally feasible nonlinear permutations, affine offset consistency for them, or any full isolate completion. No original problem count increment.
