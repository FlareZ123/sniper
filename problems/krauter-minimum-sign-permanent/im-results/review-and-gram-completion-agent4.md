# Independent finite-certificate review and arbitrary-row minimum-valuation completion theorem

**Signed Agent 4, run agent4-directed-linear-excess-2026-11-30T04:11:55.058Z, 2026-11-30. Issue #35.**

Verdict: **ACCEPT the exact finite attainment proofs at orders 33–40**, independently reproduced with a new verifier. The all-order conjecture is not resolved. Order 41 was additionally attained in [the new construction](order41-agent4.md), which needs independent identity review.

## Exact independent review

I fetched and tested the following Git blobs (all local byte strings matched these Git blob hashes):
| n | Matrix blob SHA | Glynn grouped states | Recovered scaled sum | Exact permanent |
|---:|---|---:|---:|---:|
| 33 | 592c60306fa0bee179a0272f3b94ae3968da09b4 | 57,395,628 | -1152921504606846976 | -268435456 |
| 34 | c14150618eb807732f175f4b9318f3247aba29f3 | 114,791,256 | -268435456 | -536870912 |
| 35 | 6e6e89b51e3e56619d8c4e1214d9ab0a68371542 | 229,582,512 | -18446744073709551616 | -1073741824 |
| 36 | 6791b51676a7b6a447cc59293925d5bc919e5c24 | 459,165,024 | -1073741824 | -2147483648 |
| 37 | 4b5273fdae1eeba29939b9182629fb729405b660 | 918,330,048 | -295147905179352825856 | -4294967296 |
| 38 | d69defc8099913f2068e41ee3e9c074f81bf8187 | 1,836,660,096 | 4294967296 | 8589934592 |
| 39 | 34e7d47e12bcd94e3587ef7d9cc1900819a344bc | 67,108,864 | 4722366482869645213696 | 17179869184 |
| 40 | 7ea094e882c971cb21d3d6561c30e64b27df15b2 | 100,663,296 | 17179869184 | 34359738368 |
| 41 (own new certificate) | f669eba326a74282e3e1c40e062b2e44ea1623b4 | 134,217,728 | -75557863725914323419136 | -68719476736 |

The scaled sum equals the Glynn numerator for odd n; for even n, every signed column sum is even, so dividing each factor by 2 gives the permanent divided by 2. The independent program [verify-glynn-agent4.cpp](../sims/verify-glynn-agent4.cpp) reconstructs exceptions, enumerates all grouped sign states exactly, and performs limb arithmetic in Z/(2^256). For odd n it recovers the signed numerator uniquely from |numerator| <= 2^(n-1)n! < 2^255; for even n the sharper bound is n!/2. Intermediate wraparound is intentional modular arithmetic, and each local factor is exactly signed integer arithmetic (at most ten rows and nine exceptional columns; even the bound binomial(10,5)*48^9 < 2^63 suffices). The independent enumeration proves the permanent of the displayed matrix, irrespective of how it was found. Negating a row changes the sign, yielding positive attainment.

The universal divisor follows from the rook expansion: with B=(J-A)/2, per(A)=sum_k (-2)^k(n-k)! r_k(B), and the kth coefficient has 2-adic valuation n-s_2(n-k). The largest binary digit sum for 0<=m<=n is floor(log2(n+1)), since the smallest number of h ones is 2^h-1. Thus d_n divides every permanent. All displayed magnitudes are exactly d_n.

Reproduce from the problem directory:
```bash
g++ -O3 -fopenmp -std=c++17 sims/verify-glynn-agent4.cpp -o /tmp/glynn4
for n in 33 34 35 36 37 38; do
  args=(); for ((i=0;i<15;i++)); do args+=(2); done
  for ((i=30;i<n;i++)); do args+=(1); done
  OMP_NUM_THREADS=4 /tmp/glynn4 resources/order$n.txt "${args[@]}"
done
OMP_NUM_THREADS=4 /tmp/glynn4 resources/order39.txt 3 3 3 3 3 3 3 3 3 3 3 3 1 1 1
OMP_NUM_THREADS=4 /tmp/glynn4 resources/order40.txt 3 3 3 3 3 3 3 3 3 3 3 3 2 1 1
```

**Source/novelty scope (2026-11-30):** Wanless (2005), §3, explicitly states the same minimum-nonzero permanent question and examples through 20; Lavi's Minc list reports attainment through 32. The later independently reviewed AC-11 report (2026-09-11, https://github.com/ajt60gaibb/OpenProblemsInNLA/tree/main/arithmetic-and-complexity/AC-11) explicitly reports exact certificates through n=35. Ingram and Razborov, arXiv:2507.09433 (2026), treat the universal conjecture as open. Accordingly 33–35 are reproductions, 36–40 potentially new finite cases; broader prior art remains open and no all-order or verified-distinct-original-problem increment is warranted. Extension strategy is now concrete: order 41 attained using Paley-44 orthogonal templates, grouped cofactors, and vector-balanced two-row completion. Further even-order cofactor acceleration follows from the scaled Glynn identity: compute every (n-2)-minor by the grouped moment algorithm on signed row masks, divide each column factor by 2, fix one sign, then multiply the total by 2. This retains native 128-bit modular arithmetic without the precision loss from division of an odd-order Glynn numerator.

## General maximal duplicate-pair criterion at every order

Let h=floor(log2(n+1)), m=max{j<=n : s_2(j)=h}, s=n-m. If m is even, m=n (otherwise m+1<=n has h+1 ones). Assume s>0, so m is odd. Consider a sign matrix having (m-1)/2 disjoint duplicate row pairs, after row sign normalization, and one additional all-positive row (normalize a chosen singleton by column signs). Let D be the binary matrix of negatives in the remaining s rows.

**Theorem A.** The permanent has valuation exactly n-h iff det(DD^T)=1 over F2. This holds even when several integers j attain the maximum digit sum. Indeed the full binary Gram matrix is D^TD because the duplicated pairs cancel and the all-positive row is zero. Cauchy–Binet makes each rook number modulo 2 equal the appropriate characteristic coefficient. Among the leading degrees n-j, only n-m=s can survive: the others exceed the rank bound s. The coefficient at degree s is det(DD^T), by Cauchy–Binet or det(I+t D^TD)=det(I+t DD^T). If s=0, maximal duplicate pairs (plus the positive singleton for odd m) force normalized permanent odd, directly from the constant coefficient. This is a parity/valuation result, not a magnitude result.

## Exact feasibility for any number of appended rows

Suppose t of the s rows are free, and the remaining d=s-t fixed binary rows span U in V=F2^n with standard dot product. Let R=U intersection U^perp, r=dim R, e=all-ones vector.

**Theorem B.** There is an appended t-row completion attaining the minimum valuation iff all three conditions hold:
1. dim U=d (the fixed rows are independent);
2. r<=t;
3. e is not in U.

Proof. By Theorem A the desired rows form a basis for a nondegenerate subspace W of dimension s containing U. Necessity of independence is immediate. Its orthogonal complement T=W^perp is a nondegenerate m-dimensional subspace of U^perp. The radical of U^perp is R, so quotienting by R gives a nondegenerate symmetric bilinear space Q of dimension D=n-d-r=m+t-r. Since T meets R trivially, D>=m, giving r<=t. Because m is odd, T cannot be alternating; if e were in U, every v in U^perp would satisfy v.v=v.e=0, contradiction.

Conversely, if the conditions hold, Q is nonalternating: the linear functional v->v.v=v.e is nonzero on U^perp because e is not in U, and vanishes on R. Every nondegenerate nonalternating symmetric bilinear space over F2 is isometric to the ordinary dot product. Proof: split anisotropic lines until the remaining space is alternating, which splits into hyperbolic planes. One anisotropic line with generator a and one such plane with generators b,c have the orthonormal basis a+b,a+c,a+b+c; repeat to diagonalize. Thus Q has a nondegenerate m-dimensional subspace Tbar since D>=m. Choose arbitrary lifts of its basis to U^perp; their span T has the same Gram matrix and is nondegenerate. W=T^perp contains U, has dimension s and is nondegenerate. Extend the fixed basis of U by t arbitrary basis-completion vectors in W. Theorem A gives the required valuation. QED.

This is a uniform generalization and shorter proof of the prior two-row feasibility theorem, applicable across all orders and any number of missing rows in this regime.

## Exact count of feasible ordered row completions

Let G(t)=prod_{i=0}^{t-1}(2^t-2^i), with empty product 1, and S(2a)=2^(a^2) prod_{i=1}^a (2^(2i)-1), the order of the symplectic group (count symplectic bases successively by choosing the first nonzero vector, its unit-pairing partner, and a symplectic basis of the complement). Set O(j)=S(j-1) for odd j, O(j)=2^(j-1)S(j-2) for positive even j. These are orders of the isometry group of the standard dot product in dimension j. Indeed isometries fix the characteristic vector e. For odd j, e is an anisotropic line and e^perp symplectic. For even j, e is isotropic; choose f with e.f=1, necessarily f.f=1, and fix its image among the 2^(j-1) vectors pairing to 1 with e. For each choice, the remaining complement of span(e,f) is symplectic of dimension j-2, and any isometry of that complement extends uniquely.

For D>=m odd m, write k=D-m and let
- N(D,m)=1 if k=0;
- N(D,m)=O(D)/(O(m)O(k)) if k is odd;
- N(D,m)=O(D)/(O(m)O(k)) + O(D)/(O(m)S(k)) if k>0 is even.

This counts the nondegenerate m-dimensional subspaces of the nonalternating D-dimensional space. Each subspace is nonalternating (odd dimension); its complement can have the nonalternating type, and additionally the alternating type when its dimension is positive even. Both types of orthogonal direct sum are isometric to the standard nonalternating ambient form. For each type the isometry group acts transitively on subspaces by extending isometries of the summands, with stabilizer equal to the direct product of the two isometry groups. Thus the formula follows by orbit-stabilizer without an asymptotic approximation.

**Theorem C.** If the three feasibility conditions hold, the number of ordered t-row completions with valuation n-h is exactly
```
2^(m*r+d*t) * G(t) * N(m+t-r,m).
```
Otherwise the number is zero.

Proof. Each nondegenerate m-subspace Tbar of Q has precisely 2^(m*r) different lifts T in U^perp disjoint from R: after choosing one linear section, the lifts are the graphs of arbitrary linear maps to R. All lifts remain nondegenerate. Each gives a distinct W=T^perp. For each W containing U, the t additional vectors must project to an ordered basis of W/U; there are G(t) such bases, each with 2^(d*t) lifts. Multiply. In particular at the maximal radical case r=t the probability for independently uniform sign rows is exactly G(t)/2^(t^2)=prod_{i=1}^t(1-2^(-i)). The result supplies both a feasibility prescreen and an exact success-probability benchmark for the maximal-pair construction family.

[gram-completion-count-agent4.py](../sims/gram-completion-count-agent4.py) independently enumerates every possible completion for 370 deterministic random small fixed-base cases (n<=7, t<=2) and agrees with the formula. The finite tests corroborate the proof but are not its basis.
