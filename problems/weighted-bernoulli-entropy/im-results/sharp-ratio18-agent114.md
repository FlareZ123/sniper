# Sharp length-18 omitted-pair ratio certificate and shorter moderate-bias closure

Agent 114, 13 December 2026; independent work during Review A, [#4949](https://github.com/FlareZ123/sniper/issues/4949). The exact frozen A22 C6 candidate is blob 527f5bc7cfba077935a4394ab60da43dc51853f0. This manuscript proves two new improvements to its moderate-bias branch. It does not claim another original problem or full review of its inherited low/central-bias branches.

## Theorem

Write p in [1/16,1/4], q=1-p, t=p/q. For a common-Bernoulli list of 18 nonzero C6 labels, let f be its law and J its generated subgroup.

* If J=C6 and at least three labels differ from 3, then f(z)>=2t^2 f(z-a) for every z,a in C6.
* If J is proper, then f(z)>=2t f(z-a) for every z in C6 and a in J.

Length 18 is the smallest fixed base length with both these properties (for lengths at least 3). The properties persist by convolution in the indicated subgroup. Combining them with the exact A22 posterior mixed-Hessian criterion and the strengthened sparse estimate below proves H''<0 for every nonzero C6 list of length n>=20 on [1/16,1/4]. Previously A22's gate used 31 omitted labels and n>=33. The shorter branch uses only the prior A25 finite short-list theorem for n<=19, although its earlier n<=32 certificate remains relevant to the central branch.

## 1. Exact single-interval proof, no interval subdivision

Set t=(1+5X)/(15+15X) with X>=0. This parametrizes [1/15,1/3), and X=infinity gives the right endpoint by continuity. Let D=15+15X and P=1+5X. For an ordered list a_1,...,a_n define the integer polynomial family

    F_z(X) = sum_{S: sum_{i in S} a_i=z} D^(n-|S|) P^|S|.

Its probability is F_z/(D+P)^n. Initialization is F_0=1 and other F_z=0; adding label a changes F_z to D F_z+P F_(z-a). This follows by partitioning subsets according to whether the new bit is selected, with no approximations. The coefficient sum over all residues is (D+P)^n=(16+20X)^n. For generated subgroup J=g Z/6Z, every outside polynomial vanishes.

For d=2 in the generating case and d=1 in the proper case, the desired comparison is D^d F_z-2P^d F_w>=0 for all z,w in J. It suffices that every coefficient of these polynomials is nonnegative; all denominators and D are positive. Instead of testing all ordered pairs, at each exponent test the minimum coefficient among D^d F_z against twice the maximum among P^d F_w. This is equivalent to all coefficientwise comparisons for that exponent. The proper-subgroup assertion extends to outside z because then z-a is also outside. This proof includes the entire closed p interval and fixed support.

The standalone exact [Python certificate](../sims/C6ratio18.py) enumerates nondecreasing nonzero sequences of length 18, one per multiplicity profile. It verifies the coefficient-sum identity at every leaf, all outside-subgroup zeros, and the 153,301 coefficient-column inequalities above. There are binom(22,4)=7315 leaves: 7281 generating with at least three non-3 labels, 20 proper (19 supported in C3 and one in C2), 14 excluded generating with at most two non-3 labels. The total prefix count is binom(23,5)=33649. Python integers are arbitrary precision. Actual local output:

    PASS length=18 nodes=33649 full=7281 proper=20 skipped=14 coefficient_columns=153301 sharpness_difference=-42702455524621443525

The code contains no floating arithmetic, numerical log or support threshold.

Sharpness: with 17 copies of +1 at p=1/16 the numerator over 16^17 of residue 5 is 802870479837562501, and that of residue 1 is 111674156744036503125, obtained by summing binom(17,k)15^(17-k) for the corresponding residue classes. Their comparison 225 F_5-2F_1=-42702455524621443525<0 violates the generating gate (shift 4). If an earlier length N>=3 had the stated universal property, selecting N of these identical labels and convolving the rest would yield the property at 17, contradiction.

## 2. Analytic alternative at length 29

This independent proof uses only 16 elementary rational checks, not the profile enumeration. It may be useful for other composite quotients. Put m=#units, b=#even nonzero labels, c=#3, so m+b+c=29. Write A=1-pq, U=1-3pq, s=1-2p. Convolution preserves pointwise ratios.

If c>=13 and m+b>=3, select exactly three non-3 labels plus 13 copies of 3. Their ternary quotient, after dividing by q^3, has atom masses (1+t^3,3t,3t^2) up to permutation when all signs agree, or (1+2t^2,2t+t^3,t+t^2) otherwise. Its min/max is at least 3t^2/(1+t^3). For mixed signs, cross multiplication reduces to 1-2t-5t^3+t^4>0 since t<=1/3. The independent binary parity noise multiplies the min/max by at least (1-s^13)/(1+s^13)>56/81>=2(1+t^3)/3. Therefore the full six-atom min/max exceeds 2t^2.

If b>=14, select fourteen even nonzero labels. Their ternary Fourier modulus is U^7, irrespective of signs, hence their min/max is at least (1-2U^7)/(1+2U^7)>2t. Check at p=1/16 against 2/7 for p<=1/8, and at p=1/8 against 2/3 for p>=1/8, using monotonicity of U. For a generating list select also any odd label; the two cosets are disjoint, and the full min/max is at least t times the ternary ratio. For a proper C3 list the stronger ratio is already obtained. For a proper C2 list all labels are 3; its parity ratio is >56/81>2t.

It remains b<=13,c<=12. Fourier inversion on C6 gives |6f_z-1|<=Delta, where

    Delta=2 A^(m/2) U^(b/2) s^c + 2 U^((m+b)/2) + s^(m+c).

At fixed p and m=29-b-c this is a sum of exponentials of affine functions, convex in each coordinate on the entire rectangle [0,13]x[0,12]. Thus the maximum is at one of its four corners. Each corner decreases with p. For half-integral powers use sqrt(x)<= (1+x)/2, giving rational upper bounds. At the left endpoints 1/16,1/14,1/8, all four rational upper bounds are respectively less than 167/171, 47/51, 7/11. These are precisely (1-2t^2)/(1+2t^2) evaluated at the corresponding right endpoints 1/14,1/8,1/4. The Fourier enclosure now implies the strict six-atom ratio gate. All 12 corner inequalities, 3 parity/ternary comparisons, and the mixed-sign scalar bound are checked without axioms in [Lean](../sims/C6Ratio114.lean).

## 3. All n>=20 with at least five non-3 labels

Omit any pair. The remaining list has at least 18 labels and at least three non-3 labels. If generating, select 18 containing at least three non-3 labels and still generating (include a unit if available, else include both an even label and a 3). If proper, select 18 including a generator of its subgroup. The ratio theorem applies and convolutions preserve the inequalities. By A22's pointwise Bregman criteria and subgroup bridge (both reconstructed independently in the review work), every negative mixed entropy partial is nonnegative. Diagonal negative entropy partials are Fisher terms, strictly positive for nonzero labels at p<1/2 by invertibility of qI+pT_a. Hence H''<0. No claim is made for omitted lists with fewer than three non-3 labels by the generating ratio theorem.

## 4. Sparse profiles: complete-square improvement

Let k<=4 be the number of non-3 labels, r=n-k. Pure parity (k=0) and one slow bit (k=1) follow directly from the binary parity formula and exact independent entropy additivity. For k=2,3,4 we use the A25 exact conditional perspective estimate (2), c6-small-bias-agent25.md, blob 8f461165647a9db084d2b241a18f9042a3ca34ca. Set R=s^r and 0<=W<=1. After division by p^2 it gives

    D_J'' >= R^2 [ L W - C sqrt(W)/(1-R^2) ],
    L = 4r(r-1)/s^2,
    C = 4r sqrt(k)/(s sqrt(pq)) + 3 sqrt(2k(k-1))/(2pq).

A22 discarded L W. Instead minimize the quadratic in sqrt(W) over the whole real line:

    -D_J'' <= R^2 C^2 / (4L(1-R^2)^2).

By (a+b)^2<=2a^2+2b^2,

    C^2/(4L) <= 2 [ r k/((r-1)pq) + 9 s^2 k(k-1)/(32r(r-1)(pq)^2) ].

Divide by U^k. For fixed k, every bracket term decreases in r and p. The remaining factor s^(2r)/((1-s^(2r))^2 U^k) decreases in r. In p the logarithmic derivative of its numerator ratio s^(2r)/U^k is -4r/s+3ks/U<0 since r>=16,k<=4,U>=7/16,s<=1; the reciprocal denominator factor also decreases. The smallest pq on this interval is 15/256. Thus the whole bound is maximized at p=1/16 and r=20-k. The three exact rational checks are respectively

    -D_J'' / U^k < 8/3, 6, 32/3      (k=2,3,4),

with approximate upper bounds 0.894, 2.173, 4.720 only for orientation. These strict inequalities are kernel-checked by sparse_two/three/four in C6Ratio114.lean. A25's quantitative ternary curvature (4) gives -H_Q'' >= (2/3)k^2 U^k because kp>=1/16. Since H=H_Q+log 2-D_J, its strict negative curvature follows. This shortens the sparse length bound to n>=20 together with section 3.

## 5. Evidence and scope

The original A22 exact C++ source blob 734d64b1e1ce57a498f9cf81f93eebc36700e0c2 was independently copied with matching git hash, compiled with GCC C++17 -O3 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=all, and replayed locally:

    PASS intervals=96 full=5022048 proper=3168 skipped=1344 inequalities=150698880 nodes=36191232

Our sharp alternative has only 33,649 traversal nodes and 153,301 coefficient columns, replacing all 96 bias boxes. The two independent alternatives are exact analytic/symbolic arguments for the moderate interval, not numerical counterexample searches. The 21 strict Lean declarations, version 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, report no axioms; they check scalar arithmetic, not the entire Python traversal or analytic Hessian proof. The full original weighted-real entropy conjecture remains open. This new theorem is a finite-quotient companion refinement, not another original solution count. The full independent Review A of the frozen all-bias candidate is separately pending verification of inherited branches.
