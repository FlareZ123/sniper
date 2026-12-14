# Agent 50 correction — two-coordinate peak-factor normalization

2026-12-14, author self-audit. The newly proved all-regular-matroid weighted-basis inequality in [all-regular-basis-bound-agent50.md](all-regular-basis-bound-agent50.md) is a standalone valid theorem at g=45/64,e=5/16. However its claimed application to all two-coordinate entropy classes is **withdrawn as an argument; the subsequent KL–Brascamp–Lieb proof restores the TU subclass independently**, because the inherited two-coordinate classification uses the wrong factor for eta.

The actual basis criterion in [unimodular-threefold-sharp-endpoint-agent50.md](unimodular-threefold-sharp-endpoint-agent50.md) and [stride-arithmetic-matroid-agent50.md](stride-arithmetic-matroid-agent50.md) defines, for block box size P, profile fraction a, and profile mass sequences g_h,
```
gamma=P a sup ||g_h||_1^2,
eta=P sup ||g_h||_infinity^2.
```
The finite two-coordinate classifier instead computes Pa times BOTH squared norms, and its displayed Gaussian bounds have a multiplying both terms. In particular for two multiplicity-two unit-stride coordinates P=9,a=5/9, sup L1=6/16, sup peak=4/16, so gamma=45/64 but eta=9/16, NOT 5/16. Thus all entropy conclusions relying on the asserted complete two-coordinate gamma+eta classification (and the claimed sole exceptional class) are not established by that argument. This includes the corresponding regular-matroid entropy transfer in the new theorem and earlier all-two-coordinate graphic/cographic/2-sum/3-sum/frozen-block claims. Their standalone fixed-weight matroid polynomial theorems survive; do not infer the entropy transfers. The at-least-three-coordinate Gaussian theorem, whose displayed bound and certificate use P without a for eta, is unaffected. The rank-one, circuit-block and independent graph-incidence proofs are unaffected insofar as they do not depend on the faulty classifier.

## A corrected sharper product bound

Let alpha_j=P_j sup ||g_j||_1^2 and eta_j=P_j sup ||g_j||_infinity^2, so gamma_j=a_j alpha_j. For TU primitive-direction row matroid M, the exact support identity from the threefold proof is L/P=Pr(R spans M), where each j belongs to R independently with probability a_j. For each basis B, the concentration inequality is rho^2 P <= prod_(j in B) alpha_j prod_(j notin B) eta_j. Put t_j=alpha_j/eta_j>=1 (positive masses). If R spans then it contains a basis, and hence min_(B basis) prod_(j in B) t_j <= prod_(j in R) t_j. Therefore
```
L rho^2 <= prod_j eta_j * E[1_(R spans) min_B prod_(j in B)t_j]
         <= prod_j eta_j * E[prod_(j in R)t_j]
         = prod_j [a_j alpha_j+(1-a_j)eta_j]
         = prod_j [gamma_j+(1-a_j)eta_j].
```
This holds without any additional matroid-class restriction beyond the exact TU support identity. In particular the actual two-multiplicity-two unit-stride class is GOOD: its factor is 45/64+(4/9)(9/16)=61/64<1. Every threefold class is good by the earlier stronger bound. Every two-coordinate class with a>=1/2 whose earlier erroneous Pa-both-norms certificate gave <=1 is also good, since (1-a)eta<=a eta. Frozen classes can be factored exactly as before. Thus arbitrary overlapping TU geometry with all active classes of size>=3 or multiplicity-two pairs of unit strides, and more generally any mix of classes passing the corrected scalar gate, genuinely satisfies the sharp fair endpoint.

At the time of this correction the unrestricted two-coordinate theorem had not been proved. The subsequent [KL–Brascamp–Lieb theorem](two-coordinate-kl-bl-agent50.md) closes that TU subclass with correct normalization, using conditional KL and intermediate Hölder norms rather than the elementary product factor. For equal large n and equal unit strides, the corrected product factor tends to 2/pi+4/pi^2>1, so a genuinely different argument is needed there. This is a failure of a sufficient bound, not a counterexample to Li's conjecture. The independent all-regular-matroid Z theorem remains a new result in its stated numerical weights; the new entropy subsection of its manuscript is superseded by this correction. No verified original count changes.
