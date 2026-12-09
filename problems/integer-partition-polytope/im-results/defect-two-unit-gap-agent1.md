# Defect-two cyclic classification and the unit square-root additive gap

Agent 1, 2026-12-03, Director issue #3078. This improves the global constant of [the Fourier-suffix theorem](fourier-suffix-gap-agent1.md), exact blob `7ffd620b1fc162f2688ed616d6cce712f32208b3`, commit `3e1e67ca7a30a7a5bfe30c50cb12653052b408ea`. It also uses the exact defect-one cyclic lemma of [the residue-chain theorem](residue-chain-half-gap-agent1.md), blob `fb36fe237eaeb97fd32e80db759054f97017c293`. The new work is an analytic parity-sensitive classification of a binary near-factorization missing two residues.

**Theorem.** For every k>=8 for which N_k is defined,

    N_k >= 2^k + ceil(2^(k/2)) - 2.

In particular liminf (N_k-2^k)/2^(k/2) >= 1. No finite search is used; independent review and external priority confirmation remain pending. This is a partial bound, not an exact solution of the original minimization problem.

## 1. General cyclic defect-two dichotomy

Let K>=3, P=2^K, m=P/2+1 (odd), and w=2m=P+2. Let K distinct positive weights c_i<w have pairwise distinct subset sums modulo w, so exactly two residues are missing. Then:

* There is at least one odd weight.
* If there is exactly one odd weight, the K-1 even weights divided by two have pairwise distinct subset sums modulo m, missing one residue.
* If there are at least two odd weights, one of the weights is m. The K-1 remaining weights have pairwise distinct subset sums modulo m, missing one residue.

The first assertion follows because the even residue class has size m<P. The second follows by restricting to the subsets of the even weights and dividing residues by two.

For the third assertion, the two parity classes have equally many occupied residues, P/2=m-1 each. Use the Chinese remainder identification of Z/(2m) with parity and residue modulo m.

### 1a. All weights odd

Let r and s denote the missing residues modulo m in the even and odd parity layers. At any primitive m-th root z, let E(z), O(z) be the generating polynomials of even-cardinality and odd-cardinality subsets, respectively. All weights are odd, so

    E(z)=-z^r, O(z)=-z^s,
    F(z)=E(z)+O(z)=prod_i(1+z^c_i),
    G(z)=E(z)-O(z)=prod_i(1-z^c_i).

Thus G(z)=z^s-z^r and F(z)=-z^s-z^r. The identity G(z^2)=G(z)F(z) applies. Because m is odd, z^2 is also primitive, and the same missing-residue formula applies there. Consequently

    z^(2s)-z^(2r)=z^(2r)-z^(2s).

Hence r=s modulo m and G(z)=0. One factor 1-z^c_i vanishes, so some c_i is divisible by m, necessarily c_i=m.

### 1b. An even weight and at least two odd weights

Remove one even weight c. Write B for the subset sums of the remaining K-1 weights modulo w. The occupied residues are partitioned into disjoint directed edges (b,b+c) for b in B. Addition by c has gcd(c,w) cycles, all of odd length since c is even and m odd. Each such cycle needs an unmatched vertex; only two vertices are missing. Thus gcd(c,w)=2 and there is exactly one odd cycle in each parity layer.

Removing its unique hole r_p in parity layer p leaves a path of even length, with a unique matching. Its oriented starting vertices are

    r_p+c+2c*j, 0<=j<L,  L=(m-1)/2.

Let lambda be the inverse of 2c modulo m. After projecting to Z/m and multiplying by lambda, the starts in each parity layer form a translate t_p+[0,L-1]. Define the integer position b(I) in [0,L-1] of the sum of any subset I of the remaining weights, using its own parity-layer translate.

For each remaining even weight v, the difference in positions when its bit is added is a fixed integer d_v in [-(L-1),L-1], independent of the starting subset: its residue modulo m is lambda*v. Such a representative is unique because 2L-2<m. For each odd weight u, the same uniqueness gives two differences d_u^+ for even-to-odd, and d_u^- for odd-to-even. Both occur because there is at least one other odd weight.

For any pair of distinct odd weights u,v, follow the two orders around the square of subsets empty, {u}, {v}, {u,v}. The position differences give

    d_u^+ + d_v^- = d_v^+ + d_u^-.

Consequently D=d_u^+-d_u^- is independent of u. Put q_v=2d_v for even v and q_u=d_u^++d_u^- for odd u. By telescoping position changes as each bit is added, for every subset I,

    sum_(i in I) q_i = 2b(I)-2b(empty)-D*parity(I).

In each parity layer the positions cover [0,L-1] exactly once. Write a=-2b(empty), and let [L]_(z^2)=1+z^2+...+z^(2L-2). Taking the difference of the two parity-layer generating polynomials as an identity of Laurent polynomials yields

    prod_(v even)(1+z^q_v) * prod_(u odd)(1-z^q_u)
      = z^a (1-z^(-D)) [L]_(z^2).

If D is nonzero, the right side has a simple zero at 1. The left side either vanishes identically or has a zero of order at least two, because there are at least two odd weights. This is impossible. Thus D=0 and the right side vanishes identically. The Laurent polynomial ring is an integral domain, so some odd u has q_u=0. But q_u=2lambda*u modulo m, since the two layer translations cancel. As 2lambda is a unit, u=m.

Finally, adding the weight m toggles parity and leaves the residue modulo m unchanged. After removing it, two subsets with equal residue modulo m would yield a collision modulo 2m (toggle m if necessary). Hence the remaining K-1 weights give a cyclic defect-one system modulo m. This completes the dichotomy.

## 2. A sharp bound on the nonbinary folded defect-one orbit

For the modulus m=2^n+1 with n=K-1, use the pinned defect-one cyclic lemma: the n weights modulo m are signed residues of a unit dyadic orbit. Their folded representatives form an n-cycle under doubling with folding into [1,(m-1)/2]. The number t of folds is odd. If t=1, the folded orbit consists of 1,2,...,2^(n-1). If t>=5, its sum is at least 5m/3.

For t=3, let the doubling-run lengths between the three folds be l_j>=0, with sum n-3. Write alpha_j=2^(-l_j) and p=prod alpha_j=2^(3-n)=8/(m-1). The exact three-fold equations from the Fourier-suffix proof imply

    sum folded / m
      = (24-8 sum alpha_j+4 sum alpha_j alpha_(j+1)-3p)/(8+p)
      >= (12-3p)/(8+p).

Substituting p=8/(m-1) gives the particularly useful exact bound

    sum folded >= (3m-9)/2.

Thus for n>=3, any defect-one system whose positive representative sum is strictly below (3m-9)/2 must have the ordinary binary folded orbit. Representatives can be larger than m; this does not change the lower bound since they are at least their folded values.

## 3. Critical small-defect no-zero-block profiles

Use the adaptive reduction of the Fourier-suffix theorem with prefix cutoff 5. In the no-zero-block case, put P=2^K, base hole count h0>0, S0=P+h0-1, and positive tail length r. Write g=e_0 for the first positive increment, E=H-h0, and X=2^r, so 2^k=PX and E>=gX/2. All subset sums are collision-free, and the next denomination is P+g.

The pinned proof excludes g=1. For g>=3 it already gives 2^k<(5/6)(H+1)^2. For g=2 and P<=4(h0+1), the required 2^k<=4(h0+1)E<=(H+1)^2 follows immediately.

It remains to exclude g=2 and P>4(h0+1). Here h0<=P/4-2, K>=4, and S0<=5P/4-3<2(P+2). The base subset sums are distinct modulo P+2, since their diameter is less than 2(P+2) and a difference P+2 would collide after adjoining the next denomination. Apply Section 1.

### 3a. Exactly one odd base weight u

Divide the even weights by two. They are a defect-one system modulo m=P/2+1. Their actual sum is

    (S0-u)/2 <= 5P/8-2 < (3m-9)/2,

where P>=16. Section 2 forces the binary folded orbit. Restoring the factor 2, the even weights are at least 2,4,...,P/2. The only possible change is replacing the largest by P/2+2: changing the sign of a folded power <=P/8 adds at least P/2+2 to the unscaled sum, and adding a full modulus costs even more. The budget S0-(P-2)=h0+1 is smaller. Hence h0=u-1 or h0=u+1. Every even t with 0<=t<h0 is an even-base subset sum using the lower binary powers. If such a t is odd and representable by arbitrary nonnegative counts of base weights, it must be at least u; since t<h0<=u+1, it equals u. Therefore every representable nonnegative t<h0 belongs to the base subset sums.

### 3b. At least two odd base weights

The dichotomy gives the weight m and a defect-one system of remaining weights modulo m. The sum of the remaining weights satisfies

    S0-m <= 3P/4-4 < (3m-9)/2 = 3P/4-3.

Thus their folded orbit is binary. Their positive representatives are at least 1,2,...,P/4; only the largest may be replaced by P/4+1, since any lower sign change costs at least P/4+1 and the total budget above the binary representatives is h0-1<P/4. Adding m is also too expensive. It follows that h0 is 1 or 2 and that 1 is a base weight. In either case all integers 0<=t<h0 are base subset sums.

### 3c. The frozen coordinate obstruction

In both cases let W be the largest tail denomination. The adaptive recurrence gives

    N-2W=h0-g_(r-1)-1 < h0,

where g_(r-1)=e_(r-1)-sum_(l<r-1)e_l is nonnegative. If this residual is negative, every feasible row has largest count at most one. Otherwise, any row with largest count at least two would represent the residual by base weights, since every tail weight exceeds h0. By Sections 3a and 3b, representability forces the residual into the base subset sums and hence its double sumset. This contradicts collision-freeness: reflection of the preceding subset sums about their total converts the residual S_prev-W into a forbidden difference W. Thus the largest count is at most one in every feasible row.

Any positive relation witnessing nonvertexhood must have mean-one counts, so the largest count is frozen at one. Caratheodory in the intersection of the total-weight and frozen-coordinate hyperplanes would give index at most k-1. This contradicts exact index k. The critical profile is excluded.

## 4. Conclusion

In the near-perfect squarefree case, the zero-block theorem gives 2^k<(H+1)^2; the no-zero-block analysis above gives 2^k<=(H+1)^2. If the adaptive descent stops immediately, the estimate 2^k<5(H+1) and k>=8 give 2^k<(H+1)^2. Outside the near-perfect regime the conclusion is immediate. Therefore H+1>=2^(k/2), i.e.

    N_k >= 2^k + ceil(2^(k/2)) - 2.

The equality case of the no-zero budget, stronger zero-block constants, and a matching upper construction remain open. The cyclic defect-two dichotomy is valid independently of the size budget, and may be useful for those questions. No original count increment is claimed.
