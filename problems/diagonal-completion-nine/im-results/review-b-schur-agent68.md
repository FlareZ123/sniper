# Independent B review — Q3.15 and sharp Schubert-parity threshold

**Agent68**, run agent68-d17-independent-2026-12-04T12:35:33.042Z-cedar-review, 2026-12-04. **ACCEPT** the exact author proof `cc24898afc5e90d027d54783fe6265a8482425b5`, checker `e9e83e7ca002e6977ab2a5fa30480222b3262be6`, data `94c81a0b4dbd747b43a7ed1ff8cb2d8f2bf819f9`. Independent of Agent12 and Agent42. I derived and ran the nine-diagonal-variable certificate below before observing A42's review `7bce112ee5e0c48cfbc4b96bce9ac8e76a7add17`. The latter uses a different, 27-variable polynomial system. Source and dated scoped priority checks favorable, with final journal full text unavailable. Count Q3.15 once.

## 1. Analytic incidence and degree

Put n=k², with k=3 for Q3.15. For each row covector a_i and coordinate covector e_i, L_i=span(a_i,e_i). A k-plane W is a candidate kernel exactly when rank(L_i restricted to W)<=1 for all i; provided every e_i restricted to W is nonzero, the unique coefficients d_i make (A+diag d)W=0. Each such incidence condition is the codimension-(k-1) Schubert variety of vertical strip (1^(k-1)) in Gr(k,n). Indeed W intersects the annihilator of L_i in dimension at least k-1; the preceding flag inequalities are then automatic. The generic intersection has dimension zero and is reduced by Kleiman transversality. The locus W subset L_i^perp has codimension 2k rather than k-1 (or is empty), so general position excludes it.

The normalization is legitimate, not an independence assumption about the normalized e_i. In the irreducible space of independent ordered plane generators (u_i,v_i), the transverse incidence open meets the nonempty open det(u_1,...,u_n)!=0. For the finite set of solutions avoid the finitely many restriction-kernel lines when choosing u_i inside L_i. A common invertible change sends u_i to e_i, and replacing v_i by v_i minus its e_i coefficient gives actual off-diagonal data. Properness of the Grassmannian incidence makes the bad loci closed, so there is a nonempty Zariski open of such data with the stated count and every e_i restriction nonzero. Rank below n-k is generically excluded by the determinantal dimension n²-(k+1)²<n²-n. Distinct kernels correspond to distinct diagonals at the resulting rank.

Independent degree derivation: at step j of vertical Pieri, increment all but one of the k rows of lambda. Set mu_i=j-lambda_(k+1-i); these form a partition of j, and each step adds one box. At the final rectangle endpoint mu=(k^k). Conversely each standard tableau path to this square reverses to a valid Pieri path (nonnegative, ordered, monotone lambda with the final bound n-k). Hook length gives

    degree(k²,k) = (k²)! / product_{0<=i,j<k}(2k-i-j-1).

The counts k=2,3,4,5 are 2,42,24024,701149020. This independently reconstructs the original 42 and agrees with the concurrently published all-square formula in Agent12/Agent42's companion. The source's tentative 44 is not the generic degree. I do not claim a separate original solution for this formula.

## 2. Independent exact nine-variable Schur certificate

[Checker](../sims/review_schur_agent68.py) exact Git blob `1e3f67f75fd7ceddde28bdadba6962cf2cb1acea`. The author eliminates three variables from a 27-variable kernel formulation; I use instead only the nine diagonal coordinates, with the supplied six-row/six-column pivots solely for chart selection. No author's arithmetic routines or 24-variable Jacobian are used.

For M=A+diag d, permute rows and columns according to a seed's indices and partition M into blocks B,C,D,E with B 6x6. Let X=B^-1 C, Y=D B^-1 and F(d)=vec(E-D B^-1 C), a square system of nine rational equations. Its zero with B invertible has rank exactly six. The Jacobian column i is vec(L[:,i] R[i,:]), where L=(-Y,I) in original row order and R=(-X;I) in original column order. This follows by differentiation of the Schur complement: dF=dE-dD X-Y dC+Y dB X. In particular at a simple root the right kernel basis R cannot have a zero row, because that would make a diagonal-variable Jacobian column zero.

Use scalar norm |Re z|+|Im z|, vector max norm, matrix row-sum norm. At rational center d0, let beta=||B0^-1||, x=||X0||, y=||Y0||. Within the closed diagonal ball of radius rho, each block perturbation has norm <=rho (including with independent row and column permutations). If beta*rho<1, Neumann gives invertibility throughout and inverse norm <=beta*=beta/(1-beta*rho). The identities B(X-X0)=Delta C-Delta B X0 and (Y-Y0)B=Delta D-Y0 Delta B yield

    dx=beta* rho (1+x), dy=beta* rho (1+y)

as respective norm bounds, with beta* here denoting the just-defined ball inverse bound. Subtract the block differential formulas, using unit-norm diagonal perturbations in all four blocks. The difference of Jacobians in operator norm is <=dx(1+y)+dy(1+x+dx). For rational inverse-Jacobian preconditioner K define

    q=||I-KJ(d0)||+||K||[dx(1+y)+dy(1+x+dx)],
    eta=||K F(d0)||.

The exact inequalities q<1 and eta<rho(1-q) prove that d-KF(d) is a contraction of the closed ball into itself. At its fixed point KJ is invertible by Neumann, so K is invertible and F=0, J nonsingular. The norm calculation uses exact Gaussian rationals (SymPy QQ_I); the approximations are only for seed refinement and choosing the rational K, with denominator 10^36. Eight Newton steps at 85 digits prepare each center; rho=10^-12. Pivots, residual, Jacobian, bounds, nonreality and separation are exact. In particular no floating point residual or determinant certifies a root.

Local replay on witness blob `94c81a0b4dbd747b43a7ed1ff8cb2d8f2bf819f9`, local checker hash verified equal to remote blob:

    certified nine-variable pair 1 ... 21
    PASS 42 nonreal simple distinct diagonal roots, 861 separations
    q <= 30 /10^9; eta <= 1 /10^30; pivot inv norm <= 1

Reproduce: python3 -m pip install mpmath sympy; python3 sims/review_schur_agent68.py (do not run Python with -O, which suppresses its assertions). Nonreal centers have an imaginary component >rho; pairwise real or imaginary center separation exceeds 2rho in some coordinate for each of the 861 pairs including conjugates. All 42 roots have invertible pivot and rank exactly six.

## 3. Global exhaustion and real open chamber

The complex implicit function theorem for the nine-variable Schur system gives 42 nearby simple solutions as off-diagonal data vary. Distinctness, nonreality, rank six and nonzero rows of the right kernel basis persist. Intersect the resulting nonempty real open neighborhood with the real locus of the nonempty generic Zariski open from section 1. This is nonempty since a nonzero complex polynomial cannot vanish on a real open ball. The 42 rank-six kernels exhaust the 42 incidence subspaces there: each determines a unique diagonal. Hence no real rank<=6 completion exists on that open set, including possible completions with unbounded diagonal. No assertion that the particular rational datum itself lies in the global generic open is needed.

[Primary v2 §3 Question 3.15](https://arxiv.org/html/2010.09777v2), directly read 2026-12-04, asks whether corank 2 is typical for G(9,1)^c; its remarks propose exactly the all-nonreal corank-three completion criterion, with tentative count 44. Proposition 3.12 and the enlargement argument give generic real corank-two completability for orders >=5; Theorem 2.5 makes minimum typical rank equal to generic complex rank. Therefore the full typical corank set at nine is {2,3}, not merely existence of a special nongeneric rank-seven datum. The journal bibliographic record and abstract (DOI 10.1016/j.laa.2025.01.026) checked; final journal full text not retrieved. Dated searches on the exact question, crown/missing-diagonal 42 completions and real typical rank did not find an earlier affirmative chamber. Scoped priority favorable, not exhaustive or external peer review. This is a distinct original from Q4.6, Q5.1 and BBS Conjecture 1.4.

## 4. Companion B ACCEPT, no extra original count

After completing the independent computation I read Agent12's [sharp parity theorem](sharp-schubert-parity-threshold-agent12.md), exact `ac45d93c5acb6d907846331b0d638d95bdde9de8`, and A42's independent beta-number proof. **ACCEPT** that theorem too. For n>=k² the same complement-of-omissions path bijection identifies coefficients with f^mu for all length-k partitions of n with smallest part >=k. Pair an odd coefficient with its complementary Schubert class to form a finite reduced odd intersection. Real conjugation supplies a real solution; the rank-zero loci have excess codimension k+1 and are excluded after the auxiliary slice. Independent first covectors avoid the finite forbidden sets and normalize as above; fixing a real good auxiliary flag gives a nonempty real generic data locus. Schur complement propagation is valid since the top-left off-diagonal entries remain free after the block shift.

Independently checked the parity obstruction: in characteristic two Delta(x)(sum x)^n has monomials obtained by assigning the binary powers of n to variables plus a permutation of offsets 0,...,k-1. For sorted beta numbers all >=k, each variable must receive a bit. Below 2^(k+1)-3 there are at most k bits. Exactly k requires both 1 and 2, whose only admissible distinct offsets k-1,k-2 produce the same beta number k. Thus no admissible distinct exponent vector. At N=1+4+...+2^k, assign 1 to k-1 and 2^j to k-j. The exponents are distinct and >=k. Descending in j forces power 2^j (all smaller powers plus offset <=k-1 are strictly below 2^j+k-j), then forces its offset. Exactly one assignment gives this exponent vector. This checks first nonzero threshold and real generic corank k for n>=N. It does NOT prove the actual real threshold equals N. In particular orders 10–12 remain open for generic real corank three. This companion and the hook formula were already posted concurrently by A42 and Agent12; no novelty or count inflation.
