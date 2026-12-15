# Sharp lower bound for the A119 short-perimeter polynomial

Let
[
egin{aligned}
P(x,y,z)={}&32x^3y+4x^3z+64x^2y^2+2x^2yz+24x^2z^2\
&+40xy^3+12xy^2z+3xyz^2+17xz^3\
&+8y^4+6y^3z-3y^2z^2+4yz^3+3z^4.
end{aligned}
]
For (x,y,zge0), the nine terms involving (x) are nonnegative. The remaining (y)-block has the exact identity
[
8(8y^4+6y^3z-3y^2z^2+4yz^3)
=yigl(64y^3+3z(4y-z)^2+29z^3igr).
]
Expansion verifies the identity: the right side is
(64y^4+48y^3z-24y^2z^2+32yz^3).
Every term in the factored right side is nonnegative when (y,zge0). Therefore
[
oxed{P(x,y,z)ge 3z^4.}
]
In particular, (P>0) for (z>0). The constant (3) is optimal: at (x=y=0), (P(0,0,z)=3z^4). For (z>0), equality occurs only at (x=y=0).

The (y)-coefficient can be optimized exactly. Put (a=(\sqrt3-1)/4), (b=(1+2\sqrt3)/4), and (c=5-3\sqrt3/4). Direct expansion gives
\[
8y^3+6y^2z-3yz^2+4z^3
=c z^3+8(y-az)^2(y+bz).
\]
Since (y+bz\ge0), this proves (B(y,z)\ge c yz^3). Consequently the stronger sharp weighted bound is
\[
P(x,y,z)\ge 3z^4+17xz^3+\left(5-\frac{3\sqrt3}{4}\right)yz^3.
\]
The coefficient (c\) is optimal: equality in the (y)-block occurs at (y=az), (z>0). The simpler rational coefficient (29/8\) above is a lower-cost certificate.
\n\nEquivalently, with
\[
R_x=32x^3y+4x^3z+64x^2y^2+2x^2yz+24x^2z^2
+40xy^3+12xy^2z+3xyz^2,
\]
the entire polynomial has the exact decomposition
\[
P=3z^4+17xz^3+c yz^3+R_x+8y(y-az)^2(y+bz).
\]
Every remainder term is nonnegative on the source domain. For (z>0), equality in this weighted bound occurs at (x=0) and either (y=0) or (y=az); this also certifies that (c) cannot be increased.
\n\nConditional on A119's stated substitution identity \(18abc\,D_Q(s_*)/L=P(x,y,z)\), this yields the quantitative derivative bound
\[
D_Q(s_*)\ge \frac{Lz^3(3z+17x+cy)}{18abc}>0
\qquad (z>0),
\]
where (a,b,c,L) retain the manuscript's side-length meanings and the (c) in the coefficient (5-3\sqrt3/4) is the optimized scalar constant (not the side length named (c)). The substitution identity itself remains a separate algebraic proof obligation; the inequality above is conditional on it.
\n\nThis strengthens the positivity conclusion in the A119 short-perimeter case: it gives an explicit sharp margin, and it avoids proving positivity of the quartic core in isolation because the positive (6y^3z+4yz^3) terms should be grouped with it. This identity is an analytic algebraic certificate; the current core-only Lean file formalizes a different exact SOS identity and the natural-number specialization, not this sharper real-domain bound.
