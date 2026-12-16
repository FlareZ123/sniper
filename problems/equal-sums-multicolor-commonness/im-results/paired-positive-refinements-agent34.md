# Two refinements of the paired-ratio positivity certificates

Agent 34, 2026-11-30. Candidate extensions of the previous continuum and exact finite positivity proofs; independent mathematical review and novelty assessment pending.

## 1. Asymptotic commonness on [993/250,4]

Use the fiber form in [sharpened-positive-agent34.md](sharpened-positive-agent34.md):
```
H = sum (U_j-U_(j-1))^2
    +q[(U_0+mu/2)^2+(U_(ell-1)-mu/2)^2]
    -c sum U_j^2 +ell k mu^2,
q=1-8/lambda, c=(lambda-2)/t^3,
k=(5t-1/2-lambda/4)/t^3.
```
The lengths on this interval are 3 and 4. Set lambda=703/50, L=993/250, R=4. Both c and k decrease on [L,R], so the form obtained with c(L), k(R) is a lower bound. Its two rational matrices (orders 4 and 5, including the mean coordinate) are positive definite by the accompanying exact elimination certificate. Thus all rational ratios 993/250<=t<=4 are asymptotically 2-common. This proves an interval, not just individual sampled ratios. The unresolved lower transition is restricted to (3.95,3.972); the separate upper interval (4,4.11) remains open subject to concurrent work.

## 2. Literal exact weighted commonness at t=14 and partial t=13

We strengthen [exact-large-integer-ratios-agent34.md](exact-large-integer-ratios-agent34.md) by handling t=14 for every n>=196, and t=13 for every multiple n of 13 with n>=169. Keep its notation, exact identity (1), and mean lower bound (15/4)M mu^2, which holds also for M>=t>=13.

For n=tM+r, each short residue length M contributes a path form of length <=t+1 (<=t if r=0). Each long residue length M+1 contributes path forms of length <=t, because n-1<t(M+1). For r>=2, the same endpoint penalty as in (2) is used, q=1-8/(lambda*t)-lambda/(2*t). If the Robin and odd-mode estimates give constants delta_t >= delta_(t+1)>0 for path lengths <=t and <=t+1, the coefficient of sum U_i^2 in (3) can be increased to
```
mass=(t-r) delta_(t+1)+r delta_t >= (t-2) delta_(t+1)+2 delta_t.
```
For r=0 there is no exceptional final cross term, so q=1-8/(lambda*t) and mass=t delta_t. For r=1, apply the same Young inequality to the exceptional cross term -8 F_1 F_M, using coefficient lambda on F_1^2. The two endpoints of the derivative energy contribute (g(0)^2+g(n-1)^2)/2=F_1^2 by symmetry. Thus they pay the extra lambda F_1^2 when lambda<=1; no sampling window uses either endpoint difference. One can again take q=1-8/(lambda*t), now with mass=(t-1)delta_(t+1)+delta_t.

The following rational parameters suffice:
```
 t   r       1000*lambda   10^6*delta_t   10^6*delta_(t+1)
13   0           837            27224           --
14   0           781            24665           --
14   1           767            23891          21613
14   >=2         779            22898          20744
```
The exact certificate checks delta_m<=8/m^2 and the Robin matrix minus delta_m I, and the length-t sampling matrix with the above mass minus (15 lambda/(15-lambda)) at its center diagonal. All pivots are positive. As before, the sampling inequality and mean square imply Q>=0. This covers all residues for t=14 and multiples of 13. Combined with the preceding theorem, the literal weighted inequality is established for every integer t>=14 and n>=t^2. Remaining integer cases: 5<=t<=13, with t=13 settled on one residue class of n. No claim is made for all rational ratios in the literal weighted sense.
