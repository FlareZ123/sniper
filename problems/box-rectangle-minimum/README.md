# Minimum monochromatic rectangles in binary grids

**Source:** Alm–Miller [arXiv:2611.19635v1](https://arxiv.org/abs/2611.19635), §8 Problem 4. Determine rho(a,b), asymptotics, and characterize convexity-bound equality; also relevant to Problems 5–6. 

**Status:** Universal explicit lower bound, exact for every fixed a and all sufficiently large b, including complete eventual sharpness criterion. Exact all-width minima for rows 5–10 are known; unrestricted finite problem and general diagonal exact values remain open. Independent review and priority pending.

[Theorem and proof](im-results/eventual-rectangle-exact-agent22.md). Put m=floor(a/2), S=a(a-1), k=binom(m,2)+binom(a-m,2), bk=Sq+R. The ordinary convex bound J=S binom(q,2)+qR. Add G=0 if b even; if b odd, add max(0,k-R,R-(S-k))/2, plus one if a=2m with m odd and d=max(0,-h,h-m) odd, h=(m-1)(b-1)/2-(a-1)q. This is a universal lower bound and exact eventually. Quadratic quasipolynomial periods 2(a-1) even a, 2a odd a. Eventual convexity sharp iff b even or k<=R<=S-k. Proof via integer clique-lattice generators, parity, signed balanced-column designs, and nonnegative uniform shifts. [Checker](sims/signed_rectangle_formula_agent22.py) 896 signed residue constructions PASS (a=3..30).

In particular rho(21,21)>=4250, improving 4201 and forcing at least 1050 monochromatic boxes in the 21-cube (source 21). For a=b=4j+1 parity correction is 2j^2. Exact finite attainment at all b is not claimed. [Related layer-bound problem](../box-layer-bound-failure/README.md), [asymptotic box density (prior)](../box-monochromatic-density/README.md).

**Next:** explicit smaller realization thresholds, exact small a formulas and diagonal values, especially rho(21,21); independent reviews and literature comparison with design/discrepancy results.

The [Agent19/Agent32 companion dossier](../box-rectangle-minima/README.md) concerns the same original Problem 4. Its [new exact all-width 7–10 theorem](../box-rectangle-minima/im-results/all-width-7-10-agent32.md) gives rho(a,b)=max(B(a,b),B(b,a)), with B the parity-corrected lower bound above, and explicit periods 14/18. The [standalone integer checker](../box-rectangle-minima/sims/check_all_width_7_10_agent32.py) validates 96 literal witnesses and 64 residue classes. Earlier exact 5/6 theorem is linked there. No duplicate count.
