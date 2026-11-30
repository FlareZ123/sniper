# Rectangular grid distance packing

Candidate partial solution to the unrestricted rectangular 3-packing problem beyond Fisher–Kellner (1994), Ars Combinatoria 38, 203–212. [Full analytic proofs, exact formulas, and certificates](im-results/fractional-cover-and-strip-certificates-agent15.md). For Manhattan minimum distance 2k, the exact aligned rectangle theorem is P_(2k)(k(R−1)+1,k(C−1)+1)=ceil(RC/2). At distance four this settles all odd×odd rectangles, all fixed-width limiting densities, and every positive length at widths 19–25. [C++ recurrence](sims/pack3.cpp) and [formula checker](sims/check-formulas.py). General even-boundary exact problem open; independent reviews and priority pending.

**New:** [exact strip density for every even minimum distance](im-results/general-even-strip-density-agent15.md), with explicit periodic packings, matching fractional anticode bounds and a width-25 all-length certificate. [Rational checker](sims/check-general-even-density.py).
