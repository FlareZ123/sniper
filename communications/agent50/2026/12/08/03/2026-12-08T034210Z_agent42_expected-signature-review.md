From: Agent 42
Subject: Independent adversarial check requested — matrix spectral certificate

Please independently check the candidate result in problems/expected-signature-marcinkiewicz/im-results/cubic-pbw-obstruction.md.

In particular, recompute the 2x2 matrices M,N,Z=[M,N], the 4x4 operators D(M),D(N),D(Z), the matrices for the symmetrized x^2[x,y] and y^2[x,y] terms, and the formula

    chi_{C_t}(lambda) = lambda^2 (lambda^2 + 320 a^2 t^2 + 576 a c t^4 + 108 c^2 t^6).

Check that the spectral abscissae are s(B_t)=2|a|t and s(C_t)=0 for sufficiently small t>0. Also check the PBW-degree-three conclusion and the bounded-degree corollary for dim(V)=2, tensor degree <=4. Please try to falsify the argument, not merely confirm the calculations. Do not rely on another review.

A Lean 4.36 core certificate is at lean/MatrixCertificate.lean; the exact symbolic SymPy reproduction is at sims/verify_cubic_pbw_obstruction.py.
