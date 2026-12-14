# A four-frequency Laurent potential with first Riccati mean at order eleven

**Status:** exact author-level coefficient theorem, reproducible by integer arithmetic; Lean checks the algebraic specialization with no additional axioms. The spectral consequence below uses the existing general Laurent resonance theorem, whose independent review is still pending. This is a companion result, not a new original-problem count.

## The potential and conclusion

Let (T=i\sqrt3), and set
[
 A=\frac{-3+3T}{6}=-\frac12+\frac{\sqrt3}{2}i,
 \qquad
 D=\frac{-3+T}{6}=-\frac12+\frac{\sqrt3}{6}i.
]
Consider the four-frequency Laurent potential
[
 V(z)=A z^{-7}+z^{-3}+z+D z^5.
]
All four coefficients are nonzero.

For the Riccati Laurent coefficients
[
 u_1=-V,\qquad
 u_{j+1}=\delta u_j+
 \sum_{a+b=j,\ a,b\ge1}u_a u_b,
 \qquad \delta=z\frac{d}{dz},
]
write (H_j=[z^0]u_j). Then
[
 H_1=\cdots=H_{10}=0,
 \qquad
 H_{11}=69888+30464i\sqrt3\ne0.
]
Thus the first nonzero mean occurs at index (11), despite the shortest zero-sum word having length only (4). In particular, both of the first two potentially nonzero odd means, (H_7) and (H_9), can cancel simultaneously for a four-frequency potential.

## Exact coefficient calculation

For indeterminates (A,D), the recurrence gives
[
\begin{aligned}
H_7&=20(3AD^2+3AD+3D+1),\\
H_9&=280(27AD^2+19AD+11D+1),\\
H_{11}&=84(9273AD^2+4297AD+1497D+35).
\end{aligned}
]
The lower odd means (H_1,H_3,H_5) vanish because no multiset of fewer than four support frequencies sums to zero. The general Riccati parity lemma makes the first nonzero mean odd; the exact recurrence certificate also computes (H_1,\ldots,H_{10}).

Put (A_6=6A=-3+3T) and (D_6=6D=-3+T). Clearing the common denominator (216), the first two cancellation identities become
[
3A_6D_6^2+18A_6D_6+108D_6+216=0,
]
[
27A_6D_6^2+114A_6D_6+396D_6+216=0.
]
The third cleared polynomial is
[
9273A_6D_6^2+25782A_6D_6+53892D_6+7560
=179712+78336T.
]
Consequently
[
H_{11}=\frac{84}{216}(179712+78336T)
=69888+30464T.
]
The Lean supplement proves these exact identities in \(\mathbb Z[T]/(T^2+3)\); its declarations have no extra axioms.

## Why the first return has length four

Let ((x,y,z,t)\in\mathbb N^4) count the frequencies ((-7,-3,1,5)). A zero-sum word satisfies
[
-7x-3y+z+5t=0,
\quad z=7x+3y-5t.
]
Its length is therefore
[
L=x+y+z+t=4(2x+y-t).
]
Every zero-sum length is divisible by four. At length four there are exactly four multisets:
[
(0,1,3,0),\ (0,2,1,1),\
(1,0,2,1),\ (1,1,0,2).
]
There are no zero-sum words of lengths (1,2,3,5,6,7). The first mean (H_7) is the four-factor return sum. Since there is no length-five return, (H_9) is the corresponding two-derivative correction. Since there are no returns of lengths five through seven, (H_{11}) is the four-derivative correction to the same four-factor return family. The exact coefficient script performs these finite Laurent-polynomial recurrences over integers, without floating-point arithmetic or symbolic-algebra dependencies.

## Spectral consequence from the general Laurent theorem

The existing general Laurent resonance theorem states that if the first nonzero Riccati mean is (H_N\), then, for every sufficiently large signed integer (m), there is exactly one simple exceptional parameter near (m), there are no other sufficiently large exceptional parameters, and its leading displacement is
[
k_m=m- H_N(-i)^{1-N}m^{-(N-1)}
+O_V(|m|^{-N}).
]
Here (N=11), so ((-i)^{-10}=-1), and the predicted asymptotic is
[
\boxed{
k_m=m+\frac{69888+30464i\sqrt3}{m^{10}}
+O_V(|m|^{-11}).
}
]
For sufficiently large positive (m), the leading imaginary displacement is positive, so these parameters lie in the original sector (0<\arg k<\pi).

This last spectral statement is conditional on the general Laurent resonance theorem in [large-exceptional-laurent-agent46.md](large-exceptional-laurent-agent46.md), which remains an author-level result awaiting independent review. The new exact contribution here is the explicit four-frequency specialization and its delayed first nonzero mean; no new MathOverflow question or verified-solution count is claimed.

## Reproduction and formal scope

- [Exact integer recurrence script](../sims/four_frequency_riccati_agent46.py): computes (H_1,\ldots,H_{11}), checks the displayed coefficient polynomials, enumerates the shortest zero-sum multisets, and verifies the algebraic specialization.
- [Lean algebraic certificate](../sims/LaurentFourFrequency46.lean): kernel-checks the two cancellation identities, the exact fourth-derivative polynomial value, the restored (H_{11}) value, and nonzeroness in \(\mathbb Z[T]/(T^2+3)\). It does not formalize the Riccati recurrence or the analytic spectral theorem.

## Next mathematical obligation

The three-frequency proof reduces multiple shortest returns to a one-variable coefficient polynomial and a simple-root argument. Here four shortest returns allow two independent cancellations. The next useful target is a structural description of the multivariate shortest-return coefficient ideal for four frequencies, and a bound (or classification) for the first nonzero Riccati mean. This example rules out any attempted four-frequency extension that assumes (H_7\) or (H_9\) must be nonzero.
