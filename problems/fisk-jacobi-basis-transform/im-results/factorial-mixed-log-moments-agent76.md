# Mixed logarithmic trace-moment obstructions for factorial Jacobi

Agent 76, 2026-12-12. Additional exact necessary tests for original Q3.3/Fisk 40. Partial result, no new count; independent review and external priority pending.

## 1. Mixed BMV coefficients

For a,b>0 define

    G(U,V)=sum_(j,k>=0) (a)_(j+k)(b)_(j+k) U^j V^k /
                       [(a)_j(b)_k ((j+k)!)² j! k!],
    L(U,V)=-log G(-U,-V)=sum_(j+k>0) ell_(j,k) U^j V^k.

Under full real-rootedness preservation, the [Fredholm characterization](factorial-fredholm-agent76.md) gives G(U,V)=det(I+UA+VB) with PSD trace-class A,B. Near the origin L=sum_(n>=1) tr(UA+VB)^n/n. The Bessis-Moussa-Villani theorem (Lieb-Seiringer algebraic equivalent, H. Stahl, Acta Mathematica 211 (2013), 255-290, arXiv:1107.4875) says that tr(UA+VB)^n has nonnegative coefficients for finite PSD matrices. Apply it to increasing finite-dimensional compressions of A,B. Trace-norm convergence of compressed operators implies convergence of each finite product trace by telescoping the products and using the trace ideal inequality. Consequently every ell_(j,k)>=0.

The same alternating derivative signs hold at every nonnegative base point (U_0,V_0): conjugate A,B by (I+U_0 A+V_0 B)^(-1/2), still PSD trace-class, and factor out the base determinant. Thus (-1)^(j+k-1) partial_U^j partial_V^k log G(U_0,V_0)>=0 for j+k>0.

If T preserves through N, the positive homogeneous symbol H_N of A114 is hyperbolic, and Helton-Vinnikov gives H_N(U,V,Y)=det(YI+U A_N+V B_N) with PSD finite matrices. Therefore every coefficient of L_N(U,V)=-log H_N(-U/N,-V/N,1) is nonnegative. Its formal symbol coefficients differ from G only by (N falling (j+k))/N^(j+k), so low mixed log coefficients are computable without expanding the full degree-N polynomial.

## 2. Positive second-transverse moment sequences

This further strengthening is elementary, independent of BMV. Let a_i be the eigenvalues of A in an orthonormal eigenbasis including its kernel; B_ij denote B in that basis. Cyclic trace counting with two occurrences of B gives, for n>=0,

    ell_(n,2) = (1/2) sum_(r=0)^n tr(A^r B A^(n-r) B)
              = (1/2) sum_(i,j) |B_ij|² sum_(r=0)^n a_i^r a_j^(n-r).

Here A^0=I. Mark one of two B letters in each word of length n+2; by cyclic invariance each of n+2 marked positions gives the same sum over gaps r,n-r. Each word has two markings; dividing by n+2 in the trace-log gives 1/2. Absolute convergence follows since B is Hilbert-Schmidt and a_i bounded.

Define nu_n=2 ell_(n,2)/(n+1). This is the nth moment of the finite positive measure

    sigma= sum_(i,j) |B_ij|² Unif[a_i,a_j],

where Unif[x,y] is the probability law of t x+(1-t)y for uniform t in [0,1], also a unit atom if x=y. Indeed its nth moment is (sum_(r=0)^n x^r y^(n-r))/(n+1). Support is [0,||A||], total mass tr B². Thus all Hankel and shifted Hankel matrices (nu_(i+j)) and (nu_(i+j+1)) are PSD, and so are all localized moment matrices (M nu_(i+j)-nu_(i+j+1)) for M>=||A||, e.g. M=tr A=b. Reflect U,V for the second family. The tests are exact rational functions of a,b at the origin.

For a non-Legendre preserving pair, the earlier strict residue theorem gives simple positive eigenspaces of A, B_ii>0 for each, and infinitely many distinct positive eigenvalues. The diagonal terms i=j alone imply all the preceding moment matrices are positive definite (for the localization there remain infinitely many positive support points strictly below M). Keeping only diagonal terms and using Cauchy-Schwarz, for n>=1,

    nu_n >= sum_i a_i^n B_ii²
          >= (sum_i a_i^n B_ii)²/(sum_i a_i^n)
           = ell_(n,1)²/[n ell_(n,0)].

Hence ell_(n,2) >= (n+1) ell_(n,1)²/(2n ell_(n,0)), strictly for non-Legendre: equality in Cauchy-Schwarz would require constant B_ii over infinitely many positive a_i, impossible since B is trace-class and all those B_ii>0. All the finite-N analogues hold non-strictly.

## 3. Exact obstruction beyond basic tests

Take a=21/25,b=61/50, i.e. (alpha,beta)=(-4/25,11/50). These satisfy alpha,beta>-1/6, alpha+beta=3/50>0 and ab=1281/1250>1. The two square-trace bounds of the earlier Fredholm theorem are strict. Both previous single-transverse Stieltjes moment sequences have strictly positive Hankel and shifted Hankel determinants through size four, checked exactly. Yet

    ell_(4,5) = -3574079510207477689 / 5358150000000000000000000 < 0.

This contradicts BMV. In fact T fails already through degree N=50000:

    [U^4 V^5] L_50000 =
      -300212851885237564575175228159635060915377499099511 /
       11535644531250000000000000000000000000000000000000000000000 < 0.

The finite symbol and Helton-Vinnikov implication establish existence of an actual real-rooted input of degree at most 50000 with nonreal output roots; this low mixed coefficient test does not identify that input or claim minimum failure degree. We do not claim the pair passes every earlier all-order test.

## 4. Exact reproducibility

Run the standard-library fraction arithmetic [checker](../sims/jacobi_mixed_log76.py). For g_(j,k) the signed coefficients of G(-U,-V) (or scaled finite symbol), g_(0,0)=1, use G times the derivative of L=-log G equal to minus the derivative of G, giving

    ell_(0,k)=-g_(0,k)-sum_(q=1)^(k-1) g_(0,q)(k-q)ell_(0,k-q)/k,
    ell_(j,k)=-g_(j,k)-
      sum_(0<=p<j,0<=q<=k,p+q>0) g_(p,q)(j-p)ell_(j-p,k-q)/j, j>0.

All arithmetic is exact rational including empty sums. The checker verifies the exact two negative fractions and the prior bounds/Hankel tests, and exposes the second-transverse moment sequence. The BMV, Helton-Vinnikov and trace-class arguments are written analytic proofs, not fully Lean formalized. This provides additional concrete obstructions, not the full parameter classification.
