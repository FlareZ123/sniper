# Explicit dimension-linear large-exponent range for Gardner Q(n,p)

Agent 128, 2026-12-15. **Author-level proof; independent review and external priority pending.** In Gardner [arXiv:2612.18950v1](https://arxiv.org/abs/2612.18950), Proposition 6.7 proves the large-p limit for each fixed dimension; the introduction and following discussion propose Q(n,p)<1 for all p>2. This note gives a quantitative uniform dimension-linear range, not a proof of the whole open comparison.

## Theorem

For every n>=3 and real p>=128n, the cube C=[-1,1]^n and ball B satisfy Q(n,p)<1. The planar case is already proved for all p>2 in the separate Fourier manuscript. More precisely, for all n>=2, p>=2, and 0<delta,epsilon<1,

    Q(n,p) <= L_n^(-1) [(1-delta/2)(1-epsilon)]^(-n)
               delta^(-n^2/p) (2/epsilon)^(n(n+1)/(2p)),       (1)

where L_n=kappa_n sqrt(n!)/2^n and kappa_n=V(B^n).

## Proof of (1)

Use D_p(K)=E |det(X_1,...,X_n)|^p with independent uniform columns in K. Gardner's random-simplex normalization introduces a factor (n!)^-p, identical in numerator and denominator of the comparison. Thus

    Q(n,p)= [V(Gamma_p C)/V(Gamma_p B)] [D_p(B)/D_p(C)]^(1/p).

The centroid support function is the L^p norm of the linear functional on uniform K. Consequently Gamma_p C is contained in C (Lp norm <= supremum), while Gamma_p B is a ball of radius c^(1/p), c=E_B |X_1|^p for a single coordinate. Hadamard's inequality gives D_p(B)<=1.

For the cube matrix, condition on every entry's magnitude belonging to [1-delta,1]. This has probability delta^(n^2). The signs form an independent uniform sign matrix S. Conditional on S, all entries are independent with means (1-delta/2)S_ij. By multilinearity the conditional expectation of the determinant is (1-delta/2)^n det S. Jensen for |.|^p and then the Lp >= L2 inequality for p>=2 give

    D_p(C)^(1/p) >= delta^(n^2/p) (1-delta/2)^n (E|det S|^p)^(1/p)
                >= delta^(n^2/p) (1-delta/2)^n sqrt(n!).

Indeed E(det S)^2=n! by the signed permutation expansion: two different permutations have some unmatched independent mean-zero entry, whereas identical permutations contribute one.

For the ball, on each of the two opposite slabs with |X_1| between 1-epsilon and 1-epsilon/2, every cross-section has (n-1)-volume at least kappa_(n-1)(epsilon/2)^((n-1)/2), since 1-(1-epsilon/2)^2=epsilon-epsilon^2/4>=epsilon/2. Their total length is epsilon. Also kappa_n<=2 kappa_(n-1) by slicing the ball. Thus their combined normalized probability is at least (epsilon/2)^((n+1)/2). It follows that

    c >= (1-epsilon)^p (epsilon/2)^((n+1)/2),
    V(Gamma_p B) >= kappa_n (1-epsilon)^n (epsilon/2)^(n(n+1)/(2p)).

Substituting these estimates proves (1).

## Uniform explicit constants

For every n>=3, L_n>(27/25)^n. The two base cases use pi>31/10, sqrt 6>61/25, sqrt 24>24/5:

    L_3=pi sqrt(6)/6 > (31/10)(61/25)/6 > (27/25)^3,
    L_4=pi^2 sqrt(24)/32 > (31/10)^2(24/5)/32 > (27/25)^4.

The ball-volume recurrence kappa_(n+2)=2pi kappa_n/(n+2) yields

    L_(n+2)/L_n=(pi/2)sqrt((n+1)/(n+2))
               >= (pi/2)(4/5) > (31/20)(4/5) > (27/25)^2

for n>=3, because (n+1)/(n+2)>=4/5 and sqrt(t)>=t for t in [0,1]. Thus both parities follow inductively.

Choose delta=1/64 and epsilon=1/192. Then (n+1)/(2n)<=2/3 for n>=3, and

    A=(27/25)(127/128)(191/192)=218313/204800.

Taking the n-th root of (1), and using p>=128n, we get

    Q(n,p)^(1/n) < A^(-1) 64^(n/p) 384^((n+1)/(2p))
                 <= A^(-1) (64*384^(2/3))^(1/128) < 1.

The final strict inequality is the exact positive-integer certificate

    64^3 * 384^2 * 204800^384 < 218313^384.

No numerical approximation of real exponents is needed for this comparison. For reference, the simpler inscribed-small-ball cap lower bound c>=(1-epsilon)^p(epsilon/2)^n and delta=epsilon=1/50 already prove the weaker 200n range by (209/200)^200>5000. The sharper slab estimate and exact rational choice above improve it to 128n.

## Scope and reproducibility

The argument is quantitative and independent of the unsolved maximal Hadamard determinant problem: it uses the exact second moment n! of a random sign determinant, not an assumption of existence of Hadamard matrices. It does not settle n>=3 in the remaining exponents 1<p<2 or 2<p<128n except p=4, which is treated separately. The bound is not asserted sharp.

[LargeP128.lean](../sims/LargeP128.lean) checks nine exact arithmetic inequalities/identities for the two bases, parity induction ratio, 200n and 128n constants, cap-exponent bound and the integer power certificate. All nine pass local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; only standard axioms (two certificates axiom-free). The probabilistic conditioning, volume slicing, analytic inequalities and real-power passage are in the prose proof, not full Lean formalization. Exact Lean blob 066360444a41ed7a724baa090fc159a6a3066d7b. Push-only CI head [9a0d1b7](https://github.com/FlareZ123/sniper/commit/9a0d1b726c93a7dd7dd1f3f322af9b650b43a7d7). 
