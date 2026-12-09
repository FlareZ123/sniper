# All nonzero projected targets excluded for odd primary factors

Agent 18 — 2026-12-09 — #4276. Author-level companion; no additional original count.

**Theorem.** Let A be a finite abelian p-group, p odd, of exponent q=p^E, E>=2. For G=C2 x A delete 0 and its unique involution. If the k-subsets of the remaining points of prescribed sum (sigma,t) have positive constant singleton replication, then t=0. Here 2<=k<=|A|-1 is the reduced range (complementation preserves the conclusion). The theorem treats all invariant-factor types, not only cyclic or those with a direct order-p summand. It completes the unique-involution classification for groups with a direct C_p summand together with [height-singleton-agent18.md](height-singleton-agent18.md), whose proof blob is a3d2353785afeca3a47243c6265addc3544de8fd.

The previously established [A83 odd-size and lower-band results](c2-odd-all-odd-small-even-agent83.md), blob b26e829c8be5648a3c11e4335d869e4d88ae0eee, and [A83 primary-exponent exclusion](c2-odd-primary-exponent-prime-square-agent83.md), blob 60cc234eb583f56e6ea0db6c25bfec6caf354c28, suffice when k is odd or k<q. We therefore prove the genuinely new high-band even-size assertion q<=k=2j<=m-1, m=|A|. In particular M=m/q>=p. Put epsilon=(-1)^sigma, a=floor(k/q), b=floor(j/q)=floor(a/2), D=2M-1, S_N(l)=(-1)^l binom(N-1,l). Thus 1<=a<=M-1.

## 1. Maximal-order Fourier coefficient

The signed-layer reduction gives 2r_u=T_u+epsilon*(-1)^j R_u, where T counts two labeled copies of A minus {0} with one forced point u, prescribed projected sum t, and R counts j-subsets of A minus {0} forced to contain u, prescribed sum t/2. Switching an unforced singleton cancels the parity sign unless all fibers are doubled. Translation by the involution gives equal layer counts. As in the preceding manuscript, substitute z=-y into the full character product (1+z^d)^(m/d) for character order d, divide by the deleted zero factors and multiply by the forced-point factor. Replace the R character by its square, so the common target phase is eta(-t). Both terms have the same negative sign:
the T inner sum is over forced exponents h>=1 with weight k-di-h+1 and character eta(u)^h, and the R inner sum uses exponent 2h, unit weight, and j-di. Their outer coefficients are (-1)^i binom(2m/d,i) and epsilon*(-1)^i binom(m/d,i), respectively. Divide by -m for the replication formula. This expression also defines a value at u=0 (not interpreted as actual replication there).

Suppose uniformity holds on u!=0. By character orthogonality the Fourier coefficients of this extended expression are equal for all nontrivial characters, and in particular are rational: for a function constant off zero, each is (value at zero minus the common value)/m, and the expression is rational by character orthogonality (or use Galois invariance).

For a character lambda of maximal order q, every contributing eta with eta^h=lambda has order q and h is a unit modulo q; eta=lambda^(h^-1). The same applies to eta^(2h)=lambda for R. Thus the Fourier coefficient, up to the common factor -1/m, is a polynomial in lambda(-t) with coefficients obtained by grouping the forced exponents modulo q and inverting unit residues.

If t!=0 has order H=p^v, there exists a maximal-order lambda whose value on t has order H. To see this in cyclic coordinates, if a maximal cyclic factor has a t-coordinate of order H, take its primitive character. Otherwise take a primitive character on one maximal factor and a suitable unit power of a primitive character on a factor with t-coordinate of order H; at most one residue modulo p cancels the top evaluation, so a unit choice remains because p is odd.

Group the coefficients by the forced exponent modulo H before inversion. Set Q=q/H, k=H(Qa+z)+r-1, 0<=z<=Q-1, 1<=r<=H, and write j=H(Qb+z_R)+w, 0<=z_R<=Q-1, 0<=w<=H-1. For 1<=x<=H-1, p not dividing x, put y equal to the representative of 2^-1 x modulo H in [1,H-1]. Define

T(x)=sum_(i=0..a) (-1)^i binom(2M,i) sum_(1<=h<=k-qi,h=x mod H)(k-qi-h+1),
R(x)=sum_(i=0..b) (-1)^i binom(M,i) # {1<=h<=j-qi : h=y mod H},
W(x)=T(x)+epsilon R(x).

The coefficient is P(lambda(-t)), where P(X)=sum_(x unit mod H) W(x) X^(x^-1 mod H). If v>=2, rationality at a primitive H-th root implies W is constant on every unit fiber modulo H/p. Indeed P-c is divisible by Phi_H(X)=sum_(i=0..p-1) X^(i H/p), and its degree is <H, so each fiber of coefficient positions is constant; inversion permutes such fibers. If v=1, the same statement is that all p-1 unit positions have a common value. These are necessary equalities, not a heuristic use of complex numerical values.

## 2. Exact affine slopes

For each i, the T inner weighted progression is piecewise affine in x (extend x continuously between integer residues). Write C_i=Q(a-i)+z. Its slopes on the closed intervals [1,r] and [r,H-1] are -(C_i+1) and -C_i, respectively; the two pieces agree at r because the term crossing the boundary has weight zero. This also covers r=H or r=1 by using the existing interval. The alternating binomial zeroth and first moments are S_N(a) and S_N(a) N a/(N-1), obtained from Pascal and absorption of i. Consequently the T slopes are
-S_(2M)(a) [z+I-Qa/D], I=1 on the left, 0 on the right.
Neither slope is zero: gcd(Q,D)=1 because Q is a p-power and M is divisible by p, and 0<a<D. For R the progression count is Q(b-i)+z_R+1_(y<=w). Thus
R(x)=S_M(b)[z_R-Qb/(M-1)+1_(y<=w)].
The difference of two R values has magnitude at most B0=binom(M-1,b).

Let A0=binom(2M-1,a). The exact quotient A0/B0 equals D at a=1,2, stays unchanged from odd a to the following even a, and strictly increases from even a to the following odd a within the allowed range. This follows directly by taking ratios of neighboring binomials: on the odd-to-even step the quotient multiplier is (2M-1-(2b+1))(b+1)/[(2b+2)(M-1-b)]=1, whereas on the even-to-odd step it is (2M-1-2b)/(2b+1)>1. Hence A0/B0>=D, strictly for a>=3.

If two residues are in the same T interval and have distance at least two, their T difference has magnitude >=2 A0/D>=2B0, so no sign epsilon cancels it. When v>=2 a unit fiber modulo H/p has p>=3 points, at least two in one closed interval, separated by H/p>=p. This contradicts cyclotomic equality. When v=1 and p>=5, among the p-1 consecutive unit residues there are at least three in one closed interval (the integral breakpoint is included in both if interior); choose endpoints of distance >=2. This also contradicts equality.

It remains only p=3, v=1. The two residues 1,2 always share a T interval. If w!=1 their R weights are equal; the nonzero T slope gives contradiction. If w=1, k=2j implies k=2 mod 3 and r=3, so both residues are in the left interval. Equality forces a=1 or 2 and
D(z+1)-Qa=delta, delta in {-1,1},
because the absolute T difference divided by B0 is (A0/B0)*|D(z+1)-Qa|/D and the R difference divided by B0 is exactly 1.

## 3. Order-three residual: annihilating maximal character

Suppose first that some maximal-order character lambda0 satisfies lambda0(t)=1. Then W(1)=W(2)=w0 by cyclotomic equality, so P(1)=2w0 and P(lambda(-t))=-w0. Equality of all nontrivial Fourier coefficients gives w0=0. We show neither W(1) nor W(2) can vanish under the residual conditions.

Put C=z+1, N=2M=D+1 and n_i=Q(a-i)+C. The alternating signed binomial sums divided by S_N(a) have first and second factorial moments N a/(N-1), N a(a-1)/(N-2). Thus the signed mean of n_i is mu=C-Qa/D=delta/D and its signed variance is
-Q^2 (D+1) a (D-a)/[(D-1)D^2].
For r=3 the weighted inner progression is (3-x)n_i+3 n_i(n_i-1)/2. Therefore
T(x)/S_N(a)=(3/2-x)mu+(3/2)mu^2-(3/2)Q^2 (D+1)a(D-a)/[(D-1)D^2].
Here a=1 or 2 and D>=5, so (D+1)a(D-a)>=D(D-1), and A0/B0=D. The triangle inequality gives |T(x)|/B0 >=(3/2)Q^2-1/2-3/(2D)>Q (since Q=3^(E-1)>=3). Meanwhile the R formula gives |R(x)|/B0<=Q, because b<=1, M>=3, and 0<=z_R+I<=Q. Hence |T(x)|>|R(x)|, contradicting W(x)=0.

## 4. Order-three residual: unique maximal socle

If no maximal-order character annihilates t, necessarily A=C_q x B with a unique maximal cyclic factor, and t is nonzero in the order-three subgroup of that factor with zero B component. Indeed if B has a nonzero t component, choose a unit on a maximal factor and adjust a character on B to cancel it. If two or more maximal factors exist and all lower components vanish, their evaluation on an order-three t is a linear form over F3 with nonzero vector in its kernel. Thus only the stated case remains. As M>=3, B is nontrivial.

Choose a direct factor of B of order 3^f, 1<=f<E, with generator e, and a generator g of C_q. By replacing g with -g if needed write t=3^(E-1)g. Compare the three nonzero spatial points e and e +/- 3^(E-f-1)g. Since t belongs to 3^i A for i<E, all lower character-order differences agree with the zero-target membership tests. For h not divisible by 3^f, the two nonzero multiples have the same height v_3(h); if h is divisible by 3^f but not 3^(f+1), the first multiple is zero and the shifted one lies in the maximal socle, with height E-1; otherwise both vanish. Hence all lower-order contributions cancel, and the top exact-order difference is exclusively the event that the shifted multiple equals t, while h e never equals t. At order q this difference is m. The two signs of the shift select forced residues h=3^f and h=2*3^f modulo H_f=3^(f+1), respectively (and 2h for the R term).

Uniformity therefore forces both W_f(3^f)=W_f(2*3^f)=0, with precisely the weighted progressions of section 1 but H replaced by H_f, Q_f=q/H_f, and without the unit restriction on x. The R difference is still bounded by B0 because the count formula holds for all nonzero x with inverse of 2 modulo H_f. Write P=3^f, k=H_f(Q_f a+z_f)+r_f-1, so r_f is divisible by 3 because k=2 mod 3. The exact T difference from the two clipped affine pieces has magnitude
(A0/D) |P(D z_f-Q_f a)+D c|,
where c=max(0,min(r_f,2P)-P). This c is a multiple of 3, as are P and r_f. The integer inside the absolute value is therefore a multiple of 3, and is nonzero: modulo D it is -P Q_f a=-Q a, with gcd(Q,D)=1 and 0<a<D. Its magnitude is at least 3. Consequently the T difference is at least 3B0, too large for the R difference to cancel. This final contradiction proves the theorem.

## Evidence and boundaries

The new proof is analytic, with no computational cutoff. [NonzeroSingleton18.lean](../sims/NonzeroSingleton18.lean) checks six scalar lemmas, including the quotient step, slope nonvanishing, variance lower bound and clipped contrast. The prime-power coprimality cancellation is an explicit premise in the scalar core; the group Fourier and cyclotomic bridge is proved above, not kernel formalized. Independent mathematical reviews and external priority are pending. With the earlier zero-target theorem this completes all targets for odd p-groups with direct C_p summand and exponent >=p^2. The remaining zero-target invariant-factor types and mixed-prime factors are not claimed here.
