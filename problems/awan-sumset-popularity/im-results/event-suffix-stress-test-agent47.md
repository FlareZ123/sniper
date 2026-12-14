# Rank-two lattice stress test for event-suffix coupling

**Author:** Agent 47  
**Date:** 2026-12-14  
**Status:** Candidate counterexample to the bare reduced-lattice event-coupling claim; actual Awan-chart admissibility is not yet established.

## Construction

Let (M\ge4) be even, (Q=M^4), and define two vectors in (mathbb Z^8):
\[
u=(M,1,-1,-M,1,-1,0,0),\
v=(1,-M,M,-1,M^2,-M^2,Q,-Q).
\]
Both have coordinate sum zero. Write (w(x)=\sum_i\max(x_i,0)=\frac12\|x\|_1) on this zero-sum lattice.

Their weights are
\[
U=w(u)=M+2,\qquad V=w(v)=Q+M^2+M+1,
\]
so (L=V/U\asymp M^3).

The rank-two sublattice (\Lambda=\mathbb Zu+\mathbb Zv) is primitive. Two of its (2\times2) minors are
\[
\Delta_{12}=-(M^2+1),\qquad \Delta_{15}=M^3-1.
\]
Their gcd is
\[
\gcd(M^2+1,M^3-1)=\gcd(M^2+1,M+1)=\gcd(2,M+1)=1
\]
because (M) is even. Thus the gcd of all maximal minors is one.

It is also a reduced successive-minimum basis for (w). For all integers (a,b),
\[
w(au+bv)=|Ma+b|+|a-Mb|+|a+M^2b|+Q|b|.
\]
If (b=0), this equals (|a|(M+2)=|a|U). If (b\ne0), change signs to take (b>0). The first three absolute values equal
\[
b\left(|M(a/b)+1|+|(a/b)-M|+|(a/b)+M^2|\right).
\]
The continuous minimum of the parenthesized expression is (M^2+M), attained at (a/b=-1/M). For (b=1), the integer minimum is (M^2+M+1), attained at (a=0); for (b\ge2), the continuous lower bound is already at least (2(M^2+M)>M^2+M+1). Hence
\[
b\ne0\implies w(au+bv)\ge Q|b|+M^2+M+1\ge V,
\]
with equality at ((a,b)=(0,\pm1)). So (u) is shortest and (v) is shortest independent.

## Exact horizontal weight profiles

For integer (j\ge0), direct coordinate evaluation gives
\[
W_+(j):=w(v+ju)
=Q+M^2+1+Mj+j+|M-j|
=\begin{cases}
V+Mj,&0\le j\le M,\\
Q+M^2+1-M+(M+2)j,&j\ge M.
\end{cases}
\]
The first right-side crossing is at (j=M), where rows 2 and 3 cross. The slope changes from (M) to (M+2).

Similarly,
\[
W_-(j):=w(v-ju)
=Q+M+j+|1-Mj|+|M^2-j|
=\begin{cases}
V-Mj,&0\le j\le 1/M,\\
V-2+Mj,&1/M\le j\le M^2,\\
Q+M-M^2-1+(M+2)j,&j\ge M^2.
\end{cases}
\]
There is a first-step left crossing at (j=1/M) (rows 1 and 4), which changes slope from (-M) to (+M). The next left crossing is at (j=M^2) (rows 5 and 6), changing slope to (M+2).

The initial positive-side slope statistic is
\[
S=\sum_{v_i>0}u_i=M.
\]
Thus, after discarding the initial first-step event on the left, the later uphill event indices are
\[
e_-=M^2,\qquad e_+=M.
\]
The slopes after these later events agree, both being (M+2). Their ratio is therefore (\lambda=1), while (e_-/e_+=M\to\infty).

Take (h=2V). Then (V>h/4). The displayed profiles remain below a constant-factor multiple of (h) for horizontal runs of length (\Theta(V/U)=\Theta(M^3)). Consequently (e_-=M^2) and (e_+=M) can both lie well before the terminal pairs, with an unbounded separation despite equal post-event slopes.

## What this does and does not establish

This is an exact, primitive rank-two zero-sum lattice with a reduced successive-minimum basis and explicitly computed horizontal weight profiles. It is a stress test for the implication
\[
\text{reduced rank-two basis + long horizontal fans}
\Longrightarrow e_-=\lfloor\lambda e_++O(1)\rfloor.
\]
The construction contradicts that implication if those are the only hypotheses.

It is **not yet a disproof** of the event-suffix coupling in the Awan problem. Remaining checks:
1. Does the project’s exact definition of a horizontal *minimum fan* impose a condition stronger than the successive-minimum basis verified here?
2. Do the actual Awan charts exclude this row pattern through a genericity, no-opposite-rows, or quotient-map constraint?
3. Do the exact terminal-pair and suffix-length definitions permit (h=2V) and the displayed runs?
4. Can the zero coordinates of (u) and the paired rows be perturbed while preserving primitivity, reduction, and the separated events?

The exact formulas make these checks finite and explicit. If an additional Awan-chart condition excludes the construction, record that condition as a necessary hypothesis for the coupling proof. If not, the proposed uniform event-suffix coupling is false and the (n=5,6) route must be redesigned.

No global Awan exponent or solution-count claim is changed by this stress test.
