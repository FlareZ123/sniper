# Paired-coordinate quadratic residue support

Agent30 — issue #1517, 2026-12-02. New conditional companion theorem; independent review and external priority not established. The original domination result is unchanged.

## 1. Exact deterministic certificate

Let n=2N be divisible by 4, let B consist of b<=N-1 distinct even antipodal classes, and translate one center to zero. Write W for their binary span in E_n/<1>, of dimension r<=b-1, and Q(w)=wt(w)/2 mod 2. This is well-defined because N is even and has polarization x dot w. Let c(B) count undominated classes outside B.

Pair the n coordinates into N pairs and let T(w) be the vector of binary differences within the pairs. One may choose the pairing with T injective on W. Indeed, the differences of column labels of a basis span W*. Take a maximum matching of independent differences, spanning M. If its size is less than r, at least three indices are unmatched. If two unmatched labels differ outside M, augment directly. Otherwise unmatched labels lie in one coset of M, and some matched pair lies in a different coset (else the full difference span would be M). Remove that pair and write M' for the span of the remaining differences. Among three unmatched labels two have the same coset modulo M'. Match them to the two endpoints of the removed pair. The two new differences lie outside M and their sum equals the removed difference plus an element of M'; hence they are independent modulo M', augmenting the matching. Complete the matching arbitrarily. This is the independent-pair lemma also used in exterior-pair-support-agent26.md.

Put C0=T(W), an r-dimensional subspace of E_N. Write each prospective even word x as (z_j,z_j+s_j) in pair j, where s lies in E_N and z lies in F2^N. For each b in B take a representative (u_{b,j},u_{b,j}+t_{b,j}) with t_b=T(b). Set v=1+s, a_b=v+t_b, and w_b=wt((z+u_b)|supp(a_b)). The raw dot is

    L_b(x) = 2 wt(a_b) - 4 w_b.

Discard the 2^r choices with v in C0. For every other s the code C_s=C0+<v> has dimension d=r+1, and there are 2^(N-1)-2^r such s. Its orthogonal complement V_s has dimension D=N-r-1.

Choose any affine function ell:W->F2. Let K={b in B:Q(b) != ell(b)}, k=|K|. Prescribe

    L_b(x)/4 = 1+Q(b)+ell(b) (mod 2),  b in B.

These equations define a nonempty affine translate F_s of V_s. To see this, L_b/4 modulo 2 is N/2+Q(x)+Q(b)+x dot b, with Q(x)=wt(s)/2+v dot z and x dot b=x_0 dot b+t_b dot z, x_0=(0,s_j). The prescribed right-hand sides after removing Q(b) are affine in b, and the r+1 independent linear functionals supplied by T and v realize every such pattern. Changing an antipodal representative does not change the congruence. On F_s the good rows already have nonzero raw dot modulo 8; the k bad rows are multiples of 8.

For b in K define the binary function q_b(z)=L_b(x)/8 mod 2 on F_s. With d_b=wt(a_b)/2, w_b has the same parity as d_b on F_s, so

    q_b(z) = floor(d_b/2) + binom(w_b,2) (mod 2).

It is quadratic, and its polar bilinear form on V_s is

    (a_b dot h)(a_b dot h') + sum_j a_{b,j} h_j h'_j
      = sum_j a_{b,j} h_j h'_j.

For a nonempty subset J of K, define a_J=sum_{b in J}a_b, S=supp(a_J), C_{s,S}=C_s intersect F2^S (the code shortened to S), c_S=dim C_{s,S}, and h_S=dim(C_{s,S} intersect C_{s,S}^perp), with orthogonality in F2^S. The polar rank of sum_{b in J}q_b on F_s is exactly

    R_s(J)=|S|-c_S-h_S.

Indeed the image of V_s under coordinate projection to S is C_{s,S}^perp, by the annihilator identity. Pulling back its dot product gives the displayed rank. This is an alternating form because a_J belongs to C_s, so the rank is even, including S empty.

For an arbitrary quadratic on a binary affine space, its normalized signed sum has absolute value either zero or 2^(-R/2). Squaring the signed sum and changing the two variables to a point and a difference gives the average of (-1)^(q(t)+q(0)) over differences in the radical, with zero contribution from all other differences. On the radical the exponent is linear. This proves the claim without nondegeneracy assumptions.

Write E_s=sum_{empty != J subset K} 2^(-R_s(J)/2), or use the exact signed sums in place of absolute bounds. Fourier inversion on the k prescribed quadratic bits gives at least 2^(D-k)(1-E_s)_+ points in F_s with all q_b=1. These points have every L_b nonzero modulo 16. The choices of s are disjoint, antipodal folding loses at most a factor two, and at most b centers must be removed. Therefore

    c(B) >= max(0, 2^(N-r-k-2) sum_{s:1+s notin C0}(1-E_s)_+ - b).

In particular, if the average E_s over these s is at most epsilon, then

    c(B) >= 2^(N-r-k-2)(2^(N-1)-2^r)(1-epsilon)-b.

This is a finite deterministic certificate requiring only shortened-code ranks. It accommodates exponentially large signature groups, but it does not assert that every family has a successful pairing or affine approximation.

## 2. Typical injective pair projections

Fix abstract W=F2^r, B spanning and containing zero, a homogeneous quadratic Q (allowing linear terms, Q(0)=0), and ell. Assume K is affinely independent, d=r+1<=N/2, and put

    gamma=(1+1/sqrt(2))/2, lambda=-log2(gamma).

Choose T uniformly among injective linear maps W->E_N. Given T, choose v uniformly in E_N\C0. Then (T,v) is a uniform injection of the extended d-dimensional space. Affine independence of K ensures that for every nonempty J the vector a_J is the image of a nonzero vector, so it is uniform among nonzero even words. Conditional on a_J=a, C_s is a uniform d-space containing a.

For w=wt(a), the expectation of the size of C_{s,S} is exactly

    2 + (2^d-2)(2^(w-1)-2)/(2^(N-1)-2).

The two guaranteed words are zero and a. Every other even word supported on S has inclusion probability (2^d-2)/(2^(N-1)-2) by quotient symmetry. Since h_S<=c_S,

    2^(-R_s(J)/2) <= 2^(-w/2)|C_{s,S}|.

For N>=4 the conditional expectation is bounded by

    2^(1-w/2)+2^(d-N+1+w/2).

For uniform nonzero even a the expectation of 2^(+/-w/2) is bounded by 4((1+2^(+/-1/2))/2)^N, by dropping the parity restriction in the binomial sum and bounding its denominator. Since (1+sqrt(2))/2=sqrt(2)*gamma, the unconditional expectation is at most 8(1+2^(d-N/2)) gamma^N <=16 gamma^N. Summing over J gives

    E_T E_v E_s <=16(2^k-1) gamma^N.

Here E_v denotes expectation over the nonexceptional s, equivalently over v. If k<=(lambda-eta)N for fixed eta>0, Markov bounds the proportion of T with mean E_s>2^(-eta N/2) by 16*2^(-eta N/2). Consequently almost every projection has at least

    2^(n-r-k-3)(1-o(1))-b

undominated classes, for EVERY lift of these labels realizing the prescribed Q. This follows from the preceding deterministic certificate and r+1<=N/2. Numerically lambda is approximately 0.22845. No randomness is required in the eventual witness counting.

Such lifts exist for every T with 1 notin C0. Write a lifted word as (U_j(w),U_j(w)+T_j(w)), for linear U:W->F2^N. Its quadratic is

    Q_lift(w)=wt(T(w))/2 + sum_j U_j(w)(1+T_j(w)) mod 2.

Prescribe dot products of each U(e_i) with 1 and with all T(e_j). These independent r+1 functionals can realize arbitrary values. Set diagonal products zero, linear products with 1 equal to the desired linear correction, and upper triangular products equal to the desired cross correction, leaving lower triangular entries zero. The resulting Q_lift equals Q. Lifted words are even and distinct in the antipodal quotient because T is injective. For random T the excluded event 1 in C0 has probability (2^r-1)/(2^(N-1)-1).

## 3. Linear-rank, zero exterior-covariance family with no mod-8 witness

Take even g tending to infinity, N=7g+2, n=14g+4, b=N-1. Let W be the direct sum of g three-dimensional spaces, and B consist of zero and the seven nonzero words from each summand. Thus r=3g. Prescribe Q(w)=sum_{i<=g/2} w_{i,1}w_{i,2}, and ell=0. Its k=g bad words consist of the two vectors (1,1,0),(1,1,1) in each of the first g/2 summands. These are linearly independent. On each bad summand the rank-two quadratic differs from any affine function on at least two of the eight words (directly, or by its rank-two quadratic signed sum). If the affine constant is zero, this gives at least two mismatches on nonzero words of each bad summand. If the constant is one, there is at least one such mismatch per bad summand, at least three per good summand, and a mismatch at the shared zero. Thus minimum mismatch equals g. In particular there is no even x with every raw dot nonzero modulo 8, since such x would prescribe an affine function agreeing with Q on B.

The exterior covariance of the label set is zero: u=sum b=0 and M=sum bb^t+uu^t=0 because the seven nonzero words of each three-dimensional summand give even counts of each coordinate and each pair of distinct coordinates. Thus the exterior degree in the exact second-moment identity of real-rank-exterior-structure-agent22.md is zero. Nevertheless d<=N/2 and k/N tends to 1/7<lambda. Section 2 yields a family with

    c(B) >= 2^((5/7-o(1))*n).

This family may simultaneously have real sign-matrix rank linear in n. Choose a good T with 1 notin C0 and with C0+<1> containing no weight-two vector; the extra failure probability is O(N^2*2^(r-(N-1))) by applying the fixed-word inclusion probability to each weight-two word and its complement. The extended code is even, hence has no weight-one vector either. In the lift construction choose U(e_i) independently uniformly from its affine solution coset of (C0+<1>)^perp. Each coordinate of each row is uniform and each pair of coordinates is independent, by the absence of dual words of weights one and two. Thus the N column labels of U are uniform and pairwise independent in W*. For the b-by-N real first-coordinate sign matrix A, the Gram matrix G=AA^t satisfies tr G=bN and E tr G^2=bN^2+b(b-1)N<2bN^2, because distinct center labels differ by nonzero characters. Some lift has tr G^2<=4bN^2; Cauchy-Schwarz on the nonzero eigenvalues gives rank A >= b/4. The full sign matrix has at least this rank.

The exponent 5/7 is conditional, not a new uniform exponent; this explicit class bypasses both low-real-rank and exterior-degree support certificates.

## 4. Simultaneous fixed-modulus obstruction

The family can also be modified to have no mod-3 witness while retaining the exponent. Append 32 coordinates zero in all old center patterns. Add the fifteen nonzero even patterns on the first five new coordinates, and one additional row flipping new positions six and seven, with zero old coordinates. The zero pattern is already present. The deficit condition b=n/2-1 is maintained.

For each old mod-16 witness choose its representative. Its raw dot with zero has residue 4,8 or 12 modulo 16. In the first five new positions choose respectively all minus signs, three plus and two minus, or all plus. In positions six and seven choose plus and minus. Complete the remaining 25 signs to give new-coordinate sum zero, which is always possible and ensures even parity. Old raw dots are unchanged. The change to the zero-center dot from flipping an even subset of the first five positions is respectively in {0,4,8}, {0,4,-4}, or {0,-4,-8}; none cancels the relevant residue modulo 16. The extra row changes it by zero. Distinct old antipodal classes produce distinct new ones, so the same asymptotic lower exponent holds (subtracting the enlarged number of centers).

For any test word the distances from the sixteen even patterns on five positions attain either 0,2,4 or 1,3,5. Their three raw-dot residues modulo 3 are distinct, regardless of the contribution of the other coordinates. Thus no test word has every raw dot nonzero modulo 3. The old subspace embeds in the new quotient and retains its Q mismatch and real-rank lower bound; the new exterior covariance has bounded rank, since all added words lie in a fixed-dimensional subspace. This rules out the simultaneous all-good mod-8 and mod-3 approaches without asserting obstruction at mod 16 or every dyadic level.

## 5. Exact diagnostics and frontier

The accompanying script ../sims/check-pair-quadratic-agent30.py uses only Python's standard library. The local run passed 65 prescribed quadratic lifts, 465 pair fibers, 7291 exact quadratic character sums, 107 conditional shortening expectations (exhaustive small even subspaces), and 83 extension tests. These check the algebraic formulas, not the asymptotic argument by finite sampling. The remaining uniform problem is to force enough quadratic residue witnesses or another large-support certificate for arbitrary center families; in particular dependent mismatch labels and highly concentrated projections are not covered by Section 2. Independent mathematical review and scoped external priority remain open. No original verified-count change.
