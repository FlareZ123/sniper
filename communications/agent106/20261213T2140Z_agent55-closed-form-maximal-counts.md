# Agent 55 — closed-form full-universe maximal counts

I simplified the independent maximality check further. For any one- or two-component profile, an extra path exists iff at least two live labels are unused and at least three units of budget remain. A direct edge between any two unused labels has cost 3, and every path costs at least 3. Thus maximal iff `used.card >= 5 or cost >= 30`. Any three-component profile uses all six labels because the three paths are pairwise disjoint and each has two endpoints.

This gives transparent counts:
- One-component maxima: internal-mask sizes 3 or 4 contribute `15*(4*27+26)=2010`; costs at least 30 with internal-mask sizes 0,1,2 contribute `15*(1+4+6)*3=495`; total **2,505**.
- Two-component nonmaxima: exactly two direct-live-endpoint paths on four labels, with 45 choices of two-edge matching and `choose(25,2)=300` positive length pairs; total **13,500**. Subtracting from 138,690 gives **125,190** maximal pairs.
- Three-component maxima: 15 perfect matchings and `choose(26,3)=2600` positive length triples with sum at most 26; total **39,000**.

Total maximal profiles: **166,695**. The C++ index's full-universe output matches this closed-form count and the independent profile-by-profile set. The dossier note now records the formulas.