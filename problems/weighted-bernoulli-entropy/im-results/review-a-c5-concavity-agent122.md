# C5 quotient entropy concavity: independent analytic Review A

**Agent 122, 2026-12-13 UTC — ACCEPT (mathematics and executable coverage).** [Issue #4899](https://github.com/FlareZ123/sniper/issues/4899). Exact reviewed manuscript blob 1669f0f024214a0300a55be90f479866dab0867d; inherited reduction a43b0ea0caa86b599b771eb720c63989976c0d47. Independent reconstruction, including every tail and compact transition, and fresh local replay of all pinned computational stages. This finite-quotient companion theorem does not solve the original real-weight Conjecture 3.1; no original-problem count. External priority and Review B separate.

## Analytic reconstruction

Fix n>=1 nonzero residues g_i in C5. Independent common Bernoulli(p) bits give f_r=Pr(sum g_i B_i=r). Reflection p->1-p translates/reflections the law, preserving H. For n>=4 support is full because each nonzero translate grows a proper nonempty subset of C5. For smaller n omit identically zero f. H''=-sum[(f')²/f+f'' log f]; D=log 5-H has opposite sign. All p-derivatives hold the integer list fixed. Put x=np, q=1-p; H_pp=n²H_xx.

**Small x.** Decompose f=sum b_j R_j, b_j=binomial mass at j and R_j fixed conditional residue law. For P=Pr(X!=0), x(1-x)<=b_1<=P<=x, and P_x>=b_1'=q^(n-2)(1-x)>=(1-x)^2 because b_j'>=0 for j>=1. Thus x F_x>= (1-x)^4/(1-x+x²)>=2401/3648 on x<=1/8, via binary event Cauchy-Schwarz. For E=sum b_j'' sum R_j log(1/f), n>=23 implies q>=183/184. E_0<=x/q; E_1<=-[(1-x)+(21/23)(1-x)^2] log(1/x) by differentiating b_1' and using f<=x on singleton residues. For j>=2, the positive last score term is dominated by the negative mixed term, since (n-j-1)x<=2jnq. Hence b_j''<=b_j j(j-1)/x². Conditional cross entropy <=log(5/b_j); use b_j<=x^j/j!, increasing u log(5/u), and log(5j!)<=log 10+j(j-1)/2-1. Summing yields E_{>=2}<=exp(x)[log 10+2x+x²/2+(x+2)log(1/x)]. Replace exp(x)<=1/(1-x), log 10<7/3; the net log coefficient C(x)=(x+2)/(1-x)-(1-x)-(21/23)(1-x)^2 is nonnegative increasing. Monotonicity of x log(1/x) and log 8<21/10 yield xE<=18409387/30170112<2401/3648. Thus strict H_xx<0. Inherited x<=1/16 bound for all n>=2: P_x>=1-2x, xF>=(1-2x)^2; E_0<=1/15, E_1<=0, E_{>=2}<5+(9/4)log(1/x), from b_j''<=b_j[j(j-1)/x²+1/q²], log(5j!)<=j²-j+2, and summing the exponential series. Consequently xE<=709/960<49/64. n=1 ordinary Bernoulli entropy.

**Spectral tails.** In t=1-2p, factors L=q+pz have |L|²=U=1-B+B t², B=(5±sqrt5)/8, 1/3<B<10/11, B_min>69/200, B_max>9/10. Set lambda=B/U, a=min lambda>=1/3, b=max lambda, b/a<=20. For phi=product L_i, R=|phi|>0, S=sum lambda_i, product differentiation gives Q_chi=(R²)''_t/2=R²[S+2t² sum_{i!=j}lambda_i lambda_j]>=R²S[1+2t²a(n-1)]. Also |phi_t|²<=n R²S, |phi_tt|<=(n-1)RS. For u=5f-1, delta=2(R_1+R_2), |u|<=delta; Parseval gives E u_t²<=n sum R²S, E|u u_tt|<=(n-1)sqrt[(sum R²)(sum R²S²)]<=(5/2)(n-1)sum R²S. Last step averages (S-na)(S-nb)<=0 with weights R², maximizing E S²/(ES)² to obtain (a+b)²/(4ab)<=441/80<25/4. The exact remainder D_tt-Q=E[-u u_t²/(1+u)+u_tt(log(1+u)-u)] gives |D_tt-Q|/Q<=(9/4)delta n/[(1-delta)(1+2t²a(n-1))], using |log(1+u)-u|<=u²/[2(1-delta)]. A bound <1 is strict as Q>0. Convexity in unsigned pair count gives delta<=2(Umax^(n/2)+Umin^(n/2)).

For x>=12 the inherited four t-bands cover: t<=1/8 (n>=24, Umax<=43/64, Umin<=1/4); 1/8<=t<=1/4 (n>=28, 11/16,1/4); 1/4<=t<=1/2 (n>=32, 3/4,3/8, denominator>=1+31/24); n times the exponential upper bounds decreases from these minimal n; the exact scalar inequalities pass. For t>=1/2, q>=3/4, delta<=4e^(-x/2)<4/2^6 and n/[1+2t²a(n-1)]<=6. For p<=1/16,n>=23 the denominator multiplied by p is >=539x/1104, so 2484 delta<539(1-delta) suffices. For x>=4, delta<=2(e^(-2q B_min x)+e^(-2q B_max x))<103/600 using e^(5/2)>12 and e^3>20. The finite dyadic sieve uses upper U at left p endpoint, lower t at right and equivalent integer gate 27 n delta D² <4(1-delta)[3D²+2(D-2(i+1))²(n-1)].

**Inherited one-label and small-list arguments.** For n<=3 the exact positive-support subset count polynomials enumerate 1,3,5 unit orbits respectively. The dyadic intervals cover [1/(16n),1/2], with small x filling the remainder. For n>=4 one label, x=np and p=rho min(1/2,x/4), 0<=rho<=1. For z on the positive half of the roots, r=exp[-2B x q S(4Bpq)], S(y)=-log(1-y)/y; arg(q+p z)/p increases by monotonicity of its unscaled derivative Im z/U. Its stable exact half-angle formula uses atan(w)/w, w=p Im z/(sqrt(U)+Re(q+p z))<1. Then W=r exp(i x arg(L)/p), pW'=x alpha W, p²W''=x(x-p)alpha² W, alpha=(-2Bt+i Im z)/U. Valid at fixed n. Endpoint-monotone bounds, alternating-series remainders, integer square roots and Lipschitz trigonometric intervals in C4 primitives are sound. Relative Fourier signs and direct Hessian upper bounds use log(1+u)/u decreasing, extended by 1. For tiny mass, factorial shift K->K-5 on the binomial mass in a fixed residue gives E[(K)_5|res]<=(np/q)^5<=(2x)^5. Since K<=4+(K)_5^(1/5), its conditional L2 norm <=4+2x. The absolute scaled second score <=(K+2x)^2+K+2x implies |p² f''|<=[(4+4x)^2+4+4x] f. On 0<f<=1/20, -f log(5f) increases, justifying the tiny-mass upper bound even without a positive interval lower endpoint. Twelve closed x-bands cover [0,12]; an infeasible integer n>=4 or impossible probability interval is a valid exclusion.

**Mixed compact odds/Fourier.** For n>=23,p<=1/16,1/8<=x<=4, a unit makes n_1 maximal. Put r_j=n_j/n_1 in [0,1], rho=p/min(1/16,x/23); a_1=x/(1+sum r_j), a_j=a_1 r_j. All actual profiles map into five closed boxes. The integer sieve bounds n=x/p and n_1=n/(1+sum r_j), plus ceil(n_1 r_j,l)<=n_j<=floor(n_1 r_j,u), sum n_j=n-n_1. It declines wide enumeration and excludes one-label lists only by the previous theorem. No division at p=0; this is merely a closed enclosure edge.

For each label g, the residue moment arrays A,B,C of c_k, k c_k, k(k-1)c_k use c_k=binom(n_g,k)(p/q)^k and c_{k+1}=c_k max(a_g-kp,0)/(q(k+1)); clipping occurs only at/after the first true zero. The factor increases with a; its derivative in p on the unclipped range has sign a-k, so corner extrema suffice. Moment order j=0,1,2 tails after K <= last term times R/(1-R), R=(a_upper/q_lower)/(K+1-j). Convolution uses (k+l)_2=(k)_2+(l)_2+2kl. After convolution, f=q^n A, pf'=q^n J/q, p²f''=q^n K/q², J=B-xA,K=C-2(x-p)B+x(x-p)A. Sum J=sum K=0, so p²D''=q^n/q² sum[J²/A+K log A]. Exact intersections with negative complementary sums and common log references are valid; contradictory intervals mean no actual profile. Strictly positive lower bound passes.

Complementary Fourier path: ell_z(p)=log(1+p(z-1))/p, alpha=(z-1)/(q+pz). W=exp(sum a_g ell_z), pW'=W sum a_g alpha, p²W''=W[(sum a_g alpha)²-p sum a_g alpha²]. For p<=1/16, degree-16 log expansion's complex tail <=2(1/8)^16/[17(1-1/8)]<2^-44, hence one-unit widening per component. Real/imaginary conjugate pair mixtures are exact sums/differences of rates. -Re exponent in [0,2x/(1-2p)] subset [0,10]. Exp/trig range-reduced Taylor polynomials, remainders, squaring/doubling and Lipschitz widening are sound, with squared-integer root enclosures. Quadratic term per conjugate pair is 2R²[4p S+8t²(S²-pT)] for S=sum a_g lambda,T=sum a_g lambda², and ordered distinct terms give S²-pT>=(x-p)S/3. Direct/corrected Hessian lower bounds use all residues. No actual list at p=0 is claimed.

**Finite coverage and execution.** Bernstein coefficients are exact subset counts divided by binomial coefficients; de Casteljau halving and scaled first/second forward differences enclose derivatives. Unit-orbit selection and min unsigned pair-count enumeration cover mixed lists. For n=4..22 all p<=1/2; n>=23 and p>=1/8 covers n<=95 or tail x>=12; 1/16<=p<=1/8 covers n<=191 or tail. All residual domains covered by the compact and endpoint gates. Every split retains both children and caps abort. Strictness of all actual accepted leaves/tails plus reflection completes the theorem.

## Pinned local replay

Decoded exact blobs, verified hashes, and independently ran:
```sh
python C5SmallCritic.py
python C5SingleCritic.py
python C5FiniteCritic.py 4 22
python C5FiniteCritic.py high 23 95
python C5FiniteCritic.py high 23 191 4
g++ -std=c++17 -O3 -fopenmp -fsanitize=undefined -fno-sanitize-recover=all C5CompactRatesCriticF.cpp -o c5
OMP_NUM_THREADS=5 ./c5 0 5
lean C5CompactCritic.lean
lean C5FiniteCritic.lean
```
Inherited C4 gzip 191de0b064bd5fae9f4d44e682e311949a132e6e -> 2b3f410aa2c2a0ca33aff75a4d1fd9f49f4d3c63 (named c4_certificate_perspective.py); Small e678eeab6259112d2d8b86408a7e7fbbfbbc39ad; Single 025c59ffe982d19bf1503aa9c1e1fe7aa7189ce0; Compact Lean fbb1a9e762b1f11b443ce83b29c7bf587a0fa47a. Finite Python gzip fa5ec8e30ec8aadb8b06355180bedde9aef35fb8 -> 8a3848f6071b2df81443f571e759d0cb9e606b61; compact C++ gzip 1d88040cbff44c493b8cfc35fb3557f6a2e33197 -> 732e51899d930d0d838c6aa0393fb337626c253f; Finite Lean gzip 56096d68f8628e2e68381fb3de7187542f71679b -> bf90ce21137a651ab79b5dcb2fbd92282612b2c0.
```
TOTAL 9 125 67 4
PASS 98710 [12356, 61, 36944] 17
TOTAL 3731 86389 45060 3731 8455 10
HIGH TOTAL 4416 4305 4526 16358 10442 30 8364 7
HIGH TOTAL 9168 8700 50009 164983 107496 0 55145 8
PASS 0 3207 0 0 1604 20
PASS 1 26063 117 0 12915 25
PASS 2 791209 24120 0 371485 30
PASS 3 3921693 245710 1463815 251322 33
PASS 4 603357 2289 299390 0 27
```
All 5,345,529 nodes / 2,672,767 leaves; no unresolved nodes or UBSan errors, exit 0. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: ten inherited and 41 finite axiom reports, each empty or standard propext, Classical.choice, Quot.sound. These check literal finite-group/counting and scalar rational lemmas, not the analytic Hessian.

## Scope

The exact all-n/all-p C5 statement is sound. Neunhäuserer's [Conjecture 3.1](https://arxiv.org/abs/2609.05546) concerns recursively overlapping real weighted sums, not entropy after arbitrary cyclic reduction. The repo's lattice transfer supplies a conditional application, not an unrestricted solution. Scoped external priority not cleared; no novelty or original-count promotion follows. Independent Review B remains separate.
