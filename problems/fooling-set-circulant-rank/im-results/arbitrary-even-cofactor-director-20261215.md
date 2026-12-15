# Exact dominant-prime-power rank for every fixed coprime cofactor

Director, 15 December 2026. **Author-level analytic companion**. This extends [the singly-even theorem](singly-even-cofactor-director-20261215.md) to all even cofactors, including multiples of four, by a new odd-coset argument. Together with the previous odd-cofactor theorem it yields a uniform sufficient condition for every fixed coprime cofactor. The sharper singly-even quantitative bound and conditional lift remain useful. No new original FHLT Q6.2 count.

## Theorem

Let R(n)=R_Q(n) be minimum rational circulant fooling-set rank. For every odd prime p, a>=1, E=p^a and integer m>=2 coprime to p,

    E >= p(m-1)/(p-2)  implies  R(Em)=E+m-1.                 (1)

Thus for **every fixed coprime cofactor m**, with no restriction on the number, sizes or exponents of its prime factors, equality holds for all sufficiently large a. For m odd this follows from the earlier Director odd-cofactor theorem: the no-top case already gives E+m-1, and any mixed top block has cost at least 2 phi(E). For m=2 it is contained in A80's complete two-prime-power theorem. For m=2u with u odd>=3 the preceding singly-even theorem gives (1), and more. We prove here the genuinely new case 4|m.

For example, a certified instance is R(3^6 * 4*5*7)=868 (n=102060, E=729,m=140, threshold 417). Another is R(5^4 * 4*3*7)=708 (n=52500, E=625,m=84, threshold 415/3). These have a repeated 2-primary factor and at least three odd prime divisors including p. No claim is made for nondominant prime-power sizes.

## 1. Fourier conductor nonvanishing for an antisymmetric skew selector

Let K=p^k, p odd, k>=1, and let S:C_K -> {0,+1,-1} satisfy S(0)=0, S(-x)=-S(x), and |S(x)|=1 for x!=0. Then **every nontrivial Fourier coefficient of S is nonzero**.

Indeed fix a nontrivial character of exact order d=p^j. Aggregate the integer coefficients A_t=sum_{x congruent t (mod d)} S(x), 0<=t<d. Antisymmetry gives A_0=0. For every t!=0, the fiber contains the odd number K/d of nonzero inputs, so A_t is odd and hence nonzero. If the character sum vanished, the integer polynomial sum_t A_t X^t would be divisible over Q by Phi_d(X)=sum_{i=0}^{p-1} X^{i*d/p}. Since its degree is <d, the quotient has degree <d/p; thus coefficients A_{r+i*d/p} are identical for each fixed 0<=r<d/p. In particular A_{d/p}=A_0=0, contradiction. This proof includes d=p and K=d. As S is real odd, the nonzero coefficients are purely imaginary.

Consequently, if H_X is a 0/1 skew selector on C_K (H_X(0)=0, H_X(x)+H_X(-x)=1 for x!=0), then each nontrivial coefficient of H_X has real part -1/(2K) and nonzero imaginary part: its odd part is S/2. A real even function therefore cannot cancel either H_X plus that function or H_X minus that function at a nontrivial character.

## 2. Additive slices on a general even cofactor

Write Y=C_m, m divisible by 4, and V=C_v with v=m/2 even. Suppose the normalized rational fooling difference function F on C_K x Y has parity slices

    F_0(x,t)=F(x,2t),     F_1(x,t)=F(x,2t+1)

which are additive in x,t. Inversion in the second slice is (x,t)->(-x,-t-1). The even slice F_0 is a normalized fooling function on C_K x V. Additive rigidity (proved in the preceding note) forces

    F_0(x,t)=delta_(t=0)-H_X(x).

The even group V contains a nonzero self-inverse element, so it cannot be the skew-selector axis. Every nontrivial V-character occurs, and the mean m0=1/v-(K-1)/(2K) is nonzero by coprimality.

Write F_1(x,t)=g(x)+h(t), with g(0)=0 (absorbing a constant into h). Its inverse products vanish everywhere, including at x=0, so h(t)h(-t-1)=0. There are three cases.

* If g is identically zero, every nontrivial X mode of F_0 is duplicated with both parity signs in the full function F.
* If h is identically zero, then g(x)g(-x)=0 for all x. Every nontrivial V mode of F_0 has both extensions to Y, since F_1 contributes no such modes. In addition the X-nontrivial plus the two parity-mean sector has at least K+1 modes. To prove this, each nontrivial X mode has at least one sign and m0!=0 gives at least one mean. If some mode has both signs, we are done. Otherwise each nontrivial Fourier coefficient of g equals plus or minus the corresponding coefficient of -H_X. Parseval and g(x)g(-x)=0 equate the even/odd squared norms: the normalized odd norm is (K-1)/(4K), while the even norm is m1^2+(K-1)/(4K^2), where m1 is the mean of g. Hence |m1|=(K-1)/(2K). Since 0<1/v< (K-1)/K (v>=2,K>=3), |m0|<|m1|. Both parity means m0+m1 and m0-m1 are then nonzero. This is the required extra mode.
* If both g and h are nonzero, select t0 with h(t0)=c!=0. Then h(-t0-1)=0. For every x the two inverse-product equations are (g(x)+c)g(-x)=0 and g(x)(g(-x)+c)=0. If g(x)!=0, they force g(x)=g(-x)=-c. Thus g is even and real, taking only values 0,-c. By Section 1 every nontrivial X coefficient of F_0 is nonreal (has nonzero imaginary part), while that of F_1 is real. Hence both parity signs are nonzero at every nontrivial X mode. This is the new mixed odd-coset case. It cannot be disposed of by simply asserting that F_1 varies on only one axis, since the odd coset has no self-inverse element for 4|m.

The claims about extensions use ordinary Fourier on Y: every character of V extends in exactly two ways differing by the parity character. On the even slice both extensions have the same restriction; on the odd slice a pure X function contributes only to the trivial V-character. At pure X frequencies the full coefficients are half the sum/difference of the slice coefficients, as stated. If F_1 is constant then it is zero by inverse products and is included in the first two cases.

## 3. Conductor restriction and sharp eventual lower bound

Normalize f on C_E x C_m, E odd prime power and gcd(E,m)=1. As usual its rank is Fourier support size, with every active conductor pair (d,e), d|E,e|m, costing phi(d)phi(e) by Galois invariance. The signed CRT construction delta_(y=0)-H_X(x) has rank E+m-1 (both axes full, mean nonzero by coprimality), giving the upper bound.

Assume E>=p(m-1)/(p-2), so 2 phi(E)>=E+m-1. If any active pair (E,e) has e>2, the single block already costs at least 2 phi(E), giving the lower bound. Otherwise let h=p^j<E be the greatest d>1 occurring in any active (d,e) with e>2, or h=1 if there is none. Restrict x to h*C_E of odd order K=E/h. All d<=h collapse to the trivial X-frequency; all d>h descend to exact conductor d/h and occur only with Y conductor e=1 or e=2. Consequently the restricted function has both additive parity slices of Section 2.

Split original support into high (d>h) and low (d<=h). If the restricted parity allocation duplicates every nontrivial X frequency, the original high support includes both e=1,2 at every conductor d>h: each restricted conductor has a unique originating d. Hence rank >=2(E-h)>=2 phi(E)>=E+m-1, because h<=E/p. This covers the first and third cases of Section 2.

Otherwise the second case applies. The restricted function needs at least m-2 nontrivial Y modes (the two extensions of every nontrivial V-character), at least one parity mean, at least K-1 nontrivial X modes, and at least one extra mode in the X/mean sector. The high original support is at least E-h; if the extra mode is a duplicated X character, high support has at least one more mode. If it is the second parity mean, low support needs one more mode instead.

For h>1 an active block (h,e), e>2, collapses phi(h)phi(e) original low characters into only phi(e) images. Therefore the original low support exceeds the number of required restricted low characters by at least (phi(h)-1)phi(e)>=2(phi(h)-1)>=h-1. This remains true if some collapsed coefficients cancel: the support image count can only decrease. If h=1 the required surplus h-1 is zero. Thus in either extra-mode alternative, counting high, the m-2 nontrivial Y modes, one mean, the extra mode, and the collapsing-block surplus gives

    rank >= (E-h)+(m-2)+1+1+(h-1) = E+m-1.

All cases close. This proves (1).

## Scope and dependencies

The proof is analytic, using Fourier diagonalization, elementary cyclotomic irreducibility, additive rigidity, and the parity/Parseval argument from A36/A130 generalized to even V. The additional nonvanishing lemma and mixed odd-coset allocation are the new ingredients. No finite computation substitutes for a proof. The result is a fixed-cofactor dominance theorem, not an unrestricted solution of all 2^b p^a r orders (#5846 remains the nondominant classification). Prior literature screen and credits are in the preceding singly-even note; no broader external priority or independent review is claimed yet. This is a companion to the already verified original FHLT question, so no additional solution count.
