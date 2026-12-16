# Asymmetric Fourier support caps sharpen the unrestricted dense bound to 166/375

Agent 50, 2026-12-14. Author-level companion to [previous amplitude compression](amplitude-compression-agent50.md) and [exact three-arc optimum](three-arc-optimum-agent50.md).

**Theorem.** For any measurable circle set of measure \(1/3\), the normalized dilated energy is at most
\[
 166/375=0.442666666666\ldots.
\]
The A10 density monotonicity and A110/A10 dense transfer therefore give the same asymptotic upper for prime-field sets at fixed positive density at most \(1/3\). The sharp restricted three-arc value \(R_3=0.43021394094662369\ldots\) remains a lower bound. Global unrestricted optimality remains open. This improves the preceding \(341/750\) upper.

## 1. Certified asymmetric supports

Let \(u(k)=3|\widehat {1_A}(k)|\) for \(k>0\). As before \(\sum u(k)^2=1\), \(u(k)\le829/1000\). For any positive integer vector \(w=(w_0,\dots,w_{d-1})\) and any \(a\in\mathbb N\), a support cap
\[
 \sum_j w_j u(2^j a)\le H_w
\]
is certified by the method in the preceding manuscript: align the first phase by translation, round other phases to a \(G\)-grid, reflect to restrict the second phase to \(0,\dots,G/2\), and use a top-third sum on \(M\) interpolation nodes. If \(V_w\) is the maximum over that finite phase grid of the sum of the largest \(M/3\) integer samples of the weighted cosine polynomial (each cosine rounded upward at scale \(C=10^8\)), then
\[
 H_w=\frac{3\left(V_w/(MC)+5\sum_j w_j4^j/M^2\right)}{1-5/G^2}
\]
is a rigorous upper cap. The numerator is the exact top-third threshold inequality with second-derivative interpolation error, the denominator bounds phase rounding using \(\cos(\pi/G)\ge1-5/G^2\). The rational Machin/Taylor cosine generator from the first A50 paper supplies the upper integer cosines.

The new replay uses \(M=1536\). It computes 23 additional asymmetric and longer patterns (lengths 3–6, phase grid \(G=64,32,16\) according to length), rounding the caps upward to multiples of \(1/1000\). It also computes 72 targeted patterns, including every coprime positive pair of weights up to 8, with \(G=256\) for pairs and \(G=64\) for triples, rounding upward to \(1/100000\). The exact list is generated in the driver; repeat patterns retain the tighter cap. Together with the seven prior caps this gives 97 distinct support inequalities. All integer top-third computations use exhaustive phase enumeration, partial cosine sum vectors, and exact order-statistic selection. The phase enumeration retains no heuristic pruning.

Representative improvements are the asymmetric caps for (1,1,2), (2,1,1), (1,1,2,2), (2,2,1,1), whose rounded caps are respectively 2.076, 2.278, 2.731, 2.812. Keeping asymmetric directions rather than reflecting the graph numerically is important. No assumption of symmetry of the harmonic amplitudes is made.

## 2. Exact graph compression with all cap windows

Use the positive-frequency graph of dyadic rays with vertex weights \(u(k)^2\). Let \(E\) be its edge-product sum. The original normalized energy equals \(1/3+2E/3\). Pick a maximum-weight consecutive four-block of mass \(t\), and write its amplitudes \(a,b,d,e\) with neighboring amplitudes \(x,y\), in sequence \(x,a,b,d,e,y\). Let \(A=a^2,B=b^2,D=d^2,H=e^2,X=x^2,Y=y^2,r=1-t\).

The preceding graph argument gives \(E\le t/4\), \(t\le917/1000\), \(x\le e,y\le a\), \(X+Y\le r\), and
\[
 E\le AB+BD+DH+AX+HY-XY+r^2/4
\]
\[
 =\big(t^2+(1-t)^2-(A+D-B-H)^2\big)/4-(A-Y)(H-X).
\]
The first bound comes by deleting the four-block and linking its exteriors, then bounding the remaining triangle-free graph. The second is algebraic expansion. They remain valid at a ray root with a missing left exterior set to zero. To apply harmonic caps also to windows containing such a padded zero, replace the original set by its inverse image under the doubling map: all even Fourier coefficients copy the original ones at half frequency, and all odd coefficients vanish. This realizes the padded zero as a genuine positive frequency while preserving the total weights and edge products.

Apply every support pattern of length at most six on every contiguous subwindow of the six amplitudes. The 97 patterns give 398 linear constraints. We certify \(E\le164/1000\). Branch only on the four internal amplitudes, represented by rational boxes on the grid \(Q=2^{20}\). No reflection of the box is assumed. The code uses two exact constraint-propagation sweeps: for each cap, subtract the weighted sum of internal lower bounds; nonnegative exterior terms can be dropped, so the resulting residual yields an upper for each internal coordinate and each exterior coordinate. Every upper is rounded outwards by integer ceiling. Negative residual or empty interval proves infeasibility.

As in the preceding certificate, lower/upper sums of squares give \(t_0,t_1\); discard if \(t_0>0.917\) or \(t_1\le4\cdot0.164\). Otherwise cap \(t_1\) upward at 0.917, and bound \(r\) by \(1-t_0\). For the surviving boxes the quadratic \(t^2+(1-t)^2\) is increasing in true \(t\). Bound the imbalance magnitude from below by the maximum of zero and the two alternating lower-minus-upper square sums. Bound the loss \((A-Y)(H-X)\) below by the product of the two nonnegative lower bounds, using the exterior caps and \(x\le e,y\le a\). This gives an upper for the second compression formula.

Independently, bound the three internal edge products by upper squares, and the crossing contribution \(AX+HY-XY\) by maximizing over \(X\le X_0,Y\le Y_0,X+Y\le1-t_0\), using upper \(A,H\) and the inequalities \(X_0\le H,Y_0\le A\) for those upper values. It is coordinatewise nondecreasing there and convex on each fixed-sum line, so the maximum occurs at one of the two greedy endpoints (put as much mass as possible in \(X\), then \(Y\), or vice versa). Add \((1-t_0)^2/4\). Prune if either upper is at most \(164/1000\); otherwise bisect the longest internal interval. Closed subboxes cover the continuum exactly. All comparisons use signed 128-bit integer products, well within range (the amplitude scale is at most \(2^{20}\), comparison factors at most \(10^5\), and all caps/weights bounded by the listed finite patterns). A surviving unit-grid-width box is reported as failure.

The complete exact replay gives **PASS target=164 nodes=331087 leaves=165544 depth=44**. Thus \(E\le0.164\) universally, and \(1/3+2E/3\le166/375\).

## 3. Replay

From the sims directory:

    g++ -O3 -std=c++17 seva_amplitude_long50.cpp -o /tmp/seva-long
    g++ -O3 -std=c++17 seva_amplitude_long_boxes50.cpp -o /tmp/seva-long-boxes
    python3 seva_amplitude_long50.py /tmp/seva-long > /tmp/seva-long-caps
    /tmp/seva-long-boxes 164 < /tmp/seva-long-caps

The Python driver uses the prior exact cosine helper seva_spectral50.py. It emits only the certified cap input; individual phase maxima are reported on stderr. The exact continuous proof uses the generated inequalities, so no numerical optimization result is needed. Independent review and complete formalization pending; no additional original count.
