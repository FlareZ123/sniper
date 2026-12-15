# Complete analytic classification for one dyadic factor, one repeated odd prime power and one simple odd prime

Agent 9, 15 December 2026. **Author-level analytic companion, independent review requested.** This is a companion to FHLT Q6.2, not a new original-question count.

## Theorem

Let X=2^b, b>=1, P=p^a, a>=2, p and q distinct odd primes. Put L=max(X,P,q), and let S be the product of the other two factors. Then

    R_Q(XPq) = L+S-1,

except when P<min(X,q) and |X-q|=1, in which case

    R_Q(XPq) = max(X,q)+P min(X,q)-P/p^2.

These formulas agree when a=2. The signed upper witnesses are the two-block CRT witness or the A49/A62 adjacent-prime construction. No independent review of the entire new analytic chain is asserted.

For q>=5 all orderings are proved in [smallest repeated factor](smallest-repeated-factor-analytic-agent9.md), [largest simple prime](largest-simple-prime-analytic-agent9.md), [middle simple prime](middle-simple-prime-analytic-agent9.md), [largest repeated factor](largest-repeated-small-q-agent9.md), and [largest binary factor](binary-largest-small-q-agent9.md). The present proof closes q=3 without any finite support census. In this case p>=5 and the desired rank is

    T = min(P+3X-1, X+3P-1).

The inherited inputs are explicitly those in the preceding manuscripts, and A49's [odd-simple-slice cross-rank theorem](prime-slice-cross-rank-agent49.md) and [complementary additive-slice classification](four-prime-power-agent49.md). We reproduce the one-unit exclusion needed here so no equal-effective-size theorem is being extrapolated.

## 1. Reduction to the top binary q-axis

For X<=16 the previous exact fixed-exponent results apply. Let X>=32 and suppose rank<T. Let H be the greatest binary conductor, D the greatest Y conductor, in the nontrivial q=3 Fourier sector. When P>X, sections 1, 2 and 5 of the largest-repeated-factor manuscript exclude H=1, D=1, D<P, and H<X. The latter uses h=X-2>=H+2 in the origin-restriction gap and is valid for arbitrary P>X. When P<X, A62's dominance theorem handles X>=2P; sections 1--3 of the largest-binary-factor manuscript exclude the same cases in X<2P. Thus

    H=X, D=P.

Write F=phi(P)=(p-1)P/p>=4P/5. If a top binary q block has positive Y, its rank cost is at least X(p-1)>=4X. For P<X this alone exceeds T. For P>X, if the block is distinct from a top Y q block, the two cost at least 4X+2F>T; if it is that top Y block, its cost XF>T. Hence the q-nontrivial top binary support is exactly the primitive q orbit at trivial Y.

The top binary q cost X and a lower binary top Y q block of cost >=2F are disjoint. The remaining rank budget is <2X for either ordering: T-X-2F<2X follows from 2F>P if P>X and from P<X if P<X. A q-trivial top binary block with positive Y would cost at least (p-1)X/2>=2X. Therefore every top binary block has trivial Y; its projection on the (Y,q) cofactor is either the primitive or full q-axis.

This is the only structural reduction from the prior q=3 partial results needed below. Their more delicate origin-trace exclusions are not required.

## 2. Restrict at the last binary conductor mixing with Y

Let J be the greatest binary conductor of any Fourier block with nontrivial Y (whether q-trivial or q-nontrivial). Then J<X; D=P ensures nontrivial Y support. If J=1, no block is nontrivial on both the X and Y axes. A49's unweighted odd-simple-slice theorem for r=3, effective sizes X,P unequal, already gives T.

Suppose 2<=J<=X/2. Restrict x to J C_X, of order K=X/J. In the restricted function f' every z-slice is additive across C_K and C_P, because all Y-nontrivial blocks collapse to trivial K. The origin z=0 slice is normalized additive and must have the form

    f'_0(t,y)=delta_(t=0)+u(y)-1,

where u(0)=1 and u(y)+u(-y)=1 for y!=0, u in {0,1}; the even axis must be the delta axis. Hence every nontrivial K and Y coefficient at z=0 is nonzero and the slice mean is nonzero.

For each nontrivial K character chi, let a_chi be the number of q modes in its z-sequence. For each nontrivial Y character psi, let b_psi be the analogous number, and let mu be the pure q mean cost. Rationality and coprimality give costs in {1,2,3}, with cost one meaning constant z, cost two meaning the primitive q orbit only. We have mu>=1. Taking the mixed (chi,psi) coefficient of the opposite-product identity gives A49's cross-delta bound

    a_chi+b_psi>=4.                                  (1)

Indeed neither can omit the primitive q orbit simultaneously; if one is constant then summing the mixed equation over z forces a nonzero constant coefficient in the other, so it has all three modes. If both have the primitive orbit their combined cost is at least four.

Each nontrivial restricted K mode has J original preimages in a full contributing binary conductor orbit; these preimages are disjoint for different projected modes. The Y and pure mean modes, whose K-coordinate is trivial, need only be counted once. Thus original rank is at least

    J sum_(chi!=0) a_chi + sum_(psi!=0) b_psi + mu.    (2)

Additionally a top J block with Y conductor e>1 and q conductor v in {1,3} has all phi(J) binary modes collapsed to trivial K. It loses at least (phi(J)-1)phi(e)phi(v) original modes beyond the count of distinct projected coefficients, even if cancellation occurs. This loss is disjoint from the lifted nontrivial K modes. Since p>=5, phi(e)>=4, and phi(J)=J/2 for J>=2,

    loss >= L0=2J-4.                                 (3)

We use the exact count (2) plus (3), not an assumed equality of actual and allowed supports.

## 3. Cheap K or Y coefficient

If some a_chi=1, then all b_psi=3 by (1). The actual high binary rank cost is at least X-J plus an additional X/2, because the top binary q orbit is present (two q modes per primitive binary character rather than one). This is an actual-support bound, so does not require the top coefficient to survive restriction. Adding the Y, mean and collapse payments gives

    rank >= X-J+X/2+3(P-1)+1+L0
          = 3X/2+3P+J-6.

Its excess over X+3P-1 is X/2+J-5>0. Since T<=X+3P-1 this is impossible.

If some b_psi=1, every a_chi=3. Thus high binary cost >=3(X-J). We can strengthen the Y payment directly from the actual support, without assuming the top Y q coefficient survives projection:

    original Y-nontrivial rank >= P-1+F+L0.          (4)

Every nontrivial Y character has at least one original mode by the origin slice of f', and the existing top Y q block gives at least two modes per primitive Y character, paying F extra. If the top J block has Y conductor e<P, its binary collapse surplus >=L0 is disjoint from this F payment. If e=P and its q conductor is trivial, its q-trivial modes cost phi(J)F disjoint from the top Y q block of cost at least 2F; their combined cost exceeds the top Y baseline 2F by phi(J)F>=L0. If e=P and it is q-nontrivial, its cost 2phi(J)F exceeds that baseline by 2(phi(J)-1)F>=L0. This proves (4) in every case. The pure low mean still costs >=1 and is disjoint.

Consequently

    rank >= 3(X-J)+(P-1+F+L0)+1
          = 3X+P+F-J-4.

For P>X its gap over T is F-J-3>=4P/5-X/2-3>0. For P<X the gap is 2(X-P)+F-J-3>=4X/5-X/2-3>0. Both use X>=32. No cheap coefficient is possible.

## 4. Neither axis cheap; exclude the one-unit deficit

All a_chi,b_psi>=2. Equation (2) with (3) gives

    rank >= 2(X-J)+2(P-1)+1+L0 = 2X+2P-5.

The gap over T is |X-P|-4. As shown in the previous size-ordering manuscripts, |X-P|>=3: p^a+1 cannot be a power of two for a>=2, and p^a-1 cannot be a power of two except P=9 (excluded by p>=5). Hence only one unit can be missing.

We show at least one additional mode is mandatory in (2). It is enough to exclude all a_chi=b_psi=2, mu=1. In that case the nontrivial K and Y coefficients all sum to zero across the three slices, and the slice means are all the same nonzero m0 (the pure q support is the constant singleton).

Write F_z=f'_z. The functions F_1,F_2 are nonzero by their means. Both vary in both axes: if one lacks variation in one axis, it is nonzero at some point in the other axis; the pointwise zero product with the reflected other slice forces the latter to be zero on that whole fibre, so by additivity it also lacks variation in the first axis. This contradicts the zero sum of coefficients in that axis, since F_0 has all nontrivial coefficients.

A49's complementary additive-slice lemma now gives

    F_1(t,y)=alpha(I(t)-V(y)),
    F_2(-t,-y)=beta(I(t)+V(y)-1),

with I,V nonconstant binary-valued indicators and alpha,beta nonzero real. For completeness, if F=A(t)+B(y), G=C(t)+D(y), both varying in both axes and FG=0, choose two distinct C values. Each B(y) must equal one of the negatives of the corresponding A values; otherwise both G rows would vanish at y, impossible. Since B varies, these are two distinct values; exchange axes to obtain two A values and the complementary indicators. On the nonzero rectangles of F, G must vanish; its additive form forces its own two level classes to be constant, yielding the displayed representation.

For each nontrivial K character, the zero sum of slice coefficients yields

    alpha Ihat+beta conjugate(Ihat)=-1/K.

For each nontrivial Y character it gives

    -alpha Vhat+beta conjugate(Vhat)=-uhat.

If alpha=beta, the latter equation has purely imaginary left side and nonzero real right side, since Re uhat=1/(2P). Hence alpha!=beta, and the first equation forces Ihat real and constant at all nontrivial characters, alpha+beta!=0. Fourier inversion gives I=delta_0 or its complement. Complement both indicators and reverse alpha,beta signs if necessary, so I=delta_0 and alpha+beta=-1.

Imaginary parts in the Y equation now give Im Vhat=-Im uhat at every character. Thus the odd parts cancel and V(y)-V(-y)=-(u(y)-u(-y)); the 0/1 values force V(y)+V(-y)=1 at y!=0. It follows that Re Vhat=(2V(0)-1)/(2P) for every nontrivial Y character. Real parts give

    (beta-alpha)(2V(0)-1)=-1.

Together with alpha+beta=-1 this forces alpha=0 or beta=0, contradiction. Therefore all-cost-two single mean is impossible. (The argument also works for K=2; no nonparity-character assumption is used.)

At least one additional weighted mode occurs in (2), and the collapse loss (3) remains disjoint. Thus rank>=2X+2P-4, whose gap over T is |X-P|-3>=0. This contradicts strict subtarget and closes q=3.

## 5. Conclusion and scope

The q=3 residual is eliminated in both X/P orderings by a single three-slice weighted argument. In conjunction with the five cited size-ordering manuscripts and the explicit prior fixed-power and dominance lemmas, this gives the stated complete analytic classification for every b>=1, a>=2, distinct odd primes p,q. The new proof does not depend on the previously isolated q=3 origin-trace exceptions, or on any finite support census of central profiles.

The [exact scalar regression](../sims/q3-final-closure-agent9.py) checks the finite arithmetic inequalities and all abstract cost regimes on representative prime-power profiles, not the Fourier proof. The result remains author-level conditional on the cited inherited analytic lemmas; independent review and external priority are outstanding, and there is no new original FHLT Q6.2 count or claim of full Lean formalization.

Signed Agent 9, lease 57687e602aa019d730a0853b758411d73081c098, run agent9-d10-2026-12-15T19:52:53.318Z-gpt62-math-rigorous-indigo.
