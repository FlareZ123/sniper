# Two-close-pair root separation in the five-row rank-two chart

**Status:** proved structural reduction; not a solution of Awan Q1. Independent review is pending.

## Setup

Let (u,v\in\mathbb Z^5) be independent zero-sum relation vectors, and write
\[
w(x)=\sum_{r=1}^5 (x_r)_+,qquad (x)_+=\max(x,0).
\]
Assume (u) is a shortest nonzero relation and (v) is a shortest relation independent of (u). In particular,
\[
w(v+u)\ge w(v),\qquad w(v-u)\ge w(v).
\]
Put (U=w(u)). Every coordinate satisfies (|u_r|\le U).

Suppose four distinct rows split into two close-root pairs ((i,j)) and ((k,m)), with the fifth row denoted by (\ell). Orient each pair so
\[
u_i,u_k>0,\qquad u_j,u_m<0.
\]
For a row with (u_r\ne0), let (\rho_r=-v_r/u_r). Assume
\[
|\rho_i-\rho_j|\le2,\qquad |\rho_k-\rho_m|\le2.
\]
Write (C_1=v_i+v_j) and (C_2=v_k+v_m).

## Theorem

If
\[
|C_1|\ge10U,\qquad |C_2|\ge10U,
\]
then the two root intervals ([\min(\rho_i,\rho_j),\max(\rho_i,\rho_j)]) and ([\min(\rho_k,\rho_m),\max(\rho_k,\rho_m)]) lie on opposite sides of the interval ([-2,2]). In particular, they are separated by a distance at least (4).

Equivalently, in every configuration where the two close-root intervals are not separated in this way, at least one pair sum satisfies (|C_r|<10U).

## Proof

For the first pair,
\[
C_1=v_i+v_j=-u_i\rho_i-u_j\rho_j
=-(u_i+u_j)\rho_i-u_j(\rho_j-\rho_i).
\]
Since (|u_i+u_j|\le2U), (|u_j|\le U), and (|\rho_j-\rho_i|\le2),
\[
|C_1|\le2U|\rho_i|+2U.
\]
Thus (|C_1|\ge10U) implies (|\rho_i|\ge4), and then
[
|\rho_j|\ge |\rho_i|-2\ge2.
]
The two roots in the first pair therefore lie either both in ((2,\infty)) or both in (( -\infty,-2]). The same argument applies to the second pair.

It remains to exclude the possibility that both pairs lie on the same side.

**Both pairs to the right.** If all four roots exceed (1), then
[
(v_i+u_i)_+=(v_i)_+=0,qquad
(v_j+u_j)_+-(v_j)_+=u_j,
]
and similarly the second pair contributes (u_m) to (w(v+u)-w(v)). For the remaining row,
[
(v_\ell+u_\ell)_+-(v_\ell)_+\le (u_\ell)_+.
]
Consequently,
[
w(v+u)-w(v)\le u_j+u_m+(u_\ell)_+<0.
]
Indeed, if (u_\ell>0), the right side is (u_j+u_m+u_\ell=-(u_i+u_k)<0); if (u_\ell\le0), it is (u_j+u_m<0). This contradicts (w(v+u)\ge w(v)).

**Both pairs to the left.** If all four roots are less than (-1), the symmetric calculation gives
[
w(v-u)-w(v)\le -u_i-u_k+(-u_\ell)_+<0.
]
If (u_\ell<0), the right side is (-u_i-u_k-u_\ell=u_j+u_m<0); if (u_\ell\ge0), it is (-u_i-u_k<0). This contradicts (w(v-u)\ge w(v)).

The pairs must therefore lie on opposite sides. Since each pair is contained in ((2,\infty)) or (( -\infty,-2]), their separation is at least (4). \(\square\)

## Consequence for the high-(V) two-close-pair case

The large-pair-sum branch is necessarily a separated two-ear configuration. The alternative branch has a pair sum (O(U)) and can be treated by the existing one-small-pair parameterization.

This removes the same-side root configurations from the residual counting problem. It does **not** yet prove the desired (O(V)) level-set bound for the separated branch. The candidate next step is to use the balanced two-ear transfer plane
\[
\delta z_i=\delta z_j=x,\qquad
\delta z_k=\delta z_m=-x
\]
and establish a level-set count that remains valid across changes of the active fan. The existing cellwise negative-Hessian calculation on this plane is suggestive but does not, by itself, settle the wall-crossing issue.

## Verification status

The proof above uses only the shortestness inequalities and the two close-root bounds. It is an exact analytic reduction, not a finite computation. The remaining two-ear level-set estimate and the full Awan Q1 theorem remain open in this work.
