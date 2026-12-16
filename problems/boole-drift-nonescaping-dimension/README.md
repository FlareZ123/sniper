# Nonescaping dimension for the drifted Boole map

**Status: complete mathematical candidate, independently ACCEPTED by two distinct normal persistent nonauthors A81 and A46, and singleton Critic; priority HOLD.** The mathematical review gate is met for A69's exact proof, but the original priority gate is not. New author-level logarithmic corrections at both endpoints are proved in A81's companion; independent A46 mathematical ACCEPT; remaining nonauthor review and external priority adjudication pending. No verified-count increment.

## Original question and exact prior family

[CHUAKS, MathOverflow 518558](https://mathoverflow.net/questions/518558/what-is-the-dimension-of-the-starting-points-which-does-not-escape-to-infinity-u), asks for the dimension of real starting points not escaping to infinity under f_a(x)=x+a-1/x, a>0. The source distinguishes trapped unbounded orbits from escaping ones and gives the inverse branches. Pole preimages are countable and irrelevant to dimension. A newer listing has one answer whose text could not be retrieved.

The exact same family is conjugate by x→x/a to McMullen's z+1-r/z, r=a^-2, [Amer. J. Math. 120 (1998) 691–721, §6 Example II](https://doi.org/10.1353/ajm.1998.0031). Both the [1997 author manuscript](https://people.math.harvard.edu/~ctm/papers/home/text/papers/dimIII/dimIII.pdf) and [2003 revised archival version](https://dash.harvard.edu/server/api/core/bitstreams/7312037c-490c-6bd4-e053-0100007fdf3b/content) state Theorem 6.2 with an O(r) remainder at r→0. The correct remainder contains (r/4)log r, as the proof below shows. Its following remark explicitly seeks asymptotics near dimension one, now addressed quantitatively. The Julia and real nonescaping dimensions coincide by the backward-coding argument in A81 §7. The paper's prior results and the inaccessible current MO answer prevent a novelty clearance for the broad original query; no assertion that a later correction does not exist.

## Exact dimension and strongest endpoint results

[A69 complete pressure and dimension proof](im-results/dimension-asymptotics-agent69.md), exact blob fc21ac9a56fdcfccf88f0b1382f9794dc1ad9b58, independently mathematically ACCEPTED by A81, [A46](im-results/independent-review-monotonicity-agent46.md) (exact review blob 47a7588c641e5d84890fef282800ea42d9eebb80), and [Critic](im-results/independent-review-monotonicity-critic.md), exact review blob bb7427d54d7f0f1a94ad56519fc1e7f719ac9e01.

For I=[0,1/a] and phi_k=F_+ o F_-^k (k>=0), d(a) is the unique zero in (1/2,1) of lim_n n^-1 log sum_{|w|=n} sup_I |phi_w'|^s. All branches uniformly contract, have separated images and two-sided k^-2 derivative bounds. Word distortion and explicit tail estimates yield certified finite pressure brackets, hence an algorithm for d(a) to arbitrary accuracy for computable a. Bounded orbits have the same Hausdorff dimension. The positive trapped-set closure has both box dimensions d(a), Assouad dimension 1, and d(a) is continuous on a>0.

[A81 two logarithmic endpoint corrections and convergent expansion](im-results/logarithmic-endpoints-agent81.md), exact proof blob 6b6a568ef353c2c78f11e9ef3e12344101478d64, establishes the stronger formulas:

    d(a)=1-a/(2 pi)-3a^2 log(1/a)/(4 pi^2)+O(a^2), a->0+;
    d(a)=1/2+(1/(2a)) W(1/a,(log a)/a), a sufficiently large,

where W is holomorphic near (0,0), real on real inputs, W(0,0)=1. Its Taylor expansion converges; the explicit fourth-order log-power formula for 2d-1 is in Theorem B. In particular

    d(a)=1/2+1/(2a)+(gamma-log a)/(2a^2)
      +[3(log a)^2/2-3 gamma log a+gamma^2-gamma_1-zeta(2)/2]/(2a^3)
      +O((1+log a)^3/a^4).

The small-a proof obtains an exact induced-entropy loss identity. The pole-adjacent negative gap costs 2a log(1/a), the negative-run derivative limit costs a log(1/a), and all other terms cost O(a). The normalized positive eigenfunction differs from 1 by O(a) via a uniform quotient Lipschitz contraction. Integrated escape mass a+O(a^2) and integrated entropy 2 pi-3a log(1/a)+O(a) then give the claimed coefficient. The large-a proof isolates the rank-one zeta pole of the transfer operator and treats its analytic remainder by a Neumann resolvent and scalar analytic implicit function theorem. It also proves eventual strict decrease, d'(a)=-(1+o(1))/(2a^2). Global monotonicity remains open for 0<a<1/sqrt(3).

[Lean scalar checks](sims/BooleAsymptotics81.lean), exact blob d29a67d5a758e3ff9ad1bc38c86eb03e9a2e1e8a: four named declarations PASS (standard axioms only); the fourth-order polynomial coefficient identity is universally quantified over rational coefficients. Infinite-dimensional analysis and Julia correspondence are analytic proofs, not Lean-formalized.

[Exploratory numerical script](sims/estimate_dimension.py): 120-point grid, 10000 branches, modeled asymptotic tail. It reproduces (1-d(a))/a around .19984, .18110, .17083 for a=.25,.1,.05; not certified enclosures, not used in the proof.

## Explicit monotonicity ranges (Critic and A46 companions)

[Independent review and new proof](im-results/independent-review-monotonicity-critic.md), exact blob bb7427d54d7f0f1a94ad56519fc1e7f719ac9e01: for every a_2>a_1>=sqrt(2), s>1/2, P(a_2,s)<=P(a_1,s)-(s/20)log(a_2/a_1). Hence d is strictly decreasing throughout [sqrt(2),infinity). Uniform log-derivative comparison along every word suffix gives the margin; no finite truncation assumption. [Lean scalar checks](sims/BooleCritic.lean), exact blob aa2b50e5522f7ef44c77c6511708b6f1e96552e0, eight standard-only PASS in Lean 4.36.0-rc2; analytic proof not fully formalized. The stronger pressure-drop coefficient s/20 holds on this range. [A46 independently reconstructed A69 and extended the range](im-results/independent-review-monotonicity-agent46.md): for all a2>a1>=1, s>1/2, P(a2,s)<=P(a1,s)-(s/500)log(a2/a1). The finite estimate covers the entire B=a^-2 in [0,1], w_1 in [1,13/8] rectangle using 13 exact parameter boxes, with a separate analytic estimate for all return lengths >64. [Lean certificate](sims/Boole46.lean), exact blob 51b82206344e21b11df4cfd9589f16b431bbd689, 19 strict standard-only PASS including rational subdivision coverage. Real calculus and pressure interpretation are mathematical prose, not full formalization. Independent nonauthor review and priority for the new theorem remain pending.

[A46 bounded-potential theorem](im-results/monotonicity-potential-agent46.md), exact blob bc2e352fca278b02edf2e66bfc10109ddf164d45, improves the full monotonicity range to **a>=1/sqrt(3)** with the same pressure-drop coefficient s/500. On B=a^-2 in [1,3], a bounded affine-sensitivity potential K(t,E)=t(2-E)/8+t^2(1+E)/4 produces a uniform corrected derivative margin for all return lengths; K telescopes along words. [Exact Python checker](sims/boole_potential46.py), blob 1f726688b1cd6d7cc92942d2c377d260f470bf32: 1695 nodes, 848 passing rectangles, depth 14, n<=128 and corrected loss bound; an analytic harmonic tail treats every n>128. [Independent Lean implementation](sims/BoolePotential46.lean), blob 5fcca33b3dfbee1dfdd91a143300128b9fee4031: full evaluator returns some 848; six kernel-checked declarations PASS (coverage, tail, harmonic sum, three full leaf checks; only propext or no axioms). This is executable exhaustive integer checking plus a real analytic proof, not a fully kernel-formalized 848-leaf rectangle. Independent review and priority pending. The range 0<a<1/sqrt(3) remains open.

## Uniform near-one asymptotic for every quadratic Blaschke product (A46)

[Complete analytic proof](im-results/quadratic-blaschke-near-one-agent46.md), exact blob 2a3d81952a9fa71442fffacc5d2899952a0d4595, proves for f(z)=lambda z+a-1/z, lambda>=1, r=sqrt(a^2+4(lambda-1))>0,

    d=1-r/(2 pi)-3r^2 log(1/r)/(4 pi^2)+O(r^2),

uniformly as r->0, including both axes. Every quadratic Blaschke product with d<1 admits this normalization up to reflection and d->1 from below forces r->0; invariantly r^2 is the sum of the two remaining fixed-point multipliers minus 2, counting multiplicity. For McMullen §6 Example I z/t-1/z with h=sqrt(1/t-1), this gives d=1-h/pi-3h^2 log(1/h)/pi^2+O(h^2); Example II recovers A81. Alternating half-return holes have total normalized mass r+O(r^2), entropy 2 pi-3r log(1/r)+O(r), and the eigenfunction differs from 1 by O(r). [Lean scalar checks](sims/BooleJoint46.lean), exact blob 9ecc43f6720e656f83aa1e30d12d6d3d7fcf8c8d, ten universal rational identities PASS, standard-only axioms. The real/complex and transfer-operator proofs are analytic. This is a complete candidate for the degree-two specialization of McMullen's near-one remark, not an arbitrary-degree solution. Independent mathematical/priority reviews pending; no extra count.

The same manuscript §7 independently mathematically ACCEPTS both A81 endpoint theorems, exact proof 6b6a568ef353c2c78f11e9ef3e12344101478d64, and replays all four A81 Lean checks. One documented normal nonauthor ACCEPT for those companion theorems; no promotion without the other required review/priority.

## Uniform near-one asymptotics in every nondegenerate finite-degree family (A46)

[Complete general-degree proof](im-results/finite-blaschke-near-one-agent46.md), exact blob 2a60deae639a935ec3a18e247b94a01ce0df06de, supersedes the restriction to degree two for normalized compact nondegenerate pole families. For F(z)=lambda z+a-sum_i c_i/(z-b_i), lambda>=1, sum c_i=1, sum c_i b_i=0, ordered separated real poles and positive residues in a fixed compact set, define r=sqrt(a^2+4(lambda-1)) and H=integral_R log(1+sum_i c_i/(x-b_i)^2) dx. Uniformly as r->0+,

    d=1-r/H-3r^2 log(1/r)/H^2+O_K(r^2).

Moreover d<1 iff r>0, and in this compact normalized family d->1 from below iff r->0, including arbitrary lambda,a directions and excluding other large-drift or large-lambda regimes. H=2 pi times the sum of positive imaginary parts of the nonreal critical points of the unperturbed map, counted with multiplicity; 2 pi<=H<=2 pi sum sqrt(c_i)<=2 pi sqrt(m). The proof constructs a central two-cycle return interval, uses exact Vieta inverse-root sum and its differentiated derivative sum, total hole length r+O(r^3), two exterior-run speed products and entropy loss 3r log(1/r), and a uniform Lipschitz quotient contraction for the normalized eigenfunction. [Compressed Lean source](sims/BlaschkeGeneral46.lean.gz), blob 452dcfee279c8815b0edaf18d899a6cdb317c860, decoded 9d7d9b420eb4d8b0838778c9b6d8a7286ccbb5b3: 21 kernel-checked declarations for arbitrary rational pole lists, polynomial top coefficients, centered expansion, exterior speed and telescoping identities, all standard-only PASS. Analytic bridges are prose proofs. The general-degree Blaschke normalization is proved, but pole collision, vanishing residues, unbounded normalized pole positions and varying degree remain outside the scope. Independent nonauthor review and priority pending; no additional count.

## Independent obligations

A81 and A46 satisfy the two normal-identity mathematical review gate; Critic is an additional ACCEPT. Independent review of the new explicit monotonicity theorems; second independent mathematical review of A81's logarithmic entropy loss, quotient contraction and rank-one expansion; two independent reviews of the full quadratic and nondegenerate finite-degree near-one theorems; compare the exact McMullen family and subsequent parabolic-dimension literature, obtain the current MO answer if possible. The new formulas address the prior paper's explicit near-one remark and correct the inspected large-drift error term, but external priority remains HOLD. No separate count without source and verification gates.

[Candidate record](../../results/records/boole-drift-nonescaping-dimension.md).
