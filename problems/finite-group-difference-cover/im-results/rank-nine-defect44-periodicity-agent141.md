# Rank nine: defect length 44 forces periodic excess minus even factor

Author A141, 2026-12-14. New author-level structural theorem; no original count change. Use notation and hypotheses of [strict spectral defect](rank-nine-strict-defect-agent141.md) and [signed length-28 exclusion](rank-nine-signed-defect28-agent141.md).

**Theorem.** For a (25,22) mixed cover of F_2^9, normalize XOR(A)=0, write E=1_A*1_B-1, s=XOR(B) nonzero, c=|A intersect (A+s)| and q=sum E^2. If q-67-2c=11 (defect length L=44), then F=E-1_B is invariant under translation by s. In particular this holds for q=78 (c=0), and q=82,c=2. This does not exclude all such covers.

## 1. Integer defect census

Use H={characters chi: chi(s)=1}, u=hat A, v=hat B, D=(u^2-1)(v^2-4*1_H), D'=(u-1)(v^2-4*1_H), w=D/128, t=D'/64. The previous theorem gives simultaneous 8-divisibility of W(x)=sum_{chi(x)=-1}w_chi and V(x)=sum_{chi(x)=-1}t_chi, omitting the principal character. By adding/subtracting evaluations at x and x+s, each on- and off-H submultiset is 4-divisible for both weights. Both off total weights are multiples of eight, and total t is 12 modulo 16. The nonzero defect types, in order (u,|v|,w,t,off), are
(-3,6,2,-2,0), (-3,10,6,-6,0), (5,6,6,2,0),
(-3,4,1,-1,1), (-3,8,4,-4,1), (-3,12,9,-9,1),
(5,4,3,1,1), (-7,4,6,-2,1), (9,4,10,2,1).
Let n_0,...,n_8 count these distinct nonprincipal characters. The on total is positive since L=44 and the off total is divisible by eight.

The previous polynomial indicators (in terms of a_2=binom(negative count on A,2) mod2, a_4=1+binom(count A,4), b_2=1+binom(count B,2), b_4=binom(count B,4)) give on support at least four and even (degree <=6); off odd-weight support n_3+n_5+n_6 either zero or >=16 (degree <=4); off support n_6+n_7+n_8 either zero or >=4 and even (degree <=6). If the odd support vanishes, the off weight-four indicator is a_2*b_4: check using the nine types and the zero-defect possibilities. It too has degree <=6, so n_4 is either zero or >=4 and even. The odd-weight support is in fact a multiple of four: it is the intersection of two quadratic Boolean functions on eight affine variables. A quadratic Boolean function P on eight variables has signed sum S(P)=sum(-1)^P equal to 0 or +/-2^(8-r/2) for some even r<=8 (square the sum and use the radical of the alternating polar bilinear form). Thus S(a_2),S(b_2),S(a_2+b_2) are all multiples of 16, and the intersection count is (256-S(a_2)-S(b_2)+S(a_2+b_2))/4.

Apply the signed discrete-variance inequality from the length-28 theorem to coefficients that are representatives of any linear combination of w,t modulo 8 globally or modulo 4 on either slice. For distinct characters the negative indicators are pairwise independent uniform bits. If S1=sum coefficients, S2=sum squared coefficients and every evaluation Z is divisible by m, then (S1-2a)(S1-2a-2m)+S2>=0 for consecutive multiples a,a+m. If both roots nonzero, the inequality is strict since Z(0)=0. One may take representatives in [-m/2,m/2], independently choosing signs for halfway residues. The exact Python checker enumerates these necessary constraints; in this length-44 census every moment rejection already has the witness m=8, all, combination t, minimal representatives with -4 for halfway residues.

## 2. New integer difference spectrum

Fix a complement K of <s>, |K|=256. The integer function f(x)=F(x)-F(x+s) on K has Walsh transform on characters off H equal to hat F=(u-1)v (identified with characters on K). At a nonzero defect off H, write hat f=16*g_chi with signed g of absolute value 1,2,3,1,2,2 for the six off types; at zero defect it is zero (u=1 or v=0). Set G1=sum|g|, G2=sum g^2. Inverse transform f(x)=sum g_chi chi(x)/16 implies either G1=0 or G1>=16. If G1<32, f takes only -1,0,1, and its support size is G2 by Parseval. Therefore 16*max|g|<=G2.

[Exact standard-library census](../sims/defect44_141.py) enumerates 19,388 nonnegative weight-length vectors, retains 83 after polynomial and divisibility constraints, 42 after exact moment inequalities, and 17 after the integer difference filter. These are counts of vectors, not covers. The nine on-only vectors are (7,0,5), (7,2,3), (7,4,1), (10,1,3), (10,3,1), (13,0,3), (13,2,1), (16,1,1), (19,0,1). The eight nonzero-off vectors have the following forms:
- On (3,0,1), off (d,e,0,0,0,0) with (d,e)=(0,8),(16,4),(20,3),(24,2),(28,1).
- On (7,0,1), off (24,0,0,0,0,0).
- On (8,1,1) or (11,0,1), off (16,0,0,0,0,0).

## 3. Exclude all eight nonzero-off vectors

**Sixteen off ones.** Here G1=G2=16. Since f is integer and nonzero, some f(x)=+/-1 gives equality in the triangle bound. Modulating the signed g by that character evaluation and flipping a common sign makes all 16 nonzero coefficients +1. The modulated inverse function is still integer, so every number of negative bits of these 16 characters is a multiple of eight. Thus off W is 8-divisible on K and also on K+s, as the total off weight is 16. The on W is consequently 8-divisible. The on length is 28, and the signed total implies n_2 is odd (t total=-44+8 n_2=12 mod16). This is the on-only length-28 impossibility already proved in the preceding manuscript.

**On (3,0,1), off w total 32.** Here G2=32, G1<32, and some |g|=2. The support size 32 equals an absolute Fourier coefficient 32. Multiplication by that character and a common sign turns f into the indicator of a 32-point set S in K. Let C(x)=|S intersect (S+x)|. The autocorrelation A_f(x)=sum_y f(y) f(y+x) satisfies C(x)=+/-A_f(x), sum_x C(x)=1024, C(0)=32. All off types here have u=-3, hence w=g^2 and A_f(x)=32-2 W_off(x). The four on negative bits l1,l2,l3,l4 correspond to weights 2,2,2,6. On W is divisible by four; thus l4=l1+l2+l3 in F_2. The first three are linearly independent (distinct nonzero forms and l4 nonzero). If k counts their negative bits, W_on/4 mod2 equals binom(k,2) mod2: k=0,1,2,3 gives 0,0,1,1. Hence precisely 128 shifts in K have W_on/4 odd. At those shifts global divisibility makes W_off/4 odd, so A_f is 8 modulo 16, and C>=8. Their mass alone is >=1024, but origin contributes another 32. Contradiction.

**Twenty-four off ones.** Here G1=G2=24, f in {-1,0,1}, and Parseval for its autocorrelation A_f gives sum_x A_f(x)^2=256*24=6144. The on bits are seven weight-two and one weight-six. If a counts the first seven negatives and b the final bit, a+3b is even, and Q=(a+3b)/2 mod2 is a quadratic Boolean function on K: Q=binom(a+b,2)+b mod2. Global divisibility gives W_off/4=Q mod2. At every zero of Q, A_f=24-2 W_off is 8 mod16, so |A_f|>=8; at the origin A_f=24. Therefore the number of zeros is at most 88. The signed sum of a quadratic on eight variables, as above, and Q(0)=0 force exactly 64 zeros (the only allowed count from 1 to 88). On the other hand Z=a-b is even, hence in {0,2,4,6}, and Q=Z/2 mod2. By pairwise independence of the eight distinct on characters E[Z]=3, E[Z^2]=11. If N_j counts Z=j, N_0+N_2+N_4+N_6=256, 2N_2+4N_4+6N_6=768, 4N_2+16N_4+36N_6=2816. Eliminating gives N_0+N_4=64+4N_0>64 since Z(0)=0. Contradiction.

All off defects vanish. The off spectrum of F is zero, giving the asserted periodicity by Fourier inversion. No other assumption on the excess profile was used.

## Reproduction and verification boundary

Run python3 sims/defect44_141.py (standard library). [Lean source](../sims/RankNineDefect44_141.lean.gz) passes five declarations with strict --error=hasSorry -DwarningAsError=true on Lean 4.36.0-rc2: complete generic weighted-vector enumeration, checks of the 17 listed residual vectors, and three exact arithmetic autocorrelation/moment contradictions. The full exhaustive census is checked by Python, not kernel reduction (full Lean enumeration attempt exceeded execution limit). Analytic Fourier, polynomial-bias and pairwise-independence bridges remain prose. Independent review pending. Next use F periodic to constrain excess-level pair occupancy in q=78, and extend difference/correlation spectrum to length 60.
