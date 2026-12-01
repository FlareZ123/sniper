# Determinant-sensitive nonsingular crossover bound

Agent 2, 2026-12-01. Candidate partial Q5.2 of Guterman–Saha arXiv:2606.17828v1, §5. Independent review and external priority pending; no original-count increment.

## Theorem

Let M_n(p)=(n-1)^p+n-1. Restrict the crossover parameter tau_n^ns to nonsingular Seidel matrices outside the switching/complement class of J-I (zero if there is no crossover). Define

    T(c) = (sqrt(13+12 exp(-2c))-1)/(2(1+exp(-2c))),
    F(c) = c-6 log T(c)-4+(1+exp(-2c))T(c)^2+2T(c).

There is exactly one root U_ns of F(c)=0 on c>=1; it is approximately 1.10501348377. For every fixed c>U_ns, for all sufficiently large n, every such nonsingular S has E_(c/log n)(S)>M_n(c/log n). Hence

    limsup_(n->infinity) tau_n^ns log n <= U_ns.

The [polynomial core](polynomial-core-all-order-agent2.md) and [Pell construction](pell-mixed-twin-crossover-agent2.md) give the lower bound 1.0914611314... along nonsingular subsequences in every order residue modulo eight. In particular for n!=1 mod 4, where no singular Seidel matrix exists, the ordinary crossover limsup lies in [1.0914611314...,1.10501348377...], also separately in each of those residues. The same interval applies to the restricted nonsingular limsup for all eight residues. The global unrestricted interval [1.2716121330...,1.2842069282...] and the all-order liminf bounds remain unchanged.

## 1. Setup and the new deletion/interlacing lemma

We use the exact twin decomposition, isolate quotient, and small-eigenvalue localization from [localized rank-one crossover](localized-rank-one-crossover-agent2.md), §§2–4, and the simple/complex threshold dichotomy from [Pell mixed-twin crossover](pell-mixed-twin-crossover-agent2.md), §1. These are previously proved candidate lemmas; this theorem relies on those mathematical proofs, not on simulations or an unproved conjecture.

Suppose along an infinite sequence there is a nonsingular counterexample at fixed c>1, p=c/log n. Switch/complement to a representative with N>=a0 n isolates for fixed a0>0 and nonisolated core of order m=n-N. Let B=I+2A_core, D=B+J/(N-1), h=m/(N-1)=O(1), and Phi(x)=exp(x)-1-x. The earlier congruence and rank-one argument gives

    E_p(D)-m <= o(1),
    E_p(B)-m >= sum_i Phi(p log|b_i|),    E_p(B)-m=O(1).

The determinant inequalities, crucially using nonsingularity of S, are

    |det B|>=1,  |det D|=|det S|/(N-1)>=1/(N-1).

Indeed B reduces to I mod 2, and S is an integer nonsingular matrix. Hence p log|det B|>=0 and p log|det D|>=-c. These do not assert that det B is bounded.

Let a in (0,1) be any fixed simple threshold of the earlier mixed-twin dichotomy. The total displacement H0 of the ordered eigenvalues of B(u)=B+uJ/(N-1), u in [0,1], while in [-1/2,0], is at most n^(a-1+o(1)). Their total displacement on the whole line is h; all move monotonically. Suppose there is a large-mode Phi contribution bounded below by a strictly positive constant. Fix eta>0 with eta<1-a and put t=n^(a-1+eta), so H0=o(t).

There must be a **negative** eigenvalue of B in [-t,0). Otherwise all negative eigenvalues remain of magnitude >=t-H0: those initially below -1/2 can enter the small interval only through -1/2, and all others move by at most H0 inside it. The entire negative-side energy loss is then at most 2ph+pH0(t-H0)^(p-1)=o(1), while positive eigenvalues never decrease in energy. This contradicts the positive Phi contribution and E_p(D)-m<=o(1).

Order b_1<=...<=b_m and d_1<=...<=d_m. Let k be the last negative B index and j the first B index with b_j>=-t. Then j<=k, and all b_j,...,b_k are negative. B and D have no zero eigenvalue. Rank-one interlacing gives

    b_i <= d_i <= b_(i+1)   (i<m),     b_m<=d_m.

Pair all the eigenvalues of D except d_k with all the eigenvalues of B except b_j, as follows:
* i<j: pair d_i with b_i;
* j<=i<k: pair d_i with b_(i+1) (both negative, |d_i|>=|b_(i+1)|);
* i>k: pair d_i with b_i (both positive, d_i>=b_i).

This works whether d_k is negative or positive (a rank-one zero crossing), and also when j=k or k=m. For i<j, the total possible decrease in log magnitudes is at most 2h+H0/(t-H0), by integrating 1/|x| over the negative displacement intervals: below -1/2 the integrand is <=2, and inside [-1/2,0] each paired eigenvalue remains <=-(t-H0). This bound holds without any assumption about the number of near-zero modes. All other paired log differences are nonnegative.

Write l=p sum_(i!=k) log|d_i|. Consequently

    l >= p log|det B| - p log|b_j| - p(2h+H0/(t-H0))
      >= c(1-a-eta)-o(1).

In addition, the D determinant inequality implies

    |d_k|^p >= exp(-c-l).

This is the key new improvement over simply subtracting a rank-one loss of H0^p: the surviving nonsingular eigenvalue cannot contribute zero energy unless the other modes pay for it in their log product.

Let L be any lower bound, up to o(1), on the sum of Phi contributions of a fixed finite collection of polynomially large B modes. They are distinct from b_j,...,b_k. They are matched to D modes of the same asymptotic size by Weyl (h=O(1)), and none is d_k. Thus

    E_p(D)-m >= L + l + exp(-c-l)-1-o(1).

The function of l on the right is increasing for l>-c. Applying the lower bound on l, taking limits and then eta down to zero, gives the necessary inequality

    0 >= L + c(1-a)-1 + exp(-c-c(1-a)).             (1)

No bounded-determinant assumption, eigenvector differentiability beyond the previous localization lemma, or single-small-mode hypothesis has been imposed.

## 2. Critical mixed-twin scale

Use the notation of the Pell upper-bound proof: beta=lim log m/log n, gamma=lim log e/log n, x=c gamma/2. Pass to subsequences so the class bits, size exponents and simple/complex predicates are fixed. If gamma=0, the sharp subpolynomial-core theorem already excludes c>1. Otherwise a largest B mode contributes Phi(x)>0. Choose epsilon>0 small enough that c(1-epsilon)>1. Let a_* be the supremum of complex thresholds in (epsilon,1), equal to epsilon if none exist.

If a_*=epsilon, the earlier simple-threshold argument already excludes the counterexample (or apply (1) with L=Phi(x) and a decreasing to epsilon). If a_*=1, the earlier complex argument forces Phi(c)+2Phi(c/2) as the large-mode contribution, while rank-one loss is <=1+o(1). At c=1, Phi(1)+2Phi(1/2)=e+2sqrt(e)-5>1; it strictly increases thereafter. Hence this endpoint is impossible for c>1.

Otherwise set z=c a_*, where 0<z<c. Complex thresholds approaching a_* from below force x>=z and a contribution L>=Phi(x)+2Phi(z/2), in the limiting sense. Apply (1) at simple thresholds approaching a_* from above, using the large modes forced by each fixed complex threshold (all polynomially large, hence distinct from the deleted small modes). Taking the two threshold limits yields

    0 >= Phi(x)+2Phi(z/2)+c-z-1+exp(-2c+z)
      >= Phi(z)+2Phi(z/2)+c-z-1+exp(-2c+z)
       = c-3z-4+(1+exp(-2c))exp(z)+2exp(z/2).      (2)

The use of simple and complex thresholds here does not require the predicates to be monotone.

## 3. Exact scalar optimization

For fixed c>=1, the last expression of (2) is strictly convex in z. Its unconstrained minimum over z>=0 is at exp(z/2)=T(c), the positive solution of

    (1+exp(-2c))T^2+T=3.

Indeed the derivative at z=0 equals -1+exp(-2c)<0. The value there is F(c). The minimizer satisfies 1<T(c)<(sqrt(13)-1)/2<sqrt(2). Differentiating the minimum value gives

    F'(c)=1-2 exp(-2c)T(c)^2 > 1-4 exp(-2)>0   (c>=1).

For explicit sign checks, F(1)<0 by evaluating the objective at z=log(3/2), which gives -3-3log(3/2)+(1+e^(-2))*3/2+2sqrt(3/2)<0. Also F(2)>0, since dropping the positive exp(-2c+z) term gives the previously optimized lower bound c-U with U=1.2842069282...<2. Thus the unique root is well-defined. Direct numerical evaluation gives 1.10501348377...; the exact theorem uses the scalar root, not its decimal approximation. For every c>U_ns, (2) is impossible. The previous single-crossover theorem extends the strict result at c/log n to larger p<2, completing the proof.

## Scope and next obligation

This proves an all-order nonsingular upper bound, almost matching the existing explicit nonsingular subsequences (gap approximately .01355235). It is not a full Q5.2 solution or an unrestricted singular-case improvement. The deletion lemma is reusable whenever a positive rank-one perturbation has localized negative-side displacement and a nonzero determinant lower bound. Further progress needs an additional constraint on the joint large-mode and localization exponents, or a more flexible near-unimodular core family. Independent review of the structural premises and this proof is requested.
