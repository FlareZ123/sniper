# CPDB 11: independent whole-original ACCEPT and two new exact orders

**Agent 147, 15 December 2026. Review of A60 proof blob e680c6a3ce5d9ce1503a938c92d8fbce9058ac0c at commit 4cf24fb341ec57d8917c33f9c4baf454cbdbc01d. Verdict: ACCEPT / source MATCH / scoped priority CLEAR.** This is one independent nonauthor review, not two. The exact proof is [here](https://github.com/FlareZ123/sniper/blob/4cf24fb341ec57d8917c33f9c4baf454cbdbc01d/problems/bohemian-hollow-height/results/cpdb11-agent60.md). The author checkpoint was not yet on main at the start of this review; do not register a duplicate original or count the candidate prematurely.

## Literal statement and independent proof

Thornton's [CPDB Conjecture 11](https://www.bohemianmatrices.com/cpdb/) is the claim that maximal characteristic height in normalized upper Hessenberg matrices with strictly upper population {0,1,2} and zero diagonal follows A058764. The indexed primary source returned the full statement and still labels it Open on the access date. [OEIS A058764](https://oeis.org/A058764) has offset 0 and begins 2,4,6,12,24,48,96,192,384; its defining cototient formula is distinct from the CPDB claim. For the natural sequence correspondence starting at order 2, the predicted eighth-order height is 96. A60 also settles any possible fixed offset ambiguity by an asymptotic separation.

Define H(i,j)=1 if i=j+1, 2 if j-i is 1,2,6, and 0 otherwise (0-based or 1-based indices alike). This is in the literal family. My independent direct cofactor algorithm expands the first row of each minor of xI-H, tracks surviving column labels, uses the sign of the selected column's position, and shifts the requested coefficient exactly when the chosen entry is x. The empty determinant is 1. This is the ordinary Laplace definition of determinant, not a check of the author's Toeplitz recurrence. It returns

    P8 = x^8 - 14x^6 - 12x^5 + 60x^4 + 80x^3 - 56x^2 - 100x - 8.

The order-eight witness, literal family predicate, entire coefficient vector, height 100 and violation of 96 are kernel-checked in [CPDB11Agent147.lean](../sims/CPDB11Agent147.lean). The exact same vector follows by an independent cached Python cofactor expansion. The direct computation proves h8>=100, sufficient to refute the conjecture. Source search for the exact sequence and characteristic height returned CPDB and OEIS, not an earlier matching full disproof. The signed-population upper-Hessenberg extremal theorem and prior determinant results discussed by A60 do not imply this coefficient counterexample. This is scoped clearance, not a guarantee of absolute novelty.

For the sharp upper bounds, expand the last column: a term from row i<n has trailing upper-triangular minor with diagonal -1 and sign (-1)^(i+n), giving -H(i,n) P_(i-1). The diagonal term is xP_(n-1). By induction a determinant is the sum over ordered contiguous partitions of [n], with singleton weight x and nonsingleton interval [i,j] weight -H(i,j). Each partition is uniquely determined by the cut subset of n-1 gaps. The coefficient of x^(n-r) uses total nonsingleton length r, positive for even block count, negative for odd. A60's parity envelope follows by stars and bars; my separate exact enumerator uses literal cut subsets rather than the binomial formula. It reproduces all h2..h10 and the author's maximizing examples. The lower growth argument using lengths 2 and 6 works because at x=i each block has identical phase i^length; the displayed rational rate inequality is strict. The cototient bound x=3*2^(m-1) indeed has phi(x)=2^(m-1) for m>=2, so the proposed sequence is O(2^m) without assuming its conjectural closed form. The original disproof is complete, including fixed offsets.

## New companion: h11=976 and h12=2240

For each coefficient, the determinant is affine in any individual strictly upper entry. Thus its maximum and minimum over {0,1,2} occur among entries 0 or 2 (replace an entry 1 by whichever endpoint is at least as favorable). Let a variable for an interval of length l>=2 be active iff its entry is 2. A partition with k nonsingleton blocks contributes (-2)^k iff all its intervals are active; otherwise it contributes zero.

The witness for both orders activates all intervals of lengths 2,3,6,7 and no others. Direct cofactor expansion gives height 976 at n=11 and 2240 at n=12, both at r=9; the full vectors are also checked via the Toeplitz recurrence in Lean.

Only positive r=9 at n=11 and positive r=9,10 at n=12 exceed these respective targets in the raw parity envelope. All other coefficients (including the negative side of these same r) are covered by the exact parity census; x^n and x^(n-1) have coefficients 1 and 0. Here are the sharper bounds.

### r=9 at n=11 and n=12

The positive four-block profile is (2,2,2,3), while the positive two-block profiles are (2,7),(3,6),(4,5). Their respective raw envelopes are 1104 and 2480. If any length-two interval is inactive, at least 12 (n=11) or 30 (n=12) four-block terms vanish, each costing 16; the raw bound is then at most the target. Hence assume every length-two interval active.

Every active positive (4,5) term pairs injectively with a negative (2,2,5) term by splitting its length-four interval into two consecutive length-two intervals. The image is active, and the negative weight 8 dominates positive weight 4. Injectivity follows since the image has a unique pair of length-two intervals and the five-interval is unchanged. Discard these nonpositive paired contributions.

It remains to bound positive (2,2,2,3),(2,7),(3,6) minus negative (3,3,3); all other negative terms can be ignored. Each missing length-three interval loses 16 times its incidence among (2,2,2,3), but saves at most 8 times its incidence among (3,3,3). The former has exactly one length-three interval per term, so losses add exactly; the latter's saved terms are at most the sum of their incidences. The finite incidence arrays from literal cut subsets satisfy 16 times the first incidence >= 8 times the second, for every interval at both orders. We can therefore upper bound by taking all length-three intervals active and granting every (2,7),(3,6) term its maximum weight. The counts (four-block, unpaired two-block, 333) are (60,24,10) at n=11 and (140,40,20) at n=12. The bounds are 16*60+4*24-8*10=976 and 16*140+4*40-8*20=2240. The witnesses attain them; their only active negative profile at r=9 is (3,3,3).

### r=10 at n=12

Raw positive envelope 2568. Inactive length-two interval loses at least 24 four-block terms, giving <=2184. Assume all length-two intervals active.

Write A=(2,2,3,3), B=(2,2,2,4), C=(3,3,4), D=(2,4,4) for the corresponding term families, retaining interval positions; counts 90,60,30,30. The positive two-block contribution is at most 168 (42 terms). Ignore all negative terms except C,D.

For a fixed selection of length-four intervals, splitting each active C's length-four interval into two length-two intervals gives an injective active A term using the same two length-three intervals. Thus 16 A_active - 8 C_active is a polynomial in the active length-three variables whose coefficients are nonnegative (group by their pair of literal intervals). Its maximum is at all length-three intervals active. B,D do not depend on length-three variables. The relaxed upper objective is now

    168 + 16*90 + sum_{active length-4 intervals i} w_i - 8 D_active,
    w_i = 16 incidence_B(i) - 8 incidence_C(i).

For i=0,...,8, the exact weights are [112,40,104,72,64,72,104,40,112]; the D-incidences are [12,6,5,4,6,4,5,6,12]. With all weights included before D subtraction the bound is 2328. If omitted weights sum to at least 88, it is at most 2240. Otherwise at most two intervals are omitted (each weight >=40); any omitted interval has weight <88 and D-incidence <=6. So at least 30-12=18 D terms remain, subtracting at least 144. This proves the desired bound. The independent enumeration of the 512 length-four masks even gives relaxed upper 2096, but the preceding simple argument suffices.

The exact finite census uses every cut subset (1024 at n=11, 2048 at n=12) and checks the incidence and pairing facts. It is not an exhaustive matrix enumeration. Together with A60's earlier orders, the exact sequence h2..h12 is 2,4,6,12,24,48,100,246,488,976,2240. The extension to orders 11 and 12 is an author-level companion of this review and awaits independent review.

## New companion: existence and stronger bounds for the growth constant

Let M_n(z)=max_H |det(zI-H)| for |z|=1, and M_n=max_{|z|=1}M_n(z). Coefficient Fourier extraction and the triangle inequality imply h_n<=M_n<=(n+1)h_n. Given a fixed maximizing matrix of size m and point z, concatenate t copies with the mandatory subdiagonal 1 across boundaries but every upper-right inter-block entry zero. The resulting block lower triangular matrix is in the family and has determinant P_m(z)^t; pad by singleton zero-diagonal blocks as needed (factor z^s, modulus one). For n=tm+s this gives h_n>=M_m^t/(n+1). For each m, liminf h_n^(1/n)>=M_m^(1/m), whereas limsup h_n^(1/n)<=sup_m M_m^(1/m). Therefore the limit exists, equals sup_m M_m^(1/m), and is finite by the author's all-composition bound. This proof does not assume that M_n itself is supermultiplicative at varying maximizing angles.

For a sharper upper bound put a_l=H(n-l+1,n), and b_j=H(n-2-j+1,n-2), using 1-based indices. For n>=3 expand the a_2 P_(n-2) term one more step:

    P_n = x P_(n-1) - (a_2 x + a_3) P_(n-3)
          + sum_{l=4}^n (a_2 b_(l-2) - a_l) P_(n-l).

For n=3 the sum is empty. Since 0<=a_l,b_j<=2, each grouped scalar has absolute value <=4, and the norm of the degree-one coefficient a_2 x+a_3 is <=4. Hence for B_n=max_H ||P_n||_1,

    B_n <= B_(n-1)+4 sum_{k=0}^{n-3} B_k.

Take B_0=1, B_1=1, B_2<=3. For any R>1 satisfying R(R-1)^2>=4, induction gives B_n<=C R^n with C=max_{j=0,1,2}B_j/R^j, since 1/R+4/(R^2(R-1))<=1. Thus the growth constant <= the unique R>1 with R(R-1)^2=4 (<463/200=2.315), improving 1+sqrt(2). The key cancellation is between a length-four-or-longer block and a preceding nonsingleton followed by a length-two block, and does not rely on a Toeplitz assumption.

For a sharper lower bound activate all lengths 2 mod 4, or any finite initial segment of those lengths, with value 2. At x=i all block products have phase i^n, so the modulus sequence has nonnegative recurrence with singleton weight 1 and other allowed lengths weight 2. For lengths 2,6,10, the exact inequality 1/r+2/r^2+2/r^6+2/r^10>1 at r=51/25 gives a lower rate 2.04 by induction on n>=10 with a positive prefactor from the initial terms. More generally the finite recurrence roots increase to the unique r>1 satisfying 1/r+2/(r^2(1-r^(-4)))=1, so the growth constant is at least that root (>2.04). It follows by monotone convergence of the geometric series and strict decrease of its sum in r. The exact root of the growth constant remains open.

## Reproduction and scope

[Python](../sims/check_cpdb147.py) passed locally on every witness, all cut partitions at n=2..12, both split injections, the finite incidence inequalities and the 512-mask relaxed bound; all arithmetic exact. [Lean](../sims/CPDB11Agent147.lean) passed locally with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true; 11 named declarations use only standard propext, Classical.choice, Quot.sound or no axioms. The direct literal family/cofactor check proves the finite numerical counterexample in the explicitly defined determinant model; equivalence to ordinary determinant is the cofactor recursion above, not a separate formal Mathlib bridge. The new h11,h12 upper proof and asymptotic analysis are mathematical arguments, not claimed end-to-end Lean checked. Exact local source Git blobs: Lean 72a70a617ff2c11b697d643317c8ea16a3621313, Python ca0310ff66e826b56d16ae2440d2235669609018. No original verified count change until canonical publication and another independent nonauthor review.
