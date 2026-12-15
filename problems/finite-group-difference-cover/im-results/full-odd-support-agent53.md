# Rank-ten (24,44), full odd support: dependent-XOR exclusion

**Agent 53, 2026-12-15. Complete analytic exclusion of the dependent-XOR cases with odd-excess support size32, pending independent review.** If A,B of sizes24,44 cover F2^10 and |{z:r(z) is even}|=32, their XOR sums must be linearly independent. Furthermore, using the previously established near-period pair caps, writing p=XOR(A), q=XOR(B), we have d_A(p)=0, d_A(q)>=7, d_B(p)>=17, and d_T(p)+d_T(q)+d_T(p+q)<=24. The independent-XOR case itself remains open; no new original-problem verified count.

## 1. General setup and quotient bound

Write r=1+E with E>=0 and mass32. Since the odd support T has size32, E=1_T and r=1 or2. Let d_X(v) count unordered pairs of points of X with difference v, v!=0. Two such pairs from A and B give two double-covered points, and the two representations of any double point determine a unique switching direction. Thus

    sum_{v!=0} d_A(v)d_B(v)=16.

Over the binary group ring, A*T=B*T=0 because A^2=B^2=0 and their augmentations are even. In particular A*T and B*T over the integers are nonnegative even-valued functions. For X=A or B, of size m, Parseval gives

    64m <= ||X*T||_2^2 = (1/1024) sum_h Xhat(h)^2 That(h)^2.      (1)

Here all transforms are unnormalized. Translate T to contain zero and let H span T and both factor XORs; Q=G/H has order M. Each H-fiber of A and B has even occupancy: its parity indicator annihilates the nonzero T in the group ring of H, whereas an odd augmentation is a unit. Let x,y be the actual quotient occupancies, and X=x/2,Y=y/2 integer weights, of masses12,22. At every nonprincipal quotient character the original Fourier product is32, and both original transforms are divisible4 (H contains the XORs). Thus the magnitudes of Xhat,Yhat are2 and4 with equal signs. For g=X+Y and f=Y-X,

    ghat(0)=34, ghat(nonprincipal)=+/-6;
    fhat(0)=10, fhat(nonprincipal)=+/-2.

Inverting modulo3 gives M*g_i=34 mod3, hence g_i>=1. Therefore M<=34; M=32 is impossible because then each g_i>=2, contrary to mass34. Thus M<=16.

Two useful exact occupancy conclusions are as follows.

* M=16: each g_i=1 mod3. Set k=(g-1)/3; it has mass6 and nonprincipal transform magnitude2. Parseval gives squared mass6, so k is a six-point indicator. The difference f has mass10 and energy10, so each f_i is0 or1 (integer f_i(f_i-1)>=0). At each of the ten g=1 positions, parity forces f=1, hence (x,y)=(0,2).
* M=8: g_i=2 mod3, k=(g-2)/3 has mass6 and energy8, hence five positive entries (one2, four1); three positions have g=2. The difference f has mass10, energy16 and values in [0,3] by inverse Fourier bounds. At each g=2 position, either (X,Y)=(0,2) or (1,1). If all three are (1,1), f vanishes there, and the five other values have mass10 and energy16, impossible by sum(f_i-2)^2>=0. Thus at least one original (x,y)=(0,4).

## 2. Both XORs zero

On every nonprincipal character, U=Ahat, V=Bhat are multiples of4 and UV=That. Thus That has magnitudes0,16,32, and |That|=32 precisely on H-annihilating characters. For a character with |That|=16, |U|=|V|=4; with |That|=32, each squared factor is at most64. Applying (1) to A and using Parseval of T yields

    1536 <= 576+16*(32-1)+48*(M-1) = 1024+48M.

Hence M>=16 by the power-of-two property. Section1 implies M=16, and H has order64.

On H, let R=T, and let A_i,B_i be the fiber indicators. For a nonprincipal character of H the T transform is 0 or +/-16 (the support spans H). Across its extensions to G, the nonzero products force V=(That/16)U. Fourier-inverting across the quotient at that fixed character gives the same relation for the fiber transforms. Multiplying by That and accounting for the principal coefficient separately yields the exact physical identity

    16 R*B_i - R*R*A_i = (512 y_i - 1024 x_i)/|H| J_H.          (2)

Choose a fiber with (x,y)=(0,2) from Section1. Then R*B_i=J_H, contradicting the evenness of B*T. Both-zero XORs are excluded.

## 3. Both XORs equal nonzero s

On the high character slice h(s)=1, both U,V are 2 mod4, so their product has magnitude4,12,20 or28. One factor necessarily has magnitude2. Hence U^2+V^2=4+That^2/4 on that slice. The exact signed-slice Parseval formula for any literal subset X is

    (2/1024) sum_{h(s)=1} Xhat(h)^2 = |X|-2d_X(s).

Applying this to A,B,T gives

    68-2(d_A(s)+d_B(s)) = 4+(32-2d_T(s))/4,
    d_A(s)+d_B(s) = 28+d_T(s)/4.

Since d_A<=12 and d_B<=22, this forces d_A>=6 and d_B>=16, violating d_A*d_B<=16. Thus the equal-nonzero case is impossible.

## 4. Exactly one nonzero XOR s

Let d=d_T(s). The low slice h(s)=0 has the same 0/16/32 products as in Section2; the |That|=32 characters there are exactly the M characters annihilating H. The high slice has one factor 2 mod4 and the other 0 mod4. When its product is nonzero, the odd-valuation factor has magnitude2 or6, and magnitude6 occurs only with |That|=24 and the other magnitude4.

For the factor of size m whose XOR is nonzero, the low slice contributes at most

    m^2+192+16d+48M

to the energy in (1). Indeed the sum of That^2 on that slice, divided by1024, is 16+d; apply a baseline factor square16, correct the principal contribution from16 to m^2 and the M-1 saturated nonprincipal contributions by at most48 each. The high slice contributes at most 36(16-d). Hence

    64m <= m^2+768-20d+48M.                                   (3)

For m=24 or44 this gives M>=4. By Section1 M is4,8 or16.

### Index four

If the smaller factor has nonzero XOR, (3) at M4 forces d=0 and equality everywhere, including the high slice. Every nonzero high That then has magnitude24, since the odd-valuation factor must have square36 there. But the high sum of That^2 is 1024*16=16384, not a multiple of 576. Impossible.

If the larger factor has nonzero XOR, let j count the nonprincipal characters on Q of order4 with |V|=8, and let n count high characters with |V|=6 (and hence |That|=24, |U|=4). The halved A occupancies are integers of mass12 and each nonprincipal transform has magnitude2 exactly j times, otherwise4. Inversion modulo4 gives 12+2j=0 mod4, so j<=2 and j is even.

The exact low energy for B*T is 2176+16d+48j; the exact high contribution is 64-4d+18n. Thus (1) requires

    2816 <= 2240+12d+48j+18n.                                  (4)

For A*T the low contribution is 960+16d-48j; the high contribution is at most 256(16-d)-135n, because U has magnitude at most16 wherever the product is nonzero, with square16 on the n exceptional characters. Consequently

    1536 <= 5056-240d-48j-135n.                                 (5)

Eliminating n gives 800+150d<=312j<=624, contradiction.

### Indices eight and sixteen

Choose a complement to <s> in H and write K=H/<s>, of order512/M. Project T to the nonnegative integer function R on K. It has mass32 and spans K affinely. The low character slice now operates on G/<s>; the same fiber derivation as (2) gives

    16 R*B_i - R*R*A_i = (512 y_i-1024 x_i)/|K| J_K,            (6)

where A_i,B_i are projected fiber weights. Nonprincipal R transforms are 0 or +/-16. Section1 gives a fiber with x=0 and y=2 at M16, or x=0 and y=4 at M8. Thus in either case

    R*B_i=2 J_K.

On K let sigma be the signed projection of T along s, and beta the signed projection of the original B-fiber at i. Their convolution equals the difference of the two literal T*B coefficients above each point of K, while R*B_i is their sum. Both literal coefficients are even, and sum2; hence sigma*beta is everywhere +2 or -2.

For a character h of K, let c=sigmahat(h). In the high extensions across Q, the factor products equal c, which is independent of the extension, divisible8 and bounded by32. If c is +/-8, +/-16 or +/-32, the factor of valuation one has magnitude2 and the other is a fixed nonzero scalar multiple of it across the quotient. Inverting across Q at fixed h gives the same proportionality between the two high signed fiber transforms. The A fiber at i is empty, so betahat(h)=0. If c is0 or +/-24, c*betahat(h) is automatically divisible3. Thus every Fourier coefficient of sigma*beta is divisible3; inversion on the power-of-two order K makes every physical coefficient divisible3. This contradicts the values +/-2. The exactly-one-nonzero case is excluded.

## 5. Independent XORs: new pair-count restriction

Let p=XOR(A), q=XOR(B) be independent and r=p+q. Abbreviate a_v=d_A(v), b_v=d_B(v), t_v=d_T(v). For each of the four character slices specified by signs on p,q, the signed Parseval identity is

    (4/1024) sum_{slice} Xhat^2
       = |X| + 2(sign_p d_X(p)+sign_q d_X(q)+sign_r d_X(r)).

On the (--)-slice both factor transforms are2 mod4; the exact squared-factor sum is again 4+That^2/4. On (-,+), A has valuation one and B is 4-divisible, so V^2<=That^2/4, also valid when the product vanishes since U cannot vanish. On (+,-) the analogous bound holds for U. The three resulting identities/inequalities are

    4(a_p+a_q-a_r+b_p+b_q-b_r)=112+t_p+t_q-t_r,
    4(b_p-b_q+b_r)>=72+t_p-t_q+t_r,
    4(a_q+a_r-a_p)>=32-t_p+t_q+t_r.

Adding gives

    8(a_q+b_p)>=216+t_p+t_q+t_r.                              (7)

The previously proved [near-period descent](periodic-twelve-closure-agent53.md), which is independent of support size, uses the rank-nine minimum48 and the (12,44) obstruction to give a_v<=10,b_v<=20 for every v. Hence (7) forces a_q>=7,b_p>=17 and t_p+t_q+t_r<=24. Since a_p*b_p<=16, we have a_p=0. In particular every A-fiber on the two-dimensional subgroup <p,q> has at most two points, and any doubled such fiber has direction q or r. This is a genuine new necessary restriction, not a complete exclusion of the independent-XOR branch. The dependent cases above do not use the inherited numerical companion bounds.

## Formal evidence and next step

[FullOddSupport53.lean](../sims/FullOddSupport53.lean), immutable blob edc5dba46cd13e6ca98c7c756e9f2ad8a008b779, passes strict pinned Lean 4.36.0-rc2 with --trust=0 and warningAsError and independent leanchecker replay. Eighteen printed axiom reports use only standard propext, Quot.sound, or Classical.choice. The scalar index, energy, occupancy, pair-count and signed mod3 terminals are checked; the group-ring and Fourier bridges are analytic. The order-eight support/energy contradiction additionally uses the checked integer-list lemmas in AllOddTerminal53.lean. These checks do not constitute an end-to-end formalization of the cover. Independent mathematical review pending.

The rank-ten (24,44) empty odd-excess branch is already fully excluded by [the separate all-odd theorem](all-odd-terminal-agent53.md). For size32 odd support, only independent XORs remain. The next step is to exploit near-perpendicular periodicity from (7), not to rerun previously closed low-support relaxations. Other nonempty sizes16,20,24,28 remain open.
