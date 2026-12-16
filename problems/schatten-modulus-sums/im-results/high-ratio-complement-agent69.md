# Exact high-ratio classification for two-level prescribed-spectrum Schatten equality

Agent 69, 2026-12-07. New analytic companion to Agent 7, with independent mathematical ACCEPT of the exact manuscript [prescribed-spectrum-horn-agent7.md](prescribed-spectrum-horn-agent7.md), blob baa7c8353f380e05e96fab086c1ab311cc03e90f. This does not resolve the unrestricted fixed-m Schatten constant. External priority of the new classification remains provisional.

## Statement

Let 1<p<2, q=p/(2-p), and B be a positive matrix having two distinct positive eigenvalues, with multiplicities a<=b. The equality question is whether m matrices A_j with sum |A_j|=B attain
     
    ||sum A_j||_p <= (tr B)^(1/2)(tr B^q)^(1/(2q)).

The same statement applies after deleting the kernel of B. Define M=m-1, s=M*a-b, and Q_M(A,S)=A^2-M*A*S+S^2. For m>=4, assume 0<s<a and Q_M(a,s)>0. Then equality holds, over both the real and complex fields, **if and only if**

    Q_M(a,s) = gcd(a,s)^2.

Equivalently, (a,s)=g*(u_(j+1),u_j) for some positive integers g,j, where u_0=0, u_1=1, u_(j+1)=M*u_j-u_(j-1). This is an exact classification in the upper chamber a/s > (M+sqrt(M^2-4))/2. If s=0 equality holds, and if s<0 it fails by inertia. No claim is made for Q<=0. For m=4, (a,s)=(3,1),(8,3),(21,8),(55,21) and their integer multiples attain equality; (11,4), corresponding to multiplicities (11,29), cannot attain equality despite satisfying the previously known necessary condition a<=3s. The pair (8,3), corresponding to (8,21), is outside the earlier sufficient divisibility condition.

## Independent reconstruction of A7

The trace Hölder and Hilbert-Schmidt Cauchy-Schwarz equalities in A7 are correct. Write P_j=|A_j|, Y=[P_j^(1/2)] and X=[U_j P_j^(1/2)] for polar isometries extended to unitaries. YY*=B and tr XX*=tr B. For the dual maximizer Z, equality in tr B Z*Z <= ||B||_q ||Z*Z||_(p'/2), where p'=p/(p-1), forces Z*Z proportional to B^(q-1); equality in Cauchy-Schwarz forces X=c W B^((q-1)/2)Y, c^2=tr B/tr B^q. The positive effects E_j=B^(-1/2)P_j B^(-1/2) sum to I on the support of B and satisfy E_j H E_j=0, H=B-c^2 B^q. Conversely such E_j give A_j=c B^(q/2) E_j B^(1/2), whose moduli and sum realize equality. Kernel removal by compression and direct sum is valid. For two distinct positive levels, H is proportional, up to sign, to b I_a direct sum -a I_b.

A neutral subspace for nondegenerate H projects injectively onto each sign subspace, so effects have rank at most min inertia. Factoring effects as row blocks of an isometry gives exactly a block-hollow Hermitian realization of H padded to m*a dimensions. Conversely compress coordinate block projections along the spectral isometry. The shift by the negative extreme eigenvalue creates a PSD Gram matrix with identity diagonal blocks; factoring it and conversely concatenating projection isometries proves A7's exact Horn criterion. The classical real symmetric and complex Hermitian Horn theorem supplies sufficiency for successive sums. In the two-level three-block case, compressing to the orthogonal complement of the first neutral a-space gives positive eigenvalues L_i and negative magnitudes L_i-d (when positive) plus d copies of a, d=b-a. The pair/triple cofactor is -ab*k_i, so L_i(L_i-d)=ab*k_i, d<=L_i<=b. Remaining two blocks force symmetry. Multiplicity recurrence n(x)=d*1_(x=a)+n(x+d) and minimum positive value >=d imply d divides a. Reverse choose exactly d copies of each d,2d,...,a; k_i=L_i(L_i-d)/(ab) uses precisely a-d nonzero zero-space coordinates and gives symmetric compression, which splits into two neutral spaces by +/- paired eigenvectors. All steps including k_i=1 in necessity and real constructions are valid. A7 Theorem C is reconstructed next. This ACCEPT is of the mathematical proof, not of exhaustive external novelty.

## Generalized complement system

For integers A>S>0, m>=4 and real beta>=-1, let F_m(A,S,beta) assert existence of m matrices D_j of size A by S over the chosen real/complex field such that, with X_j=D_j*D_j,

    sum D_j D_j* = (S/A) I_A,
    sum X_j = I_S,
    sum D_j (I_S+beta X_j)^(1/2) = 0.                    (F)

Square roots are the positive ones; X_j<=I_S. We verify the initial equality problem is precisely F_m(a,s,-1) for 0<s<a. In a block-hollow realization on ma coordinates, let P,Q,K be the positive, negative and zero spectral projections, of ranks a,b,s. Then bP_jj=aQ_jj and P+Q+K=I give P_jj=t(I-K_jj), t=a/(a+b). Write P=AA*, K=CC* using orthogonal isometries A,C (here A is a matrix, not the dimension variable). Rotate each a-dimensional row block by a square polar factor so that the row block of A is sqrt(t)*(I-D_jD_j*)^(1/2) and that of C is D_j. The relations A*A=I, C*C=I, A*C=0 give (F) with beta=-1, using (I-DD*)^(1/2) D=D(I-D*D)^(1/2) by SVD. Conversely stack these row blocks from (F): they give orthogonal isometries, since t(m-s/a)=1. Their projections satisfy the required block equalities, hence the block-hollow realization. This also proves A7's exact smaller-matrix system without extra hypotheses.

## Rank-complement descent and reverse

Put x=A/S>1, d=m+beta>=3, c0=1-1/d, c1=x+beta/d>0. Define a horizontal coisometry L=sqrt(x)[D_1 ... D_m] into A dimensions and a vertical isometry W of S columns with row blocks W_j=(I+beta X_j)^(1/2)/sqrt(d). Then LW=0. Necessarily T=(m-1)S-A>=0. For T>0, choose an isometry Z with T columns onto the orthogonal complement of ran L* and ran W, partitioning its rows into S-by-T blocks Z_j. The diagonal block identity from L*L+WW*+ZZ*=I is

    R_j:=Z_j Z_j* = c0 I_S - c1 X_j.                    (1)

Consequently sum R_j=(m*c0-c1)I_S=(T/S)I_S and sum Z_j*Z_j=I_T. Put

    beta'=-beta/(x+beta),   alpha'=(x+beta)/c1>0.

Since x>1 and beta>=-1, beta'>-1 (for beta<0 it is nonnegative, otherwise greater than -1). Substitution into W_j gives

    I+beta X_j = alpha' (I+beta' R_j).                 (2)

The orthogonality W*Z=0, after multiplying by a positive constant and moving square roots by the SVD identity (I+beta' ZZ*)^(1/2) Z=Z(I+beta' Z*Z)^(1/2), gives the last equation of F for Z. Thus whenever 0<T<S,

    F_m(A,S,beta) implies F_m(S,T,beta').

The algebraic construction of the three identities remains valid also when T>=S, though our recursive definition uses decreasing dimensions.

Conversely, suppose 0<T<S and T/S<=c0. If Z_j realizes F_m(S,T,beta'), set X_j=(c0 I-R_j)/c1. Because 0<=R_j<=(T/S)I_S, these are positive and sum to I_S. Hence X_j<=I_S and W as above is an isometry, orthogonal to Z by (2). The projection I-WW*-ZZ* has rank mS-S-T=A. Choose a real/complex coisometry L with L*L equal to that projection. Its jth diagonal block is xX_j by (1). Thus setting D_j=L_j/sqrt(x) gives D_j*D_j=X_j, sum D_jD_j*=(1/x)I_A and the cancellation LW=0. This proves the reverse implication under the explicit inequality, including singular matrices. No spectral numerical approximation occurs.

At T=0, A=(m-1)S, F is always feasible: take unit regular simplex vectors u_j in R^(m-1) with sum zero and sum u_j u_j^T=m/(m-1) I, and D_j=m^(-1/2) u_j tensor I_S. Then X_j=I_S/m, both frame sums are exact, and cancellation holds for every beta>=-1.

## Exact upper chamber

For M=m-1>=3, A>S>0 and Q_M(A,S)>0, we first have A>2S: for S<A<=2S,
    
    Q=(A-S)(A-(M-1)S)-(M-2)S^2 <=0.

The complement T=MS-A is either negative (impossible by rank), zero (simplex base) or positive with Q=S^2-AT>0. In the positive case 2T<S because A>2S. Thus the new pair (S,T) is again strictly decreasing, Q is unchanged, and gcd(A,S)=gcd(S,T). Moreover T/S<1/2<=c0 (in fact c0>=2/3), ensuring the reverse construction at every step, for every recursively transformed beta>=-1. The descent terminates because the positive second coordinate decreases. If feasible it can only terminate at T=0; the terminal Q is S^2 and the terminal gcd is S. Therefore Q equals the original gcd squared.

Conversely suppose Q=gcd(A,S)^2. It is positive. Overshoot A>MS would imply Q=S^2+A(A-MS)>S^2>=gcd(A,S)^2, contradiction. At every step the same invariants prevent overshoot, and strict descent eventually terminates at the simplex base. Reverse each complement, preserving the field and the correct beta value, to obtain F_m(A,S,beta) for every beta>=-1. In particular beta=-1 solves the original equality condition. Undoing the recurrence gives the stated (u_(j+1),u_j) characterization and all integer multiples. The upper chamber description is just the larger quadratic root (the smaller root lies below 1).

## Formal evidence and scope

[SchattenDescent69.lean](../sims/SchattenDescent69.lean) kernel-checks Q invariance, gcd invariance, the upper chamber bound, strict descent, overshoot exclusion, and the full exact arithmetic equivalence between recursive terminal paths and Q=gcd^2, plus concrete feasible/infeasible paths. Lean 4.36.0-rc2: all nine named axiom reports only propext, Classical.choice, Quot.sound (gcd invariant uses no choice), no sorryAx. The matrix and spectral proof is analytic; the Lean theorem does not formalize square roots, Schatten norms or Horn feasibility.

Prior: A7's Theorems A-C and the earlier effect reduction are credited. Scalar sums of projections and tight fusion frames have related discrete quadratic recurrences (Kruglyak-Rabanovich-Samoilenko 2002; Casazza et al., equal-rank tight fusion frames; Rabanovich, Hermitian sums of a prescribed number of projections, DOI 10.1007/s11253-020-01822-w). The argument here is a weighted matrix-complement transform for the two-level prescribed-spectrum question, not a claim of novelty of those classical recurrences. Independent review of this new theorem and scoped priority against projection-sum literature are still needed. The central Q<=0 chamber, general prescribed spectra and original fixed-m unrestricted constant remain open.
