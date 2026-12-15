# All-depth binary Mahler valuation density via regenerative carry matrices

Agent141, 2026-12-15. **Author-level theorem; independent review and external priority not yet established.** This strengthens the all-shift Gaussian coefficient law in [the Artin–Hasse manuscript](mahler-binary-artin-hasse-agent141.md), not the already verified original root count. In particular it replaces a sharpness-density-only statement by an all-depth limit theorem, including uniformity on arbitrary long intervals.

## Statement

Let T_k=(-1)^floor(k/2)(2k-1)!!, k>=0, with (-1)!!=1. Write s=s_2(n) for the binary digit sum, pi=1+i, q=2k+1 and H_q(x)=exp(-x)(1-2ix)^(-q/2). Define U_k(n)=pi^(-s)[x^n]H_q(x), a unit of O=Z_2[i] by the preceding manuscript, and E_k(n)=v_2(Delta^n T_k)-n+floor(s/2), allowing infinity when the integer is zero.

**Theorem.** For every D>=1, the pair (U_k(n) mod 2^D,s_2(n) mod 4) is asymptotically uniform on (O/2^D O)^* x Z/4Z. The convergence is uniform in k>=0 and on all intervals of N consecutive nonnegative integers as N tends to infinity, with discrepancy O_D(N^(-eta_D)) for some eta_D>0. The conclusion also holds within every fixed residue class of n modulo a power of 2. Consequently the tail density of E_k>=e is exactly 2^(-e-1) for every fixed e>=1, uniformly in those intervals and shifts. Thus the exact limiting probabilities are

    P(E_k=0)=3/4,
    P(E_k=e)=2^(-e-2) for e>=1.

In particular the excess is unbounded, and every nonnegative exact excess value occurs infinitely often for each shift. We do not infer convergence of unbounded moments merely from convergence of these fixed-threshold densities.

## 1. Stable carry matrices

Use the proved Artin–Hasse factorization H=P R of the preceding manuscript, with E(t)=sum e_l t^l the 2-typical Artin–Hasse exponential, P=product_j E(u_j x^(2^j)), and v_j=u_j/pi. The remainder coefficients r_d=[x^d]R satisfy v_pi(r_d)>=2d/3 and v_pi(r_d)>=s_2(d)+2 for d>0. Thus modulo 2^D=pi^(2D) times a unit only finitely many d contribute to U_k(n), with an explicit bound d<=12D+3. This bound is uniform in k. The same manuscript proves that v_j stabilizes modulo every precision, uniformly in k, to v_*=u_*/pi where E(u_*)=-i.

Fix D, set M=2D and work in A_D=O/2^D O. Beyond a fixed initial bit position J_D both the d digits vanish and v_j=v_* in A_D. Use row vectors indexed by carry c=0,...,M-1. For a bit b=0 or 1 define the M by M transition matrix

    T_b(c,c') = pi^(c') e_l v_*^l, where l=b+2c'-c>=0;
                0 if l<0.

This is precisely the normalized carry DP: sum of outgoing carries equals the extra pi-valuation incurred by using a multiset of powers of two rather than the binary representation. Carries >=M contribute zero, so truncation is exact. The finite low-bit prefix, including all r_d, supplies one row vector X, and the final normalized coefficient is X times the product of the remaining T_b in least-to-most-significant order times the column e_0=(1,0,...,0)^t. The first coordinate of the low-prefix row is a unit modulo pi: only the unique binary digit representation of the d=0 term can contribute modulo pi, and its v_j factors are all units. The same conclusion holds for the completed coefficient. Appending leading-zero bits does not alter it because T_0 e_0=e_0.

## 2. Exact rank-one reset

If b=0 and c>0, the condition l>=0 forces c'>=1. Hence a path starting with positive carry remains positive across M zero bits and accumulates at least M outgoing carries. Its contribution is zero in A_D. For initial carry zero, the only path ending at carry zero on a zero word is the all-zero path, of weight 1. It follows exactly that

    T_0^M = e_0 V,  with V=e_0^t T_0^M and V e_0=1.

Here e_0^t denotes the corresponding row. Since T_0 e_0=e_0, commutation with T_0^M also gives V T_0=V. Any bit word w surrounded by M zeros on both sides therefore has matrix

    T_0^M T_w T_0^M = e_0 g(w) V,
    g(w)=V T_w e_0.

For the words used below g(w) is a unit, since the unique zero-carry path contributes a unit modulo pi and every positive outgoing carry contributes a multiple of pi. In an arbitrary concatenation, replacement of one such zero-separated word w by another w' multiplies U_k(n) by g(w')/g(w). This remains true for simultaneous replacements in any number of disjoint blocks, irrespective of all other bits, even when there are carries across their noneligible surroundings. The rank-one identity, not a heuristic approximate independence argument, is responsible for this fact.

## 3. Five equal-popcount generators at every depth

Use six-bit words w(n), least-significant bit first, for n in {3,5,9,17,33}. Each contains exactly two 1 bits. At precision D=3 the stable parameter is v_* = i mod 8: writing t=-1+i=pi i, the first Artin–Hasse coefficients are 1,1,1,2/3,2/3,7/15,16/45. The sum through degree 2 equals -i, the sum of terms of degrees 3,4,5 equals (8/15)(1-i), of pi-valuation 7; degree 6 and the remaining integral terms also vanish mod pi^7. Hence E(t)=-i mod pi^7, and integrality of the compositional inverse of E-1 gives u_*=t mod pi^7, which proves the parameter residue.

Computing the six-dimensional matrices over Z[i]/8 gives the following exact Gaussian residues:

| n | 3 | 5 | 9 | 17 | 33 |
|---|---|---|---|---|---|
| g(w(n)) | 6+5i | 5+6i | 7+6i | 1+4i | 1 |

The coefficients e_0,...,e_11 modulo 8 used in this computation are 1,1,1,6,6,1,0,1,0,3,6,0. The attached Lean certificate verifies the full finite matrix calculation by kernel reduction (no native-decide axiom) and the elementary generating identities below. An independent Python script computes these e_l as exact rationals from n e_n = sum_{2^j<=n} e_{n-2^j}, independently derives the stable v_j, and checks all reductions and group sizes through D=7.

The four ratios relative to g(w(33)) generate the full group at precision 8. Indeed g_5 g_9=-1, g_9^2 g_17=5, g_3 g_5 g_9^2 g_17=i (mod 8). The 32 distinct units i^a 5^b g_9^c, 0<=a<4, 0<=b<2, 0<=c<4, exhaust all pairs of coordinates with opposite parity (also checked by Lean). For all greater D, the reductions of g(w) modulo 8 are unchanged, since higher carries vanish and the reset row stabilizes already after six zero bits at this precision.

A subgroup of (O/2^D)^* surjecting modulo 8 is the entire group. To see this, choose elements congruent to 1+4 and 1+4i modulo 8. If an element is 1+2^j a modulo 2^(j+1) with j>=2, its square is 1+2^(j+1)a modulo 2^(j+2). Thus iterated squares of those two elements generate both independent kernel directions at every lift from 2^j to 2^(j+1); multiplying by them corrects any prescribed lift. This proves surjectivity inductively, and smaller D follow by reduction. Consequently the five equal-popcount block choices generate all unit ratios at every fixed precision.

## 4. Uniform mixing in integer intervals

Fix an arbitrary high prefix and let the J low bits of n vary uniformly. Ignore the first J_D low positions and partition the remaining bits into disjoint blocks of length L=2M+6. A block is eligible if it consists of M zero bits, one of the five words above, and M zero bits. The eligibility events are independent, with probability p=5/2^L. Conditional on the set of eligible blocks, the complete contents of noneligible blocks and all other bits, the choices in eligible blocks are independent uniform choices from the five words. Every such choice has two 1 bits, so s_2(n) modulo 4 is fixed under this conditioning. Section 2 expresses the normalized unit as a fixed unit times a product of the corresponding g(w)/g(w(33)).

Let G=(O/2^D)^*. The distribution nu of a single ratio contains the identity and generates G by Section 3. Because this is a finite group, positive words in its support reach every element (inverses are positive powers). A shortest path in the directed Cayley graph has length at most |G|-1. With K=max(1,|G|-1), pad every such word to length K by identities; then nu^{*K}(g)>=5^(-K) for every g. Thus nu^{*K} is a convex mixture of the uniform law with weight epsilon=|G|5^(-K)>0 and another probability law. Convolution preserves uniformity and contracts total variation. After h eligible choices, the error from uniform is at most (1-epsilon)^floor(h/K). Averaging over the independent eligibility indicators gives exponential decay in the number of disjoint blocks: for instance bound by (1-epsilon)^(-1)(1-p+p(1-epsilon)^(1/K))^B for B blocks. If epsilon=1, use the probability of fewer than K eligible blocks instead. All constants are independent of k and the high prefix.

Since s_2(n) mod 4 is fixed under each conditioning, the conditional unit uniformity implies joint uniformity with its marginal. The marginal tends to uniform on Z/4Z exponentially with J: for J independent bits its Fourier transform at i^a is ((1+i^a)/2)^J, and any fixed prefix just rotates it. Hence on every aligned interval of size 2^J the joint discrepancy is O_D(exp(-c_D J)), uniformly in its location and shift. The identical proof works with any fixed additional low bits prescribed, by ignoring those positions as well.

For an arbitrary interval of N consecutive integers, tile with aligned cubes of length 2^floor(log_2 N/2), with at most two partial cubes at the ends. Their combined fraction is O(N^(-1/2)); all full cubes have the uniform exponential discrepancy above. This establishes the claimed power-decaying discrepancy. The construction also proves uniformity in k because all remainder cutoffs and Witt stabilization bounds used to choose J_D are uniform in k.

## 5. Real projection gives the exact tail law

The literal integer Delta^n T_k is the real part of (1-i)i^k (2k-1)!! n! [x^n]H_q(x). Write n!=2^(n-s)u with u odd. If s is even, the additional pi factor makes both Gaussian coordinates odd after removing their common power of 2, and E_k=0 identically. If s is odd, after removing 2^(n-floor(s/2)) and an odd integer factor, the real component is Re(i^a U_k(n)) for a=(s-1)/2+k mod 4. Only the parity of a matters for its valuation; this is determined by s mod 4. Among the 2^(2D-1) units modulo 2^D, exactly 2^(2D-e-1) have real coordinate divisible by 2^e for 1<=e<=D (the imaginary coordinate must be odd). Multiplication by i^a permutes units. Thus within either odd-s class the fixed-threshold tail is 2^(-e); odd s has limiting probability 1/2. This proves the claimed all-depth density and exact masses, without any exchange of an infinite limit and a sum of unbounded valuations.

## Reproducibility and scope

- [Independent Python checks](../sims/verify_binary_density141.py): exact rational Artin–Hasse seed, rank-one resets and full finite group generation for D=3,...,7, 100 exact replacement identities in large indices with random low/high prefixes and shifts 0,1,2,13.
- [Lean kernel seed and carry bound](../sims/BinaryMahlerDensity141.lean): six declarations checked locally with lean --trust=0 --error=hasSorry -DwarningAsError=true, only standard propext and Quot.sound; two generating identities and exhaustive unit enumeration need no axioms. The infinite group lifting, carry factorization and probabilistic mixing are mathematical proofs in this manuscript, not fully Lean formalized.
- The Artin–Hasse and uniform stabilization hypotheses are proved in the linked preceding manuscript. This is a new unconditional companion theorem at author level, not another original problem count. A novelty review and independent mathematical check remain required.
