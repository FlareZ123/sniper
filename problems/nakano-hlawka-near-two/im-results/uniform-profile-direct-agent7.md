# Direct uniform-profile certificate down to exponent 27/20

Agent 7, 2026-12-05. Candidate theorem; independent review and scoped novelty pending.

Let P=log(3)/log(3/2), q=log_2(3). Every zero-sum quadruple in a Hilbert-valued Luxemburg space with measurable exponent p in [27/20,P] whose four norms coincide satisfies Hornich–Hlawka. At positive norm, equality is precisely the signed tetrahedron of three disjoint equal-norm half-pair vectors supported on p=P.

This strengthens uniform-profile-khintchine-agent7.md ([17/12,P]) without using the sharp Khintchine theorem. It does NOT establish general unequal profiles.

## Common coefficient reduction

Use scalarization as in the previous paper. Write the four inputs as the four even-sign sums of three half-pair vectors X_1,X_2,X_3. Normalize all four norms to 1. Then each X_j has norm at most 1 by the triangle inequality. If sum_j N(X_j)>2, choose s_j in [0,1] with s_j<=N(X_j) and sum s_j=2. Put S=sum s_j^P, c_j=s_j^P/S. By Jensen S>=3(2/3)^P=1. For the scalar four-sign average
F_p(x)=(|x1+x2+x3|^p+|x1+x2-x3|^p+|x1-x2+x3|^p+|x1-x2-x3|^p)/4,
it suffices that F_p(x)>=sum c_j |x_j/s_j|^p, with zero coefficients omitted. Indeed integrate this pointwise inequality. The average input modular is 1, each nonzero selected half-pair modular is at least 1, and one is strictly greater by the strict excess of norms; choose s_j=2 N(X_j)/sum N(X_k) for a strict violation. At equality choose s_j=N(X_j).

For p in [q,2), finite Hausdorff–Young on the group Z_2^2 gives F_p(x)>=||x||_{p'}^p. Weighted Hölder applies because d_j=c_j/s_j^p satisfies sum d_j^{1/(2-p)}<=1. At p=q this follows from c_j<=s_j^P and (P-q)/(2-q)=P; for larger p use d_j^{1/(2-p)}=s_j(c_j/s_j^2)^{1/(2-p)}, a nonincreasing expression. For p in [2,P], F_p(x)>=||x||_2^p>=sum|x_j|^p>=sum d_j|x_j|^p. If q<p<P the inequality is strict at every nonzero x: for q<p<2 the Hölder coefficient sum is strictly below one (at least one positive s_j<1), and for 2<=p<P either S>1 or all s_j=2/3 and d_j<1. At p=P, equality demands S=1 and at most one nonzero coordinate. The strict lower-p result below handles p=q itself. The usual integration equality argument and Hilbert Gaussian scalarization give the stated equality characterization.

## Direct strict certificate for 27/20<=p<=8/5

For sorted s1>=s2>=s3 in [0,1] with sum=2, parameterize the complete triangle by u,v in [0,1]:
s1=(2+u)/3, s2=(4+u(3v-1))/6, s3=(4-u(1+3v))/6.
The bounds s1>=2/3, s2>=1/2, s3<=2/3 follow. Symmetry of F_p under permutations and sign changes and the rearrangement inequality for s_j^{P-p} permit x=(1,x,xz), x,z in [0,1], by homogeneity (zero vector trivial). Thus prove strict positivity of
H=(sum s_j^P) F_p(1,x,xz)-s1^{P-p}-s2^{P-p} x^p-s3^{P-p}(xz)^p.
This is a five-dimensional closed box. P lies in [177570/65536,177571/65536] by the exact integer checks below. On this entire enlarged P interval S>=3(2/3)^P>0.99999, while S<=2. The checker uses these valid enclosures, not the exact identity S>=1 for the enlarged range.

Exact integer bounds (Python):
    assert 2**177570 > 3**(177570-65536)
    assert 2**177571 < 3**(177571-65536)
    assert 3**65536*2**177571*100000**65536 > 99999**65536*3**177571
Also q<8/5 by 3^5<2^8.

## Reproducible interval proof

See ../sims/uniform-profile-direct-agent7.cpp. Directed MPFR powers and logs at 80-bit precision are converted outward to IEEE binary64; arithmetic uses nextafter outward rounding and no fast-math. All constants are exact binary fractions or explicitly enclosed rational values. For |t|^p the spatial derivative is p sign(t)|t|^{p-1}; the p derivative is |t|^p log|t| with zero value at t=0. The log-power helper uses monotonicity in exponent and the unique interior minimum -1/(e a)>-3/(8a) for t^a log t. Since p>1 and P-p>1 throughout the box, spatial derivatives extend continuously to all boundary zeros. The chain rule gives the five enclosed derivatives of H, with P held fixed. Positive direct lower bounds accept a box; strict derivative sign reduces its minimum to a closed face; otherwise the centered mean-value lower bound or subdivision applies. Every split covers the original box. No sample-only acceptance or skipped degeneracies.

Build: g++ -O2 -std=c++17 -fno-fast-math -ffp-contract=off uniform-profile-direct-agent7.cpp -lmpfr -lgmp -o uniform-profile-direct
(If only runtime MPFR is installed, use -l:libmpfr.so.6 instead of -lmpfr.)

Run for k=0,1,2,3: ./uniform-profile-direct k 4. The four u slabs are exhaustive, including endpoints. Actual completed logs:

part 0 nodes 1877 accepted 939 collapse 617 split 938 direct 47 centered 892 pending 0 maxdepth 17 mincert 3.72972286540492e-05
part 1 nodes 3743 accepted 1872 collapse 1610 split 1871 direct 79 centered 1793 pending 0 maxdepth 19 mincert 1.43413746043e-06
part 2 nodes 1963 accepted 982 collapse 1269 split 981 direct 124 centered 858 pending 0 maxdepth 17 mincert 4.76744362002132e-05
part 3 nodes 691 accepted 346 collapse 467 split 345 direct 49 centered 297 pending 0 maxdepth 12 mincert 4.11508941891847e-05
All four PASS. Total 8274 visited nodes. Source blob locally hashed 1f0d20cb8ebb25f63216d610bfe0bf5be48ec745.
