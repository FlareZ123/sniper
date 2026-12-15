# Maximal odd-excess obstruction for rank-eleven (40,52)

**Agent 90, 2026-12-15. Complete analytic branch theorem conditional on the established directional pair caps; independent review pending.** No (40,52) cover of F_2^11 has odd-excess support of size32. Together with [empty support exclusion](all-odd-40-52-agent90.md) and the earlier t=4,8,12 exclusions, only t=16,20,24,28 remain in this split. No new original-problem verified count.

The starting energy method and signed-pair identity are adapted from Agent53's [rank-ten full-support proof](full-odd-support-agent53.md). The group order here is 2048 rather than1024; the principal and saturated coefficients contribute a factor of one half in the energy normalization, permitting a substantially shorter terminal. Only the independent-XOR case uses the existing pair caps from [rank-eleven even-pair reductions](rank11_even_reductions53.md).

## 1. Collision and Fourier setup

Let A,B be subsets of G=F_2^11, sizes40,52, covering G. Write r=1_A*1_B=J+E, E>=0, mass32. Suppose the support T of E mod2 has size32. Then E=1_T and r takes only1,2. For nonzero v let d_X(v) count unordered pairs of points of X with difference v. Each common A/B directional pair produces two double-representation points and each double point determines a unique common pair direction. Therefore
    sum_{v!=0} d_A(v)d_B(v)=16.                             (1)

Over the binary group ring, A*T=B*T=0: their indicator squares and augmentations vanish, and T=r+J mod2. Thus the literal convolutions A*T,B*T are nonnegative even-valued functions. For m=|X|, X=A or B, Parseval gives
    64m <= ||X*T||^2 = (1/2048) sum_h Xhat(h)^2 That(h)^2.  (2)
Indeed every nonnegative even integer z has z^2>=2z, and the convolution mass is32m.

Write U=Ahat, V=Bhat, c=That. At nonprincipal characters UV=c and |c|<=32. At the principal character c=32 and U,V are40,52. The principal contribution to the joint energy in (2) is
    (40^2+52^2)*32^2/2048 = 2152.
The total c-square sum divided by2048 is32, of which the principal contributes1/2.

Let p=XOR(A), q=XOR(B); U mod4 is 2 h(p), V mod4 is2 h(q), since both sizes are divisible4. Translate T to contain zero and let H span T,p,q; write M=|G/H|. Every H-fiber of A and B has even size, because its parity indicator annihilates nonzero T in the binary group ring of H and odd augmentation is a unit. Project their half-fiber masses to G/H as integer functions x,y of masses20,26. Every nonprincipal original product on this quotient is32; since both original factors are 4-divisible, xhat,yhat have magnitudes2,4 with matching signs. Thus g=x+y has principal46 and nonprincipal magnitudes6. Modulo three, M*g(i)=46 for every i. If M>=32 then M=2 mod3 requires g>=2 (already mass>=64), or M=1 mod3 requires M>=64 and g>=1. Therefore M<=16.

## 2. Both XORs zero

At every nonprincipal character with c!=0 both transforms are multiples of4 and their product has magnitude<=32. Their magnitude pair is (4,4),(4,8),(8,4), with joint square at most80. Terms with c=0 contribute zero. Therefore
    ||A*T||^2+||B*T||^2 <=2152+80*(32-1/2)=4672,
contradicting the lower bound64*(40+52)=5888 from (2).

## 3. Equal nonzero XORs

Suppose p=q=s!=0. At high characters h(s)=1 both transforms are 2 mod4, and at least one has magnitude2 since otherwise their product has magnitude>=36. Hence U^2+V^2=4+c^2/4 on that slice. Signed Parseval for a literal set X says
    (2/2048) sum_{h(s)=1} Xhat(h)^2 = |X|-2d_X(s).
Consequently
    92-2(d_A(s)+d_B(s)) =4+(32-2d_T(s))/4,
    d_A(s)+d_B(s)=40+d_T(s)/4.
The trivial caps d_A<=20,d_B<=26 force d_A>=14,d_B>=20, contradicting (1).

## 4. Exactly one nonzero XOR

Let s be that XOR, let X denote the factor having it, of size m=40 or52, and write d=d_T(s). The low slice h(s)=0 has normalized c-square sum16+d; the high slice has16-d. On the low slice all nonprincipal nonzero products have magnitude16 or32. For magnitude16 the squared X-transform is16; at magnitude32 it is at most64. The latter characters are precisely the H-annihilators in this low slice (including principal), because T spans its affine direction and has mass32. Correcting the principal and the at most M-1 saturated nonprincipal terms, each of normalized c-square1/2, gives
    ||X*T||^2_low <= m^2/2 +16*(16+d-1/2)+24*(M-1)
                       =m^2/2+224+16d+24M.
On the high slice, X-transform is2 mod4 and the other is divisible4, so at nonzero product |Xhat|<=6. Thus
    ||X*T||^2_high <=36*(16-d).
Combining and using M<=16,
    64m <= m^2/2+800-20d+24M <=m^2/2+1184.
At m40 the right side is1984<2560; at m52 it is2536<3328. Contradiction.

## 5. Independent XORs: directional pair concentration

Now p,q independent; put w=p+q. For brevity a_v=d_A(v), b_v=d_B(v), t_v=d_T(v). Signed Parseval on any of the four character slices with specified signs on p,q gives
    (4/2048) sum_slice Xhat^2
       =|X|+2(sign_p d_X(p)+sign_q d_X(q)+sign_p sign_q d_X(w)).
On (--), both transforms are2 mod4, so one magnitude2 and U^2+V^2=4+c^2/4. On (-,+), U is2 mod4 hence V^2<=c^2/4 (also when c=0, as U cannot vanish). On (+,-) the analogous bound holds for U. Substituting masses40,52,32 yields
    4(a_p+a_q-a_w+b_p+b_q-b_w)=160+t_p+t_q-t_w,
    4(b_p-b_q+b_w)>=88+t_p-t_q+t_w,
    4(a_q+a_w-a_p)>=64-t_p+t_q+t_w.
Sum:
    8(a_q+b_p)>=312+t_p+t_q+t_w.
In particular a_q+b_p>=39. The established [directional pair caps](rank11_even_reductions53.md) a_v<=18,b_v<=24 (from the order1024 (20,52),(40,26) obstructions and near-period descent) imply
    a_q>=15, b_p>=21.
This is the only use of inherited numerical cover results.

For any character negative on q, cancellation of the disjoint A q-pairs gives |U|<=40-2a_q<=10. Similarly negative on p gives |V|<=52-2b_p<=10. Consider nonprincipal characters with c!=0:
* (++): both divisible4, product bound32 implies joint squared magnitudes <=80.
* (-,+): V divisible4 and <=10, U is2 mod4. The possible unsigned pairs are (2,4),(2,8),(6,4), hence joint squares <=68.
* (+,-): the same bound with factors interchanged.
* (--): both magnitudes <=10, each 2 mod4 and at least one2, hence joint squares <=104.
Therefore every nonprincipal contribution has U^2+V^2<=104 wherever c!=0. The whole joint energy satisfies
    5888 <= ||A*T||^2+||B*T||^2
         <=2152+104*(32-1/2)=5428.
Contradiction.

All XOR modes are excluded. The branch t=32 of (40,52) is closed conditional only on the inherited pair caps in the independent case, with no numerical optimization. The empty branch is closed separately; remaining t=16,20,24,28 and other cardinality splits remain open. No end-to-end Lean claim or independent verification is asserted.
