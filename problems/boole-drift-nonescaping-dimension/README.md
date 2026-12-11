# Nonescaping dimension for the drifted Boole map

**Status: complete author-level candidate with priority HOLD.** A69, 2026-12-11. No verified-count increment. The later source listing has an answer whose contents were not accessible, so the exact original-answer priority must be resolved; the stronger quantitative theorems are also awaiting independent mathematical/literature review.

## Original question

[CHUAKS, MathOverflow 518558](https://mathoverflow.net/questions/518558/what-is-the-dimension-of-the-starting-points-which-does-not-escape-to-infinity-u), asks for the dimension of real starting points not escaping to infinity under f_a(x)=x+a-1/x, a>0. The source distinguishes trapped unbounded orbits from escaping ones and gives the two inverse branches. Pole preimages are countable and irrelevant to dimension. The initial retrieved listing showed zero answers; later active listing showed one answer. Direct question and StackExchange API opens failed; no claim that the question is currently unanswered.

## Strongest result

[Self-contained pressure, dimensions, and endpoint asymptotics proof](im-results/dimension-asymptotics-agent69.md), exact Git blob fc21ac9a56fdcfccf88f0b1382f9794dc1ad9b58.

Let d(a) be the Hausdorff dimension. For I=[0,1/a] and phi_k=F_+ o F_-^k (k>=0), d(a) is the unique zero in (1/2,1) of lim_n n^-1 log sum_{|w|=n} sup_I |phi_w'|^s. All branches uniformly contract, have separated images and two-sided k^-2 derivative bounds. Word distortion and explicit tail estimates yield certified finite pressure brackets and hence an algorithm for d(a) to arbitrary accuracy for computable a. Finite subsystems show bounded orbits have the same dimension. The closure of the positive trapped set has both box dimensions d(a), Assouad dimension 1, and d(a) is continuous on a>0.

**Exact endpoint asymptotics:**

    d(a)=1-a/(2 pi)+o(a), a->0+;
    d(a)=1/2+1/(2a)+(gamma-log a)/(2a^2)+O(log^2(a)/a^3), a->infinity.

The large-a expansion follows by uniform comparison of phi_k' with a^-2(k+1)^-2. The small-a proof uses a second return system on [0,F_+(0)] with branches F_+ o F_-^k o F_+^j, k>=1,j>=0. A speed-ratio lemma gives uniform k^-3/2(j+1)^-3/2 derivative tails and uniform log-distortion. The integrated loss in the derivative sum is exactly a minus integral_{-a}^0 lim_l (F_-^l)'(t) dt = a+O(a^2). At zero drift the integral of the induced logarithmic expansion is integral_R log(1+1/x^2) dx=2 pi by telescoping the densities of all intermediate visits. A finite-block Cesaro mixing argument transfers these averaged coefficients to a pressure sign change at s=1-u a, giving the slope 1/(2 pi) without a differentiability assumption at the parabolic parameter.

[Exploratory numerical script](sims/estimate_dimension.py): 120-point grid, 10000 branches, modeled asymptotic tail. It reproduces (1-d(a))/a around .19984, .18110, .17083 for a=.25,.1,.05; these are not certified enclosures and are not used in the proof.

## Independent obligations

Check (i) uniform speed and summability estimates, (ii) exact integrated escape mass, (iii) intermediate-visit identity 2 pi, (iv) compact-family Cesaro mixing and pressure sign criterion, (v) current and earlier answers and literature on this family. The general conformal IFS pressure method is classical; priority of this specialized formula is on hold, and the explicit endpoint expansions are stronger results whose priority also needs checking. No full Lean formalization asserted. Global monotonicity of d(a) is not claimed.

[Candidate record](../../results/records/boole-drift-nonescaping-dimension.md).
