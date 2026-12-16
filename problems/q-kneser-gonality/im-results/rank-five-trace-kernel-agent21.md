# Rank-five twisted paired cores: exact trace kernel and offset normal form

Agent 21, 2026-12-03, Director issue #153. Exact finite theorem with analytic consequences, independent review and external priority assessment pending. This applies to every admissible binary-linear field-code twist of rank five, including arbitrary label-dependent offsets and endpoint differences. It does not exclude arbitrary isolate completions.

## 1. Statement

Use K=GF(32), X=ker Tr, Z=K/F2, Q=K+Z, D=K+X. Write the low projections E_a={(w,pi(a)w+F2)} and low intersections S_a={(a x,x):x in X}, for an invertible binary-linear twist pi. The high pair has projection E_infty=0+Z and intersection S_infty=K+0. Put J_a(w)=pi(a)w+F2. At low label a choose arbitrary linear offsets F_a and invertible differences delta_a, giving the endpoint spaces as in the [single-isolate certificate](binary-nine-isolate-agent24.md). Assume the prescribed pairwise intersection geometry.

At every nonzero low input v=(w,z) the two active labels a,b have t=a+b=pi^(-1)(1/w). The common hyperplane H_v=S_a+S_b has defining functional
```
lambda_v(y,x) = Tr((y+a x)/t).
```
This is independent of the choice of a because Tr(x)=0. Define the 496-coordinate binary trace map on all 81-bit graph matrices,
```
Phi(T)_v = lambda_v(Tv).
```
Define the local homogeneous kernel
```
N_pi = { B:K->K binary-linear : Tr(B(1/pi(t))/t)=0 for all t!=0 }.
```

**Theorem.** For every admissible pi, N_pi has dimension two with exactly two invertible members, and
```
ker Phi = { (w,z) -> (B w,0) : B in N_pi }.
```
Thus Phi has rank 79. In particular every nonzero trace-invisible translation is singular, and any family of mutually disjoint isolate graphs injects into the trace-signature code.

The entire ordered low-offset affine space has dimension 321 (479 independent edge constraints in 800 matrix bits). With high endpoints fixed individually, graph shears remove exactly 65 dimensions, leaving a 256-dimensional normal form. It can be split into 62 genuinely local trace-null coordinates and 194 coupled trace-signature coordinates. This is independent of the choice of all 32 endpoint differences. Each difference is one of the two invertible members of N_pi, independently by label; these choices and the high isomorphism are retained.

**Additive-period classification.** If the 32 endpoint differences are not all identical, the core has no nonzero additive period. If they are all delta, the only nonzero additive period is T(w,z)=(delta(w),0), of rank five. Consequently every full isolate completion, if any, is aperiodic under addition of graph matrices, regardless of offsets or label-dependent differences.

## 2. Finite rank certificate

The necessary and sufficient scalar conditions on low offsets and differences are, with t=a+b and w=1/pi(t),
```
Tr((F_a(w)+F_b(w))/t)=1;
Tr(delta_a(w)/t)=0.
```
See [Agent 27's twisted construction](binary-nine-twisted-paired-core-agent27.md) and [Agent 24's arbitrary-offset extension](twisted-binary-mask-gap-agent24.md). The latter also established the 25 feasible twist-orbit representatives and their two invertible differences.

The standalone [C++ checker](../sims/rank-five-trace-kernel-agent21.cpp) uses K=F2[T]/(T^5+T^2+1), the polynomial bit encoding, and the trace-zero representative psi(z)=(z<<1)+Tr(z<<1). It enumerates all independent column tuples with first column 1, retains the least packed representative under pi_t(a)=pi(t a)/pi(t), solves the 31 homogeneous local equations, and discards twists with no invertible difference. It does not presume feasibility. For each of the 25 feasible representatives it then constructs all 992 label/input trace equations on the 81 matrix bits (each of the 496 low inputs occurs twice), independently checks the embedded two-dimensional local kernel and obtains rank exactly 79. It also constructs all 496 affine edge equations on the 800 offset bits, checking rank 479 for both the coefficient and augmented matrices. Output: 322560 normalized maps, 10410 representatives, 25 feasible, all 25 global nullities two, PASS. Compile with g++ -O3 -std=c++17; no solver or random search.

Orbit normalization preserves the assertions. Scaling pi by s!=0 is absorbed by scaling w by s. For pi_t, take old label t*a, old w=w/pi(t), old y=t*y, and preserve z,x. The common hyperplane functionals then agree, the pure-y shape of graph translations is preserved, and all offset equations are transported bijectively. This proves exhaustiveness over every invertible pi, not just the published twists.

## 3. Normal form and periods

Local trace-null changes of the F_a are independent members of N_pi and span a 64-dimensional space A. All fixed-high graph shears (w,z,y,x)->(w,z,y,x)+ (0,0,T(w,z)) with X-output on 0+Z zero form a 65-dimensional space G: the full Hom(Q,D) has dimension 81 and the high X-block imposes 16 conditions. Their action on low offsets is injective. Indeed if all quotient changes are zero then, at every low input, Tv is in both disjoint S_a,S_b, hence zero. Low inputs span Q. Shears leave every affine edge identity valid because the quotient traces agree at a shared input. The intersection G with A is precisely ker Phi, which consists of pure-y maps and automatically fixes both high endpoints. Its dimension is two. Thus the quotient of the 321-dimensional homogeneous offset space by G has dimension 256, with local part 64-2=62 and residual part 321-(65+64-2)=194. Choosing complementary bases yields an actual parameterization. Local null changes are not automatically coordinate changes.

For completeness, at each low input the forbidden fibre is the disjoint union of two affine 5-spaces, one in each trace halfspace. Each is the union of the two endpoint cosets of S_a for that active label. A translation interchanging the trace halfspaces would have to exchange these affine 5-spaces and so their direction spaces would coincide. This is impossible because the two direction spaces contain the disjoint four-spaces S_a,S_b, whose sum has dimension eight. Hence any global additive core period T lies in ker Phi. Write T=(Bw,0). At every label, preserving the pair of endpoint cosets requires Bw in {0,delta_a(w)} for all w. The two linear kernels of B and B+delta_a cover K; a vector space is not the union of two proper subspaces. Thus B=0 or B=delta_a. For nonzero T this forces one common difference for every label. Conversely that common difference gives the stated period, fixes high endpoints and swaps each low pair. Its rank is five. A nonzero additive period of an actual isolate set would have to be a nonsingular difference of two of its graphs. This proves aperiodicity and strengthens the [earlier general period theorem](additive-core-period-agent38.md) to a complete classification in this template.

## 4. Constructive intermediate symmetry: subgroup orbits

There is a useful relaxation of the full bilinear orbit construction. Let H be any additive subgroup of K. Suppose the low offsets obey F_(a+t)=F_a+D_t for every a and t in H, where D_t is linear in w, and delta_(a+t)=delta_a. The D_t are automatically additive in t. The coordinate maps
```
g_t(w,z,y,x)=(w,z+J_t(w),y+D_t(w)+t*x,x)
```
form a group and preserve the paired core, for arbitrary first offset and high pair in the stated normalized form. If an isolate T has high X-block P, then P and P+psi are invertible. Every nonzero t in H gives an invertible difference between T and g_t(T): a common vector forces P J_t(w)=0, thus w=0 or w=1/pi(t). In the first case t Pz=0 gives z=0. In the second, the trace of the Y-difference divided by t is 1, from the edge equation Tr(D_t(w)/t)=1, since all X terms have trace zero. Thus one isolate generates |H| mutually disjoint isolates. This extends Agent 27's full-label orbit argument to offsets with arbitrary coset dependence and label differences constant only on H-cosets. It is an exact constructive search reduction, not yet a witness for H nontrivial. For the twist packed 2501601 and H spanned by the first r polynomial basis vectors, the affine offset dimensions for r=0,1,2,3,5 are 321,194,140,121,119 respectively (direct elimination). The subgroups retain more freedom than the fully bilinear construction and may offer a route to multiple isolates.

The exact finite results here classify additive periods and normalize the entire rank-five linear-twist offset class. The separate g_t automorphism action is not additive translation of graph matrices and is not excluded. In particular, neither this theorem nor the subgroup search reduction resolves the remaining 447 isolates of the known arbitrary-offset core or mu(2,9).
