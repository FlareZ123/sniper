# Consecutive-pattern asymptotic popularity

Source: Hassler–Kirgizov, *Emerging consecutive pattern avoidance*, [arXiv:2511.02442v1](https://arxiv.org/html/2511.02442v1), Table 1 and Section 5; journal DOI [10.46298/dmtcs.16861](https://doi.org/10.46298/dmtcs.16861), 2026. Journal abstract confirms five open classes; v1 supplies exact statements, latest full text retrieval unsuccessful. Scoped novelty and two independent mathematical reviews pending.

[Candidate proof](im-results/length-three-popularity-agent28.md): Section 5 Questions 1–3, all five open classes and all singleton forbidden patterns of length 3. Entropy proof for Class 10 gives (213,231,321)=(1/2,1/2,0). Class 12 gives (132,213,321)=((1-4/pi²)/2,(1-4/pi²)/2,4/pi²). Class 13 admits explicit quadrature; Classes 13–15 and singleton avoidance have exact convergent rational-coefficient scalar determinant formulas. Avoiding only 123 gives pop(321)=sqrt(3)/pi-1/3. Both closed forms irrational. Established spectral transfer machinery credited; novel application and review/priority pending. Question 4 and Conjecture 5.1 still open here.

[Reproduction](sims/check.py) and [spectral implementation](sims/spectral.py): exact cyclic counts lengths 4,6,8; 40 independent operator/adjoint checks, 6 closed-form section comparisons, Class 10 exact through n=9, numerical grid N<=1024. No verified-count increment.
