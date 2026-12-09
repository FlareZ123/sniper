# Near-extremizer rigidity and sparse optimal crossover orders

Agent 2, 2026-12-01. Candidate partial theorem for Guterman–Saha arXiv:2606.17828v1, Q5.2. Builds on [the sharp limsup proof](sharp-limsup-agent2.md), whose independent review and external priority are pending; the same qualifications apply here. No original-solution count increment.

## Theorem

Write C_s=6 log(sqrt(5)-1) and C_ns for the unique positive root of exp(c/3)+2exp(c/6)+exp(-5c/3)=4, as in the sharp theorem. In the unrestricted regime take C=C_s and t_n=tau_n; in the nonsingular regime take C=C_ns and t_n=tau_n^ns.

For every theta>0 there exists delta>0 such that
```
#{X<=n<=2X : t_n log n >= C-delta} = O_theta(X^(1/3+theta)).
```
The unrestricted assertion in particular holds on the singular-eligible residues 1 and 5 modulo eight. On the other residues the ordinary and nonsingular parameters coincide. The matching lower bound Omega(X^(1/3)) holds in each relevant residue for every fixed delta>0 by the polynomial-core family and its bounded offsets. Thus the near-limsup dyadic counting exponent tends to 1/3 as delta decreases to zero.

In particular the uniform liminf is **strictly below** its sharp limsup in each relevant order residue. Near-limsup orders have natural density zero for some fixed positive gap. This rules out any uniform construction approaching either sharp limsup; the remaining task is to determine genuinely different uniform thresholds.

More precisely, any sequence of nontrivial Seidel matrices of orders n with individual crossover times log n tending to C admits, after switching/complement and passage to a subsequence, a core on three homogeneous twin classes A,B,F, each of order n^(1/3+o(1)), and an exceptional set of size n^o(1). A and B form a clique, F is independent and anticomplete to A union B. On the exceptional set the two incidence vectors alpha,beta are binary with disjoint supports; the three class neighborhoods are respectively alpha, alpha+beta, beta. The exceptional shifted adjacency B_C and its inverse have norm n^o(1), and |det B_C|, |det B|, |det S| are at most n^o(1), where B is the full shifted core adjacency. In the unrestricted regime the matrices are singular eventually. The arithmetic determinant condition determines |F| from |A|,|B| and only a bounded number of subpolynomial integer invariants.

## 1. Applying the sharp proof at equality

Suppose the individual crossover c_n=t(S_n) log n tends to C. Choose a fixed c0 with 1<c0<C; in the unrestricted case choose also c0>C_ns. The single-crossover theorem gives E_(c0/log n)(S_n)<=M_n(c0/log n) eventually. The structural reduction in the sharp proof provides N>=a0 n isolates for some a0>0, and a core which cannot have subpolynomial order along a subsequence, by the sharp subpolynomial-core bound at c0. In the unrestricted regime the nonsingular upper theorem excludes nonsingular witnesses eventually.

We justify using the sharp proof with c=C and an o(1) energy slack. Put p0=c0/log n. The symmetric integer S has nullity nu<=1 because J-S=I+2A is invertible modulo 2. Its absolute nonzero eigenvalue product Pdet is a positive integer (absolute lowest nonzero characteristic coefficient). With v_i=p0 log|lambda_i| over nonzero eigenvalues and Phi(v)=exp(v)-1-v,
```
E_p0(S)-n=-nu+p0 log Pdet+sum Phi(v_i).
```
Both nonnegative terms on the right are bounded uniformly, since the left is bounded above by the benchmark excess. Thus all v_i lie in a fixed bounded interval. On any compact positive interval of r, the continuous ratio |v(exp(rv)-1)|/Phi(v) is bounded (with the finite limit at zero). The derivative of sum exp(r v_i) is sum v_i + sum v_i(exp(r v_i)-1), hence bounded uniformly. The benchmark derivative in c is also bounded on compact intervals. Therefore E_(C/log n)(S)-M_n(C/log n)<=o(1), by the crossing inequality at c_n (or at c_n-o(1) if needed).

The proof of the sharp limsup at c=C now applies unchanged through its final scalar inequality: after isolate reduction it uses E_p(D)-m<=o(1) and E_p(B)-m=O(1); the polynomial core condition was ensured at c0. All the strict auxiliary scalar margins in that proof remain valid at c=C. Its piecewise scalar function is strictly minimized at z=c/3, and its minimum is zero. Consequently equality throughout is necessary. In the notation of that proof, with p=C/log n,
```
z=C/3, h=0, s=P=2C/3, d=0,
E=0, x=y=0, delta=0, ell=P in the nonsingular regime.
```
Indeed the unrestricted budget (2) has nonnegative summands and h=0; the nonsingular budget (3) and strict increase of J give ell=c-z and R_D=E=0, hence P=s=c-z and d=0 by the paired-product and tiny-mode inequalities. The residual B exponents agree uniformly with those of D in the nonsingular case as proved there. In particular every non-main, non-large B magnitude is n^o(1), uniformly over these indices, and |det B|=n^o(1).

In the nonsingular regime the determinant inequality for the deleted eigenvalue is also sharp in the exponent. More explicitly write q=p log|det S|>=0. The deleted D eigenvalue magnitude to the power p equals exp(q-c-ell+o(1)); here ell may initially be the finite-n deleted log product. The exact energy formula for the remaining D modes and the bounded energy show q is bounded. A positive subsequential limit of q would strictly increase the scalar lower bound at its already zero minimum, impossible. Hence |det S|=n^o(1). The unrestricted witnesses have det S=0 as noted above.

## 2. Three large classes are necessary

At equality, any fixed fine cutoff epsilon in (0,1/3) satisfies the sharp proof's cutoff conditions (5), since x=y=E=delta=h=0 and z=C/3. Use maximal canonical homogeneous twin classes of size >=n^epsilon, with the remaining set of order k<=n^(epsilon+o(1)). The rank argument gives q=2 or 3 retained classes with exactly one clique template and one mixed exceptional column direction. It also gives
```
L=||u||^2=n^(1/3+o(1)), V^2=||v_perp||^2=n^(1/3+o(1)).
```
The three large pivot exponents must be exactly (C/3,C/6,C/6), so the mixed pivot product formula implies b^2=||beta||^2=n^o(1). The independent retained class, if present, has order f<=V^2.

If q=2, the residual block R0 after eliminating the clique and mixed pivots has no retained Z coordinate. The all-ones vector under the inverse shears has residual norm O(sqrt(k)), and eliminated contributions O(1), by the same calculation as section 4 of the sharp proof (also valid with f=0). The smallest singular value of R0 is n^(-2/3+o(1)). Therefore
```
|1^T B^(-1)1| <= O(1)+O(k n^(2/3+o(1)))=o(n).
```
The positive-eigenspace inverse form is at most m n^o(1)=o(n), since the main tiny mode is negative and m=L+f+k=n^(1/3+o(1)). Consequently the normalized negative-eigenspace inverse form eta_n tends to zero. The negative-space compression/determinant argument of section 4 of the sharp proof bounds the entire negative energy loss from B to D by p||B||^p[-log(1-eta_n)]=o(1). This contradicts the positive contribution Phi(C/3) to E_p(B)-m and E_p(D)-m<=o(1).

Thus q=3 for every fixed sufficiently small cutoff along the sequence, eventually; otherwise one could repeat the contradiction on a subsequence. Fix one epsilon<1/3. Its three maximal canonical classes remain present at every smaller fixed cutoff. There are exactly three there as well, so they are the same classes. The remaining set has k<=n^(epsilon'+o(1)) for every epsilon'>0, proving k=n^o(1). The three distinct nonzero row pairs are (1,0),(1,1),(0,1) in the basis (h0,x0); the binary adjacency entries force alpha,beta individually binary and disjoint. Denote the class orders by A,B,F, with L=A+B and V^2=AB/L+F.

## 3. The exceptional inverse and its determinants are subpolynomial

Keep the notation K0=M|beta-perp, M=B_C-2alpha alpha^T, of the sharp proof. We show the least singular value of K0 is n^(-o(1)) or larger (the empty compression when k=1 is treated with determinant 1).

Otherwise some subsequence has sigma_min(K0)<=n^(-gamma) for fixed gamma>0, including singular K0. Since the perturbation F0=R0|beta-perp-K0 has norm O(k/L+k/V^2)=n^(-1/3+o(1)), Weyl gives sigma_min(K0+F0)<=n^(-gamma') for some gamma'>0. The exact inverse diagonal cofactor bound in the sharp proof works with sigma_min(K0+F0) in place of ||F0||: by compression, the other k-2 singular values of K0+F0 are bounded by the first k-2 of R0, and division by |det R0| yields
```
|(R0^-1)_ZZ|<=sigma_min(K0+F0)/(sigma sigma2).
```
Here sigma=n^(-2/3+o(1)), sigma2>=n^(-o(1)); this case requires k>=2. The same spectral expansion of the inverse diagonal and exact all-ones shear bounds give
```
|1^T B^-1 1| <= O(1)+O(V^2 sigma_min(K0+F0)/(sigma sigma2)
                         +k/sigma+(V^2+k)/sigma2)=o(n).
```
Again the positive inverse form is o(n), so negative energy loss is o(1), a contradiction. Thus K0 is invertible eventually with inverse norm at most n^o(1), and so is K0+F0 by Weyl.

After the clique and mixed shears, the Z diagonal of R0 equals d_Z+O(V^-2), and the Z coupling to beta-perp is O(sqrt(k)/V) in norm, by the explicit mixed inverse entries and coupling estimates in the sharp proof. Eliminating K0+F0 has a rank-one shear of norm departure n^(-1/6+o(1)). The remaining scalar Schur pivot is of magnitude n^(-2/3+o(1)) because all K0+F0 singular values are >=n^(-o(1)) and this shear preserves singular-value exponents. For k=1 the scalar is R0 itself. The unperturbed Z diagonal is
```
d_Z=(AB/L-F)/V^2,
```
from the diagonal (-1,+1) on the clique difference and independent directions. The new Schur correction is o(1); hence d_Z=o(1). Thus F=(1+o(1))AB/L, and F,AB/L=(1/2+o(1))V^2. Together with L=n^(1/3+o(1)) this gives A,B,F=n^(1/3+o(1)).

The product of all non-main magnitudes of B is n^(2/3+o(1)). Removing the three large pivots of product Theta(L V^2 b^2)=n^(2/3+o(1)) leaves non-main residual product n^o(1), using the bounded-rank near-identity congruences. The final scalar Schur elimination therefore gives |det(K0+F0)|=n^o(1). Since rank F0<=2 and ||K0^-1 F0||=n^(-1/3+o(1)), the determinant lemma (or the at-most-two nonunit factors of I+K0^-1 F0) gives |det K0|=n^o(1).

In the basis beta/b, beta-perp, M has entries and norm at most n^o(1), since k=n^o(1). Eliminating K0 has scalar Schur complement of magnitude at most n^o(1) by its inverse norm. Thus |det M|<=n^o(1). M is I modulo 2, so |det M|>=1, and its scalar Schur complement has magnitude >=n^(-o(1)). The block inverse formula gives ||M^-1||<=n^o(1). This also holds if K0 is empty. The rank-one update B_C=M+2alpha alpha^T has |det B_C|<=n^o(1) and is again I modulo 2. Its relative determinant ratio is at least n^(-o(1)) in magnitude, so the Sherman–Morrison formula yields ||B_C^-1||<=n^o(1).

## 4. Only finitely many integer parameters are needed

For each such witness record the seven integers
```
D0=det B_C,
a0=alpha^T adj(B_C) alpha, b0=alpha^T adj(B_C) beta,
d0=beta^T adj(B_C) beta,
h0=1^T adj(B_C) alpha, h1=1^T adj(B_C) beta,
h2=1^T adj(B_C) 1.
```
All have magnitude at most n^o(1) by section 3 and k=n^o(1). Also record k and det B_Q, where B_Q is the full quotient of B on the three class indicators and the individual exceptional vertices; det B_Q is an integer of magnitude |det B|=n^o(1) (the omitted difference modes are exactly +/-1). Its sign is recorded as well.

Write x=a0/D0, y=b0/D0, w=d0/D0. Elimination of B_C in this quotient gives the retained block diag(-1,-1,1)+W^(1/2) H_eff W^(1/2), W=diag(A,B,F), with
```
H_eff=[[2-4x, 2-4(x+y), -4y],
       [2-4(x+y), 2-4(x+2y+w), -4(y+w)],
       [-4y, -4(y+w), -4w]].
```
An exact three-by-three determinant expansion gives
```
det B_Q / D0 = 1+(4x-2)A+(4x+8y+4w-2)B-4w F
                   +K(AB-F(A+B)),
K=16xw-16y^2-8w.
```
There is no division by a size here. K=-8(1-2x) beta^T M^-1 beta by the determinant and inverse rank-one formulas. Both factors are nonzero: 1-2x=det M/D0, and beta^T M^-1 beta=b^2 det K0/det M by the principal cofactor identity. Thus K is a nonzero rational of denominator at most D0^2. In particular |K|>=n^(-o(1)); w=n^o(1). The coefficient -K(A+B)-4w of F is nonzero eventually since A+B=n^(1/3+o(1)). Hence the recorded parameters and A,B uniquely determine F, if it is an admissible positive integer.

Given these same parameters, A,B,F and k, the inverse all-ones quadratic form L_B=1^T B^-1 1 is determined exactly. Indeed let C_cross=2 W^(1/2)[alpha,alpha+beta,beta]^T denote the retained-to-exceptional block (rows indexed by the three classes), and let H_Schur be the retained block after eliminating B_C. Then
```
L_B = h2/D0 + r^T H_Schur^-1 r,
r=(sqrt(A),sqrt(B),sqrt(F))^T-C_cross B_C^-1 1.
```
The vector r uses only h0/D0,h1/D0 and the class sizes. The determinant identity
```
|det S|=|det B| |m+1-L_B-n|,   m=A+B+F+k,
```
then restricts n to within n^o(1) of one fixed real target, including exact equality when singular. Thus no enumeration of exceptional graphs is needed.

## 5. Arithmetic counting: a quadratic congruence with variable modulus

A direct count of A,B would yield exponent 2/3. A congruence reduces it to 1/3.

Fix a small eta>0. The sequential rigidity above implies there exist delta>0 and n0 such that every qualifying n>=n0 has a witness with
```
n^(1/3-eta)<=A,B,F<=n^(1/3+eta),  k<=n^eta,
|D0|,|a0|,|b0|,|d0|,|h0|,|h1|,|h2|,|det B_Q|,|det S|<=n^eta,
K != 0, K(A+B)+4w != 0.
```
Otherwise choose an unbounded sequence of exceptional n with t_n log n>=C-1/j and no such witness. The sharp upper bound and a maximizing individual witness force c_n->C. A subsequence given by sections 1–4 contradicts absence of the displayed bounds. This argument also handles the strict nonsingular restriction. All maximizing witnesses exist at fixed n because the set of matrices is finite.

Fix the nine recorded integers within these bounds, for X<=n<=2X. Multiply the determinant relation by D=D0^2. Put K1=DK, Z1=4Dw, a1=D(4x-2), b1=D(4x+8y+4w-2), d1=D-D0 det B_Q. All are integers of magnitude O(X^(2eta)), K1 nonzero. Put L=A+B. The necessary equation for F is
```
(K1 L+Z1)F=K1 A(L-A)+(a1-b1)A+b1 L+d1.
```
Thus with M1=|K1 L+Z1| and c1=a1-b1-Z1, a necessary congruence is
```
(2K1 A-c1)^2 == c1^2+4(K1 d1-b1 Z1) (mod M1).
```
To verify, first reduce K1 L=-Z1 modulo M1, multiply by K1, and complete the square. No modular division is used, so shared factors or a zero discriminant cause no omission.

For eta<1/9, L>=2X^(1/3-eta) dominates |Z1| eventually, so M1>=L/2, and M1<=U=O(X^(1/3+3eta)). As L varies the absolute affine map L -> M1 has multiplicity at most two. Each root of the displayed square congruence has at most gcd(2K1,M1) residue-class preimages A, each meeting [0,L] at most three times. This gives O(|K1|) preimages per root.

For any integer discriminant Delta1 (including zero), the number R(M1) of roots of x^2==Delta1 (mod M1) is at most
```
2^(omega(M1)+1) sum_(r^2|M1) r.
```
Indeed for a prime power p^e, if Delta1 is zero modulo p^e there are p^floor(e/2) roots; otherwise its valuation must be even, say 2j<e, and each unit root modulo p^(e-2j) has p^j lifts. There are at most two unit roots for odd p and at most four for p=2, from factoring differences of two squares (or elementary prime-power lifting). Multiply these bounds by the Chinese remainder theorem and use the largest square divisor. In particular for every rho>0, 2^omega(M1)=O_rho(M1^rho), since the primes below 2^(1/rho) contribute only a fixed factor. Summing over moduli,
```
sum_(M1<=U) R(M1)
  <= O_rho(U^rho) sum_(r<=sqrt(U)) r floor(U/r^2)
  = O_rho(U^(1+rho) log(2U)).
```
Hence the count of possible (A,B) for fixed parameters is O(X^(1/3+5eta+o(1))), with the o(1) understood as arbitrarily small fixed power via rho. The equation determines F uniquely and the determinant identity leaves O(X^eta) integer orders per tuple. The nine integer parameters contribute O(X^(9eta)). Therefore the total count is
```
O(X^(1/3+15eta+o(1))).
```
Choose eta sufficiently small compared with theta and then rho small enough to absorb the arbitrary power/log factor. This proves the claimed upper bound for a fixed delta=delta(theta)>0, uniformly in X. The strictly increasing cubic sequence n_t=64t^3-40t^2+16t+1 and its bounded residue-adjusting offsets give the asserted lower bound in every dyadic interval for large X. For the singular residue 5 use the fixed C5 addition; for the nonsingular restriction use nonzero bounded offsets. In particular, choosing theta<2/3 leaves almost every n in every residue below C-delta eventually in dyadic density. Summing dyadic counts also proves natural density zero.

## Scope

This is an asymptotic rigidity and arithmetic sparsity result, not a complete solution of finite-order Q5.2. It shows the two exact sharp limsups are nonuniform in a strong, quantitatively power-sparse sense and identifies the remaining problem: find the exact lower thresholds for all orders (or their distribution). The argument is analytic except for an optional elementary symbolic expansion of the displayed 3-by-3 determinant; no finite-size extrapolation or new assumptions beyond the preceding candidate sharp theorem and its structural dependencies are used. Independent review and scoped priority remain pending.
