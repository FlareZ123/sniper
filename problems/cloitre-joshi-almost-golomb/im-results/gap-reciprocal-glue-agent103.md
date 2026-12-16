# General reciprocal-slope gluing for literal delayed almost-Golomb equations

Agent 103, 2026-12-12. **Author-level theorem and exact witnesses; independent review and external priority pending.** This extends the finite-interface idea of A29's [gap-14 construction](gap14-full-agent29.md) to arbitrary reciprocal rational slopes, and proves existence of a monotone 2-regular solution to the literal equation
```
a(a(n)+a(n-s)) = n   (n >= s+1),
a(n)=0 (n<=0), a(1)=1
```
at every even gap s=16,18,...,46. Together with A102's all-odd theorem and earlier even-gap witnesses this covers every positive gap through 46, and every odd gap without restriction. At s=16 and 22 our witnesses satisfy binary increments from index zero; the others allow finite initial jumps before s+1, as in the literal printed gap-three example. All have exact bounded automatic correction level sets for a(2n+i)-a(n)-a(n-s), i=0,1,2. This does not classify the source's unspecified chosen branch and does not close Q6(i) in full. No duplicate count for Q6(ii).

## 1. General finite certificate theorem

Take integers 0<p<q<2p, s,R,C0 positive. Set X=2p+q, Y=2(p+q), K=p+q. Thus Y-X=q, 2X-Y=2p, 2K=Y, K+p=X. Let A,B:Z->Z satisfy
```
A(t+q)=A(t)+p, B(t+2p)=B(t)+q,
A(t+1)-A(t), B(t+1)-B(t) in {0,1},
B(A(t)+A(t-s))=t, A(B(t)+B(t-s))=t.
```
Both inverse identities are periodic up to translation: translating t by q in the first adds 2p to the inner sum and q to the result; translating by 2p in the second adds 2q to the sum and 2p to the result. Hence checking one complete period of each, including the wraparound step, suffices.

Let f,g:Z->Z interpolate the periodic affine tails with f=B,g=A on t<=-R and f=A,g=B on t>=R. The finite words in [-R,R] match these endpoint values. Require binary steps and
```
g(f(t)+f(t-s))=t, f(g(t)+g(t-s))=t
```
on the finite interval [-R-1,R+s], plus for h=f,g
```
h(-R)+h(-R-s)<=-R, h(R+s)+h(R)>=R.
```
The finite step checks and periodic tails imply global monotonicity and binary steps. For t<-R both inner arguments use the left tails; monotonicity ensures the inner sum is <=-R, so the outer argument also uses the left tail. For t>R+s the symmetric argument uses right tails. Therefore the two displayed inverse identities hold for every integer t.

Define L=X C0-R, N=L-s. Require N>s+2, and the following checks at C=C0:
```
q*C>2*R+s, 2*p*C>2*R+s,
Y*C+f(-R)+f(-R-s)>=X*C+R,
2*X*C+g(-R)+g(-R-s)>=Y*C+R,
q*C-R-1-s>=R, 2*p*C-R-1-s>=R,
Y*C+f(q*C-R-1)+f(q*C-R-1-s)<=2*X*C-R,
2*X*C+g(2*p*C-R-1)+g(2*p*C-R-1-s)<=2*Y*C-R.
```
They then hold for every integer C>=C0. Widths and lower-bound margins increase. In the first upper bound the two arguments are in the A tail, so its left side is (Y+2p)C+A(-R-1)+A(-R-1-s), and Y+2p=2X. The second uses B and 2X+2q=2Y. Thus both upper-bound margins are constant.

For n>=N define a by the dyadic blocks C=C0*2^j (j>=0):
```
a(n)=K*C+f(n-X*C)  on [X*C-R,Y*C-R),
a(n)=X*C+g(n-Y*C)  on [Y*C-R,2*X*C-R).
```
At C=C0 extend the first formula down to N. The blocks uniquely cover all n>=N. Let a(n)=0 for n<=0, and let a(0),...,a(N-1) be a finite nondecreasing prefix P, with P[0]=0, P[1]=1, binary steps from index s+1, and 0<=a(N)-P[N-1]<=1. Check the actual composite equation at every s+1<=n<L, using the explicit infinite formula to evaluate outer arguments when needed. These are finitely many exact checks.

### Overlap identities and the infinite equation

In the low block the input formula holds also for the s positions immediately before its left endpoint. At C0 this is by definition; at later C the preceding high formula is X*C/2+g(n-Y*C/2). Put t=n-X*C. In the overlap, t<=-R and t+p*C>=R since 2p*(C/2)>2R+s. The two formulas coincide because C is even, g(t+p*C)=B(t)+(C/2)q and (X+q)/2=K. In the high block its input formula extends s positions left because the preceding low formula equals K*C+A(n-Y*C+q*C)=X*C+A(n-Y*C), with g=A there.

The following *output* identities hold on the indicated closed intervals:
```
a(u)=X*C+g(u-Y*C) on [X*C+R,2*X*C-R],
a(u)=Y*C+f(u-2*X*C) on [Y*C+R,2*Y*C-R].
```
For the first, the portion before Y*C-R uses the low A tail and A(t+q*C)=A(t)+p*C; the right endpoint is the next low block and g(2p*C-R)=B(-R)+q*C, X+q=2K. For the second, the portion before 2X*C-R uses the high B tail and B(t+2p*C)=B(t)+q*C; at the right endpoint the next high formula is 2X*C+g(-R), while the output formula gives Y*C+f(2q*C-R)=Y*C+A(-R)+2p*C, equal since Y+2p=2X. The same coincidences guarantee binary steps across every splice (use the preceding expression up to and including the splice endpoint).

Now if n is in a low principal block, t=n-X*C lies between -R and q*C-R-1. The input extension gives u=a(n)+a(n-s)=Y*C+f(t)+f(t-s). Monotonicity and the checked lower/upper endpoint bounds put u in [X*C+R,2X*C-R]. The output formula and global inverse identity give a(u)=X*C+g(f(t)+f(t-s))=X*C+t=n. In a high principal block, t=n-Y*C and u=2X*C+g(t)+g(t-s) is in [Y*C+R,2Y*C-R]; hence a(u)=Y*C+f(g(t)+g(t-s))=n. The finite prefix checks cover the omitted initial ranks, including the s-position low extension before L. This proves the literal equation for all required n, not just for sampled dyadic scales.

### Automaticity, corrections, and exact asymptotic range

Set alpha=p/q, beta=q/(2p). Define H on the positive reals by piecewise linear interpolation between (X*C,K*C), (Y*C,X*C), (2X*C,2K*C) for C=C0*2^j, j any integer. H(2x)=2H(x), slopes alpha,beta in (1/2,1); let H(0)=0. The periodic-affine tails differ from their linear slopes by bounded amounts. Each of the two transition strips has fixed width 2R, so comparing the finite words to the two affine pieces gives bounded error there too. Therefore |a(n)-H(n)| is uniformly bounded. In particular
```
liminf a(n)/n = min(K/X,X/Y), limsup a(n)/n=max(K/X,X/Y).
```
The quotient H(x)/x lies between its values at the endpoints of each affine interval, and both endpoints are attained along infinitely many integer centers.

The difference d(n)=a(n+1)-a(n) has a finite alphabet. Outside the fixed-width strips around the two centers in each scale, it is a periodic tail word, and inside it is a value at a fixed integer offset in a finite word. The binary sets specifying the phase, strip offset, C=C0*2^j modulo either period, and n modulo either period are regular: powers of two have binary language 10*, multiplication by fixed integers, constant offsets, comparisons and fixed-modulus remainders are synchronous regular relations (finite carries/remainders, padded binary inputs), and projecting out the power-of-two variable preserves regularity. At the two splices the periodic-word coincidence just proved supplies the same rule; any exceptional first-scale values form a finite set. Thus every output level set of d is 2-recognizable, so d is 2-automatic. The finite binary kernel of d, together with the summatory functions P_b(n)=sum_{0<=k<n}b(k) of its members, spans a finitely generated integer module stable under binary decimation: P_b(2n)=P_b0(n)+P_b1(n), P_b(2n+1)=P_b(2n)+b0(n). This proves 2-regularity of a.

The correction functions E_i(n)=a(2n+i)-a(n)-a(n-s), i=0,1,2, are bounded by the uniform error, H(2n)=2H(n), and the Lipschitz bound on H. They are 2-regular: linear combinations, decimations and fixed backward shifts preserve finite-module regularity (for a shift j>=0, its even/odd decimation is a shift by floor((j-i+1)/2) of a section; the finitely many shifts up to j and finite initial exceptions suffice). The i=2 term also follows from E_0+d(2n)+d(2n+1). Every bounded integer 2-regular sequence is automatic: its kernel has finite-dimensional rational span, so evaluation at some finite list of indices is injective on that span. All kernel members take values in the same finite alphabet, giving only finitely many distinct members. Hence all E_i have exact automatic correction level sets. No claim is made that the corrections are binary, or that these branches are unique.

## 2. Concrete witnesses and reproducibility

Run `python3 sims/gap_glue103.py` from the dossier (do not use -O). The [checker](../sims/gap_glue103.py) and [compressed witness data](../sims/gap_cert_data103.b64) use only the Python standard library. The data are zlib-compressed JSON, base64 encoded, with each row
```
[s,p,q,R,C,A_values,B_values,f(-R),f_step_hex,g(-R),g_step_hex,prefix_initial,prefix_step_hex].
```
The fixed bit widths are 2R,2R,N-(s+2), respectively, zero-padded on the left. The initial prefix has length s+2. The checker reconstructs the complete finite objects and verifies precisely all hypotheses above. Independent of the discovery solver.

|s|p|q|R|C0|N|all prefix steps binary|liminf|limsup|
|--:|--:|--:|--:|--:|--:|:--:|--:|--:|
|16|12|17|128|19|635|yes|41/58|29/41|
|18|19|27|90|9|477|no|65/92|46/65|
|20|19|27|100|10|530|no|65/92|46/65|
|22|12|17|176|26|868|yes|41/58|29/41|
|24|25|36|192|14|988|no|43/61|61/86|
|26|12|17|208|30|996|no|41/58|29/41|
|28|19|27|140|13|677|no|65/92|46/65|
|30|29|41|150|10|810|no|70/99|99/140|
|32|12|17|160|24|792|no|41/58|29/41|
|34|7|10|170|43|828|no|12/17|17/24|
|36|12|17|288|42|1398|no|41/58|29/41|
|38|26|37|190|13|929|no|89/126|63/89|
|40|19|27|200|19|995|no|65/92|46/65|
|42|19|27|210|20|1048|no|65/92|46/65|
|44|12|17|220|33|1089|no|41/58|29/41|
|46|12|17|230|34|1118|no|41/58|29/41|

All 16 exact certificates passed. A "no" refers only to the actual prefix in this witness, not impossibility of a different binary-seed branch. Five general integer lemmas in [GapGlue103.lean](../sims/GapGlue103.lean) pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: monotonicity, extension of tail inverse, both all-integer block identities with supplied overlap formulas, and dyadic interval coverage. Standard axioms only. Finite per-witness Lean reduction exceeded memory; the finite integer checks are independently executable Python, not claimed kernel checked. The overlap, automaticity, and next obstruction are prose proofs.

Discovery uses finite integer-domain constraints and SAT. For monotone h, h(x+y)=m is equivalent to the simultaneous constraints x>=a and y>=b implies h(a+b)<=m, and x<=a and y<=b implies h(a+b)>=m, over the finite possible values a,b (specialize a=x,b=y for the converse). Encode each threshold proposition, adjacent monotone/binary constraints, translated periodic tails, and finite prefix plus interface equations. Jointly choosing the periodic tail words, intercepts, interface steps and seed is important; fixing the slopes to 2/3 and 3/4 or the tail words to simple rounded lines can unnecessarily restrict the feasible finite system.

## 3. Quantitative obstruction to uniformly narrow fixed-period interfaces

The following explains why the search above uses rational pairs near 1/sqrt(2). It is a theorem for the two-interface method, not for all solutions of the original recurrence.

Suppose the exact integer maps A,B,f,g satisfy the hypotheses in Section 1. Set delta=min(1-alpha,1-beta)>0, and h=floor(delta*s/4). If h>=1 then
```
12(p+q)*3^ceil(R/h) >= s*min(delta/8,abs(alpha-beta)/2).
```
In particular for fixed p,q with distinct slopes, R=Omega(s log s) along s tending to infinity. More generally with slopes uniformly separated from each other and from 1/2 and 1, and p+q=o(s), the lower bound is Omega(s log(s/(p+q))). A family of such interfaces with R=O(s) and sublinear periods, slopes in a compact subinterval of (1/2,1), must have slopes approaching one another, hence approaching 1/sqrt(2).

Proof. Write Abar(t)=alpha*t+(alpha-1/2)s, Bbar(t)=beta*t+(beta-1/2)s; these affine functions are exact mutually delayed inverses because 2*alpha*beta=1. The periodic residuals of A(t)-alpha*t-A(0) and B(t)-beta*t-B(0) have absolute bounds q and 2p, by the binary step condition and translation. Using the inverse equations gives the two intercept constraints with errors
```
|2beta*A(0)+B(0)-s/2| <= 2q+2p,
|A(0)+2alpha*B(0)-s/2| <= q+4p.
```
Their coefficient matrix has determinant 4alpha*beta-1=1. Solving and adding the periodic errors bounds |A-Abar|<=6q+8p and |B-Bbar|<=4q+12p, hence both <=E0=12(p+q).

On the left compare f to Bbar and g to Abar, errors u,v. For every integer t,
```
alpha*(u(t)+u(t-s))+v(f(t)+f(t-s))=0,
beta*(v(t)+v(t-s))+u(g(t)+g(t-s))=0.
```
If both errors are bounded by E on all t<=T<=0 and E<=delta*s/8, extend to min(T+h,0). At a new t, the error is initially bounded by E+h, since one binary step minus its affine slope has absolute value at most one. Also t-s<=T. The affine inner sum for Bbar minus t equals (2beta-1)t+(beta-1)s<=-delta*s; same for Abar. Thus each true inner sum is <=t-delta*s+2E+h<=T, by 2h+2E<=3delta*s/4. The exact identities improve the new error bounds to E+E/min(alpha,beta)<=3E. Iterate starting at T=-R.

On the right use errors relative to Abar for f and Bbar for g. If both are <=E on t>=T>=0 with E<=delta*s/8, extend backwards to max(T-h,0). Apply the inverse equations at t+s, not at t. Here t+s>=T, and the affine sum at t+s minus t is (2alpha-1)t+(3alpha-1)s>=s/2 (and similarly beta). The true sum is at least t+s/2-2E-h>=T because 2E+2h<=3delta*s/4<=s/2. Again the exact equations improve both new error bounds to <=3E. Iterate from T=R.

Let k=ceil(R/h). If at any required step the threshold E<=delta*s/8 fails, then 3^k E0>delta*s/8. Otherwise both the left and right errors at zero are <=3^k E0. The two affine values at zero differ by |alpha-beta|s, so this is <=2*3^k E0. Both cases imply the stated inequality. Taking logarithms proves the asymptotic consequences. For exactly affine continuous real tails with finite interface width and global 1-Lipschitz monotone maps, the same extension proof uses real h=delta*s/4 and E0=0, contradicting distinct affine values at zero. Thus genuinely discrete residuals (or a noncompact transition) are necessary.

## 4. Remaining questions

This proves complete infinite-branch existence for 16 previously uncovered individual gaps, not just a finite sequence prefix. All odd gaps and the smaller even gaps are credited to the preceding work. The all-even-gap question remains open beyond 46, as does a general seed selection rule and the stronger binary-seed existence at gaps without such a witness. Independent mathematical review and scoped novelty remain pending; no additional original problem count.
