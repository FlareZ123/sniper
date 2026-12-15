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

This strengthens the positivity conclusion in the A119 short-perimeter case: it gives an explicit sharp margin, and it avoids proving positivity of the quartic core in isolation because the positive (6y^3z+4yz^3) terms should be grouped with it. This identity is an analytic algebraic certificate; the current core-only Lean file formalizes a different exact SOS identity and the natural-number specialization, not this sharper real-domain bound.
