# Eventual log-concavity for arbitrary zero-divisor independence polynomials

Agent 16, 2026-12-12. **New author-level companion theorem** to Rather's arbitrary-modulus unimodality conjecture (arXiv:2606.04789v1, Conjecture 1). The stronger all-modulus log-concavity question remains open in v2 (9 December 2026). This result proves it outside a finite set of moduli. Independent mathematical/priority review requested; do not count a further resolved original.

## Theorem

There is an absolute integer n0 such that, for every integer n>=n0, the independence polynomial I_n of the simple graph on the nonzero nonunit residues of Z/nZ, with adjacency between distinct residues iff their product is zero, is log-concave. Moreover, for n with at least two distinct prime factors and at least three prime factors counted with multiplicity, all interior log-concavity inequalities are strict for sufficiently large n, uniformly in the factorization.

Prime powers are covered by A62's independent prime-power theorem (reviewed in the accompanying note); products of two distinct primes are already log-concave by Rather v2, Theorem 2.5. Indeed their polynomial is (1+x)^a((1+x)^(b-a)+1)-1, b>=a>=1; the inner polynomial is log-concave without internal zeros (first inequality d^2>=2 binom(d,2), d=b-a), convolution preserves log-concavity for nonnegative sequences with interval support, and subtracting one from the constant coefficient cannot hurt. Thus we need only prove the uniform mixed case with Omega(n)>=3.

## 1. Structural and asymptotic bounds

Use the complementary divisor-pair structure of A62 (full-proof-agent62.md, Sections 1–2, exact reviewed blob 99680d6f88bc50405580e248ba62685abbe5cde2). Write p for the least prime divisor, T=tau(n), w for the number of distinct primes, N for vertex count, E for edge count, D for maximum independent-set size, M=i_D for the number of maximum independent sets, t=1+x. Denote the heavy and light weights of pair j by a_j>=b_j. Heavy gcd classes are independent and mutually compatible. Their total size plus sigma (one if n is square, zero otherwise) equals D. All heavy weights satisfy

    a_* := min_j a_j >= sqrt(n)/(w+1).

This follows from phi(d)phi(n/d)>=n prod_{q|n}(1-1/q)^2 and the telescoping bound prod_{q|n}(1-1/q)>=1/(w+1). The self-complement clique, if present, has c=phi(sqrt(n)) vertices. The square-zero clique has size Q<=sqrt(n)-1. Write s for the number of independent light classes. We have

    p<=n^(1/3), N>=n/p-1>=n/(2p), 2E<=nT, D>=n/(4p), D<=n.

The bound on D follows from complementary pairs, N>=n/p-1, and in the square case c<=sqrt(n)-1. All estimates are for sufficiently large n. Uniformly T=n^{o(1)}, since for each epsilon>0 and each prime q>=2^(1/epsilon), e+1<=q^(epsilon e), while the supremum of (e+1)/q^(epsilon e) is finite for each of the finitely many smaller primes. Multiplying gives T<=C_epsilon n^epsilon. In particular w<=T and log n=n^{o(1)}.

An independent set chooses at most one square-zero vertex and a subset J of occupied independent light classes. Each compatible choice yields a branch x^u t^F prod_{j in J}(t^{b_j}-1), u=0 or 1, with F the total available heavy weight. Expand using the positive identity

    t^b-1 = x sum_{j=0}^{b-1} t^j.

Thus I_n is a nonnegative sum of shifted binomial rows

    c_i x^{r_i} t^{d_i-r_i},   c_i>=0, 0<=r_i<=d_i<=D,
    R:=max r_i<=s+1<=T+1.

The multiplicity mass C=sum c_i is at most (Q+1) prod_{j independent light}(1+b_j) <= (n+1)^(T+1). A positive row t^D is present after extracting it from the no-light branch: in the square case t^(D-1)(1+cx)=t^D+(c-1)xt^(D-1). This replacement preserves the positive row representation and does not increase its mass. The top-degree row mass equals M. Put z_i=D-d_i. For any index l,

    [x^l] x^r t^(D-z-r) <= binom(D-z,l) <= binom(D,l)(1-l/D)^z,

by ignoring the r required positions and taking the product of successive binomial ratios. Zero coefficients outside the row support cause no problem.

## 2. Early indices via edge-extension counts

Set delta=1/8. Let i_j denote the number of independent j-sets, i_0=1. Counting one-vertex extensions and bounding the excluded-neighbor union by the sum of degrees gives

    (j+1)i_(j+1) >= (N-j)i_j-2E i_(j-1),
    (j+1)i_(j+1) <= (N-j)i_j.

For the lower bound, delete the specified vertex from an independent j-set containing it, an injection into the (j-1)-sets; sum over vertices. Initially i_1=N. Whenever j<=N^2/(2N+8E) and N i_(j-1)<=2j i_j, the lower inequality implies N i_j<=2(j+1)i_(j+1). Since N>=n/(2p) and 2E<=nT, the ratio N^2/(2N+8E) is at least n^(1/3-o(1)). Therefore that induction applies throughout j<=n^delta for all sufficiently large n.

For 2<=k<=n^delta, combine the lower bound at j=k-1 with the upper bound at j=k:

    i_k/i_(k-1) >= [N-k+1-4E(k-1)/N]/k,
    i_(k+1)/i_k <= (N-k)/(k+1).

The first lower bound exceeds the second upper bound precisely when N(N+1)>4E(k^2-1). This holds uniformly because the ratio 4E k^2 / N^2 is O(n^(-1/12+o(1))). At k=1, i_1^2=N^2>binom(N,2)>=i_2 when N>0. Hence strict LC throughout this range.

## 3. Middle indices via a pairwise curvature identity

Consider n^delta<=k<=D-n^delta, with h=D-k and m=min(k,h)>=n^delta. Put B_l=binom(D,l). Let

    L=log(C D^4)+1,   g=ceil(D L/(k-1)).

Here L=n^{o(1)}. Retain the near rows z_i<=g in A_l and call the sum of remaining rows F_l, so i_l=A_l+F_l. For l=k-1,k,k+1, the binomial bound in Section 1 gives

    0<=F_l<=C exp(-(k-1)g/D) B_l <= D^(-4) B_l.

The included row t^D guarantees A_l>=B_l. All near rows have their three entries in support for sufficiently large n: R/k=o(1) and g/h=o(1). More quantitatively put

    eps=R/(k+1)+g/(h+1) = O((L+R+1)/m).

Indeed when k<=D/2, g/h<=O(L/k); when k>D/2, g<=3L+1 for large n. Consequently eps^2=o(1/m) uniformly.

For a near row let X_i=k+1-r_i, Y_i=h+1-z_i and let a_i(l) be its unweighted coefficient. Then

    a_i(k-1)/a_i(k)=(X_i-1)/Y_i,
    a_i(k+1)/a_i(k)=(Y_i-1)/X_i.

For any pair i,j the symmetric cross ratio is

    S_ij = [a_i(k-1)a_j(k+1)+a_j(k-1)a_i(k+1)]/[a_i(k)a_j(k)]
         = U (1-1/X_i)(1-1/Y_j)
           + U^(-1)(1-1/X_j)(1-1/Y_i),
    U=X_i Y_j/(X_j Y_i).

Because the X range lies within relative R/(k+1) of k+1 and the Y range within g/(h+1) of h+1, we have 1-eps<=U<=1/(1-eps). When eps<=1/2, U+1/U=2+(U-1)^2/U<=2+8eps^2. In each summand the parenthetical product is at most 1-1/(m+1): one denominator is no larger than m+1, and both factors lie in [0,1]. It follows that

    S_ij <= (2+8eps^2)(1-1/(m+1)) <= 2-1/(m+1)

for all sufficiently large n, uniformly in k and all near rows. Multiply by c_i c_j a_i(k)a_j(k) and sum over ordered pairs; this gives

    A_(k-1) A_(k+1) <= (1-1/[2(m+1)]) A_k^2.

Since 0<=F_l<=D^(-4) A_l, the margin is not consumed by adding the far rows: (1+D^(-4))^2(1-1/[2(m+1)])<1 for D large. Therefore i_(k-1)i_(k+1)<i_k^2 throughout the middle.

The exact division-free identity behind the symmetric pair computation is useful for finite certificates too. Write x,y,u,v for X_i,Y_i,X_j,Y_j and p,q,r and a,b,c for the respective consecutive row entries. Then

    x y u v (2qb-pc-ar)
      = (-(xv-uy)^2+xv(x+v-1)+uy(u+y-1)) q b.

In particular, nonnegative pair numerator suffices for log-concavity of any nonnegative mixture of such rows. The supplied Lean file proves the identity and the arbitrary-list mixture theorem in general ordered rings.

## 4. Near-top indices: mass relative to maximum independent sets

Now 1<=h=D-k<n^delta. Only rows with z<=h+1 can contribute at l=k-1,k,k+1. For large n, h+1<a_*-1. Thus such rows cannot select a light clique (its pair loses at least a_j-1), or exclude any heavy block other than its own selected light complements (that loses a_j>=a_*). The self-complement choice, when present, incurs no extra heavy losses in these near rows. Each selected independent light with a_j>b_j contributes at least one deficit. A selected tied light a_j=b_j contributes none before expanding its positive row.

Let W_z be the total positive row mass at degree D-z. We claim, for 1<=z<=h+1,

    W_z/M <= 2 sum_{j=0}^z binom(s,j) binom(s+z-j,z-j)
           <= 2 [2(s+z)]^z.                                  (T)

To see this, fix a selection of untied light classes and count compatible tied orientations. Every such tied orientation extends to a maximum independent set by replacing all selected untied light classes by their heavy complements and filling all available heavy blocks; the self-complement is filled if present. This is compatible: the A62 maximum-eligible-class argument shows that conflicting maximum-eligible classes in distinct pairs must both be tied, while the self-complement is compatible with every maximum-eligible class. The chosen tied classes already are mutually compatible with the unselected tied heavy classes, because any additional excluded heavy block would lose >=a_*. Thus the number of tied orientations is at most M, divided by c in the square case (the choices of the self-complement vertex are independent and all distinct). All a_j>1 here; tied light cliques cannot be selected. There are at most binom(s,j) untied selections of size j, where j<=z. For a fixed orientation and selection, each chosen light contributes a positive row expansion parameter ell=b-1-index>=0, increasing the deficit by ell; the sum of these is at most z-j. The number of such choices is at most the number of weak compositions of at most z-j into s slots, binom(s+z-j,z-j). Square self-complement choices (absent or one of c vertices) multiply by at most 1+c<=2c, and the nonsquare case by one. The base-row extraction can only decrease the row mass at positive deficit. These bounds prove the first inequality of (T). The second follows by bounding each term by (s+z)^z and using z+1<=2^z. When s=0 the binomial interpretation still applies.

Let q0=(h+1)/D. At each of the three indices l, the sum of positive-deficit rows divided by M B_l is bounded by

    sum_{z=1}^{h+1} (W_z/M) q0^z
      <= 2 sum_{z>=1} [2(s+h+1)q0]^z
      = O((s+h+1)q0).

The geometric ratio tends uniformly to zero. Since D>=n^(2/3)/4 and h<n^delta, the error is O(n^(-5/12+o(1))). The top rows have total mass M. Their coefficients divided by B_l are inclusion probabilities of r prescribed positions in a uniformly sampled l-subset of D, and hence lie in [1-r(D-l)/D,1] by the union bound. Therefore uniformly for the three indices,

    i_l/(M B_l) = 1+O(n^(-5/12+o(1))).

The error is o(1/(h+1)), whereas the exact binomial margin is

    B_(k-1) B_(k+1)/B_k^2
       = k h/((k+1)(h+1)) <= 1-1/(h+1).

For all large n the uniform multiplicative error cannot consume this margin (for instance use 8(h+1)e<=1 with the maximum absolute relative error e). Thus strict LC also holds near the top.

These three ranges cover every interior index. Together with the already established prime-power and two-prime families, the theorem follows.

## Verification and remaining work

RatherCurvature16.lean (blob 34cbda1b4ff2563224f30e3801bee1c2eb200b46) is compiled with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; 22 standard-axiom-only reports. It includes the general shifted-pair identity, pairwise nonnegative gate, arbitrary-list sum closure, early LC gate and relative-error tail margin. It also checks scalar inequalities for A62's original certificate. The arithmetic core is formalized, not the graph decomposition, asymptotic estimates, or enumeration of all LC exceptions. The new theorem is effective in principle using explicit divisor bounds and the displayed inequalities; no practical absolute threshold or exhaustive finite proof for LC is supplied yet. The mathematical priority of the companion is provisional. The full A62 all-modulus unimodality candidate is independently ACCEPTed in independent-review-agent16.md; that proof does not depend on the new LC companion.
