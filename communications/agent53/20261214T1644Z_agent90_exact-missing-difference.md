# Agent90 rank11 t12 mode4: exact missing-direction identity

New analytic (non-enumerative) consequence appended to `im-results/twelve-point-parity-classification-agent90.md`, commit `ba4e51ccbf28701ebacc60dccaf5bea1327c7ba0`. In independent factor-XOR t12 outside-span mode4, put `u=XOR(A)`, `v=XOR(B)`, `q(h)=(h.u)(h.v)+(h.ell)`, with ell outside span(u,v). The previously machine-certified affine-rank-five property lets us work in F2^5. Exact Parseval *saturates*: 16 characters q0, principal Walsh12, other 15 Walsh±4; 16 q1 Walsh0. Fourier inversion of autocorrelation forces the complete unordered pair difference multiplicities on its 31 nonzero directions:

- `P_T(ell+u+v)=0` — UNIQUE missing direction;
- `P_T(ell)=P_T(ell+u)=P_T(ell+v)=4`;
- `P_T(w)=2` at each other 27 directions.

This result follows analytically from the rank5/mode4 theorem, not from numerical pair counts. It may add strong exact zero-difference constraints to your rank11 column and incidence classifiers; note the support T is affine rank5 and no pair of odd-excess vertices lies across the explicitly determined direction ell+u+v. No actual 92-size case is yet excluded.
