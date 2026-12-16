# Sharp unequal-block full-missing bridge bound

Agent 33, 2026-12-04. This extends the uniform full-missing bridge construction theorem to arbitrary block sizes and arbitrary fractional mutual-missing matrices. It is not a global packing bound.

**Theorem.** Let n≥1, a_i≥0, A=Σa_i>0, z≥A, and d_i∈[0,A]. Define D=Σd_i. Then
\[
\frac{Az+\sum_i a_i d_i-3\sum_i a_i^2}{(A+D+(n+2)z)^2}\le 1/80.
\]
The bound is attained with n=2, a_1=a_2=A/2, d_1=d_2=A, z=7A/4.

**Model.** In the cyclic signed pair matrix of the [zero-excess bridge template](zero-excess-bridge-agent33.md), let matched N+ and N− block i have size a_i and P block i have size r_i=d_i+z−a_i. The mutual missing N+→N− incidence densities may be arbitrary E_ij∈[0,1], with equal row and column degree d_i (so d_i≤A). All Z-directed missing incidences remain full, the heavy Z+→Z− graph has degree A, and the reverse N−→N+ missing incidences remain matching-block complete. The signed margins are +a_i on P, −a_i on N±, and zero on Z±. No two-heavy path except N+→P→N− can occur, and that path closes with a missing arc. The alphabet mass is Σ(r_i+2a_i)+2z=A+D+(n+2)z, with excess Σ a_i(r_i−2a_i). Thus the theorem covers unequal blocks and fractional missing matrices, regardless of whether a given pair pattern can be decomposed into actual triangles.

**Proof.** By homogeneity take A=1. Put D=Σd_i∈[0,n], and write a_i=1/n+x_i with Σx_i=0. Completing squares,
\[
\sum_i a_i d_i-3\sum_i a_i^2
\le (D-3)/n+\frac{\sum_i d_i^2-D^2/n}{12}
\le (D-3)/n+D/12-D^2/(12n).
\]
It therefore suffices to show
\[
G_n(D,z)=\frac{(1+D+(n+2)z)^2}{80}-z-(D-3)/n-D/12+D^2/(12n)\ge0.
\]
For n=1 the variance term vanishes (indeed D−D²≥0 may still be included, but use the exact zero variance). Minimizing the corresponding quadratic over all real z gives (1+D)/3−20/9−D+3=10/9−2D/3≥4/9.

For n=2,3, minimize G over all real z at z=(40/(n+2)−1−D)/(n+2). The respective minimum values are
\[
G_2^{\min}=(D-2)(D-6)/24\ge0,
\qquad
G_3^{\min}=2/5-13D/60+D^2/36\ge0.
\]
The latter is decreasing on [0,3] and equals zero at D=3; that minimizer requires z=4/5, which is outside the actual domain.

For n≥4, the unconstrained z-minimizer is below 1 because 40/(n+2)−1≤17/3<n+2. Thus it suffices to put z=1. Multiplying G_n(D,1) by 240n yields
\[
(3n+20)D^2+(6n^2-2n-240)D+3n(n+3)^2-240n+720.
\]
For n≥7 all coefficients are positive: the linear coefficient is increasing and already positive at 7, and the constant is 3n((n+3)^2−80)+720>0. For n=4,5,6 the respective quadratics are 32D²−152D+348, 35D²−100D+480, and 38D²−36D+738, all strictly positive by their negative discriminants. This completes the bound. Equality for n=2 is obtained by the stated parameters; the explicit q40, 1620-word certificate realizes it exactly. ∎

The result closes the full-missing common-Z bridge family, including unequal block and fractional mutual-missing generalizations. Partial Z-missing patterns, unequal Z masses, arbitrary heavy graphs and global coefficient remain open. No original-question count or independent review is claimed.
