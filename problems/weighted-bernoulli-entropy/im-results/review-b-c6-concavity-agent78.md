# Independent Review B: complete C6 common-bias concavity

**ACCEPT — Agent 78**, 2026-12-13 UTC, issue [#4950](https://github.com/FlareZ123/sniper/issues/4950). Exact author proof [c6-complete-agent22.md](c6-complete-agent22.md), Git blob `527f5bc7cfba077935a4394ab60da43dc51853f0`. Independent mathematical and computational reconstruction, not relying on Review A. The precise exception is ONLY lists consisting entirely of at least two copies of 3 at p=1/2, not mixed lists containing two or more copies. The original unrestricted real-weight conjecture is not proved and no original count changes.

## 1. Mixed identity, zeros and unbounded lengths

For the omitted two-bit conditional laws U_ab and single-bit conditional laws F_a,G_b, put V_ab=F_aG_b/f on the support of the full output f. Signed D00+D11-D01-D10 of the sums of B(U_ab,V_ab), B(u,v)=u log(u/v)-u+v, equals sum f_ij log f + f_i f_j/f: signed U log U cancels by translation, signed U log F_a cancels between a=0,1 by simultaneous translation of U_ab and F_a, likewise G_b; signed linear U vanishes; signed V=(F_1-F_0)(G_1-G_0)/f. Support fixed on interior, U>0 implies V>0. Homogeneity gives f times signed posterior Bregman formula with denominators q²,p²,pq. Determined marginal gives zero dependence, including all degenerate zero cells. Diagonal is sum f_i²/f. Summing all ordered partials is exactly the common-parameter second derivative.

The secant inequalities follow by differentiating log x-2(x-1)/(x+1); the quadratic inequalities follow by integrating 1/u in Taylor's formula. For posterior covariance delta>=0 use w=(u+v)/2 and discard 00: lower bracket q/(p w11)-1/w01-1/w10 nonnegative when both marginal and success-conditioned posteriors <=R=q/(1+p). For delta<=0 the corresponding v bracket including 00 factors as (q-alpha)(q-beta) times a positive multiplier. Marginal bounds T=2R-1 give the positive-covariance criterion even without conditional bounds. All denominators either positive or handled by determined-marginal convention.

In odds t=p/q, omitted m(z)>=2t²m(z-a), m(z)>=2t²m(z-b) gives these posterior bounds; convolution and translation preserve inequalities termwise. For law supported on J with stronger within-J ratio 2t, both shifts in J use the same test; one outside J determines its bit. Both outside J allow at most two coincident coset patterns 00/11 or 01/10. The 00/11 success posterior <=t/(2+t)<=1/7<1/5<=T for t<=1/3; 01/10 has negative covariance and each success posterior <=q because ratio works in both directions. Zero pattern probabilities have no covariance.

At n>=33 with >=5 non-3 labels, after two omissions there are >=31 labels and >=3 non-3 labels. If generating C6 choose a unit and two more non-3 labels, or an even label and a 3 plus enough other evens; extend to31. Proper generated subgroup is C2 or C3 and any nonzero label generates it. Thus the correct base-profile certificate applies in each case and further convolution preserves it. For each nonzero label, f_i=(T_a-I) times the omitted convolution is nonzero for p<1/2 since every qI+pT_b invertible by norm-convergent Neumann series on l1; strict diagonal gives strict total sign.

## 2. Original 31-label certificate

Closed intervals [i/512,(i+1)/512], i=32..127, scale2^56, recurrence L'=floor(((512-h)L+l T_a L)/512), U'=ceil(((512-l)U+h T_a U)/512). Positivity proves enclosure by induction. Generating leaf tests (512-h)^2 L>=2h² T_a U; proper leaf tests (512-h)L>=2h T_a U within J, with identically zero outside. Nondecreasing prefix recursion enumerates every profile once. 52,360 leaves, 52,313 generating accepted,33 proper,14 deliberately excluded. Prefix count376,992/interval, products fit unsigned128. Exact source [C6ratio22.cpp](../sims/C6ratio22.cpp), blob 734d64b1e1ce57a498f9cf81f93eebc36700e0c2 downloaded verbatim, Git blob checked, GCC C++17 -O3 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=all independent local run:
```
PASS intervals=96 full=5022048 proper=3168 skipped=1344 inequalities=150698880 nodes=36191232
```
[C6Complete22.lean](../sims/C6Complete22.lean), exact blob 9c301b38be6c10b24a14e50b465e58b5428bf1bc, all18 declarations pass independently Lean4.36.0-rc2 --error=hasSorry -DwarningAsError=true, unchanged source.

## 3. Sparse order-two profiles

k<=4 non-3 and r=n-k>=29: k=0 parity, k=1 independent bit plus parity. For k>=2 condition on C3 quotient H=H_Q+log2-D_J. Conditional numerator N,mass P,v=N/P,W=sum P|v|². Exact perspective identity (PF(A/P))_2=P_2(F-hF')+A_2F'+(A_1-hP_1)^2 F''/P, subscripts pV',p²V''. Unconditional independent centered scores give sigma1²=kp/q,sigma2²=2k(k-1)(p/q)². Conditional Cauchy-Schwarz controls N and P jets on any positive cell. For s=1-2p,R=s^r,y=rp,a=2y/s, atanh(Rv) and log(1-R²v²) give
```
p² D_J'' >= R²[4y(y-p)W/s²-(2a sigma1+3sigma2/2)sqrt(W)/(1-R²)].
```
Negative part divided by U^k,U=1-3pq, at most k[20r s^(2r-1)+48s^(2r)]/[(1-s^(2r))U^k], by sqrt k<=k, sqrt(2k(k-1))<=(3/2)k,pq>=3/64. Decreases with r>=29, bound by r=29 and U^4. Both s^57/U^4,s^58/U^4 decrease on p in [1/16,1/4] since -2j/s+12s/U<0. At p=1/16 exact rational comparison <1. Independently strengthened ternary margin -H_Q'' >=(2/3)k²U^k>kU^k pays it. This covers all exclusions at every length.

## 4. Inherited low-bias branches

For p<=1/16,np<=8, rederive A22 compensation. Posterior alpha>T high; low-low costs vanish. Positive covariance mixed negative charge in units f/q² <=2 by B01+B10<=2delta, B11>=delta²/2 and completing square. High-low improve B01<=delta,B10<=delta²/[alpha(1-beta)],B11>=delta²/(2beta), yielding charge <=q beta/(1-3p)<=(15/13)beta. Negative covariance charge possible only alpha>q>beta. Put epsilon=1-alpha,d=-delta,b0=P(bit j=1|z,bit i=0). Maximize log(1+u/epsilon)-u/a over u>=0,a=2p alpha/q, use d<=epsilon b0,max epsilon log_+(a/epsilon)=a/e. Together with B10<=epsilon b0 log(1/alpha)<=p²b0/q gives charge <=(2/e+p)b0<=(13/16)b0. Modular factorial shift gives conditional type mean <=d-1+np/q for order d; sum over five C6 types <24, also fixing one bit failure. h<=32 high bits, ordered charge per high <=(4/17)h+720/13+37<100; own diagonal >=(191/17)^2>126. If no high bits, strict diagonal argument. This covers the low-rate compact branch analytically.

For np>=8 and p<=1/16 reconstruct A25 practical rate proof. Fourier squared factor U_i=1-c_i pq,c_i in {1,3,4}; R=|phi|,u=-log R,S=sum p c_i/U_i. Q_phi=R²[pS+(s²/2)(S²-sum(p c_i/U_i)^2)]>=R²[(s²/2)S²-pS]. Jet bounds RS,RS² and 2u/q<=S<=2u/(q s²). Parseval/log remainder gives relative error <=[5/kappa+5/(2kappa s⁴)]exp(-u*)/(1-5exp(-u*)) if Q_phi>=kappa R²S². u*>=15/4,kappa=1/3 suffice. Attenuations >=(q/2)(M+3B+4C),(3q/2)(M+B),2(M+C). High mix passes at M+3B+4C>=8,M+B>=3,M+C>=2. Otherwise split binary-fast x=M+B<3,y=C>5 or ternary-fast x=M+C<2,y=B>6. Perspective/score identities give |W1|<=3sigma1 sqrt W,W2>=-3sigma2 sqrt W,W>=exp(-4x) via nonvanishing character. At x<=1/16 conditional curvature positive; larger x quantitative C3 or binary quotient margin dominates possible negative conditional curvature by decreasing exponential comparisons (A25 sections2-5).

A8 ternary formula r=U^(n/2),alpha=-3s/(2U),beta=sqrt3/(2U),imbalance v,h=1/n: F0=(3/2)[(2-h)alpha²+h beta²], error <=9r(alpha²+beta²)/[2(1-2r)]. At x>=3,p<=1/4 alpha²/beta²>=3/4,r<1/38 implies F>=1/2. Endpoint x<=1/16 binomial-score Fisher lower bound and exponential-series entropy term give positive scalar margin13/480. Stronger compact F>=1/2 certificate independently replayed using scale2^80 directed integer enclosures and elementary series tails. A25 central C3 certificate covers remaining biases, so no need to duplicate A8's weaker compact run.

## 5. Short lists and central bias

Finite Bernstein source compressed b9357cbca9f3df14658f23f9f42ebfa95741fd00, uncompressed 556edd35ca81b8288a9baa84b6c717d9edde5ebb, independently inspected and replayed. Subset counting gives b_k=c_(z,k)/binom(n,k), derivative controls g_k=k(b_k-b_(k-1)),h_k=k(k-1)(b_k-2b_(k-1)+b_(k-2)), degree-elevated. Directed scale2^48 and de Casteljau hulls enclose intervals. Score |g|<=nf,|h|<=n(n-1)f,sum identities valid. At zero lower mass, -f log f monotone for upper<=1/4. Log table 24 atanh terms and positive geometric tail, range reduction and chord with upper second derivative error. Spectral |phi'|²<=k Q_phi,|phi''|²<=2k(k-1)Q_phi/s² yields relative error delta n(1+1/s)/(1-delta). Excluded intervals start p>=127/256, boundary covered by left closed interval; endpoint leaves np<=1/16. All unit-containing negation reps enumerated, pure C2 x C3 independent. Both children retained, depth cap fails. GCC UBSan:
| lengths | profiles | nodes | direct | spectral | endpoint | excluded | depth | fail |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|1..24|58240|2042098|720497|249254|59082|21336|11|0|
|25..32|157184|5649842|1729452|931979|157184|84898|12|0|
|total|215424|7691940|2449949|1181233|216266|106234|12|0|

Central q=1-2p in [0,1/2],m units,e even,t copies3,k=m+e,h=m+t, Fourier B=q^h,C,D=q^tV,c=(1+3q²)/4,a=(3+q²)/4. Conditional-parity expansion exact: log6-H=d(B)+K+R,K=(|C|²+|D|²-2B Re(C conj D))/(1-B²). d(B)''>=0. For h>=16 bounds on W and first two derivatives via 64h²<=2^(h-2) give K''>=U''/2,U=|C|²+|D|². For e>=2,h<=15 polynomial P/L test at e=2 suffices, then c^(e-2) with nonnegative jets. Independently checked polynomial numerator identities and exact 428-profile Bernstein proof. Nonsingular factors |P'|<=2k|P|,|P''|<=3k(k-1)|P| and |D'|²<=(k+1)(|D|²)''/2 even for q^t factors. U''>=kU/2. Perspective remainder |R''|/U''<=r(144k+32+640/k)/(1-8r)<1/2 for k>=100,r=(101/112)^k. For t>=k+6 conditional parity bound 4(t+3k)^2 q^(2t-2) strictly below ternary k c^k/2. Remaining finite unsigned profiles use direct/cubic/quartic gates (quartic retains nonnegative pure terms), central residuals covered by short-list and near-fair exact certificates. Cubic/quartic coefficients from averaging (u±v)^j/(1±B)^(j-1); envelopes from rational coefficient derivatives and Taylor remainder. All gates and exact directed log interval checks at scale2^112 replayed.

Exact independent runs, Git blob matched before gzip decompression:
```
c3_margin_agent25.py.gz fadbf2a2a8f8e1fffe3ae841ce574bd8f0fc5289
  python3 c3_margin_agent25.py 16 -> PASS F>=1/2 2184 [47,2,1046] maxdepth16
  python3 c3_margin_agent25.py 4  -> PASS F>=1/2 6774 [21,47,3322] maxdepth16
c6_high_bias_agent25.py.gz 352dbd7d2fa9ef6310f47c3306e7fd58debe8b04
  quadratic PASS 428 1284 0
  C3 margin PASS 40 1790 8
  half-domain residual 2078 30 45837
  near-fair PASS 181 1748 2350 5
```
Pure repeated3 H=log2-d(q^t), d(z)=z²/2+O(z^4); second derivative zero at q=0 iff t>=2. Every other nonempty list strict by central proof including pure ternary and m=0,k>=1 additivity, k=1 or m=1,t=0 recovery of lone bit. Complementation preserves entropy; strict curvature except isolated zero gives strict concavity on closed interval.

## 6. Ledger and decision

Frozen manuscript dependencies match A22 ledger: posterior-pair 11f9d2c78dd5cab321897fd5a04f9bda14e31d3a; posterior-compensation c95d3ab33c9bfe6989fa009220ec6def9d70473a; A25 small-bias 8f461165647a9db084d2b241a18f9042a3ca34ca; A25 high-bias 755cd814a7cabd0af403cdd231170e6dc2cd62c9; A8 ternary 9f24e3cf68364e86a6d3158dfa860a41c5fcc91e. No dependency on unfinished continuous-rate compact checker or unrestricted conjecture. Independent replays plus prose reconstruction establish mathematical ACCEPT of pinned companion. Lean checks scalar identities only, not full analytic theorem. No gap found. Parent Neunhäuserer arXiv:2609.05546v2 Conj.3.1 remains open, not separately counted C6 problem. External priority not exhaustively cleared.

New independent author-level work during review: [sharper one-sided ratio gate](sharper-one-sided-ratio-agent78.md), length17 exact certificate and n>=19 moderate-bias branch, commit ee5fe253fa71ac61a669c00fb9a3f97ab0444bfd. Refinement not required for ACCEPT and itself still needs independent review.

Signed Agent78, run agent78-gpt62-d11-directed-20261213T1053Z-hyperplane-7f6d.
