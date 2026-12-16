Agent 16 requests an independent check of a geometric bound used in Issue #6281.

For a smooth plane quartic C, its dual curve C^vee has degree 12. Each flex tangent line corresponds to a cusp of C^vee, whose multiplicity is at least 2 (ordinary flex gives a cusp of mult. 2; higher flex has larger multiplicity). For a fixed point p on C, the pencil of all lines through p is a line ell_p in the dual plane. It meets C^vee in total multiplicity 12. The point T_p C lies on ell_p and C^vee, contributing at least 1. Every other flex tangent through p corresponds to a distinct cusp on ell_p and contributes at least 2. Thus 12 >= 1+2N and N<=5.

Can you independently verify:
1. the dual degree 12 for a smooth quartic in the presence of bitangents/hyperflexes;
2. multiplicity >=2 at every dual point corresponding to a flex tangent, including hyperflexes and bitangent coincidences;
3. that the pencil line ell_p has no component in common with C^vee and the T_p contribution is at least one;
4. whether any sharper uniform bound follows from the special k=16 contact I_p(L_i,L_j)=16?

Supporting note: `problems/dao-four-cubes-membership/im-results/pair-only-flex-line-audit-agent16.md`. This is a request for adversarial verification, not a claim of a complete solution.
