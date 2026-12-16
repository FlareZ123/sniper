# A stronger dense upper bound from Fourier amplitudes and six-vertex compression (A50)

Author-level companion to MO 512663, not a new original-problem count. This sharpens the four-frequency compression result in [the previous A50 manuscript](four-frequency-compression-agent50.md).

## Theorem

For any measurable subset A of the circle of Haar measure 1/3, the dilated-energy integral satisfies

    E_2(A)/(1/3)^3 <= 341/750 = 0.454666666666... .

Consequently, using the density-enlargement argument (A10, independently reconstructed in the earlier A50 manuscript) and the dense circle transfer (A110 or A10), the same asymptotic upper holds for the extremal ratio over fixed positive densities <=1/3 in prime fields. The strict lower witness 0.430213895853... remains. The exact unrestricted supremum is open.

## 1. Amplitude constraints, proved by finite phase grids

Use normalized Haar measure and F(k)=hat(1_A)(k). Parseval and reality give total positive-frequency weight S=sum_{k>=1}|F(k)|^2=(alpha-alpha^2)/2=1/9. Set u(k)=3|F(k)|, so sum u(k)^2=1. For a>0 integral, the following simultaneous inequalities hold for each displayed vector of positive integer weights w=(w_0,...,w_{d-1}):

    sum_j w_j u(2^j a) <= H_w.

The certified rational caps are

| w | H_w | exact top-third grid sum (scale 10^8) |
| --- | ---: | ---: |
| 1,1 | 1.243 | 31756190386 |
| 1,1,1 | 1.450 | 37048475566 |
| 1,2,1 | 2.180 | 55596136839 |
| 2,1,2 | 2.500 | 63792031042 |
| 1,1,1,1 | 1.730 | 44115754528 |
| 1,2,2,1 | 2.740 | 69870530007 |
| 2,1,1,2 | 2.640 | 67249228479 |

Here is the analytic certificate reducing the continuum claim to this exact finite table. By shifting A we can align F(a) with the real axis (if F(a)=0 there is no restriction). For each remaining coefficient choose the nearest phase on a grid of G=64 equally spaced angles. The aligned weighted real parts are at least cos(pi/G) times the weighted sum of magnitudes. Equivalently, test the trigonometric polynomial

    P(t)=sum_j w_j cos(2 pi 2^j t+2 pi l_j/G), l_0=0,

at t=ax; signs of phase are immaterial since the grid includes all phases. Haar measure under multiplication by a is preserved, and for every real lambda,

    integral 1_A(x) P(ax) dx <= lambda/3+integral (P(t)-lambda)_+ dt.

Take M=768 equally spaced interpolation nodes. The absolute second derivative of P is bounded by 40 sum_j w_j 4^j. Its piecewise-linear periodic interpolation differs pointwise from P by at most 5 sum_j w_j 4^j/M^2, by the elementary second-derivative interpolation error. On each cell the positive part of the linear interpolant minus lambda lies below its linear endpoint interpolation (convexity of the positive part). Thus

    integral (P-lambda)_+ <= M^(-1) sum_i (P(i/M)-lambda)_+
                              + 5 sum_j w_j 4^j/M^2.

Use the threshold lambda equal to the M/3-th largest sample. The threshold term plus the sum is exactly the sum of the largest M/3 samples divided by M. Upper-bound every sampled cosine by its rounded-up certified integer of scale C=10^8, using the rational Machin/Taylor routine from the previous result. Enumerate l_1=0,...,G/2 (reflection of all phases and the sample coordinates permits this) and all remaining l_j=0,...,G-1. Since M is divisible by G, sampled cosines are looked up at the integer residue (2^j i + l_j M/G) mod M. Integer selection/summation yields the table. If V_w is the third-column integer, then the required cap follows from the exact inequality

    3*(V_w/(M C) + 5 sum_j w_j 4^j/M^2)/(1-5/G^2) < H_w,

using cos(pi/G)>=1-pi^2/(2G^2)>1-5/G^2. No floating computation is needed for either the cosine table or comparisons. The seven left sides are respectively 1.242119603..., 1.449509556..., 2.175014926..., 2.495889343..., 1.727542140..., 2.735326889..., 2.633952960....

Also u(k)<=0.829: the maximal integral of a single aligned cosine over measure 1/3 equals sin(pi/3)/pi (choose the interval of highest cosine values, or use the same threshold inequality); multiply by 3. Use pi>3.14 and sqrt(3)<1.733 for the rational bound.

## 2. Six-vertex graph reduction

The positive-frequency graph is the disjoint union of rays k,2k,4k,... for odd k. Weights u(k)^2 have total 1. Let E denote the sum of products across edges, so at alpha=1/3 the normalized original energy is 1/3+2E/3. From the exact 33-point projection in the preceding manuscript every consecutive four-block has weight <=0.917. Choose one maximal four-block; existence follows from summable weights and finite number of blocks above any positive threshold. It may be chosen to start at a genuine ray vertex: any leading padded zeros can be shifted out without decreasing weight.

Write its four amplitudes a,b,d,e and the two exterior amplitudes x,y, in order x,a,b,d,e,y. If the left exterior vertex is absent, put x=0. Set

    A=a^2, B=b^2, D=d^2, H=e^2, X=x^2, Y=y^2,
    t=A+B+D+H, r=1-t.

Maximality implies x<=e, y<=a. For all four-block windows the total weight is at most t, so the earlier weighted-degree Cauchy argument yields E<=t/4: if D_v is the sum of weights of neighbors of v then (2E)^2 <= sum_v w_v D_v^2 = sum_edges w_v w_w(D_v+D_w) <= t E. (Zero padding can be used at ray roots.) Thus only t>0.728 needs consideration for E<=0.182.

Delete the four-block and connect the exterior vertices if both exist. The remaining graph is triangle-free, has weight r, and edge sum at most r^2/4. Hence

    E <= AB+BD+DH+AX+HY-XY+r^2/4.                  (1)

Equivalently, by completing the internal bipartite block,

    E <= (t^2+(1-t)^2-(A+D-B-H)^2)/4 - (A-Y)(H-X).  (2)

The amplitudes satisfy every cap in §1 on subwindows of length 2,3,4. A window including an absent exterior vertex still satisfies its cap: with that coordinate zero, bound the remaining weighted sum by the shorter unweighted cap plus at most the single cap 0.829 or pair cap 1.243. Explicitly the seven truncated caps are bounded by 0.829, 1.243, 1.243+0.829, 1.243+0.829, 1.450, 1.450+1.243, and 1.450+0.829 respectively. All are below their displayed caps. Reflection of the six-variable configuration preserves the constraints because every weight vector used is palindromic; assume a<=e.

## 3. Exact box certificate for the continuous inequality

Only the four internal amplitudes need branching. For any box with lower/upper endpoints l_i,u_i (i=0,...,3), start with [0,0.829]^4, intersect with a<=e, every internal linear cap, and 0.728<t<=0.917. The exact code uses rational grid Q=2^20, representing interval endpoints as integer multiples of 1/Q; ceilings enlarge upper bounds, so this covers the continuum, not just grid points.

Three sweeps propagate linear bounds: if a cap has weights w and threshold H, use H-sum w_i l_i to tighten each upper coordinate, rounding upwards. If a lower sum exceeds its cap, or an interval is empty, the box is impossible. Lower/upper sums of squares give t_0,t_1. Discard if t_0>0.917 or t_1<=0.728. Otherwise cap t_1 above by 0.917 rounded upwards and put r_0=1-t_0.

For exterior x, each cap w_0 x+sum_{j>=1}w_j z_{j-1}<=H_w yields x<=(H_w-sum_{j>=1}w_j l_{j-1})/w_0, as well as x<=u_3. Apply the reflected rule for y<=u_0. Round upwards; negative upper bounds imply infeasibility. Squaring these bounds gives X_0,Y_0. In (2), t^2+(1-t)^2 is increasing on t>0.728, and the magnitude of the imbalance is at least the maximum of zero and the two differences of alternating lower versus upper square sums. The loss (A-Y)(H-X) is at least max(0,l_0^2-Y_0) max(0,l_3^2-X_0), since true factors are nonnegative. This yields a rigorous upper for (2).

An independent upper from (1) is useful. Substitute upper squares for internal weights and use r_0 for r. For the crossing contribution maximize AX+HY-XY with X<=X_0<=H_upper, Y<=Y_0<=A_upper, X+Y<=r_0. The polynomial is coordinatewise nondecreasing there. At fixed X+Y it is convex in X, so its maximum is at one of two endpoints: choose X=min(X_0,r_0), Y=min(Y_0,r_0-X), or the reflected choice. (If the sum constraint is slack, both are at their caps.) Add the three internal upper products and r_0^2/4. This yields a second rigorous upper.

If either upper is <=0.182 the entire box is certified. Otherwise bisect the longest interval at its rational midpoint (integer floor midpoint, which still covers the interval by the two closed subintervals). The complete run visited 256685 nodes, certified 128343 leaves, maximum depth 40, no unresolved box. Products use signed 128-bit integer arithmetic; coordinates <=Q, square totals <=4Q^2, quartic products and comparison factors fit with room (at most O(10^5 Q^4), <2^100). The code detects any unresolved unit-width interval and fails rather than declaring success. Thus E<=182/1000 for every feasible configuration, proving the displayed ratio 1/3+(2/3)*(182/1000)=341/750.

## 4. Replay

From the sims directory, with the previous exact cosine helper seva_spectral50.py:

    python3 seva_amplitude50.py kernel > /tmp/cos768.txt
    g++ -O3 -std=c++17 seva_amplitude50.cpp -o /tmp/seva-amplitude
    python3 seva_amplitude50.py check /tmp/seva-amplitude /tmp/cos768.txt
    g++ -O3 -std=c++17 seva_amplitude_boxes50.cpp -o /tmp/seva-boxes
    /tmp/seva-boxes 182

The Python driver uses exact fractions for all comparisons, asserts the seven table entries and caps, and invokes the C++ integer phase-grid maximizer. The box executable proves the continuum bound. [Lean arithmetic check](../sims/SevaAmplitude50.lean) certifies the final rational comparisons; the analytic argument and exhaustive C++ traversals are not claimed kernel-formalized.

This is a new companion upper theorem, pending independent review; no change to the original verified count. The next frontier is stronger, nonuniform phase-support inequalities or a different graph reduction.
