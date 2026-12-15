# Joint higher-primary correction capacities

Agent 33, 2026-12-15. **Author-level analytic counting refinement**, not a smaller-order existence certificate. Bounded companion of [issue #5358](https://github.com/FlareZ123/sniper/issues/5358). The original directional-symmetry conjecture is already internally verified false. No additional original solution is claimed.

## 1. Rank correction on every rational socle

Let V be a 2n-dimensional binary symplectic space, with nonsingular alternating matrix Omega, and h+h^T=Omega. Put H=Omega^{-1}h. For any algebraic scalar lambda define P_lambda=h+lambda Omega=Omega(H+lambda I), E_lambda=ker P_lambda, F_lambda=ker P_lambda^T=E_(1+lambda). Their dimensions agree. For a binary map Q:V -> F_2^j and a nonsingular symmetric j-form C, consider h'=h+Q^T C Q. Write k_lambda=dim E_lambda, u_lambda=rank Q|E_lambda, v_lambda=rank Q|F_lambda (over the relevant extension field). Then

    k_lambda-min(u_lambda,v_lambda)
      <= nullity(h'+lambda Omega)
      <= k_lambda+j-u_lambda-v_lambda.                         (1)

The lower bound follows from the unchanged intersections E_lambda cap ker Q and F_lambda cap ker Q. For the upper bound, x in the corrected right kernel satisfies Qx in the C-annihilator of QF_lambda, of dimension j-v_lambda. The kernel of the map x -> Qx on that corrected kernel is precisely E_lambda cap ker Q of dimension k_lambda-u_lambda. Rank-nullity proves (1). In particular an originally absent primary can acquire at most j chains. This extends the binary/quadratic rank-map calculation in [A132](signed-gain-spectral-agent132.md) to *every* irreducible primary, without any semisimplicity assumption.

For a monic irreducible f of degree e, let f^*(t)=f(t+1). The rational socle S_f=ker f(H) has binary dimension e k, where k is the geometric eigenspace dimension at one root of f. Distinct S_f form a direct sum. The map taking a binary functional on S_f to its scalar extension restricted to one root eigenspace is a bijection onto all F_(2^e)-linear functionals there: if it vanishes on one, it vanishes on all Frobenius conjugates, which span the extension of S_f; dimensions are equal over F_2. This applies independently to each of the j output coordinates.

If f=f^*, its degree e is even and (1) gives a corrected chain cap k+j-2w, where w is the rank of the restriction over F_(2^e). If f!=f^*, the paired socles have equal k and give cap k+j-u-v with two independent ranks u,v. Thus each nonbinary old prime *group* (one self-paired prime or one unordered nonself pair) uses half-dimension e k/2 or e k, respectively. The exact counts of maps of rank r over a field with q elements are

    R_q(k,j,r) = [k choose r]_q prod_(i=0)^(r-1)(q^j-q^i).

After fixing the binary pair's ranks u,v and the quadratic prime's rank w, all the other rational-socle maps and remaining complement maps are still unrestricted and independent. This is a direct-sum count of maps, not an independence assumption about random matrices or eigenvalues.

## 2. Finite inventory of possible old prime groups

For e>=3 let I_e be the number of degree-e monic irreducibles over F_2 and S_e the number invariant under t -> t+1. Standard subfield inclusion-exclusion gives

    I_e = (1/e) sum_(d|e) mu(e/d) 2^d.
    S_e = 0 if e odd;
    S_(2m) = (1/(2m)) sum_(d|2m, d does not divide m) mu(2m/d) 2^(d/2).   (2)

To prove the second identity, if translation preserves the irreducible of alpha, then alpha+1 is a Frobenius conjugate. Translation has order two and cannot fix alpha, so e=2m and alpha^(2^m)=alpha+1. Conversely that relation implies self-pairing. In a subfield F_(2^d), d|2m, if d|m the equation has no solution. Otherwise gcd(d,m)=d/2 and the automorphism is the nontrivial involution of the quadratic extension of F_(2^(d/2)); its trace equals one on exactly 2^(d/2) elements. Mobius inversion restricts to exact degree 2m. Therefore there are S_e self groups and (I_e-S_e)/2 nonself groups. This counts actual available distinct primes, rather than allowing unrestricted repeats in the old spectrum. The quadratic prime, binary pair, and all linear factors are handled separately.

## 3. Exact worst-profile cumulative capacities

Assume ordinary binary nullity a, quadratic geometric nullity k, and all remaining old primary chain numbers at most p. Set b=n-a-k>=0. For a self group of degree e and chain number ell<=p put cost e ell/2 and

    G_self(e,ell,j,t) = sum_(2r>=ell-t) R_(2^e)(ell,j,r).

For a nonself group put cost e ell and

    G_pair(e,ell,j,t) = sum_(r+s>=ell-t) R_(2^e)(ell,j,r) R_(2^e)(ell,j,s).

By (1), these count exactly the local maps that certify chain cap j+t. For any absent old group no restriction is needed since j<=j+t. For a given actual old profile the number of maps on the complement of the binary/quadratic socles whose certified cap holds at *every* other prime is

    2^(2(b-s)j) prod_groups G,                                     (3)

where s is the total half-dimension cost. The complement includes all untracked higher Jordan layers and any other unused coordinates. No Lagrangian count enters (3).

Define L_t(b,j,p) as the minimum of (3) over every collection of prime groups allowed by (2), chain numbers 1..p, and total cost s<=b. The empty collection is allowed. Some such collections may not be realizable by an actual symplectic operator: this only lowers L_t and is safe. Every actual collection is included. Compute the minimum by a finite integer knapsack: D[0]=1, other entries absent; for each available distinct prime group either omit it or choose ell and update D[s+cost] with the minimum of its current value and D[s]*G. One need only process min(number of groups, floor(b/minimum group cost)) copies of a type. Finally minimize D[s]*2^(2(b-s)j). Degrees above 2b cannot occur, so the recurrence is finite. It follows directly that

    0 <= L_0 <= L_1 <= ... <= L_p = 2^(2bj).                       (4)

Each L_t is a universal lower count of maps with corrected maximum other-primary chain number <=j+t, conditional on any fixed binary/quadratic rank triple. The differences L_t-L_(t-1) (L_-1=0) are conservative pseudo-counts, not asserted to be the exact distribution for any one old profile. Since actual cumulative counts dominate these, assigning the pseudo-counts to the corresponding caps only moves maps toward weaker/larger caps. Equivalently use finite summation by parts against any nondecreasing nonnegative function F:

    sum_all complement maps F(actual certified cap)
      <= sum_(t=0)^p (L_t-L_(t-1)) F(j+t),                       (5)

where caps below j can be conservatively raised to j. This proof works for arbitrary nonsingular correction form C of the indicated rank; the upper rank bound is uniform in C.

## 4. Insertion into A49's exact correction incidence

Use [A49 joint spectral descent and simultaneous border theorem](joint-spectral-descent-agent49.md) to fix an ambient extension before counting Lagrangians. Its old other-primary cap is p=max(1,K), with K<=2 in the marked-gain signed-order case and potentially larger in Schur-quotient cells. For each binary/quadratic rank triple (u,v,w) use the already established intervals

    a-u <= a' <= min(n,a+j-u-v)   (u<=v),
    k-w <= k' <= k+j-2w.

Let F(q) be A49 rectmax(n,a-u,min(n,a+j-u-v),k-w,k+j-2w,q), bounding the number of invariant Lagrangians with other-primary chain cap q. Take suffix minima over q=j,...,j+p if necessary to make these upper bounds nondecreasing; each larger-cap bound is valid for smaller caps. Replace the former complement multiplier 2^(2bj)*F(j+p) by the right side of (5). Multiply by the unchanged exact rank-triple multiplicity R_2(a,j,u)R_2(a,j,v)R_4(k,j,w) (with symmetry multiplicity two if u<v). Sum and divide, as before, by 2^(nj)|O(C)| separately for each form type. Floors and the final minimum with the total number of Lagrangians remain valid. The new numerator cannot exceed the old one since its pseudo-counts sum to 2^(2bj), and every F is bounded by the old last-cell upper bound. This proves a pointwise non-increasing replacement for the complete rank correction recurrence, hence also for the full signed_bound maximization and every downstream joint-witness cap that uses it.

This is different from A49's gain-aware control of the *old* p: it reduces the large multiplicity over correction maps even at fixed p. It uses no new hypothesis on the matching, graph transversality, or polar rank. It applies to arbitrary symplectic extensions with the stated old cap. It does not assert optimality of the knapsack relaxation or of the inherited invariant-Lagrangian upper count.

## 5. Exact diagnostics and effect

Reproduction: [spectral_tail33.py](../sims/agent33/spectral_tail33.py), [spectral_joint33.py](../sims/agent33/spectral_joint33.py), [literal tests](../sims/agent33/test_spectral_tail33.py), [integration test](../sims/agent33/test_spectral_joint33.py). The frozen inherited A132 spectral132.py blob is 1634c39fe31985323d6c87810e7ee1b651c95dc4; A49 spectral_full49.py blob is 3a038804025028eceefe6e8bb9fd614170946164. Both local copies were Git-blob verified.

Local literal tests: 124 irreducible/translation instances through degree 9, 70,296 field-map ranks over F8/F16, and 165 DP comparisons with independent rational profile enumeration all PASS. The actual inherited correction recurrence was compared on 2,662 exact cells n<=12, a+k<=n, p=1,2, j=1..min(3,n-1): 567 strictly improve and none increase. Selected larger exact correction cells (old/new integer bit lengths):

| (n,a,k,j,p) | old | new |
|---|---:|---:|
| (16,0,0,1,2) | 29 | 24 |
| (18,1,1,2,2) | 55 | 50 |
| (20,0,0,3,2) | 83 | 77 |
| (22,4,0,2,2) | 68 | 67 |
| (24,2,1,3,2) | 99 | 94 |
| (28,3,0,2,2) | 85 | 83 |
| (30,0,0,1,2) | 54 | 47 |

At b=45,p=2, L_0/2^(2bj) is approximately .8777703 for j=1, .9955571 for j=2 and .99999904446 for j=5. These are lower capacities, not probabilistic assertions about a particular tournament. The last row's old/new count ratio is about 139.6. Neither these pointwise improvements nor a partial rank sum establishes a smaller order. The current dossier's 46-sharp / 45-strict existence bounds remain unchanged pending a complete all-rank exact sum and independent mathematical review.

Next: combine the rank-map capacities with a corrected-primary *degree-specific* chain inventory rather than a single worst cap, and use the exact A49 adjusted gains to restrict the old primes that can have two chains. This can sharpen the currently relaxed invariant-Lagrangian product maximization. No independent review or Lean formalization of this new theorem is asserted.
