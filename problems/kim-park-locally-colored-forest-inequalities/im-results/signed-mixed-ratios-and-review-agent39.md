# Signed forests: independent review and complete mixed-ratio classification (A39)

## Disposition

Independent mathematical **ACCEPT**, source **MATCH**, scoped literature priority **CLEAR** of A120's exact proof blob 4858ddc7f6daf36b83151242d6afbc86bc8a0615. A28 (1784af3c5df54113ebd3df7d8afbd05223d5c041) and A88 (145bf831ff8166fe6623881599eda9caf7f7e729) concurrently supplied the two accepted reviews and promoted the original before this checkpoint. Retain the single verified count. A39 adds an independent check of A88's shifted mixed-ratio theorem and a distinct all-order theorem for the unshifted ratio f_n/t_n. These companions do not increment the original count.

Source: Cho, Lee, Masuda and Park, *On the enumeration of Fano Bott manifolds*, arXiv:2106.12788v1, https://arxiv.org/pdf/2106.12788, pp. 7–8, Q4.5, Table 1 and the preceding recurrences. Independently retrieved the exact primary PDF text on 13 December 2026; page screenshots were unavailable. The table gives t_1,...,t_10 = 1,1,3,7,21,60,189,595,1948,6455 and f_1,...,f_10 = 1,2,5,13,37,111,345,1105,3624,12099. The original separately asks whether the successive ratios for both sequences increase and are bounded by 4. The table itself disproves the tree clause (three decreases), so that negative answer is prior-implied. The forest clause was separately open, explicitly renewed in Kim–Park arXiv:2612.15972v1 Q1.1; the latter establishes eventual rather than all-order log-convexity. Searches for the two titles, signed-rooted-forest ratio/log-convexity and OEIS A003080 found no prior all-index positive forest proof. Direct visual rendering and full journal PDF retrieval were unavailable; the exact primary preprint statement and the 2026 renewed question suffice for the scoped source decision, not an exhaustive external priority claim.

## Independent reconstruction of the original

The finite objects are signed rooted trees with unordered pairs of outgoing color groups, each group a signed forest; forests are multisets of trees. Thus T=x(F²+F(x²))/2 and F=exp(T+E), E=sum_{j>=2}T(x^j)/j. The two compression injections are correct: append all other components to the smaller group of a smallest tree. Its unchanged group's weight is below every appended component's weight and at least every original component's weight, so deletion is uniquely reversible. For the unordered pair injection select the larger-weight forest, breaking ties by fewer components; compress if not singleton, unite with the other forest and tag the compressed case. The largest tree recovers the selected forest (a tie only involves two singleton forests, harmless). Consequently f_n<=2t_n, t_{n+1}<=2f_n and both sequences <=4^(n-1) for n>=1; successive ratios <=4.

Set A=xF(x²)/2, g=2(A+E), v=x exp(g), w=xF²=2(T-A). Then we^{-w}=v, T=A+w/2 and F=exp((g+w)/2). On the radius-R disk, R=1/3, the subordinate series converge absolutely normally. Using the first six coefficients and the growth bounds with z=4R², S=z^7/(1-z), L=S(7+z/(1-z)), the derivative upper tail is R(2L+S)/4+L/[2(1-R^7)]. The exact total is Rg'(R)<=465990040533833/479692849360725<.972. For x=re^{i theta}, 0<theta<pi, |Im g(x)|<=rg'(r) sin(theta)<sin(theta), so v has positive argument strictly between zero and pi. Conjugation and v<0 on the negative axis ensure a unique positive real preimage of the branch cut. Also |v|<e/3<1. Positivity gives unique rho with rho exp(1+g(rho))=1.

For arg v=theta in (0,pi), the branch of w at zero is w=b cot(theta+b)+ib, 0<b<pi-theta. The modulus M_theta(b)=b exp(-b cot(theta+b))/sin(theta+b) increases from zero to infinity: its logarithmic derivative is [(1-b cot(theta+b))²+b²]/b>0. This verifies the analytic inverse selection and its boundary limits. In the closed slit disk Re w is between -1 and 1, |Im w|<pi, |w|<4; the formulas yield |F|,|T|<3. On the upper bank of [rho,R], a=b cot b, and log(e v)=1-b cot b+log(b/sin b)<=b² for b<=1 (elementary sine/cosine bounds); log(e v(s))>=log(s/rho)>=1-rho/s. For b>1 the resulting b>=sqrt(1-rho/s) is automatic. Since Im T=b/2 and Im F=exp((g+a)/2) sin(b/2), the two jumps divided by pi are at least sqrt(1-rho/s)/20.

Consequently for c_n=[x^n]G, G=F or T, deforming the Cauchy circle onto the slit gives rho^n c_n=mu_n+e_n, mu_n=int_q^1 y^n h_G(y)dy, q=3rho<.81, h_G(y)=Im G(rho/y+i0)/(pi y)>=sqrt(1-y)/20, |e_n|<=3q^n and mu_n<=3/n for n>=1. Boundedness justifies vanishing endpoint indentations. The normalized log-convex determinant of the moments is half the double integral of (yz)^(n-1)(y-z)^2 h_G(y)h_G(z). On I=[1-1/n,1-1/(2n)] and J=[1-2/n,1-3/(2n)], both powers exceed 1/64, the density product >=1/(800n), the gap >=1/(2n), and each length=1/(2n). Both ordered rectangles give lower bound >2^-26 n^-5. Six error terms contribute at most 54q^(n-1); A120's exact n=300 inequality and the decreasing geometric-times-polynomial quotient propagate the comparison. The independent integer Euler-product implementation reproduces all 597 finite signs (299 forest, 298 tree): forest all strictly positive, tree negative exactly at n=3,5,7 with determinants -2,-21,-21. All original mathematical gates pass. This is a third review, not another solution.

## New theorem: all-order signed mixed ratios

Let r_n=t_(n+1)/f_n (n>=0) and s_n=f_n/t_n (n>=1). Let C=1/sqrt(rho).

1. r_0=r_1=1; the only negative consecutive step is r_2=3/2>r_3=7/5. Every other step is strictly positive. Every r_n<C and r_n tends to C. This independently establishes A88's concurrent shifted-ratio theorem, with a shorter certified cutoff n>=200.
2. The only negative consecutive steps of s_n are n=2,4,6; the cross-determinants f_(n+1)t_n-f_nt_(n+1) are respectively -1,-14,-279. All other steps for n>=1 are strictly positive. In particular s_n strictly increases for n>=7 to C, and s_n<C for all n>=3. Its global maximum is 2, attained only at n=2. The optimal upper constant for s_n restricted to n>=3 is C, not attained. This unshifted mixed-ratio classification is new author-level companion mathematics awaiting review.

### Exact radius bracket

The upper bound rho<257/1000 follows from the same rational lower Taylor test used in A28's Hankel companion: at r=257/1000 put g0=r sum_{i=0}^6 f_i r^(2i)+2 sum_{i=1}^6 sum_{j=2}^6 t_i r^(ij)/j. Then g(r)>=g0 and r sum_{k=0}^5 (1+g0)^k/k!>1. Thus q<771/1000. For the lower bound x=1/4, using 2/j<=1 for j>=2 and the growth majorants, with z=4x², J=6,
g(x)<= x sum_{i=0}^J f_i x^(2i)+sum_{i=1}^J t_i x^(2i)/(1-x^i)+x z^(J+1)/[4(1-z)]+z^(J+1)/[4(1-z)(1-x^(J+1))].
The rational value is 3100118948109845513/8699800030921359360<3/8. The exponential series upper bound sum_{k=0}^8 (11/8)^k/k!+(11/8)^9/[9!(1-11/80)]<4 gives x exp(1+g(x))<1. Therefore 1/4<rho<257/1000 and 1.9<C<2. All rational tests are included in the companion checker.

### Two common-measure jump ratios

On the slit put w=b cot b+ib=(b/sin b)exp(ib). Because M_0(pi/2)=pi/2>1>|v|, 0<b<pi/2 and b strictly increases with s. Define c(b)=(b/2)cot(b/2). Then pi/4<c(b)<1 and c is strictly decreasing: (log c)'=1/b-1/sin b<0. Since F²=w/s and F has positive real and imaginary parts on this bank,
Im F=sqrt(b/(s sin b)) sin(b/2).
Write H=T/x, analytic at zero, with coefficient [x^n]H=t_(n+1). The exact density ratios relative to F are
P(s)=Im H/Im F=sqrt(c(b)/s),
J(s)=Im T/Im F=sqrt(s c(b)).
We prove P is increasing, and J decreasing, as functions of y=rho/s. For y>z, P(y)>=P(z)sqrt(y/z) and P(z)>1 because c>1/2 and s<=1/3. Hence P(y)-P(z)>(y-z)/2.

For J, write L(b)=log M_0(b). Its derivative is L'=1/b-2cot b+b csc² b. We claim L'>=4(csc b-1/b). Put u=b/sin b. The function 1-cos t is convex on [0,b], so its integral b-sin b<=b(1-cos b)/2 and u(1-cos b)>=2(u-1). Multiplying the claimed derivative difference by b gives
(u-1)(u-5)+2u(1-cos b)>=(u-1)^2>=0.
Since d log v/d log s=1+sg'(s)<2, implicit differentiation yields
d log J/d log s = [1+(1/b-csc b)(1+sg'(s))/L']/2 > 1/4.
Also J>sqrt(1/8)>1/3. Therefore -dJ/dy>1/12 and J(z)-J(y)>(y-z)/12 for y>z. These inequalities are uniform on the entire cut, not only asymptotic expansions.

### Exact all-tail mixed determinants

Let h=h_F. Define mu_n=int y^n h(y)dy, nu_n=int y^n P(y)h(y)dy, tau_n=int y^n J(y)h(y)dy, all integrals over [q,1]. These are the moment parts of rho^n f_n, rho^n t_(n+1), rho^n t_n respectively; the errors are at most 3q^n,9q^n,3q^n because |H|<=9 on the outer circle. Also mu_n,tau_n<=3 and nu_n<=2mu_n<=6 for n>=1 (P<=C<2).

Exact symmetrization gives
nu_(n+1)mu_n-nu_n mu_(n+1)
= (1/2) int int (yz)^n (y-z)(P(y)-P(z))h(y)h(z) dy dz.
For mu_(n+1)tau_n-mu_n tau_(n+1) the analogous factor is (y-z)(J(z)-J(y)). All integrands are nonnegative. On the two ordered rectangles I x J and J x I from the original proof, for n>=200, (yz)^n>1/4096, h(y)h(z)>=1/(800n), separation >=1/(2n), each side length 1/(2n). Indeed (1-2/n)^n>e^-4>1/64. Thus the first moment determinant exceeds 1/(2*800*4096*16*n^5)>2^-27 n^-5; the second exceeds 1/(12*800*4096*16*n^5)>2^-30 n^-5.

For the first actual determinant, the six error terms total <=144 q^n (each product expansion contributes <=18+27+27=72 times q^n); for the second <=54q^n. The two integer inequalities
2^36*200^5*771^200 < 1000^200,
771*201^5 < 1000*200^5
propagate 2^36*n^5*(771/1000)^n<1 for every n>=200. Consequently both errors are strictly below their positive lower bounds. Positive normalization factors rho^(2n+1) do not change signs. This proves both infinite tails.

### Finite and limit closure

Independent exact product enumeration through size 301 proves the required finite comparisons and the listed exceptional cross-determinants. The exact recurrences are 2t_n=sum_{j=0}^{n-1}f_j f_(n-1-j)+[n odd] f_((n-1)/2) and n f_n=sum_{k=1}^n f_(n-k)sum_{d|k} d t_d, with f_0=1,t_0=0. They uniquely determine the tables; all denominators are positive by the singleton forests and rooted paths.

Since h is positive throughout (q,1), normalized moment measures y^n h(y)dy/mu_n concentrate at 1: any interval [a,b] above 1-delta has positive mass and gives mu_n>=c a^n, while the mass below 1-delta is O((1-delta)^n). Also q^n=o(mu_n). Hence rho^n t_(n+1)/(rho^n f_n) tends to P(1)=C and rho^n t_n/(rho^n f_n) tends to J(1)=sqrt(rho). Both mixed ratios tend to C. Strictly increasing tails imply strict upper bounds by C. The early r_0,r_1,r_2<=3/2<C; the early s_3,...,s_6<1.9<C by the displayed source coefficients. s_1=1, s_2=2 and C<2 give the unique global maximum for s_n. This completes both all-order theorems.

## Formal boundary and reproduction

The original 597 finite determinants are already kernel-verified by A28's precise recurrence bridge; A88 kernel-verified its shifted mixed-ratio companion. A39 independently checked the original and both mixed signs with exact integers, including rational radius bounds. A39's new strict Lean checks all pass (11 reported declarations; only propext, Quot.sound, Classical.choice; exceptional table identities and moment constants axiom-free). The finite certificate proves the exact three recurrence identities through 201 and both mixed determinants for every index below 200 for arbitrary sequences satisfying those recurrences. The rational radius bracket, early-ratio bounds and infinite scalar tail are also kernel-checked. The slit-plane analytic arguments and combinatorial species interpretation are mathematical prose, not claimed fully formalized. No independent review of the new unshifted companion is yet recorded.

Reproduction in the dossier, using Lean 4.36.0-rc2 (Std only):
```sh
cd problems/kim-park-locally-colored-forest-inequalities
mkdir -p /tmp/signed39
cp formal/Bridge39.lean formal/Scalar39.lean formal/Radius39.lean /tmp/signed39/
python sims/mixed39.py --template formal/Data39.template --lean-out /tmp/signed39/Data39.lean
cd /tmp/signed39
lean --error=hasSorry -DwarningAsError=true -o Bridge39.olean Bridge39.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true -o Data39.olean Data39.lean
lean --error=hasSorry -DwarningAsError=true Scalar39.lean
LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true Radius39.lean
```
Exact source blobs: checker fe4bcc9f5fe2e66a8442bd575a0fc1728a1f0c89; Bridge39 f976dc889769b93d751be02e0e0813951227c8fa; template e2d11f7a6a76d5fedad2ef30ce3690aadfa601a2; generated Data39 6df47b6376427031d93dbd6dfd56bd2edd8f5060 (deterministically regenerated from the checker and template, not stored separately); Scalar39 8cac61f160f841d9aa08fc4db4ac56bfdf1a2f17; Radius39 f97fb63650a8da022bab35b8c1b89e9e33f99498. All 597 original signs, 600 mixed comparisons, exact recurrences and rational tests passed independently in Python. The finite Lean module using balanced lookup trees and kernel-reduced Boolean list checks compiled in 16.66 s using about 1.12 GB RAM. An initial direct array/Fin proof was stopped due to inefficient reduction; the replacement passed without native_decide or sorry.
