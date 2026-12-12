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

The finite symbol and Helton-Vinnikov implication establish existence of an actual real-rooted input of degree at most 50000 with nonreal output roots; this low mixed coefficient test alone does not identify the input or claim minimum failure degree; the subsequent Section 4 supplies an explicit witness. We do not claim the pair passes every earlier all-order test.

## 4. Explicit repeated-root counterexamples, axiom-free arithmetic

The preceding mixed trace obstruction admits a direct polynomial witness, and a second rational pair fails the elementary two-transverse test at smaller degree. Take

    (a,b,N,U,V) = (21/25,61/50,50000,-11233/10000,-18172/10000)
    or           (22/25,1149/1000,1000,-12095/10000,-17049/10000).

For the second pair alpha=-3/25, beta=149/1000, the elementary ell_(3,2)=-1112263526413/6000000000000000<0, and both single-transverse Hankel/shifted tests through size 4 and the square-trace/product bounds pass (exact rational checker below).

For either tuple put r=V-U and x_0=(U+V)/r. The input p(t)=(1+(r/N)t)^N has a single repeated real root. By the Jacobi binomial identity, its image is Q(x)=H_N(r(x-1)/(2N),r(x+1)/(2N),1). Write F(U,V)=H_N(U/N,V/N,1) and D_+=partial_U+partial_V. Then at x_0 the Laguerre inequality is

    Q'(x_0)^2-Q(x_0) Q''(x_0)
       = (r/2)^2 [(D_+ F)^2 - F D_+² F].

We bound the three F jets rigorously using only total degrees <=20, despite N being large. Let S=(N D H)^20 (20!)^4, with D=1000, H=10000, a=A/D,b=B/D,U=u/H,V=v/H. The integer coefficient before u^j v^k at n=j+k<=20 in the scaled truncated F is

    (N falling n) * prod_(l=j)^(n-1)(A+D l) * prod_(l=k)^(n-1)(B+D l)
      * (N D H)^(20-n) * (20!/n!)² * (20!/j!) * (20!/k!).

The truncated D_+ derivatives multiply by H^h and differentiate the numerator powers u^j v^k in the direction (1,1). This is exactly the integer jet in [JacobiWitness76.lean](../sims/JacobiWitness76.lean). Divisions of factorials are exact.

The omitted tail of each jet of order h=0,1,2 has modulus <10^(-14). Indeed 0<a,b<2, 1<|U|,|V|<2 for both tuples. The rising ratios give each positive unscaled coefficient at n=j+k bounded by (n+1)^2/(j!² k!²), since (a)_n/(a)_j <= (n+1)!/(j+1)! and analogously for b, and N falling n / N^n<=1. Taking powers |U|^j |V|^k<=2^n, summing over j,k and differentiating h times introduces at most n² because both argument magnitudes exceed 1. Thus the tail layer n>=21 of any jet is bounded by

    M_n = n²(n+1)² 8^n/(n!)².

Here sum binom(n,j)^2=binom(2n,n)<=4^n. The ratio M_(n+1)/M_n=8(n+2)²/[n²(n+1)²]<1/2 for n>=21 (e.g. (n+2)/(n+1)<2, so ratio <32/n²). The tail is at most 2M_21<10^(-14), the last exact integer inequality kernel-checked.

For tuple 1 the axiom-free arithmetic gives truncated F>1/200000, |D_+ F|<1/20000, D_+² F>3/8. Hence full F>1/250000, |D_+ F|<1/10000, D_+² F>1/3, and its Laguerre difference is <1/10^8-1/750000<0. For tuple 2 the truncated bounds are F>1/8000, |D_+ F|<1/2000, D_+² F>3/8; thus full F>1/10000, |D_+ F|<1/1000, D_+² F>1/3 and the difference is <1/10^6-1/30000<0. The ordinary Laguerre inequality holds for all real-rooted polynomials by logarithmic differentiation and continuity at roots, so these strict violations prove that the following actual inputs have nonreal outputs:

    alpha=-4/25, beta=11/50:
      p(t)=(1-6939 t/500000000)^50000, x_0=29405/6939.
    alpha=-3/25, beta=149/1000:
      p(t)=(1-2477 t/5000000)^1000, x_0=14572/2477.

Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a ran with --error=hasSorry -DwarningAsError=true; all three declarations witness1, witness2, tail_bound have **no axioms**. The formula correspondence and analytic tail bound above are prose proofs. The actual input certificates do not require BMV or Helton-Vinnikov; those give additional structural obstructions. Neither witness degree is claimed minimal.

## 5. Exact reproducibility

Run the standard-library fraction arithmetic [checker](../sims/jacobi_mixed_log76.py). For g_(j,k) the signed coefficients of G(-U,-V) (or scaled finite symbol), g_(0,0)=1, use G times the derivative of L=-log G equal to minus the derivative of G, giving

    ell_(0,k)=-g_(0,k)-sum_(q=1)^(k-1) g_(0,q)(k-q)ell_(0,k-q)/k,
    ell_(j,k)=-g_(j,k)-
      sum_(0<=p<j,0<=q<=k,p+q>0) g_(p,q)(j-p)ell_(j-p,k-q)/j, j>0.

All arithmetic is exact rational including empty sums. The checker verifies the exact two negative fractions and the prior bounds/Hankel tests, and exposes the second-transverse moment sequence. The BMV, Helton-Vinnikov and trace-class arguments are written analytic proofs, not fully Lean formalized. This provides additional concrete obstructions, not the full parameter classification.
