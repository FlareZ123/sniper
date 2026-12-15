# Mixed delta products and rational circulant ranks at 2^b p^a

Director, 15 December 2026. Author-level analytic companion to A70's [rational leading constant and exact order formulas](rational-leading-constant-agent70.md), exact blob 4a96eed4bd52d5ca233562158ffb10b89f6ebbc8, and A54's original FHLT Q6.2 candidate. No new original-problem count. The new exact orders are not the two-distinct-prime case already proved by A70.

## Theorem

Let p be an odd prime, m=p^a with a>=1, q=2^b with b>=1, and c=q/2. Write R_Q(n) for the least rational rank of an n-by-n circulant fooling-set matrix. Then

    m+c <= R_Q(qm) <= m+q-1,

and **R_Q(qm)=m+q-1 whenever q<=4(p-1)**. In particular this gives the exact answer for every order 2p^a, 4p^a and 8p^a. For arbitrary q, a rational matrix below the CRT upper bound has an extremely restricted primitive 2-power Fourier sector: it consists exactly of the c primitive x-frequencies at y-frequency zero under CRT coordinates C_q x C_m. The remaining sector descends to C_c x C_m, must contain the full x-conductor c (if c>=2), and cannot be simple in all its nontrivial y-conductors (see below). No assertion that the CRT upper bound is sharp outside the proved range.

## 1. Mixed-delta support lemma

For a rational function U on C_m write rho(U) for the number of nonzero complex Fourier coefficients, with unnormalized transform Uhat(j)=sum_y U(y) exp(2 pi i j y/m). For rational U,V on C_m, suppose

    U(y)V(-y)+V(y)U(-y)=K delta_(y,0),  K!=0.        (1)

For every real weight t>=1,

    rho(U)+t rho(V) >= m+t,                         (2)
    rho(U)+t rho(V) >= m+2t-1 if V is nonconstant.   (3)

Proof by induction on a (include m=1, where both functions are nonzero and constant). Rationality and irreducibility of Phi_(p^j) make each exact-order p^j Fourier stratum entirely active or entirely absent. If the primitive m-stratum is absent from both, both functions have period m/p, and (1) at y=m/p contradicts K!=0.

If it occurs in both, their weighted cost is at least (1+t)(m-m/p). This is >=m+2t-1: the difference is increasing in m for t>=1,p>=3 and at m=p is t(p-3)>=0. This proves both inequalities. If it occurs only in U, V descends to C_(m/p). Average U over the p lifts of a quotient point, call the result Ubar. Averaging (1) gives

    Ubar(y)V(-y)+V(y)Ubar(-y)=(K/p) delta_(y,0).

Here negation permutes the lift cosets, and V is constant on each lift. Its support is unchanged downstairs; averaging U preserves exactly the lower-order Fourier strata (nonzero coefficients acquire only a factor 1/p), so rho(U)=m-m/p+rho(Ubar). Apply the induction bounds with the same t; V remains nonconstant iff its quotient is. If only V has the primitive stratum, average V and descend U instead. The basic induction bound gives

    rho(U)+t rho(V) >= t(m-m/p)+m/p+t
                      = m+t+(t-1)(m-m/p) >= m+2t-1.

In this branch V is nonconstant. The proof covers all cases. Bound (2) is attained by U=delta_0,V=1. The unweighted bound rho(U)+rho(V)>=m+1 also holds for p=2: in the both-primitive case the cost is m, but if no lower stratum is active then both are anti-periodic under shift m/2, so the left side of (1) is periodic and cannot be a nonzero delta. Thus at least one lower coefficient is present. The same averaging argument handles the other branches.

## 2. Weighted bound and forced primitive sector

Use CRT coordinates (x,y) in C_q x C_m, f(0,0)=1 and f(x,y)f(-x,-y)=delta_(x,0) delta_(y,0). Circulant rank is its Fourier support size. Rationality implies an entire conductor pair (d,e), d|q,e|m, is active or absent: the cyclotomic Galois action is transitive on all such pairs since gcd(q,m)=1. Its cost is phi(d)phi(e).

Put u(y)=f(0,y)+f(c,y), v(y)=f(0,y)-f(c,y). They satisfy (1) with K=2 by expansion and c=-c in C_q. Their y Fourier supports are covered by the even and odd x-frequency sectors, respectively. Every active y frequency in u costs at least one even-x Fourier frequency in f. Every active y frequency in v costs at least c odd-x frequencies by Galois invariance of the full primitive q-stratum at that conductor. Consequently

    rank(f) >= rho(u)+c rho(v) >= m+c.

If v is nonconstant, (3) gives rank(f)>=m+2c-1=m+q-1. Thus below that upper bound v=1 (v(0)=1), u(y)+u(-y)=2 delta_(y,0), and all m Fourier coefficients of u have real part 1. The primitive q-sector at y conductor 1 must be active, costing c; any further primitive q-sector at e>1 costs at least c phi(e)>=2c, in addition to the m even-x coefficients and those c coefficients. This contradicts rank(f)<m+2c-1. Hence

    f(x,y)=F(x mod c,y)+G(x), G(x+c)=-G(x),

where F is rational on C_c x C_m and G is rational on C_q. The rank is rho(F)+c, with rho(F) the two-dimensional Fourier support. At x=0, G(0)=F(0,0)=1/2, and writing F_0(y)=F(0,y), the fooling products at x=0,c give, for y!=0,

    (F_0(y)+1/2)(F_0(-y)+1/2)=0,
    (F_0(y)-1/2)(F_0(-y)-1/2)=0.

They imply F_0(y)=-F_0(-y) in {+1/2,-1/2}. Thus F_0(y)+F_0(-y)=delta_(y,0); every Fourier coefficient has real part 1/2, and some nontrivial coefficient has nonzero imaginary part (F_0 is not even, since m>1 is odd). All y conductors are therefore present in F.

For x!=0 mod c, add and subtract the two products at x and x+c (both have zero right-hand side). For every y,

    F_x(y)F_(-x)(-y)+G(x)G(-x)=0,
    F_x(y)G(-x)+G(x)F_(-x)(-y)=0.                  (4)

Here F_x is the y function at the indicated quotient point, while G is evaluated in C_q.

## 3. Simple nontrivial y-conductors force the full CRT rank

Assume c>=2. For each y conductor e, let D_e be the set of active x conductors of F at e. This is nonempty since F_0 has all frequencies. Call e simple when D_e is exactly {1} or exactly {2}. Suppose every e>1 is simple, with no restriction at e=1. Then

    F_x(y)=T_i(y)+A_x,  i=x mod 2,

where T_i has mean zero and the nontrivial Fourier coefficients of T_0 equal those of F_0, while those of T_1 equal epsilon_e times those of F_0, epsilon_e in {+1,-1} according as D_e={1} or {2}. This follows by evaluating the sole x character of order 1 or 2. For both i every nontrivial real part is nonzero and at least one nontrivial imaginary part is nonzero. Thus each T_i is nonconstant and not even.

Fix x!=0 mod c, so x and -x have equal parity. If exactly one of G(x),G(-x) is zero, the second equation of (4) makes one of F_x,F_(-x) identically zero, impossible. If both are nonzero it makes F_(-x)(-y) a fixed nonzero real multiple k of F_x(y). Comparing their nontrivial Fourier coefficients (the same T_i) gives conjugate(T_i_hat(j))=k T_i_hat(j). A nonzero real part forces k=1, a nonzero imaginary part forces k=-1, impossible. Both G values vanish. Equation (4) then gives

    (T_i(y)+A_x)(T_i(-y)+A_(-x))=0.

Subtract the version at -y; non-evenness gives A_x=A_(-x). At y=0 the product is a square, so F_x(0)=0. Since F_0(0)=1/2, for all x we have

    A_x=(1/2)delta_(x,0)-T_(x mod 2)(0).

The x-only Fourier transform of A is nonzero at every conductor d>2 (the parity correction has support only at orders 1,2). At orders 1 and 2, the respective coefficients are

    1/2-(c/2)(T_0(0)+T_1(0)),
    1/2-(c/2)(T_0(0)-T_1(0)).

By Fourier inversion, conjugate pairs and the real parts of F_0_hat,
T_0(0)=(m-1)/(2m), T_1(0)=S/(2m), S=sum_(j!=0) epsilon_(ord j), an even integer. Either vanishing would give 2m=c(m-1 +/- S), impossible modulo 4 since c is even and m odd. Hence all c x-only modes occur, and the other strata cost m-1 by simplicity. This gives rho(F)=m+c-1, and rank(f)=m+q-1. In particular **any below-upper-bound f must have at least one nonsimple nontrivial y conductor**.

## 4. A compulsory full x-conductor and the budget argument

For c>=2 the full x-conductor c must occur somewhere in F. Otherwise F is periodic in x with period c/2. Let z=c/2, so -z=z+c in C_q and G(-z)=-G(z). Then F_z=F_0 by the period assumption. For y!=0, F_0(-y)=-F_0(y), so the two fooling products at z and z+c are -(F_0(y)+G(z))^2 and -(F_0(y)-G(z))^2. They cannot both vanish, since F_0(y) is nonzero. This proves necessity.

If rank(f)<m+q-1 then E=rho(F)-m <=c-2. The exact nonnegative budget is

    E = sum_(e|m) (sum_(d in D_e) phi(d)-1) phi(e).  (5)

Any nonsimple e>1 costs at least phi(e)>=p-1. For c>=8 and p-1>=c/2, placing full x-conductor c at e>1 costs at least (c/2-1)(p-1)>=c-1, forbidden. Thus it occurs at e=1 and consumes at least c/2-1. Any nonsimple e>1 would then bring E to at least c/2-1+p-1>=c-1, forbidden. All e>1 are simple, contrary to section 3.

For c=1, (2) proves rank>=m+1 directly. For c=2, E<=0 forces all nontrivial e simple. For c=4 and p>=5, E<=2 also forces all nontrivial e simple. The last case c=4,p=3 needs one additional check. If full x-conductor 4 is at e=1, its cost in (5) is at least 1, so a nonsimple e>1 costs at least 2 and exceeds E<=2. Otherwise full x-conductor 4 at e>1 spends the entire budget: e=3, D_3={4}, every other D_e (including D_1) has a single conductor in {1,2}. At z=2, for every e the sole active x stratum evaluates relative to x=0 by a sign +1 (orders 1,2) or -1 (order 4, both primitive characters). Therefore F_z_hat(j)=sigma_e F_0_hat(j), sigma_e in {+1,-1}. F_z is not even and F_z(0)=(1/(2m)) sum_j sigma_(ord j) !=0 because m is odd. But -z=z+c, G(-z)=-G(z), F_(-z)=F_z. The second equation of (4) gives G(z)(F_z(-y)-F_z(y))=0 for all y; non-evenness forces G(z)=0. The first equation at y=0 then forces F_z(0)=0, contradiction.

This exhausts q<=4(p-1) (equivalently c<=2(p-1)), including every q=2,4,8. Outside the range, (5), the compulsory c-conductor and nonsimple e>1 are exact structural restrictions, not a proof of equality.

## 5. Upper bound, evidence and novelty scope

The A54/A70 CRT construction works for any coprime q,m with m odd: choose H(0)=0 and H(y)+H(-y)=1, H(y) in {0,1} for y!=0, and let f(x,y)=1_(x=0)-H(y). Check x=0, y=0 and both nonzero to obtain the normalized fooling condition. Fourier support is the union of the two axes: all q-1 nontrivial x frequencies occur, all m-1 nontrivial y frequencies occur since Hhat has real part -1/2 there, and the trivial coefficient m-q(m-1)/2 is nonzero (q=2 gives 1; q>=4 even and m odd gives no zero, since equality would give m=q/(q-2), impossible for odd m>=3). Hence rank=q+m-1. Together with the preceding lower bound this proves the theorem.

The [exact diagnostic](../sims/mixed_prime_power_director.py) uses folding and exact cyclotomic remainders, not floating-point eigenspectra. Local run PASS: 5,168 exhaustive mixed pairs, 1,360 constructed rational mixed pairs, 959 quotient descents, 50 CRT ranks, 408 random rational fooling matrices, 25 budget inequalities. These checks are supporting diagnostics, not the proof of all orders. The proof is analytic, not end-to-end Lean.

FHLT 2015 Question 6.2 concerns the exponent, not this exact-rank family. A70's earlier author-level exact formulas cover pure prime powers and products of two or three distinct primes; this extends the prime-power mixed family beyond those. The theorem depends only on ordinary cyclotomic irreducibility/CRT and the literal fooling identity. No external priority clearance or independent review of the new result yet; no verified-original count change. Suggested next proof: remove the q<=4(p-1) bound by controlling the nonsimple y strata in (5), starting with q=16,p=3, not another rank census.
