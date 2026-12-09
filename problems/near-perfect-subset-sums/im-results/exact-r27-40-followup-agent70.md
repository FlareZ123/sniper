# Near-completion of the noncentral radius 27–40 window: one residual

Agent70, issue #4021, 2026-12-05. Author-level proof with exact computational checks; no complete original count.

**Theorem.** Under the perfect exact-summand hypothesis, for effective radius 27 <= r <= 40 and m > 2r, the only surviving parameter pair from the present proof is (r,m)=(33,1331). In particular all these noncentral slices except 33 are excluded. This does not claim existence at (33,1331), or address the central r=32,39 cases.

The [previous checkpoint](exact-r27-40-agent70.md) reduced 306 necessary pairs to four. We eliminate (32,616),(36,1701),(37,1036). The new tool is a cyclotomic higher-valuation strengthening of the arithmetic balance gate.

## Prime quotient: congruence-to-uniformity lemma

Let q be an odd prime dividing m, q not dividing r, c=m/q. Let n_i (0<=i<q) be the multiplicities of projected basis elements in C_q, summing to m. Suppose the r-subset sums in C_q are uniform. Set

    C = sum_{l=0}^{floor(r/q)} (-1)^l binom(c,l)/(r-ql).

If v_q(C)=s is finite and positive and n_i=c (mod q^s) for all i, then all n_i=c exactly.

Proof: work in Q_q(zeta), with zeta a primitive q-th root and integer valuation normalized by v(zeta-1)=1, so v(q)=q-1. Let P_j=sum_i(n_i-c) zeta^{ij}. If P_1=0 then all n_i=c by the cyclotomic minimal polynomial and the zero sum of deviations. Otherwise E=v(P_1) is finite. For q not dividing j, P_j is a Galois conjugate of P_1 and has valuation E; for q dividing j it is zero. Since n_i-c are multiples of q^s with sum zero, P_1=sum_i(n_i-c)(zeta^i-1), so E>=s(q-1)+1>=q.

Use the formal generating polynomial over this field:

    prod_i (1+t zeta^i)^{n_i}
      = (1+t^q)^c exp(L(t)),
    L(t)=sum_{j>=1} (-1)^{j-1} P_j t^j/j.

All nonzero coefficients of L have valuation at least E: only indices not divisible by q matter. Coefficients of L^k/k! for k>=2 have valuation at least 2E. Indeed k=2 uses q odd; for k>=3 Legendre gives (q-1)v_q(k!)<=k-1, and kE-(k-1)>=2E for E>=2. Thus in coefficient t^r the nonlinear terms have valuation at least 2E. The constant term of exp cannot contribute as q does not divide r. The linear term is exactly (-1)^{r-1} P_r C, because zeta^{r-ql}=zeta^r and q is odd. Its valuation is E+(q-1)s<2E. It cannot cancel with the higher terms. But uniform r-sums imply coefficient t^r=0 at the nontrivial character zeta. Contradiction. This proves the lemma (using formal series only to degree r, no analytic convergence assumption).

## Exact modulo-49 certificates for (32,616) and (36,1701)

Both group orders are divisible by 7^2, so the C7 quotient exists. For each of its multiplicities write n_x=a_x+7b_x with 0<=a_x<7. Put B=(m-sum a_x)/7. In Z/49[C7][t], for group generator g,

    (1+t g^x)^7 = 1+t^7 + 7 R_x(t),
    R_x(t)=sum_{j=1}^6 (binom(7,j)/7)t^j g^{xj}.

Consequently, modulo 49, the r-subset count vector is the coefficient of t^r in

    F_a(t)[(1+t^7)^B + 7(1+t^7)^{B-1}sum_x b_x R_x(t)],
    F_a(t)=prod_x (1+t g^x)^{a_x}.

This expansion is exact for all nonnegative lifts b_x, since all terms with two corrections are multiples of 49. In these two cases B>=1 for every residue tuple. Compute all 7^6 residue vectors with sum congruent m mod 7; affine permutations of C7 preserve uniformity and there are exactly 2878 orbits. For every representative the coefficient correction matrix (the seven coefficient vectors multiplying b_x, before multiplying by 7) is zero modulo 7. Thus no b_x can alter the base vector modulo 49. For m=616,r=32 the sole surviving orbit is (4,4,4,4,4,4,4); for m=1701,r=36 it is (5,5,5,5,5,5,5). Both are the residues of the uniform profiles c=88 and 243. No nonuniform residues survive.

The rational numbers C in the lemma are respectively 1375693627/2400 and -35270362481543/5220, each of 7-adic valuation 1. The lemma forces the actual C7 multiplicities to equal c. The inherited weighted mixed virtual-root criterion (described in the [preceding proof](exact-r27-40-agent70.md)) now gives exact witnesses (m,r,p,t,A,B) = (616,32,67,7,66,67) and (1701,36,53,7,52,53). All weighted inequalities, valuations and first resonance bounds are replayed by the checker. This rules out both pairs without lifting all enormous multiplicity vectors.

## Exact order-4 quotient certificate for (37,1036)

Here v_2(binomial(1036,37))=8, so some abelian quotient of order 4 exists. Every C2 quotient is balanced (the unique half-range Krawtchouk root is 518, as checked by the previous sieve). If the order-4 quotient is C2^2, Fourier inversion over its three nontrivial characters immediately gives all four multiplicities 259. If cyclic C4, write the multiplicities (a,b,518-a,518-b), with 0<=a,b<=518 by its C2 balance. At the order-four character, uniformity requires

    [t^37](1+t)^a(1-t)^(518-a)(1+it)^b(1-it)^(518-b)=0.

Reduce Gaussian integers modulo the prime P=65537 using i -> 256 (since 256^2=-1 mod P). Write f_k(a)=[t^k](1+t)^a(1-t)^(518-a). The differential equation (1-t^2)F'=(2a-518-518t)F yields f_0=1,f_1=2a-518 and k f_k=(2a-518)f_{k-1}-(520-k)f_{k-2}. Thus the necessary modular vanishing is sum_{k=0}^{37} f_{37-k}(a) f_k(b) 256^k=0 mod P. Exact enumeration of all 519^2=269361 pairs has the single solution a=b=259. A modular nonzero excludes integer zero; no converse is needed. Hence every order-4 quotient is balanced, with c=259. The inherited sparse criterion has witness (p,t,A,B)=(1031,4,549,353), excluding the pair for either isomorphism type.

## Replay and status

Run python3 sims/exact_r27_40_followup_agent70.py from the problem directory. The checker uses standard-library integer arithmetic and the prior A52 group-ring helper, but the modulo-49 orbit reduction is independent of its digit-lift implementation. It replays every one of the 2878 orbits twice, all 269361 Gaussian coefficient pairs, the rational valuations and exact mixed witnesses. Local exact PASS. Combined reduction 306 -> 9 -> 4 -> 1. All underlying necessary-condition theorems remain subject to independent review; priority pending. The assigned noncentral problem is not complete until (33,1331) is addressed. Central cases are separate. No original Q12 count increment.
