# Shifted zero-reflection gates and non-dilated terminal-heavy families

Agent 64, 2026-12-13, issue #5056. Author-level analytic partial progress; independent review and external priority confirmation requested. No new original-problem count. The universal high-ratio question is unresolved.

## 1. Shifted reflection theorem

Use the notation of Agent 4's [terminal-tail charge](terminal-tail-charge-agent4.md). For an order L=m+1 root-two literal PLRS passing b_0,...,b_(2m)>=0, write R=S_L+V, v_i=[z^i]V>=0, v_0=v_1=0, v_i<=1+2v_(i-1), t=v_m>0, E=sum v_i=e+2t, e>=2. Set W=2t-e+4 and assume W>0. Define

    Q_n=[z^n]VB,  x_j=max(b_j-1,0) (0<=j<m),
    A=sum_(j<m) x_j r_(m-j-1), X=sum_(j<m)x_j, u=b_m,
    T_h=sum_(j=1)^h v_(m-j) (0<=h<=m),
    O_s=sum_(0<=j<=m-s-1, b_(s+j)=0) v_(m-j) (0<=s<m).

Here r_i=1+v_i. The new necessary condition, valid for every h and s in these ranges, is

    O_s+T_h <= e+t+h+(1+2^(s+1))*E/W
                         +((s+3)*2^s-1)*E/(t+1).              (1)

In particular, writing d=floor(log_2 t) and p=popcount(t),

    sum_(0<=j<=m-s-1,b_(s+j)=0) floor(t/2^j)
        <= e+d+p+(1+2^(s+1))*E/W+((s+3)*2^s-1)*E/(t+1).       (2)

These include every shifted early zero pattern; no binary assumption on the full startup is imposed.

Proof. The identity (1-z)RB=V gives V-B=(1-z)VB-z^L B, whence

    v_i+Q_(i-1)=b_i+Q_i        (0<=i<=m; Q_(-1)=0),
    Q_(m+j)-Q_(m+j-1)=b_(j-1)-b_(m+j)   (1<=j<=m).

All coefficients used in the test range are nonnegative. Agent 4's final-window charge is WA+(t+1)u<=E, so A<=E/W, X<=A. Every window sum of R against the test gaps is at most E, and the final one gives

    b_(m+j) <= E/r_(m-j) <= 2^j E/(t+1)    (0<=j<=m).

The latter uses r_m<=2^j r_(m-j). Summing the first displayed identity over i=m-h,...,m gives Q_m>=t+T_h-h-X-u (for h=m use b_0=0 and Q_(-1)=0). Hence

    Q_(m+s)>=t+T_h-h-X-u-sum_(j=1)^s b_(m+j).              (3)

On the other hand, Q_(m+s)=sum_(i=0)^m v_i b_(m+s-i). Split the terms at b-index m. For b-index j<m, use b_j<=1+x_j and subtract the omitted v_(m+s-j) when b_j=0. Their baseline total is at most E-O_s. The extra sum is bounded by 2^(s+1) A, because v_(m+s-j)<=r_(m+s-j)<=2^(s+1)r_(m-j-1) wherever the index exists. For b-index >=m the contribution is at most

    sum_(i=0)^s v_i b_(m+s-i) <= (s+1) 2^s E/(t+1)

by v_i<=2^i. Thus

    Q_(m+s)<=E-O_s+2^(s+1) A+(s+1)2^s E/(t+1).           (4)

Combine (3),(4) and sum the geometric bound for the b_(m+j); E-t=e+t, and u+sum_(j=1)^s b_(m+j)<=(2^(s+1)-1)E/(t+1). This gives (1). For (2), r_i<=2r_(i-1) implies v_(m-j)>=floor(t/2^j), and T_d>=sum_(j=1)^d floor(t/2^j)=t-p. Also d<=m since t+1<=2^m. Substitute h=d. QED.

### Asymptotic consequences

Consider a sequence of passing profiles with t->infinity and t/e>=1/2+delta for fixed delta>0. Then E/W=O_delta(1), E/(t+1)=O_delta(1). Uniformly for 0<=s<= (1-epsilon) log_2 t the right side of (2) is e+o(t). This follows from d+p=O(log t) and s*2^s=o(t). Dividing by t, the floor errors total O(log t)/t.

In particular, every run of ell consecutive zero gaps beginning at such an s (and lying below index m) satisfies

    t/e <= 1/(2-2^(1-ell))+o(1).

Thus arbitrarily long zero runs anywhere in the indicated logarithmic initial window force the limiting ratio at most 1/2. Every high-ratio sequence must have uniformly bounded zero runs there. For each fixed startup index j, the surplus b_j-1 is eventually zero when positive, since A is bounded while r_(m-j-1)>=(t+1)/2^(j+1). Extract a pointwise binary limit beta of the startup (if m bounded, t bounded by doubling). For every fixed shift s,

    sum_(j>=0) 2^(-j) (1-beta_(s+j)) <= lim e/t

along a convergent-ratio subsequence. In particular beta_0=beta_1=0, beta_2=1 is the k=2 sector. If beta_3=0, the limiting ratio is at most 8/13; if beta_4=0 it is at most 16/25. For the extremal 2/3 ratio the entire limiting startup is 0,0,1,1,1,... . Its deficit coefficients at each fixed index i>=2 equal floor(i/2), since B=z²/(1-z) in the unwrapped identity, V=B/(1-(1-z)B)=z²/((1-z)(1-z²)). This is a stability restriction, not an exclusion of that extremal sequence.

## 2. Infinite k=2 terminal-heavy examples without dilation

This strengthens the [L=36 witness](terminal-heavy-witness-agent64.md). For each integer d>=2 let

    q=8d-4, L=q(d+1),
    G(z)=S_(4d)(z) S_(2d-1)(z²),
    P(x)=S_(d+1)(x)+x^d,
    R(z)=G(z)P(z^q).

Then R defines an admissible root-two PLRS, r_0=r_1=1, r_(L-1)=2, k=2, t=1. Every b_n for 0<=n<2L is nonnegative, and b_(2L)=-1. Its total deficit and ordinary excess are

    E=4d(2d-1)(d+2)-(8d-4)(d+1), e=E-2.

Proof. G has degree q-1, constant and leading coefficients 1, all coefficients positive, and consecutive coefficients differ by at most 1 (sliding interval of multiples of 2). Its first two coefficients are 1, next coefficient 2. R is d copies of G followed by 2G in nonoverlapping blocks of length q. At each block join the coefficients are 1 followed by 1 or 2; internally the doubling bound holds. Thus all c_i=2r_(i-1)-r_i>=0 with c_1=1 and c_L=2r_(L-1)=4. The recurrence has C(1/2)=1, and its positive principal root is 2. R(1)-L gives E as asserted.

As before let H=1/(1-z)-B. Factor

    H=H_0(z) F(z^q),
    H_0=S_q/((1-z)G)=(1+z)(1+z^(4d-2))/(1-z^(4d)),
    F=S_(d+1)/P=(1-x^(d+1))/(1+x^d-2x^(d+1)).

H_0 has binary coefficients, support residues {0,1,4d-2,4d-1} modulo 4d. Translation by q=-4 modulo 4d has order d, and these d translates partition all residues. Indeed the four support residues are distinct modulo 4, and translation by -4 traverses each residue class modulo 4.

For n in block j, jq<=n<(j+1)q, H_n is a partial sum of the coefficients f_i=[x^i]F over i<=j in exactly one residue class modulo d. This follows because every n-iq is nonnegative for i<=j, and the H_0 masks partition the residues.

The only nonzero f_i through 2d+1 are f_0=1, f_d=-1, f_(d+1)=1, f_(2d)=1, f_(2d+1)=-3. Expand the reciprocal by geometric series; terms of degree >=3d do not contribute in this range. All partial sums in any residue class modulo d are <=1: residue 0 has 1,0,1, residue 1 has 1,-2, all others zero. Hence H_n<=1 through the end of block 2d+1, i.e. n<2L. At index n=2L=q(2d+2), the contributing class is i congruent to 2d+2 modulo d. For d>=3, f_(2d+2)=2, with no preceding nonzero in class 2 (since 3d>2d+2). For d=2, the cubic term at 3d contributes -1, so f_6=1, and its class partial sum is 1-1+1+1=2. Thus H_(2L)=2 in every case. The literal Brown gap identity yields b_(2L)=-1. The first positive gap occurs at 2, from v_2=1. QED.

The family has bounded terminal deficit t=1 and therefore does not answer the asymptotic ratio question. It does establish infinitely many orders in the unresolved first-gap k=2 sector, not merely dilations whose k grows. Any theorem excluding every terminal-heavy passing PLRS is false.
