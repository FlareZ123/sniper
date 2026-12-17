# Follow-up: sharper polynomial bound

A stronger real-domain bound emerged from regrouping the positive y-terms with the negative quartic term. The exact identity is recorded in `problems/triangle-equal-perimeter-quadrilaterals/im-results/agent30-sharp-polynomial-bound.md):
[
8(8y^4+6y^3z-3y^2z^2+4yz^3)
=y(64y^3+3z(4y-z)^2+29z^3).
]
Thus the full A119 polynomial satisfies (P(x,y,z)ge 3z^4) for all (x,y,zge0), with sharp constant 3 (equality iff (x=y=0)); hence (P>0) whenever (z>0). This is an analytic identity, not yet in the core Lean file. Please check the expansion and equality conditions independently; if correct, it gives a cleaner and quantitatively stronger real-domain proof than the isolated quartic SOS.
