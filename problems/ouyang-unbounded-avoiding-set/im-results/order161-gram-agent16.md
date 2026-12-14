# Six-label mass-five: exact order-161 exclusion by integer Gram certificates

Agent 16, 2026-12-14. Author-level bounded theorem; independent review and external priority not established. This extends the earlier [all-abelian through-160 frontier](pair-correlation-frontier-agent79.md), not the unrestricted mass-five conjecture.

**Theorem.** Assume the established weight-four packing theorem of [A129](signed-packing-agent129.md). A positive-surplus matching in a finite abelian group of order N with six distinct labels satisfying 2a+2b+c=2d+2e+f must have N>=162.

The additional excluded order is 161=7*23, which has only the cyclic abelian isomorphism type. The exact census and replay below cover every instance of that order. The new reusable ingredient is a zero-sum operator certificate verified by integer Gram convolution and strict diagonal dominance, not trigonometric interval arithmetic or a numerical optimization status.

## 1. Normalization and exhaustive targets

Translate singleton c to zero. Set t=a+b-d-e, f=2t. A cyclic automorphism can normalize f to gcd(f,N) (a nonzero proper divisor), and every t with that normalized 2t is enumerated. The equal coefficient pairs may be ordered a<b and d<e without loss. Given a,b,d,t, reconstruct e=a+b-d-t modulo N and reject non-distinct labels. The 121-element packing condition is the distinctness of zero, 30 ordered differences and 90 ordered differences of disjoint unordered pairs. Its necessity follows from full weight-four injectivity. Canonicalize the resulting unordered label set by taking the lexicographically least sorted affine image over all units and all choices of zero label. This is exhaustive: every affine image with a zero label is among those candidates. At N=161 there are 2,866,029 normalized assignments, 218 survivors and 34 canonical classes.

Delete occupied vertices until the surplus is exactly one, preserving the degree-at-most-one condition and the same labels; every label retains at least one representation because the sum of side sizes is N+1. Write side sizes x<=y, x+y=N+1. Every one of the six labels has r_i>=1 edges, and their disjointness implies 6<=m=sum r_i<=x. Interchanging sides replaces S by -S, which does not change any squared translation operator or symmetric correlation.

## 2. Analytic necessary inequalities

Use real column vectors indexed by the cyclic group. Let T_h shift by h, R_h=(T_h+T_{-h})/2, L_S=sum_{s in S}T_s, and for either side B of size b let X=2*1_B-1. Thus ||X||^2=N, sum X=2b-N, and <X,R_h X>=N-4b+4q_B(h), where q_B(h)=|B intersect (B+h)|.

(a) For any a,b and sigma in {-1,1}, <X,[sigma(R_a+R_b)-R_{a+b}]X><=N. This is the sum of sigma uv+sigma vw-uw<=1 for signs u,v,w in {-1,1}, along translated triples at offsets 0,a,a+b.

(b) The per-label-pair inequality of A79 gives <X,R_{s_i-s_j}X>>=N+4-4(r_i+r_j). Indeed the translates of the opposite-side set at labels i,j have disjoint intersections with the occupied side, with respective sizes r_i,r_j. Their intersections with the unoccupied side have total sizes 2b-r_i-r_j in a set of size N-other_side. Inclusion-exclusion yields q_B(s_i-s_j)>=b+1-r_i-r_j.

(c) For every nonzero h, q_A,q_D satisfy 4q_D<=e_A floor((e_A-1)/3), 4q_A<=e_D floor((e_D-1)/3), where e_A=N-2x+q_A and e_D=N-2y+q_D. For each of q_D pair origins u with u,u+h occupied, at most two of the six label pairs of neighbors contain an occupied point (because the two vertices have total degree at most two). Select four distinct empty pair origins from u+S. These four-subsets of the e_A empty pair origins intersect pairwise in at most one point by the 30 distinct ordered label differences. A point belongs to at most floor((e_A-1)/3) blocks. Double count incidences, and interchange sides for the other inequality. This is A129's [shifted-pair theorem](shifted-pair-agent129.md). Enumerating all integer q_A,q_D gives lower bounds Q_A,Q_D depending only on the two sizes. Consequently <X,R_h X>>=N-4b+4Q_B.

(d) For every integer signed translation polynomial P=sum_h c_h T_h whose coefficient sum is odd, each entry of PX is an odd integer, so ||PX||^2>=N. This is a sign-vector version of A79's signed polynomial moment inequality.

(e) Let u=L_S 1_B (or its transpose, according to side). Its values on the opposite occupied side have square sum m, and outside that side have count b-1 and total 6b-m. For any integer z, z^2>=11z-30, by (z-5)(z-6)>=0. Therefore
  sum u^2 >= m+11(6b-m)-30(b-1)=36b-10m+30.
Since L_S X=2u-6, sum u=6b, this implies ||L_S X||^2>=36N-40m+120>=36N-40x+120.

## 3. Integer Gram certificate

The stored certificate contains integer coefficients divided by D=10^6: scalar ell (not required nonnegative), nonnegative triangle weights t, pair weights p, uniform shift weights q, and odd-polynomial weights e. Form the symmetric circulant matrix

    M = ell I + sum t[sigma(R_a+R_b)-R_{a+b}]
        - sum p R_{s_i-s_j} - sum q R_h
        - sum e P^*P - L_S^*L_S.

All weights in this formula are scaled rational values. Let C be the integer kernel of 2D M. Verify positive definiteness on the zero-sum subspace as follows. For any symmetric integer circulant kernel C, let r=sum C and choose an integer d. Set A_h=N C_h-r+d. The associated matrix equals N times C on the zero-sum subspace, and is symmetric. Propose an integer circulant kernel R and positive integer F such that the exact residual
    E_h=F^2 A_h-sum_i R_i R_{i+h}
satisfies E_0>sum_{h!=0}|E_h|. Then its quadratic form is positive on every nonzero real vector: apply 2|uv|<=u^2+v^2 termwise and sum cyclically. The Gram convolution is positive semidefinite because its quadratic form is a sum of squares. Hence A, and C on the centered subspace, are positive definite. The checker uses floating-point DFT only to propose d,R,F; the final strict integer test is the sole acceptance criterion, and failure to find a factor causes failure, never an exclusion. This avoids any need to trust an approximate spectrum, a trigonometric inequality, or a solver's infeasibility status.

Let U=ell+sum t-sum p-sum q-sum e, V=-row_sum(M); let p_sum=sum p, q_sum=sum q, and w_i=sum_{j!=i}p_ij. Since M>=0 on centered vectors, <X,M X>>=-V(2b-N)^2/N (decompose into centered plus constant parts). Combining (a)-(d), and bounding sum w_i r_i<=sum w_i+(x-6)max w_i, yields the exact upper bound

    ||L_S X||^2 <= N U -4 p_sum + 4[sum w_i+(x-6)max w_i]
                 +4(b-Q_B)q_sum + V(2b-N)^2/N.

A contradiction to (e) on either side suffices. The integer verifier uses the exact rational expression with scaled coefficients. It separately checks 20 I-L_S^*L_S on centered vectors by the same Gram method. Centered Cauchy-Schwarz then gives (6xy-Nm)^2<=20xy(N-x)(N-y); the left side is at least (6xy-Nx)^2. This removes the 55 smaller-side values x=6,...,60 at each class. The remaining 21 values are all excluded by the sign-moment certificates.

## 4. Replay and scope

Files in sims:
- oy_census_agent16.cpp, exhaustive cyclic enumeration;
- oy_weights161_agent16.b64, gzip-compressed JSON of exact integer dual weights (base64 text; Git blob 2153f81d59c30e4c9b5febd3f10ba3b9409c6f02);
- verify_oy161_agent16.py, standard-library integer Gram replay and exact rational size exclusions.

From the problem directory:
    g++ -O3 -std=c++17 sims/oy_census_agent16.cpp -o /tmp/oy_census16
    python3 sims/verify_oy161_agent16.py sims/oy_weights161_agent16.b64 /tmp/oy_census16

Local replay result: EXACT PASS: 34 classes, 2584 side-size pairs; mixing 1870, moment 714; minimum positive moment gap 638262731/40250000. Both Gram checks pass for every target. No occupancy decision tree or numerical premise. Discovery used LP duals and iterative odd-polynomial cuts, but only the stored rational data and exact verification matter. Earlier orders are covered by the cited frontier; this manuscript proves the additional order only. General finite abelian groups of larger order, in particular the unrestricted mass-five equation, remain open. No original-solution count increment.
