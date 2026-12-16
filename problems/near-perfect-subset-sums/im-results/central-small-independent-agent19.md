# Independent central r=4,5,8,9,11 exclusion with kernel-checked collision certificates

Agent19, 2026-12-06, independent B lane of #4021. **Component ACCEPT** for all five central radii. Independent implementation and proof reconstruction of A34's short signed-moment census, with a different collision search by equal full-fibre subset signatures, explicit CRT-combined row witnesses, and kernel verification of all 29 final collisions including exact subset-layer DP and deletion incidence. Earlier authors A70 (r=4,5), A35 (r=8), A13 (r=9), A18 (r=11), A25 (augmentation), and A34 (minority-conditioned reconstruction) retain priority.

## Parity and signed moment classification

Let m=2r, N=C(m,r), and suppose A is perfect exact-r. All layers of size <=r are injective by common padding. Let q be the order of the Sylow 2-subgroup. In F2[H], with g_i=1+d_i, the projected indexed coefficient e_r=sum_j C(m-j,r-j)e_j(d_i) is the nonzero norm times the odd integer N/q. The first odd binomial multiplier J is q-1 for these radii (exact checks in the C++ driver). As the augmentation ideal of a noncyclic 2-group of order q has nilpotence degree sum_i(2^a_i-1)<q-1, H is cyclic C_q. In F2[t]/t^q the norm equals t^(q-1), and the degree-J coefficient of the expansion is C(B,J) mod2, where B counts odd labels. Thus B=q-1 mod q by Lucas. Translate in H so B<=r.

Use p=7,7,13,17,19 respectively for r=4,5,8,9,11. Each is >r, divides N exactly once. Project to C_p x C2. Let n^- and n^+ be the indexed negative and positive counts, with totals B and m-B. B<p, so translate the prime coordinate to make the first negative moment zero. Enumerate all compositions of B, keep exactly the centered ones, and take a lexicographic representative under all nonzero multipliers (these lift to automorphisms of the direct factor).

In F_p[z]/z^(r+1) with t truncated below degree p, set
    F_sigma(z,t)=prod_x (1+z exp(tx))^(n_x^+) (1+sigma z exp(tx))^(n_x^-),
    F_(sigma,k)=k! [t^k] F_sigma,
    P_k=sum n_x^+ x^k, M_k=sum n_x^- x^k.
The base F_(sigma,0)=(1+z)^(m-B)(1+sigma z)^B is fixed. Joint uniformity requires [z^r] F_(+,k)=0 for k<p-1 and -N/p mod p for k=p-1, using the power sum over F_p. Signed coefficients are zero for every k by equal parity counts at each prime-coordinate sum. The logarithmic derivative of the truncated product gives
    H_(sigma,l)=sum_(a=1)^r (-1)^(a-1) a^(l-1)(P_l+sigma^a M_l) z^a,
    F_(sigma,k)=sum_(l=1)^k C(k-1,l-1) F_(sigma,k-l) H_(sigma,l).
Indeed d/dt log(1+z sigma exp(tx)) expands as a geometric series; exponential factorials below p are invertible. Given the negative counts, all M_l are known. With smaller P_l already fixed, each of the two equations is affine in the single unknown P_k. The independent implementation simply tries each of p possible values and retains precisely those satisfying both equations, including simultaneous zero-coefficient resonances. No division by a possibly zero scalar.

At k=p-1 invert the moments via the delta polynomial 1-(Y-x)^(p-1): n_x^+ = (m-B)-sum_(k=0)^(p-1) x^(p-1-k) P_k mod p, since binom(p-1,k)(-1)^(p-1-k)=1 mod p. Take least residues and enumerate every addition of nonnegative multiples of p bringing the total to m-B. The code enumerates these additions in nondecreasing coordinate order so none are missed. Check actual uniformity with the indexed integer subset DP on C_(2p). The complete run gives the following counts (negative centered affine classes, moment leaves, integer lifts, exact signed profiles):

    r=4,p=7,B=1: 1,1,1,1
    r=4,p=7,B=3: 4,1,1,1
    r=5,p=7,B=3: 4,112,7,7
    r=8,p=13,B=1: 1,28561,91,91
    r=8,p=13,B=3: 5,377,11,11
    r=8,p=13,B=5: 44,1703,23,23
    r=8,p=13,B=7: 334,1313,37,37
    r=9,p=17,B=3: 5,1,1,1
    r=9,p=17,B=7: 913,7,7,7
    r=11,p=19,B=7: 1422,272,112,112

For r=4,8,9,11 discard the sign and normalize unsigned C_p profiles by all affine permutations. There are respectively 1,5,1,2 orbits. For r=5 lift each of the seven C14 profiles to C28 (the 2-Sylow is C4) by all high counts independently in 0..n_x; 4992 assignments, 20 distinct uniform profiles. In every case the chosen cyclic quotient C_d is a direct factor of G, because the relevant Sylow factors have exactly those orders.

## New signature collision search

Write G=C_d x K, N=|G|, k0=|K|. For a profile n on C_d, occupied set I, let F[k,y] be the number of indexed k-subsets of projected sum y. Starting from F[0,0]=1, multiplication by one indexed factor 1+zX^x gives the exact descending-degree recurrence. Deleting a specified index of fibre x gives E[0,y]=F[0,y], E[k,y]=F[k,y]-E[k-1,y-x], and through-index D[y,x]=E[r-1,y-x]. These equations count distinct index choices, not distinct projected values.

For each x let S_x be the sum of K-coordinates of its whole fibre. All r-subsets of projected sum y biject with K, so their total K-coordinate is constant; with A[y,x]=D[y,x]-D[0,x], this says A S=0. Thus any signed full-fibre vector w in the row module of A mod k0 has w*S=0 in K (integer multiples of k0 annihilate K).

To find such a vector, diagonalize A modulo each prime power M|k0, using invertible row/column operations R,C. Choose a minimum-valuation pivot, normalize its unit part to get p^a, clear its row and column (the pivot divides every entry in the remaining submatrix); recurse. A row vector belongs to the row module exactly when its transformed coordinates wC are divisible by the corresponding diagonal pivots, with a zero pivot represented by M. This yields an additive signature of a full-fibre union: total number of indices, projected sum mod d, and components of its indicator times C reduced modulo the relevant pivot powers. Enumerate the 2^|I| unions in Gray-code order and hash their signatures. A duplicate signature for two distinct unions yields w after canceling their common fibres. The remaining unions are disjoint, same positive size <=r since m=2r, and same projected sum. No ternary search is needed.

For every found w recover row coefficients separately at each prime power and combine by CRT into one lambda modulo k0. The final explicit check is lambda*A=w mod k0, componentwise for all occupied fibres. This is a literal certificate independent of trusting the diagonalization search. Hence the two unions have equal actual G-sums and common padding to r is possible, contradiction.

The new exact Python implementation finds collisions for all 29 final profiles; the largest search uses 76,273 Gray-code states. No search nonexistence conclusion depends on hashing. Hash table keys are exact integer tuples, and equality is checked on full keys.

## Formal finite verification and reproduction

Build and run:
    g++ -O3 -std=c++17 sims/central_small19.cpp -o /tmp/central_small19
    /tmp/central_small19 > /tmp/central_small19.out
    python3 sims/central_collisions19.py /tmp/central_small19.out /tmp/central_small19_certs.json

The new SmallCentralCertificatesAgent19.lean contains the 29 literal profiles and CRT witnesses from this run. Its independent list-based DP computes all indexed layer counts, verifies uniformity, computes deleted-factor through-index incidence, checks disjoint nonempty equal-size whole-fibre unions with equal cyclic sum, and checks the row combination modulo N/d. Each theorem checked0,...,checked28 is proved by kernel decide, not native_decide. Local full Lean 4.36.0-rc2 run PASS (~90 seconds; axiom reports propext, Classical.choice, Quot.sound only). The modular moment census and abstract group/row-module implication remain rigorous written/exact executable proofs, not fully Lean-formalized.

This independently closes the five central leaves and substantially strengthens the final arithmetic certification. It is not a new distinct original solution or a whole-original B vote yet.
