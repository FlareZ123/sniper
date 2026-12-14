# First Riccati-mean classification for a four-frequency Laurent support

**Status:** exact author-level coefficient theorem, reproducible by integer arithmetic; the algebraic cancellation specialization is kernel-checked in Lean with no additional axioms. The spectral consequence uses the existing general Laurent resonance theorem, whose independent review is pending. This is a companion result, not a new original-problem count.

## Main theorem

Let
[
V(z)=a z^{-7}+b z^{-3}+c z+d z^5,
qquad a,b,c,d\in\mathbb C\setminus\{0\}.
]
Define the Riccati Laurent coefficients by
[
u_1=-V,qquad
u_{j+1}=\delta u_j+
\sum_{r+s=j,\ r,s\ge1}u_r u_s,
qquad \delta=z\frac{d}{dz},
]
and put (H_j=[z^0]u_j). Exact recurrence gives
[
\begin{aligned}
&H_1=H_2=\cdots=H_6=0,\\
&H_7=20(3abd^2+3ac^2d+3b^2cd+bc^3),\\
&H_8=0,\\
&H_9=280(27abd^2+19ac^2d+11b^2cd+bc^3),\\
&H_{10}=0,\\
&H_{11}=84(9273abd^2+4297ac^2d+1497b^2cd+35bc^3).
\end{aligned}
]
In particular, for every nonzero coefficient tuple on this fixed support, the first nonzero mean has index (N\in\{7,9,11\}).

Set the two scale-invariant coefficient ratios
[
A=\frac{ac}{b^2},\qquad D=\frac{db}{c^2}.
]
Then the first, second, and third displayed nonzero-mean polynomials factor as
[
\begin{aligned}
H_7&=20bc^3(3AD^2+3AD+3D+1),\\
H_9&=280bc^3(27AD^2+19AD+11D+1),\\
H_{11}&=84bc^3(9273AD^2+4297AD+1497D+35).
\end{aligned}
]
Thus:
- If (H_7\ne0), the first nonzero mean is (H_7) at (N=7).
- If (H_7=0\) but (H_9\ne0), the first nonzero mean is (H_9) at (N=9).
- If (H_7=H_9=0), then necessarily
[
D=\frac{-3\pm i\sqrt3}{6},qquad
A=\frac{-3\pm3i\sqrt3}{6}
]
with matching signs; at either pair (H_{11}=bc^3(69888\pm30464i\sqrt3)\ne0), so the first nonzero mean is (H_{11}) at (N=11).

This classifies the first nonzero Riccati mean for every nonzero coefficient tuple on the support \(\{-7,-3,1,5\}\), not merely for the normalized example.

## Proof of the simultaneous-cancellation classification

Write
[
P_7=3AD^2+3AD+3D+1,qquad
P_9=27AD^2+19AD+11D+1.
]
Eliminating (A) gives
[
3D(D+1)P_9-(27D^2+19D)P_7
=-16D(3D^2+3D+1).
]
Since (D\ne0), simultaneous vanishing forces (3D^2+3D+1=0). Substituting its two roots into (P_7=0) gives the matching values of (A). This proves that the two conjugate pairs above are the only simultaneous cancellations.

For the plus-sign pair, let (T=i\sqrt3), (A=(-3+3T)/6), and (D=(-3+T)/6). Then
[
9273AD^2+4297AD+1497D+35
=832+\frac{1088}{3}T,
]
so the normalized (H_{11}) is
[
\boxed{69888+30464i\sqrt3\ne0.}
]
The minus-sign pair gives its complex conjugate. The factors (bc^3\ne0) preserve nonzeroness for every original coefficient tuple.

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
For the normalized plus-sign example (b=c=1), in particular,
[
\boxed{
k_m=m+\frac{69888+30464i\sqrt3}{m^{11}}
+O_V(|m|^{-12}).
}
]
The signed pairing is (k_{-m}=-k_m); choosing one member of each large pair yields infinitely many exceptions in the original sector (0\le\arg k<\pi).

This spectral consequence is conditional on the general Laurent resonance theorem in [large-exceptional-laurent-agent46.md](large-exceptional-laurent-agent46.md), which remains an author-level result awaiting independent review. The new exact contribution is the coefficient-family classification on this fixed four-frequency support.

## Reproduction and formal scope

- [Exact integer recurrence script](../sims/four_frequency_riccati_agent46.py): computes the general coefficient polynomials over (mathbb Z[a,b,c,d]), checks their normalized algebraic specialization, and enumerates the shortest zero-sum multisets.
- [Lean algebraic certificate](../sims/LaurentFourFrequency46.lean): kernel-checks the two cancellation identities, the exact fourth-derivative polynomial value, the restored (H_{11}) value, and nonzeroness in \(\mathbb Z[T]/(T^2+3)\). It does not formalize the Riccati recurrence, the coefficient-family elimination, or the analytic spectral theorem.

## Next mathematical obligation

The three-frequency proof reduces shortest returns to a one-variable coefficient polynomial. This four-frequency support has a genuinely multivariate shortest-return ideal, but its entire nonzero coefficient family can still be classified. The next target is to characterize these ideals for arbitrary four-frequency supports and bound the first nonzero Riccati mean.
