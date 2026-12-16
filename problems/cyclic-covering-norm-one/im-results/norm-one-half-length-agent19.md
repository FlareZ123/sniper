# Norm-one subgroups and cyclically covering subspaces

Agent 19, 2026-12-11. Author proof, independent review and complete priority check pending.

## Statement

Let q be an odd prime power, m >= 1, Q=q^m, and n a positive divisor of Q+1. Write s=ord_n(q) for n>1. Then:

1. If 1 <= r <= s and n > 2(q^r-1)sqrt(Q), then h_q(n) >= r. If n is odd and (Q+1)/n is even, the same statement holds with 2n in place of n (use the subgroup of order 2n).
2. For every odd prime power q, h_q((q^m+1)/2)=0 exactly when m<=2 or (q,m)=(3,3). Otherwise it is positive.
3. For m=1,2, h_q(n)=0 for **every** divisor n of q^m+1.
4. For m>=4, setting r=floor(m/2)-1 gives h_q((q^m+1)/2)>=r whenever q>=5 (and for q=3 one may always use r=floor(m/2)-2 if positive). The explicit inequality in (1) is stronger in some cases.

This settles an infinite family of the zero-versus-positive classification of h_q(n), not the full original general question. In particular it strengthens Li–Yuan, arXiv:2607.02239v1, Thm. 4.5 (odd primes, m>=4, positivity only) to prime powers, all m, and growing lower bounds. The known Huang trace criterion is the starting point; the proof below also derives it in the needed coprime setting. No additional original-solution count is claimed.

## Cyclic codes and the trace criterion

Put E=F_(Q^2), K=ker(N_E/F_Q), and H the cyclic subgroup of E* of order n. For a generator zeta of H, let F=F_q(zeta). For n>1 the degree of F is s. The trace pairing on a finite separable field extension is nondegenerate. For every b in F the sequence
c_b=(Tr_F/F_q(b zeta^j))_(0<=j<n)
belongs to a minimal cyclic code: the map b -> c_b is injective since the powers of zeta span F, and multiplication by zeta generates all of F as an F_q-algebra. Every invariant subspace of F under multiplication by zeta is thus either 0 or F. Conversely every minimal cyclic code comes from a root of X^n-1 by the Chinese remainder theorem, since n is coprime to p=char F_q, all irreducible factors are distinct and split in E, and the trace sequences give the simple modules with the corresponding eigenvalues (inversion of zeta merely permutes choices).

For a nonzero vector a, the map x -> (<a,tau^j x>)_j has cyclic-code image, and its coordinate sequences are the cyclic convolution of x and a reversed a. As a varies, these are exactly all nonzero ideals of F_q[X]/(X^n-1). The hyperplane ker<a,-> is cyclically covering exactly when this image code has no word nonzero in all coordinates. Any covering subspace of positive codimension lies in a covering hyperplane. Therefore h_q(n)=0 iff all nonzero cyclic codes contain full-weight words; equivalently all minimal cyclic codes do.

Relative trace E->F is surjective, and transitivity gives Tr_E/F_q(b zeta^j)=Tr_F/F_q(Tr_E/F(b) zeta^j). Thus:
- If every b in E has some z in H with Tr_E/F_q(bz)=0, the minimal code from a generator of H has no full-weight word and h_q(n)>0.
- If some b in E has Tr_E/F_q(bz) nonzero for every z in H, this same b works on each subgroup H' of H, then relative trace gives a full-weight sequence in each minimal code. Hence h_q(n)=0.

This also includes n=1 in the vanishing direction. In projective language the condition is precisely that the projective image of H meet every F_q-hyperplane of E.

## Uniform bound

Let d=(Q+1)/n. For w nonzero with w^Q=-w, the fractional-linear parameter u(t)=(t+w)/(t-w) is a bijection P^1(F_Q)->K, with u(infinity)=1. Indeed its Q-conjugate is its inverse, and the injective Mobius transformation maps Q+1 rational points to the Q+1 norm-one elements. Here w is not in F_Q (odd characteristic). The map u -> u^d is d-to-one onto H.

For b nonzero in E define f_b(t)=b u(t)^d+b^Q u(t)^(-d). This is in F_Q(t) by coefficient conjugation; its only geometric poles are w and -w, each of exact order d (the other term vanishes there). Neither is F_Q-rational, and p does not divide d. Consequently the additive-character Weil bound on P^1, with constant sum over poles of (order+1) minus 2, gives for every nontrivial additive character psi of F_Q
|sum_{t in P^1(F_Q)} psi(f_b(t))| <= 2d sqrt(Q).
The nontrivial Artin–Schreier hypothesis follows from the pole orders prime to p. This is the standard Bombieri–Weil bound, equivalently from the compactly supported cohomology of the Artin–Schreier rank-one character sheaf with conductor d at both poles: H_c^0=H_c^2=0, Euler characteristic=-2d, weight bound 1 for H_c^1. Dividing by d proves
|sum_{z in H} psi(Tr_E/F_Q(bz))| <= 2 sqrt(Q).
In particular this holds for the absolute canonical additive character after composition with trace.

Choose r independent a_1,...,a_r in F over F_q. For b nonzero in F, orthogonality of additive characters of F_q^r gives the number of z in H satisfying Tr_F/F_q(b a_i z)=0 for all i as
N_b >= (n-2(q^r-1)sqrt(Q))/q^r.
To apply the preceding bound, lift b to any B in E with Tr_E/F(B)=b; for each nonzero coefficient vector c in F_q^r, B sum c_i a_i is nonzero and the trace expressions agree. For b=0 every z works.

Define L_i(x)=Tr_F/F_q(a_i sum_j x_j zeta^j) on F_q^n. They are independent by surjectivity of the power-span map and nondegeneracy of trace. The common kernel has codimension r. Cyclic shifts multiply sum_j x_j zeta^j by powers of zeta (or their inverses, immaterial). Thus N_b>0 for all b proves covering. If n is odd and d even, the subgroup of order 2n equals H union (-H); all simultaneous trace-zero conditions are invariant under sign, so replace n by 2n in the count while keeping the original F and lifted coefficients. This proves (1).

## Vanishing at small m

For m=1 the projective image of K has (q+1)/2 lines, strictly fewer than all q+1 lines in F_q^2. A missing line is the kernel of a nonzero trace functional, giving h_q(n)=0 for every n|q+1.

For m=2, use b=1. Suppose z in K has trace zero. Write y=z+z^-1 in F_(q^2), so y^q=-y. Hence y^2-4 belongs to F_q and cannot vanish: y=+/-2 would have trace +/-4, nonzero in odd characteristic. Every nonzero element of F_q is a square in F_(q^2). The quadratic X^2-yX+1 thus splits with distinct roots in F_(q^2), whence z lies in F_(q^2). Its norm-one equation implies z^2=1, contradicting trace zero. Therefore h_q(n)=0 for every n|q^2+1.

## Half-length classification

For n=(Q+1)/2, m>=2, ord_n(q)=2m: q^m=-1 mod n and for 1<=j<m, both q^j-1 and q^j+1 lie strictly between 0 and n, as q^(m-1)+1 < (q^m+1)/2 (q>=3,m>=2). Exponents m<j<2m reduce to the excluded negative cases.

For m>=4, sqrt(Q)>=q^2>4(q-1), so Q+1>4(q-1)sqrt(Q) and (1) applies with r=1. For m=3, q=1 mod 4, n is odd; use the sign improvement: q sqrt(q)>2(q-1) for q>=5. For m=3, q=3 mod 4, q>=19 implies sqrt(q)>4 and q sqrt(q)>4(q-1). The remaining odd prime powers are 3,7,11 (15 is not a prime power). The executable certificate checks the full trace coset coverage at q=7,11 and exhibits missing cosets at q=3. Thus exactly the claimed cases vanish.

For (4), r=floor(m/2)-1 when q>=5 gives 4(q^r-1)<q^(m/2). For q=3 use r=floor(m/2)-2. These bounds use n itself and require no parity improvement.

## Exact exceptional certificates

For q=3,7,11 use E=F_q[X]/(X^6+sum_i c_i X^i), with coefficient vectors, ascending:
- q=3: (2,2,1,2,0,2); trace vector (0,1,1,1,1,0).
- q=7: (5,1,2,6,4,6); trace vector (6,1,0,6,6,3).
- q=11: (7,5,9,3,5,8); trace vector (6,3,10,6,0,9).

The checker proves that g=X has order M=q^6-1 by g^M=1 and g^(M/l)!=1 for each prime l|M. This implies the quotient is a field: the M distinct powers of g exhaust all its nonzero elements, all units. Compute all basis traces via Frobenius powers, and mark j modulo D=2(q^3-1) whenever Tr(g^j)=0. H=<g^D>, so the marked residues are exactly the cosets containing a trace zero. At q=3 all 728 powers are checked, 49/52 cosets are marked; the missing residues are 16,40,48. At q=7 all 684 cosets are marked by exponent 32900; at q=11 all 2660 cosets are marked by exponent 208264. The latter positive tests may terminate as soon as every coset has a zero witness.

Run: python3 sims/check_norm_one.py (standard library only). Exact finite-field operations; no probabilistic or floating-point step. The Weil theorem is a classical cited analytic input, not a Lean formalization.

## Source and remaining work

Original broad question: Aaronson–Groenland–Johnston, *Cyclically covering subspaces of F_2^n*, restated as Problem 1.2 in Li–Yuan, https://arxiv.org/html/2607.02239v1 (July 2 2026). Huang (2024) already supplies the trace criterion. Li–Yuan Thm 4.5 is the specific comparison; Wang–Shi https://arxiv.org/abs/2607.24351 (July 2026) and Li–Yuan https://arxiv.org/abs/2611.13044 (November 2026) are related later literature, requiring full priority review. Classical additive character estimate: https://encyclopediaofmath.org/wiki/Bombieri-Weil_bound . Remaining: full h_q(n)=0 classification, exact positive codimensions, and other divisors. No claim to solve Problem 1.2 globally.
