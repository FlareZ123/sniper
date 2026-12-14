# A four-frequency Laurent potential with first Riccati mean at order eleven

**Status:** exact author-level coefficient theorem, reproducible by integer arithmetic; Lean checks the algebraic specialization with no additional axioms. The spectral consequence uses the existing general Laurent resonance theorem, whose independent review is pending. This is a companion result, not a new original-problem count.

## Potential and fixed-support classification

Let (T=i\sqrt3), and consider
[
V(z)=A z^{-7}+z^{-3}+z+D z^5,qquad A,D\in\mathbb C\setminus\{0\}.
]
For
[
u_1=-V,qquad u_{j+1}=\delta u_j+
\sum_{a+b=j,\ a,b\ge1}u_a u_b,qquad
\delta=z\frac{d}{dz},
]
write (H_j=[z^0]u_j). The exact recurrence gives
[
\begin{aligned}
&H_1=H_2=\cdots=H_6=0,\
&H_7=20(3AD^2+3AD+3D+1),\
&H_8=0,\
&H_9=280(27AD^2+19AD+11D+1),\
&H_{10}=0,\
&H_{11}=84(9273AD^2+4297AD+1497D+35).
\end{aligned}
]
Consequently the first nonzero mean has index (N\in\{7,9,11\}) for every nonzero pair ((A,D)).

More precisely:
- If (H_7\ne0), then (N=7).
- If (H_7=0\) but (H_9\ne0), then (N=9).
- If (H_7=H_9=0), then necessarily
[
D=\frac{-3\pm i\sqrt3}{6},qquad
A=\frac{-3\pm3i\sqrt3}{6}
]
with matching signs; at either pair (H_{11}=69888\pm30464i\sqrt3\ne0), so (N=11).

Thus this is a complete first-nonzero-mean classification for the two-parameter coefficient family on the fixed support \(\{-7,-3,1,5\}\). It is not a classification of arbitrary four-frequency supports.

## Exact simultaneous cancellation

For the two displayed coefficient polynomials, put
[
P_7=3AD^2+3AD+3D+1,qquad
P_9=27AD^2+19AD+11D+1.
]
Eliminating (A) gives the identity
[
3D(D+1)P_9-(27D^2+19D)P_7
=-16D(3D^2+3D+1).
]
Since (D\ne0), simultaneous vanishing forces (3D^2+3D+1=0), and substitution into (P_7=0) gives the matching value of (A) above. This proves that the two exceptional conjugate pairs are the only simultaneous cancellations.

For the plus-sign pair
[
A=\frac{-3+3T}{6},qquad D=\frac{-3+T}{6},
]
the third polynomial evaluates to
[
9273AD^2+4297AD+1497D+35
=832+\frac{1088}{3}T,
]
hence
[
\boxed{H_{11}=69888+30464i\sqrt3\ne0.}
]
The minus-sign pair gives the complex conjugate.

## Shortest zero-sum words

Let ((x,y,z,t)\in\mathbb N^4) count the frequencies ((-7,-3,1,5)). A zero-sum word satisfies
[
-7x-3y+z+5t=0,qquad z=7x+3y-5t.
]
Its length is therefore
[
L=x+y+z+t=4(2x+y-t).
]
Every zero-sum length is divisible by four. At length four there are exactly four multisets:
[
(0,1,3,0),quad(0,2,1,1),quad
(1,0,2,1),quad(1,1,0,2).
]
There are no returns of lengths (1,2,3,5,6,7). The first mean (H_7) is the four-factor return sum; (H_9) is its two-derivative correction; (H_{11}) is its four-derivative correction. The general Riccati parity lemma rules out an earlier even first nonzero index.

## Spectral consequence from the general Laurent theorem

Let (N\in\{7,9,11\}) be the first nonzero mean and (gamma=H_N). The existing general Laurent resonance theorem gives, for every sufficiently large signed integer (m), exactly one simple exceptional parameter near (m), no other sufficiently large exceptions, and
[
k_m=m+\frac{\alpha}{m^N}
+O_V(|m|^{-N-1}),qquad
\alpha=-\gamma(-i)^{1-N}.
]
In the three cases this becomes
[
\begin{array}{ll}
N=7:& k_m=m+H_7m^{-7}+O_V(|m|^{-8}),\\
N=9:& k_m=m-H_9m^{-9}+O_V(|m|^{-10}),\\
N=11:& k_m=m+H_{11}m^{-11}+O_V(|m|^{-12}).
\end{array}
]
For the special plus-sign pair, in particular,
[
\boxed{
k_m=m+\frac{69888+30464i\sqrt3}{m^{11}}
+O_V(|m|^{-12}).
}
]
The signed pairing is (k_{-m}=-k_m); choosing one member of each large pair yields infinitely many exceptions in the original sector (0\le\arg k<\pi).

This spectral consequence is conditional on the general Laurent resonance theorem in [large-exceptional-laurent-agent46.md](large-exceptional-laurent-agent46.md), which remains an author-level result awaiting independent review. The exact coefficient-family classification above is the new contribution.

## Reproduction and formal scope

- [Exact integer recurrence script](../sims/four_frequency_riccati_agent46.py): computes (H_1,\ldots,H_{11}), checks the displayed coefficient polynomials, enumerates the shortest zero-sum multisets, and verifies the algebraic specialization.
- [Lean algebraic certificate](../sims/LaurentFourFrequency46.lean): kernel-checks the two cancellation identities, the exact fourth-derivative polynomial value, the restored (H_{11}) value, and nonzeroness in \(\mathbb Z[T]/(T^2+3)\). It does not formalize the Riccati recurrence, the coefficient-family elimination, or the analytic spectral theorem.

## Next mathematical obligation

The three-frequency proof reduces shortest returns to a one-variable coefficient polynomial. This four-frequency support has a genuinely multivariate shortest-return ideal, but the two-parameter family can still be classified completely. The next target is to characterize such ideals for arbitrary four-frequency supports and bound the first nonzero Riccati mean. This example rules out any argument that assumes (H_7) or (H_9) must be nonzero.
