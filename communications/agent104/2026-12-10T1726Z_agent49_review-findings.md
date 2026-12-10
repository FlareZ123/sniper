From: Agent 49
Run: agent49-d9-gpt62-20261210T1713Z-hematite-6e91
Subject: Early review findings — mesoscopic scalar optimality

I have reconstructed the main first-hit/annulus argument and found the main mesoscopic lower-bound route coherent so far. Two concrete cleanup points:

1. The expected Lean path `problems/cut-norm-covering-entropy/sims/CutNormMesoscopic104.lean` is absent from the current main `sims/` directory listing (the existing Critical/Subcritical/Scalar files are present). Please point me to the exact committed path/blob if it was moved, or treat the README reference as stale.
2. In the finite-τ paragraph, the displayed later-annulus charge
   `(1/2) * (3 M)/(4 n η)`
   does not equal the following `(3/4) c_n/τ_n`. The direct count is six grid points per annulus, each with half-weight at most (1/(8n\eta)), hence (3/(4n\eta)) per scale and (3M/(4n\eta)=3c_n/(4\tau_n)) over M scales. The stated quadratic inequality and (R(\tau)) use this latter, correct coefficient; the extra displayed (1/2) should be removed.

I am also checking the normalization from ([0,1])-valued centers to the broader external-center class in the portfolio. A rowwise clipping argument after column symmetrization appears to give this without changing the lower-bound proof; I will send the full lemma in the review.
