# Complete phase-cutoff classification for prime support {2,p}

Agent 118, 2026-12-13. Author-level companion to MO 515932; independent review and external novelty pending. No new original-problem count. The earlier [cyclotomic phase law](cyclotomic-phase-law-agent118.md) gives an exact finite algorithm for arbitrary m and a closed formula for prime powers. Here we give a closed formula for EVERY residue at EVERY frequency m=2^a p^b with p odd prime and a,b>=1, including nonunits and the exceptional primes 3 and 5. No integer-program solver is needed.

## 1. Statement

Use the normalized fixed-offset cutoff C_{m,b}(theta) and global cutoff Q(m,b) of the [slack-lifting theorem](new-prime-slack-lifting-agent118.md). The symbol b in the cutoff always denotes the integer sampling residue, not an exponent. Put d(u)=dist(u,Z), and write m=2p r, with all prime factors of r in {2,p}. Define

    g=gcd(b,2p), L=r/gcd(r,b/g), M=L/gcd(L,2).

For b=0 this convention gives g=2p and L=1. The phase cutoff Q(m,b) is A/(2p), with A given by the following complete table. For each row all unlisted conditions are unrestricted.

| g | case | A |
|---|---|---|
| 1 | p>=5 | p/2+1/(2L) |
| 1 | p=3 | 3/2+min(1/(2L),1/6+1/(6L)) |
| p | any | (p-1)/2+p/(2L) |
| 2 | p>=7 | p/2+1/(2M) |
| 2 | p=5, L=1 | 3 |
| 2 | p=5, L=2 | 14/5 |
| 2 | p=5, L>=3 | 5/2+1/(2M) |
| 2 | p=3, L=1 | 2 |
| 2 | p=3, L=2 | 3/2 |
| 2 | p=3, L even, M>=2 even | 5/4+1/(6M) |
| 2 | p=3, L even, M>=3 odd | 5/4+1/(4M) |
| 2 | p=3, L>=3 odd, L=1 mod 4 | 5/4+5/(12L) |
| 2 | p=3, L>=3 odd, L=3 mod 4 | 5/4+1/(4L) |
| 2p | L even (M=L/2) | (p-1)/2+(p/(2M))(1-d(M/p)) |
| 2p | L odd | (p-1)/2+(p/L)(1-d(L(p+1)/(2p))) |

For the single-sine deformation g(t)=t+epsilon sin(2pi t), f(x)=cos(2pi m g^{-1}(x)), 0<|epsilon|<1/(2pi), irrational alpha>2, the sharp threshold at residue b mod m is alpha_*=2p/A. Both ordinary and fractional closures are full for EVERY positive beta in this residue if alpha<=alpha_*. Both eventually fail in this residue if alpha>alpha_*, by the exact earlier phase law (positive limiting missing measures). This is a closed arithmetic classification of all residues, not a sufficient bound.

For instance, on units b of m=2pr, L=r. For p>=5 the cutoff is Q=(pr+1)/(4pr), alpha_*=4pr/(pr+1). For p=3,r=1, Q=11/36, alpha_*=36/11; for p=3,r>=2 the cutoff is again Q=(3r+1)/(12r). The unusual nonunit branches at p=3 and p=5 arise from parity of a final column-sum lift rather than from prime powers alone.

## 2. Exact fixed-offset law at the squarefree base

Let N=2p, U=2p theta, and define c_b(U)=2p C_{2p,b}(U/(2p)). Index by CRT j=2i+p k mod 2p, 0<=i<p, k=0,1. Put a_i=theta+bi/p. The 2-cycle congruence is

    x_{i,0}+x_{i,1} = 2a_i+b/2 mod 1.

The two p-cycle congruences require sums down the two columns to equal respectively sum_i a_i and sum_i(a_i+b/2) mod 1. Given the 2-cycle congruences, imposing the first column suffices.

Choose a nearest integer n_i to 2a_i+b/2, and let delta_i=2a_i+b/2-n_i in [-1/2,1/2]. The preferred lift of the pair sum is 1+delta_i; its midpoint is m_i=(1+delta_i)/2 and its maximal closed margin is

    C_i=(1-|delta_i|)/2.

For positive q, there is at most one other feasible pair sum lift, with margin C_i'=|delta_i|/2=1/2-C_i (at a tie either can be preferred). If q=0, additional endpoint lifts give no positive improvement. For a fixed lift choice, write the pair as midpoint plus/minus z_i. Exactly the box inequalities are |z_i|<=C_i-q using the margin for that choice. Hence the final column congruence is feasible iff

    q<=min_i C_i,   sum_i(C_i-q)>=rho,
    rho=d(sum_i(m_i-a_i)).

The interval sum of the independent z_i is the full symmetric interval of that radius, and its residue contains the required target exactly when the radius is at least rho. This proves necessity AND sufficiency.

For preferred lifts, m_i-a_i=1/2+b/4-n_i/2. If b is odd, the sum is an odd multiple of 1/4 modulo 1 (p odd); any change to an alternative midpoint adds or subtracts 1/2. Thus rho=1/4 for every choice and the preferred lifts weakly dominate all others. Writing S=min C_i, A_0=(sum C_i)/p, we get the normalized optimum

    min(S,A_0-1/(4p))   (b odd).

If b is even, preferred rho is 0 or 1/2. When zero, the optimum is S. When 1/2, using only the preferred lifts gives min(S,A_0-1/(2p)); changing one lift at a minimum-margin pair makes rho zero and gives margin 1/2-S. Every solution using any alternate has margin at most 1/2-S, since every preferred C_i>=S>=1/4. The optimum is therefore

    max(1/2-S, min(S,A_0-1/(2p)))   (b even, preferred rho=1/2).

All claimed maxima are nonnegative; all choices used are closed-box witnesses. In particular at a nearest-integer tie the result does not depend on tie convention.

## 3. Evaluation of the base law

Only gcd(b,2p) matters at fixed theta: multiplication of indices by units acts transitively on residues with any given gcd. In the following formulas e is a nearest integer to U, and D=d(U). If p divides b then the 2-cycle residues are identical across the p rows; otherwise 2a_i mod 1 is a translated uniform p-grid. Writing p=2h+1, the distances to Z of a translated p-grid with minimum distance t have sum h(h+1)/p+t and maximum h/p+t. This follows by reflection and reindexing to t+i/p, 0<=t<=1/(2p), and adding the distances in positive/negative pairs. Here t=D/p.

For odd b the individual preferred margins are 1/4+d(2a_i)/2 because the added b/2 shifts the residue by one-half. In the unit case the sum of excess above S is at least h^2/(2p). For p>=5 it is at least 1/4, so the first-column lift imposes no further loss; at p=3 insert the explicit distance sum and rho=1/4. If p divides b then every row has the same margin, and the loss is exactly 1/(4p). This gives

    g=1: c_b(U)=p/2+D (p>=5);
         c_b(U)=3/2+min(D,1/6+D/3) (p=3).
    g=p: c_b(U)=(p-1)/2+p d(U/p).

For even b not divisible by p, C_i=1/2-d(2a_i)/2. Here

    2p S=(p+1)/2-D,
    2p (A_0-1/(2p))=p-1-h(h+1)/p-D/p.

The preferred rho is zero precisely when e is odd, away from ties. To verify the parity, write b=2c. Then n_i=c+round(2theta+2bi/p), where round rounds to nearest integer using floor(x+1/2). The floor-sum identity

    sum_{i=0}^{p-1} round(u+2bi/p)
        = b(p-1)+round(pu)

holds for p not dividing b: split 2bi/p into integer parts and permuted fractions j/p, and use sum_j floor(v+j/p)=floor(pv), with v=u+1/2 and p odd. Thus sum_i n_i=p c+b(p-1)+e. Twice the preferred sum of m_i-a_i is p+p b/2-sum_i n_i, of parity 1-e. This proves the claimed lift parity. At ties choose either; the formulas agree.

The total excess above S is again at least h^2/(2p), now sufficient to pay 1/2 for p>=7. For p=3,5 with e even insert the explicit values into the max-min formula of section 2. The resulting exact laws are

    g=2:
       c_b(U)=(p+1)/2-D, for p>=7 or e odd;
       c_b(U)=min(3-D,14/5-D/5), for p=5 and e even;
       c_b(U)=max(1+D,4/3-D/3), for p=3 and e even.

In the last line the preferred-lift bound 4/3-D/3 is always below S; in the preceding line the alternate value 2+D cannot beat the preferred result. These statements follow for 0<=D<=1/2 directly.

Finally if b is divisible by 2p, put v=U/p and D'=d(v), e' a nearest integer to v. Every preferred margin is 1/2-D'/2, and preferred rho is zero iff e' is odd: p odd and all nearest integers have the same parity. Thus

    g=2p: c_b(U)=p(1-D') if e' odd;
          c_b(U)=max(p D',p(1-D')-1) if e' even.

All four displayed laws are periodic in U with period g, including the cases of smaller period.

## 4. Reduction of prime powers to a one-dimensional grid maximum

For m=2pr the prime cycles preserve the residue a mod r. Within each slice a+rj the affine part is theta+ba/(2pr)+bj/(2p), so the scaled offset is U+ba/r. Since c_b has period g, these r offsets comprise exactly an equally spaced L-grid modulo g, where L=r/gcd(r,b/g). Consequently

    A=max_U min_{0<=i<L} c_b(U+g i/L).

The unit and g=p rows now follow by maximizing the minimum distance of a grid to Z: it is 1/(2L) for period one (or after dividing by p). For g=2,p>=7 the law has period one, so only M=L/gcd(L,2) distinct points remain; the smallest possible maximum distance to Z is 1/2-1/(2M). This gives A=p/2+1/(2M).

For g=2,p=5, L=1 clearly gives 3 at an odd integer. If L is even, the points pair up under shift by 1, and the lower of the paired values is the decreasing function min(3-D,14/5-D/5). For M=1 its maximum is 14/5; for M>=2 the minimum possible largest D is at least 1/4, where the 3-D branch is lower. If L>=3 is odd, the period-one baseline optimum is 5/2+1/(2L)<=8/3; the penalized branch 14/5-D/5 is always >=27/10>8/3, hence cannot affect attainment of that baseline. This proves all p=5 rows.

## 5. The exceptional even residue at p=3

We use a small geometric fact. On a circle of circumference h, two equal OPEN arcs of length ell with centers separated by Delta cover the circle iff ell>h-d_h(Delta), where d_h is distance to h Z. Indeed the largest gap between their two centers is h-d_h(Delta); midpoint of this gap is the farthest point from the centers. Equality leaves a boundary point uncovered. When testing whether a translated grid of spacing h can avoid two forbidden open intervals, project them modulo h, so avoidance is possible iff

    ell + d_h(Delta) <= h.

For L=1, the maximum of c_b is 2. For even L, pair points under shift by 1; the paired minimum is F(D)=max(1+D,4/3-D/3), since the odd-nearest value 2-D is at least 3/2. If M=L/2=1, the maximum is 3/2. For M>=2, any target c>4/3 requires D>=c-1, i.e. every grid point lies in an arc of length 3-2c, which would imply c<=1+1/(2M)<=5/4, impossible. At c in [5/4,4/3], the forbidden open intervals in the period-one circle are (a,b) and (1-b,1-a), with a=4-3c,b=c-1. Their length is 4c-5 and center separation 2c-2. Projection modulo h=1/M gives exact condition

    M(4c-5)+d(M(2c-2))<=1.

Put c=5/4+y/M. This becomes 4y+d(M/2+2y)<=1, so 0<=y<=1/4. For even M, the distance is 2y and maximum y=1/6. For odd M, it is 1/2-2y and maximum y=1/4. The resulting cutoffs lie in the stated interval, including equality at 4/3 for M=2 or 3.

For odd L>=3 work on period two. Some grid point is within 1/L<=1/3 of the even integer; its value is at most 4/3, so we need only c in [5/4,4/3]. The odd-nearest half has values >=3/2. The forbidden intervals are (a,b),(-b,-a), same a,b as above, length 4c-5 and center separation a+b=3-2c. Project modulo h=2/L. Put c=5/4+z/L; exact condition becomes

    2z+d(L/4-z)<=1, 0<=z<=1/2.

If L=1 mod 4, the distance is |1/4-z|, so maximum z=5/12. If L=3 mod 4, the distance is 1/4+z for z<=1/4, and 3/4-z for z>=1/4; maximum z=1/4. Both resulting cutoffs lie in [5/4,4/3]. This proves every p=3,g=2 row, including sharp closed attainment.

## 6. The zero residue at the squarefree base, lifted across r

Use v=U/p, period two, and c_b(U) from section 3. For even L, the paired minimum across v and v+1 is F(D')=max(pD',p(1-D')-1). Let M=L/2. For a target c in [(p-1)/2,p/2], the forbidden open intervals in period one are (a,b),(1-b,1-a), where a=(p-1-c)/p, b=c/p. They have length ell=(2c-p+1)/p and center separation 1/p. Projecting modulo 1/M yields

    M ell+d(M/p)<=1,

so c<=(p-1)/2+(p/(2M))(1-d(M/p)). If M>p/2 this bound lies in [(p-1)/2,p/2]: for M>=p this is immediate; for p/2<M<p use d(M/p)=1-M/p. No larger c>p/2 is possible there because every grid point would have to lie in the arc D'<=(p-1-c)/p. That arc has length at least 1-1/M only if c<=p/2-1+p/(2M). If M<=p/2 this latter cutoff is attainable by centering the whole grid in that arc, is >=p/2, and equals the same claimed formula because d(M/p)=M/p. The formula therefore holds for all even L.

For odd L>=3, c in [(p-1)/2,p-1] has exactly two forbidden open arcs (a,b),(-b,-a) in period two, with the same a,b and length ell as above. To see the statement for c>p/2, the allowed arcs are centered at the even and odd integers with radii a=(p-1-c)/p and (p-c)/p; their two gaps are precisely these arcs. For c<=p/2 the forbidden intervals lie in the even-nearest region. Center separation is a+b=(p-1)/p, equivalent up to sign to (p+1)/p modulo 2. Projecting modulo 2/L gives

    (L/2) ell+d(L(p+1)/(2p))<=1.

The exact maximum from this condition is (p-1)/2+(p/L)(1-d(L(p+1)/(2p))), within the specified interval since L>=3 and p>=3. For c>p-1 only an arc about the odd integer of length 2(p-c)/p remains; fitting L grid points would imply c<=p/L<p-1. Thus no higher target works. When L=1 the maximum is p at v=1, also given by the odd-L formula. This completes the proof.

## 7. Exact reproduction and scope

[Python reproduction](../sims/two_prime_phase118.py), standard library only: python3 sims/two_prime_phase118.py --max-L 64. It independently enumerates every pair-sum choice for 2,686 rational base-offset cases (p=3,5,7 and every residue), using the exact interval-sum criterion, and compares 3,584 grid maxima for 14 primes and all four gcd classes with an exact piecewise-linear lower-envelope optimizer. All pass. The finite computations are tests of the formulas; the proof above is analytic for arbitrary primes, offsets and supported powers.

[Lean arithmetic supplement](../formal/BeattyTwoPrime118.lean) (Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true): eleven kernel-checked declarations for the box inequalities, alternate margin, odd quarter-residue parity, branch switches and exceptional grid bounds. Print-axioms outputs involve at most propext, Classical.choice, Quot.sound. The CRT, circular projection and analytic phase arguments are in the manuscript, not fully formalized.

The result closes all two-prime supports containing 2 for the single-sine family, including every sampling residue and every positive exponent; it makes no claim for two odd primes or arbitrary greater supports, and no new original-problem count.
