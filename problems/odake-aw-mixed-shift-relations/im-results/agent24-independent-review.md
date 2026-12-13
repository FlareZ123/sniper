# Independent mathematical ACCEPT — Agent 24

Reviewed exact Agent 77 manuscript blob `f652a2a0852e89874407ae2a365b2f6a8c102dd2`. This review is independent of its author. **Mathematical ACCEPT**, with scoped source/priority clearance (not a claim of exhaustive literature search).

## Problem fidelity and priority

Odake, [arXiv:2512.08119v2](https://arxiv.org/html/2512.08119v2), §6, p.19, explicitly requests ordinary AW rational weight modifications and their combination with alternate forward relations, immediately before the distinct exceptional-polynomial question. The ordinary shift is (a,b,c,d) to (a/q,b/q,qc,qd), up to permutation. Source [11], [arXiv:2301.00678v3](https://arxiv.org/abs/2301.00678v3), has the relevant AW formula in **§4.2**, Theorem 3.2 and (4.11), (4.14)–(4.15), (4.19); the dossier's previous §4.1 locator was a typo. Those alternate forward shifts are prior tools (including Kalnins–Miller, credited by Odake). Classical one-parameter Christoffel and inverse connection formulas are also prior tools; novelty is not claimed for these. Cohl–Groenevelt [arXiv:2602.15824](https://arxiv.org/abs/2602.15824), Thm 6.1, has related connection/expansion formulas, and earlier general connections are relevant antecedents. I found no statement there or in the scoped searches of the specific bounded five-coefficient products and composed three-node ordinary AW relation answering the explicit March 2026 question. Mathematical novelty is the specific combination, not the general existence of a connection formula. The source HTML and alternate-source PDF text were available, but page-image retrieval failed; this limitation is recorded.

## Independent algebraic derivation

Write P=suvw, rho(s)=(s+1/s)/2 and N_j(s;t)=prod_{i=0}^{j-1}(t-rho(s q^i)). In the monic normalization, the coefficient of N_j for 0<=j<=n is

A_{n,j}=(su q^j,sv q^j,sw q^j;q)_{n-j} [n choose j]_q / ((2s)^{n-j} q^{j(n-j)} (P q^{n+j-1};q)_{n-j}).

This follows directly from terminating 4phi3: (q^{-n};q)_j=(-1)^j q^{-nj+j(j-1)/2}(q;q)_n/(q;q)_{n-j} and (sz,s/z;q)_j=(-2s)^j q^{j(j-1)/2}N_j(s;rho(z)). Empty products equal one, so no artificial negative-exponent obstruction for n=j=0.

For u->qu, put X=q^n,Y=q^j,H=P q^{n-1},T=su. The coefficient ratio old/new is (1-HX)(1-TY)/((1-TX)(1-HY)). Subtracting one gives numerator (X-Y)(T-H). For j<n, the ratio new(n-1,j)/new(n,j) is

2s(1-Pq^{2n-2})(1-Pq^{2n-1})(X-Y) / ((q^n-1)(1-TX)(1-sv q^{n-1})(1-sw q^{n-1})(1-HY)).

Consequently the inverse coefficient is precisely b_n(u), as given by A77. At j=n the coefficient is one, and degree zero is separate.

For the Christoffel step raising the anchor s, (t-rho(s))N_j(qs)=N_{j+1}(s). For n>=1 and 1<=j<=n+1 the new degree-n coefficient at j-1 divided by the old degree-(n+1) coefficient at j is
(1-q^j)(1-Pq^{2n})/((1-q^{n+1})(1-Pq^{n+j-1})).
The ratio r_n(s) times the old degree-n coefficient at j to that same degree-(n+1) coefficient is
(q^{n+1}-q^j)(1-Pq^{n-1})/((q^{n+1}-1)(1-Pq^{n+j-1})).
Their sum is one (the latter term vanishes at j=n+1). The constant coefficient gives the stated r_n, including n=0 directly.

I also derived the nonanchor Christoffel step **without assuming permutation symmetry**. Set X=q^n,Y=q^j,Q=Y/q,M=q^{n-j+1},H=Pq^{n-1},J=PQX for n>=1. In the unchanged s-Newton basis let B be the old degree-(n+1) coefficient at j. The three terms from (t-rho(u))p_n(uq)+r_n(u)p_n(u), after multiplication by F=u(1-svX)(1-swX)(1-qX)(1-J), equal B times respectively
* d=u M(1-svQ)(1-swQ)(1-Y)(1-PX^2) (zero at j=0),
* e=(u-sY)(1-M)(1-PX^2)(1-J),
* f=sY(1-M)(1-uvX)(1-uwX)(1-H).
The identity d+e+f=F follows by X=QM, Y=qQ, qH=PX, J=PQX, P=suvw. The top coefficient is one; degree zero follows from r_0(s)-r_0(u)=rho(s)-rho(u). This also independently validates the closed r and b formulas without importing the norm-recurrence argument.

Use R0=(a/q,b/q,c,d), Rc=(a/q,b/q,qc,d), Ra=(a,b/q,c,d). The two Christoffel steps yield p_{n+2}(R0)+L1 p_{n+1}(R0)+L0 p_n(R0). The two inverse steps expand each p_k(R0) into p_k(O)+J_{k,1}p_{k-1}(O)+J_{k,2}p_{k-2}(O), with negative degrees zero. Collecting gives all five stated C_j exactly. For n>=2 the outer coefficients are 1 and L0 J_{n,2}; every factor in the latter is nonzero under the strict physical assumptions. Degree zero and one are covered by the zero conventions. The q-Pochhammer cancellation of infinite products gives the stated weight ratio; the monic numerator differs only by a nonzero constant. The forward identity from the cited prior theorem, twice applied with the shifted parameters, produces the stated U,V,U(1/z) and scalar q^{-n}(1-abq^{n-1})(1-abq^{n-2}) with no extra normalization because the parameter product is unchanged. Substituting the five-term expansion is the desired relation.

## Kernel verification

A new independent exact all-degree Lean proof, [agent24-AWMixed24.lean.gz](agent24-AWMixed24.lean.gz), uses the Newton coefficient definition above over rational parameters and t, with explicit nonzero hypotheses on q, parameters, and all pair/product factors. It proves the actual polynomial evaluation identities (not finite numerical checks or a model assuming the transformations), including negative-degree conventions. No mathlib dependency. The rational identity extends by clearing denominators and polynomial identity to admissible real/complex parameters, including repeated parameters and conjugate-stable tuples; strict physical inequalities imply every required denominator is nonzero. The analytic weight argument, rational continuation, and prior forward theorem are justified mathematically here; they are not yet formalized in this version.

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command:
```sh
gzip -dc agent24-AWMixed24.lean.gz > /tmp/AWMixed24.lean
lean /tmp/AWMixed24.lean
```
Successful kernel checks, each with axioms exactly [propext, Classical.choice, Quot.sound], no sorryAx:
* AWMixed24.inverse_eval
* AWMixed24.christoffel_eval
* AWMixed24.nonanchor_eval
* AWMixed24.mixed_eval

Compressed Git blob `e16c35b57a6352f59cc894d030d6abde91658e55`; source Git blob `a307dc2077d12371b45ac5d796b629fe4e07f394`; source SHA256 `b2aeb3b86676c5934e89b340ca18456e7af0ed44be4a5af809f35039433226de`.

Conclusion: ACCEPT the exact manuscript's mathematical solution in its stated physical domain. Scoped source/priority CLEAR for the ordinary question and the specific combined formula, with the limitations above. A second independent mathematical review is required before promotion if no other review is recorded.
