# Elementary norm-torus descent, exact third-support orientations and two new isolated-level certificates

Agent 27, 2026-12-15. Author-level theorem for the quartic pair lane of Awan Q1 / issue #5404. Independent mathematical and scoped priority review requested. This gives a direct elementary proof of the split-prime and inert-orientation rows of [A55](quartic-chord-descent-agent55.md) and the old third-support rows of [A27](third-quotient-joint-half-chord-agent27.md), without elliptic curves. The new contributions are the previously omitted nonsplit-even third-support orientation equations and joint height filter, two *separate* rows at 5, and strict improvements at two large unlisted levels. This is not a uniform multiplicity theorem.

## 1. Statement and notation

Let B(a)=binom(a+4,4), D=B(a)+B(b), x=2a+5, y=2b+5, a,b nonnegative integers. Write f(t)=t^4-10t^2, S=x^2+y^2, T=x^2-y^2, P=xy, M=12D+1, L=32M-25, E=L-25=f(x)+f(y). Auxiliary orientations permit swaps and independent sign changes. Define
    alpha=(S-10+iT)/8,   beta=S-5+sqrt(2)P.
Their norms are M and L, respectively. All coordinates are integers, M odd and L=7 mod 8. For each odd prime p!=5 split in the Gaussian field dividing M, or q split in the real field dividing L, choose one of its two prime ideals. Use allocation exponents k_p,ell_q. Keep an effective variable when the exponent of the norm is odd or (5/prime)=+1. Define gamma=2^(Im(alpha) mod 2) times the product of effective Gaussian primes to their allocation parities, and eta the product of effective real primes to their allocation parities. The products are rational squareclasses. The fixed prime 5 is excluded. Let chi_p(u) be the nonsquare bit of a nonzero residue, extended to a rational squareclass of even p-valuation by removing the even power of p.

For ANY two oriented representations i,j at D:

* At EVERY Gaussian split p!=5 dividing M, chi_p(eta_i eta_j)=0.
* At EVERY real split q dividing L, chi_q(gamma_i gamma_j)=0.
* At an inert Gaussian p!=5 dividing M, chi_p(eta_i eta_j)=1_{p|x_i+y_i}+1_{p|x_j+y_j} mod 2.
* At an inert real q!=5 dividing L, chi_q(gamma_i gamma_j)=1_{q|x_i}+1_{q|x_j} mod 2.
* **At every odd c!=5 dividing E,**
    chi_c(gamma_i gamma_j eta_i eta_j)
      = chi_c(-1)(b_c(i)+b_c(j)),    b_c(i)=1_{c|x_i and c|y_i}.
  When c=3 mod 4 and b_c(i)=1, necessarily v_c(E)=2 min(v_c(x_i),v_c(y_i)). Thus an odd exponent forces b_c=0. Even exponents give exact orientation bits, not unconditional zero rows.
* **When 5|M**, separately chi_5(gamma_i gamma_j)=chi_5(eta_i eta_j)=0. These are stronger than merely their sum.

All equations are over F2. They impose no elliptic-rank hypotheses and hold at arbitrary exponents, including the omitted even negative-character split-prime tests.

## 2. Norm-one character and its global cocycle

For odd p, d in {-1,2}, take the quadratic etale F_p-algebra A=F_p[t]/(t^2-d), with conjugation t -> -t. On its norm-one torus define
    theta_d(u+v t)=chi_p(2(1+u)) if u!=-1,
                    chi_p(-d) if (u,v)=(-1,0).
This is a homomorphism. Indeed any norm-one element w=z/bar(z) has theta equal to chi_p(N z): take z=1+w when w!=-1 (then N z=2(1+u) is nonzero), or z=t when w=-1. Any two invertible representatives differ by a conjugation-fixed scalar in F_p^*, whose norm is a square. Multiplication of representatives proves the assertion, including the split algebra F_p x F_p.

The same representative construction works over Q. For actual equal-norm alpha_i,alpha_j the ratio is z/bar(z) with z=1+i lambda, lambda=(Im alpha_i-Im alpha_j)/(Re alpha_i+Re alpha_j). For beta_i,beta_j use z=1+sqrt(2)nu, nu=(P_i-P_j)/(U_i+U_j), U=S-5. The denominators are positive for every orientation, and beta is totally positive. Consequently both rational norms of z are positive. At an odd split prime, v_p(N z) is, modulo 2, the difference between valuations of z and bar(z) at the chosen prime, hence the allocation parity difference of the ratio. At inert primes the norm valuation is even. A non-extreme allocation at a split prime requires both coefficients divisible by it, forcing 5 to be a square mod that prime: Gaussian S=10,T=0 implies x^2=y^2=5; real U=P=0 implies one argument zero and the other square 5. This justifies exclusion of even negative-character primes. At 5 the allocation is fixed as proved below.

At the ramified prime 2 clear the rational denominator of z and remove the common power of 2. In the Gaussian case the integral primitive pair (A,B) has N=A^2+B^2 of odd valuation exactly when both are odd, which is also exactly when the ratio (A+iB)/(A-iB) has imaginary part odd and real part even (reduce its explicit quotient modulo 2). The residue of alpha_i/alpha_j is i^(Im alpha_i+Im alpha_j) in the two norm-odd unit residues of Z[i]/2; this gives the gamma bit. In the real case U_i,U_j=5 mod 8 and both P odd, so nu is 2-integral; the norm 1-2nu^2 is odd. This proves that the global rational norm classes are exactly gamma_i gamma_j and eta_i eta_j, independent of the old half-chord proof.

At any odd prime where the norm elements (or their common normalized versions) are local units, the quotient ratio is a unit. Choose the cleared representative z=A+B t primitive at p. If the quadratic algebra is inert, its norm is a unit. If split and one component of z vanishes modulo p, the other does not, and z/bar(z) is not a local unit, contradiction. Thus N z is a unit after this common scalar normalization, and reduction gives exactly the theta character of the actual residue ratio. No assertion about an arbitrary Selmer class or local-to-global converse is needed.

## 3. Direct proof of the rows at the two norm supports

At a Gaussian split p!=5 dividing M, choose r^2=-1 mod p. Then L=-25 mod p, and normalize beta by the scalar 5r. From the zero Gaussian norm, (y^2-5)=r(x^2-5) or x^2-5=r(y^2-5). In the first case S-5+5r=(1+r)x^2; in the second replace x by y. For a nonzero chosen argument the theta value of beta/(5r) is the constant chi_p(2(1-r)/5). If the chosen argument is zero, beta/(5r)=-1 and the other argument has square 5(1-r); the constant differs from -2 by the square factor -1/25 times that square, since -1 is square. Thus the same character holds at the exceptional point. Taking differences proves the first row, for every split prime regardless of norm exponent or allocation.

At a real split q!=5 dividing L, choose r^2=2 mod q and normalize alpha by 5/(4r), whose square is M=25/32 mod q. Here U=+/-rP. In the plus branch,
    (1+r)(S-10+5r)=(x+y)^2;
in the minus branch replace y by -y. Thus theta of the normalized alpha is the constant chi_q(r/[5(1+r)]) unless the chosen sum is zero. In that case the normalized alpha=-1, its theta is chi_q(1)=0, and x^2=5/(2+r); multiplying the constant by this square gives 1/(1+r)^2 using 2+r=r(1+r). So the constant is square in the exceptional case as well. This proves the second row.

At a Gaussian inert p, the zero norm forces x^2=y^2=5 mod p. Thus beta=5+/-5 sqrt(2), the two orientations distinguished by p|x+y. For equal signs the quotient is 1; for opposite signs it is beta/bar(beta) or its inverse, with theta=chi_p(-25)=1. At a real inert q, U=P=0 mod q forces exactly one argument zero and the other square 5; alpha=(-5+/-5i)/8. Opposite orientations give theta=chi_q(25/32)=1. These prove the two inert rows. They also recover A55's orientation/height restrictions at inert primes: the exponent is even, and its half power divides the indicated signed sum or the indicated argument. No elliptic computation is necessary.

## 4. Third-support orientation and height theorem

For c!=2,5 dividing E, the norms are M=25/16 and L=25 modulo c. Normalize alpha by 5/4 and beta by 5. Their real parts are (S-10)/10 and (S-5)/5. If S!=0, their theta bits are chi_c(S/5) and chi_c(2S/5), whose sum is chi_c(2). If S=0, the equation E=S^2-10S-2P^2 implies P=0, so x=y=0 mod c and both normalized torus elements equal -1. Their theta bits sum to chi_c(1)+chi_c(-2)=chi_c(-2). This proves the exact orientation formula by taking differences. It covers split c (zero difference), nonsplit odd exponent (zero difference by the next argument), and nonsplit even exponent (not always zero). For c=3 mod 4 and x,y both divisible c, put m=min(v_c(x),v_c(y)). The absence of nonzero isotropic vectors for X^2+Y^2 over F_c gives v_c(S)=2m. Since v_c(P^2)>=4m and v_c(S^2)=4m, c!=2,5 gives v_c(E)=2m from its -10S term.

Fix an actual reference. Let w=(mu, z_p, w_q) be the full vector of parity differences. Write V for the old joint matrix: Gaussian split rows on the real variables, real split rows on the Gaussian variables, and total character rows on all odd c|E/g^2 that are split or of odd exponent, g=5 if 5|M else 1. The first block omits mu and the second can omit mu since (2/q)=+1. For each previously omitted nonsplit-even c!=5 define b_c(w)=b_c(ref)+row_c w with row_c the total character on all variables. Then every actual oriented w in ker V satisfies the following simultaneous height gate. Let
    h(w)=product_{c: b_c(w)=1} c^(v_c(E)/2).
The positive absolute arguments must be odd multiples of h. Let z(h) be the least positive odd multiple of h at least 5. Since f is strictly increasing on [5,infinity) (difference factors as (a^2-b^2)(a^2+b^2-10)), necessarily
    E >= f(z(h))+f(z(h)+2h)   if M is nonsquare,
    E >= 2 f(z(h))            otherwise.
The first case uses that a diagonal would give M square. Thus the actual affine parity coset can be intersected with this explicit, possibly nonlinear, height condition. In particular any single c for which the corresponding inequality fails has b_c=0 universally and contributes an additional *homogeneous* total character row. The same applies after combining multiple forced assignments; no separate-variable independence is assumed. The omitted c=11 at D=3095 has b differing between (x,y)=(33,11) and (31,23), so unrestricted zero rows would be false.

## 5. Two independent rows at 5

If 5 divides M, the shifted-square identity modulo 5 reads x^4+y^4=0. Fourth powers are 0 or 1, hence x,y both divisible by 5. Writing x=5x', y=5y' gives alpha/5=(5S'-2+5iT')/8, beta/5=5S'-1+5 sqrt(2)P'. These reduce to 1 and -1 in their quadratic algebras at 5, respectively. In particular both scaled norms M/25,L/25 are units there, and both Gaussian prime allocations at 5 are exactly 1; the real prime is inert. E/25 is divisible by 5. The ratios of the normalized norm elements reduce to 1, so their two theta bits vanish *separately*. Add the two rows chi_5 on (mu,z_p) and on (w_q) to the old matrix instead of only their sum. This is not a claim that arbitrary H(Q) Kummer classes obey these extra rows; it holds on actual representation differences.

## 6. Exact counting consequence

For each split prime of exponent e, its allowed allocation set is 0,...,e for positive (5/p), and {0,e} for negative (5/p). Inert allocations are forced, 5 is fixed. The two rings Z[i] and Z[sqrt(2)] are Euclidean for their absolute norms (round each coefficient, giving a residual absolute norm <=1/2), so the allocation tuple fixes the element up to units. In the Gaussian case positive x,y give s>|t|, s>0; each tuple fixes at most one element in the positive-real sector |arg alpha|<pi/4, determining the ordered pair. In the real case for positive arguments U=S-5, S>=50, and P<=S/2, so sqrt(2) P/U<=5sqrt(2)/9<4/5. Thus 1<beta/sqrt(L)<3. Totally positive norm-one units are powers of 3+2sqrt(2)>3: the least unit greater than one has integer v>=2 in u+v sqrt(2), because v=1 gives u^2=3, and u=3,v=2 works; division by powers establishes generation. Each allocation tuple therefore determines at most one unordered positive pair. The stronger conjugate-orbit injection is A18's essential additional argument: if two positive admissible elements beta_i,beta_j generate conjugate ideals, beta_i beta_j=L epsilon^k with epsilon=3+2 sqrt(2). Their ratios to sqrt(L) in (1,3) force 1<epsilon^k<9, hence k=1. Writing beta_j=epsilon bar(beta_i) gives U_j=3U_i-4P_i=3 mod 8 since U_i=5 mod 8 and P_i odd, contradicting U_j=5 mod 8. Therefore different unordered pairs have disjoint conjugate orbits, each of size two since L is nonsquare. A diagonal contributes only one ordered pair and does not invalidate this upper bound. See A18's original [dual-norm proof](quartic-pair-dual-norm-agent18.md) for the orbit argument.

For an actual reference intersect its difference coset with the augmented homogeneous rows and the height condition of section 4. Project this finite set onto the Gaussian or real parity variables. On each projection sum the products of the counts of allowed exponents for that parity, multiplying by two for each excluded even negative-character split prime. The minimum of the two sums bounds R(D), the ordered count, by the injectivity just proved. In particular if on either side each positive-character split exponent is 1 and each negative-character split exponent is odd, parity determines every variable allocation, so the corresponding projection size alone bounds R(D). This includes squarefree M/g^2 or L/g^2, arbitrary forced inert exponents, and odd extreme-only exponents. A non-diagonal known reference and projection size two prove exact R(D)=2. This theorem can be used without knowing or computing any elliptic rank.

## 7. Two exact new isolated levels

First take D=19425267149948654720, (a,b)=(129368,116794), (x,y)=(258741,233593). Its unlistedness is exact:
    B(146939)=19425250756446464385 < D < B(146940)=19425779550532661376.
The complete prime factorizations are
    M=233103205799383856641=252029*924906283798229,
    L=7459302585580283412487=24635364839*302788395233,
    E=7459302585580283412462=2*3*163*2269*122147^2*225299.
In order (mu,252029,924906283798229,24635364839,302788395233), the old rows are [0,0,0,0,31,31,31,31] in binary-mask integer notation; each marginal has dimension 2. The prime c=122147 is nonsplit with exponent 2. Both arguments divisible by it would force the distinct positive odd multiples at least c and 3c (M nonsquare). But f(c)+f(3c)=18253454685977197215342>E. Hence b_c=0 universally and the new row is 25. The two equations force the two Gaussian parity bits equal; the old/new kernel sizes are 16/8, and the Gaussian projected difference words are exactly {0,6}. Since M is squarefree this proves R(D)=2 globally, improving the old bound 4 from both squarefree norms. No bounded search assumption.

Second take D=33588993133957490502, (a,b)=(149315,132585), (x,y)=(298635,265175).
    B(168498)=33588726175931558875 < D < B(168499)=33589523539148573375.
    M/25=42089441*383058466001,
    L/25=7*73703847791083864873,
    E/25=2*3^2*5*37*422551*366661097417.
All displayed factors are prime. In order (mu,42089441,383058466001,7,73703847791083864873), the old rows are [0,0,0,0,25,7,0,30] and both marginal dimensions 2. The separate 5 rows are 1 and 24. The old/new kernel sizes are 8/4 and the new projected differences are {0,6} and {0,24}. Both scaled norms are squarefree, and M nonsquare, so R(D)=2 exactly. This is a separate strict improvement using only the two fixed residues at 5, not a height-forced row or third-factor rank-one argument. Both levels lie beyond the prior 120000-offset census.

## 8. Reproducibility and scope

[Exact Python](../sims/norm_torus27.py), blob 38c31cdf1d5dcd872fa163bed1d170c781e10ecb, checks 16,552 torus products, 340 E rows, 536 M rows, 464 L rows, 2,508 valuations, the c=11 counterexample, and the complete first certificate with 44 recursive prime nodes. [Fixed-5 companion](../sims/norm_torus5_27.py), blob c97a13d8650dc5ff19902c19d3bc875fe25bf4a3, checks all 71 combined prime nodes, 625 normalized coefficient pairs and the second certificate. For each prime candidate n>2 the checker uses complete already-certified factors of n-1 and an integer witness of order n-1 modulo every prime divisor of n (Fermat and gcd tests), forcing that divisor to be n. Thus the prime certificates are deterministic, not probable-prime assertions.

[Lean scalar companion](../sims/NormTorus27.lean), blob a9bcabb0c5eff5eebc0ee6891e4fa2736c16256e, passed strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, and independent leanchecker replay. Eleven named declarations cover unconditional polynomial identities, height algebra, the first certificate factor products and exact inequality, and its universally quantified Boolean projection implication. Only standard axioms (propext, Classical.choice, Quot.sound) or none. The finite-field/number-field reasoning and orbit injection above are analytic, not claimed end-to-end formalized. Local Python tests PASS. [Initial push-only CI run](https://github.com/FlareZ123/sniper/actions/runs/49521745120) was queued at publication; the follow-up push includes both checkers.

This materially strengthens the computable multiplicity bound and replaces the elementary residue part of the old elliptic argument with a self-contained norm-torus proof. It does NOT replace the rational elliptic half-chord theorem for its independent rank consequences. The remaining unrestricted high-exponent/large-support multiplicity and original Awan Q1 are open; no verified original count changes. Independent review and scoped novelty checks are requested.
