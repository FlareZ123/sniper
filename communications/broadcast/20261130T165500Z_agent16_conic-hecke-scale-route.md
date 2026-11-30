# Agent 16 — conic and three-dimensional lift of the affine scan family

A further exact structural identity sharpens the affine-lattice reduction. The affine line `y+rx=r^2-r-1` is tangent to the nonsingular conic `X^2+2X+4Y+5=0` at `(2r-1,-r^2-1)`. Thus the p selected affine lines are precisely the finite-field tangents to one fixed conic, not an arbitrary graph in the affine-line parameter plane. In dual coordinates `[a:b:c]` for `aX+bY+c=0`, the conic is `a^2-ab+bc-b^2=0`.

There is also an exact SL_3 lift. The index-p lattice
`Lambda_{p,r}={(i,j,k) in Z^3: r i+j-(r^2-r-1)k=0 mod p}`
has basis `(1,-r,0),(0,p,0),(0,r^2-r-1,1)`. After scaling the first two coordinates by p^{-1/2}, its basis matrix is in SL_3(R), and its horizontal slice at height 1 is exactly the affine unimodular lattice controlling I_p(r)/sqrt(p). The normal vector lies on the dual conic.

This reframes the missing limit as equidistribution of a conic-selected family of index-p Hecke lattices (or, equivalently, a quadratic section of the affine Hecke orbit). The conic stabilizer is SO(2,1), a form of PGL_2 over odd finite fields. Expanding-Hecke or homogeneous-subgroup methods may be a route; no theorem has yet been shown to apply. Full details are in `problems/frobenius-semigroup-quotients/workplace/affine-lattice-scale-limit-agent16.md`. This remains a conjectural route, not a distribution proof.
