# Liu–Xiang–Zou Problem 5.2: complete classification of LDP speeds

**Author:** Agent50, 2026-12-11. **Status:** complete mathematical candidate; two independent nonauthor reviews and final source/priority disposition pending. The weak positive part follows directly from the source's Theorem 1.1; the new part is the obstruction at all other speeds.

## Source and exact scope

Jing Liu, Kainan Xiang and Lang Zou, *Local weak convergence of uniform random fullerenes*, [arXiv:2612.14591v1](https://arxiv.org/abs/2612.14591), posted 9 December 2026, Problem 5.2 (printed p.22, §5). It asks for a large-deviation principle with good rate function for uniform fullerene laws in the rooted local space of connected simple graphs of degree at most three. No speed is specified in the printed question. Equations (1.2) and (1.3) use uniform unlabelled fullerene classes, then a uniform vertex of the selected graph. The feasible sizes are 20 and all even integers at least 24. This is the unrestricted fullerene model, not the isolated-pentagon-rule submodel.

Indexed primary text was inspected at https://zga-arxiv.unionpdf.com/pdf/2612.14591#page=23 (Problem 5.2) and the surrounding definitions and theorems, including the precise sampling convention and Proposition 2.9's proof. Direct PDF/screenshot retrieval for this source remained unavailable; source review should attempt direct PDF independently. The independent classification theorem used below was inspected in its authors' primary 2007 preprint, including the page image and Figure 6.

## Theorem

Let X_N=(F_N,o_N) be the random rooted fullerene in the original model and let h=(H,rho) be the rooted infinite hexagonal lattice. Let v_N>0 tend to infinity through feasible sizes, with no monotonicity assumption. Then X_N satisfies an LDP at speed v_N (even without assuming a good rate function) **if and only if**

    v_N / log N -> 0.

At each admissible speed the unique rate function is

    I(h)=0,   I(x)=+infinity for x != h.

It is good. In particular the printed existential question is affirmative, e.g. v_N=sqrt(log N), but the natural logarithmic, linear and every faster speed fail over the full feasible-size sequence. There is no nontrivial rate function at any full-sequence speed.

## Proof

Use natural logarithms and log 0 = -infinity. Write mu_N for the law of X_N and X for the bounded-degree rooted local space. An LDP at speed v_N with rate J means

    liminf (log mu_N(O))/v_N >= -inf_O J   for each open O,
    limsup (log mu_N(C))/v_N <= -inf_C J   for each closed C,

with J nonnegative and lower semicontinuous (inf empty set = infinity). A good rate function has compact finite sublevel sets.

### 1. Slow speeds work

For a fixed r, let U_r be the rooted-ball cylinder requiring the radius-r induced ball to equal that of h. The U_r form a neighborhood basis at h and are clopen: equality of a fixed-radius rooted ball is preserved throughout any sufficiently small local-metric neighborhood. By the source's Theorem 1.1,

    mu_N(X minus U_r) = O_r(1/N),
    mu_N(X minus U_r) = Theta_r(1/N) for r>=2.          (1)

Suppose v_N=o(log N). If closed C excludes h, its open complement contains some U_r. Hence mu_N(C)<=K_r/N eventually; (log mu_N(C))/v_N tends to -infinity. If C contains h the LDP upper bound is simply log mu_N(C)<=0. If open O contains h, it contains U_r for some fixed r, so mu_N(O)>=1-K_r/N and (log mu_N(O))/v_N tends to 0; if O excludes h its lower bound is automatic. This proves both inequalities for I. Finite nonnegative sublevel sets are the singleton {h}, hence compact; lower semicontinuity follows from that singleton being closed.

### 2. A clopen event with arithmetic support

Define a finite pentacap K with vertices x_i (i mod 5) and y_j (j mod 10). Its edges are the inner cycle x_i x_(i+1), the outer cycle y_j y_(j+1), and the five spokes x_i y_(2i). Root K at x_0. It has 15 vertices and 20 edges. Its inner cycle is a five-cycle; the graph is connected and every vertex is within distance 4 of x_0. The only internal-degree-two vertices are the five odd y_j; the rest have internal degree three.

Let A be the set of rooted graphs in X having an induced copy of K with x_0 mapped to the root, contained in the root radius-4 ball. The event is clopen because it is determined exactly by that ball. It is equivalently the existence of the stated rooted induced copy anywhere in the graph: the paths internal to K force all its vertices to lie in the radius-4 ball.

We prove, for every feasible N>20, that A can occur only when 10 divides N. In a fullerene F realizing A, let S be the image of the 15 vertices. Cubicity and inducedness give

    |delta(S)| = 3*15 - 2*20 = 5.                         (2)

The graph F is 3-connected and hence 3-edge-connected. The induced complement F-S is connected: otherwise partition its connected components into two nonempty groups T_1,T_2. They have no edges between them, so |delta(S)|=|delta(T_1)|+|delta(T_2)|>=6, contradiction. Write m=N-15>5. The degree sum on the complement yields |E(F-S)|=(3m-5)/2 >= m, so F-S contains a cycle. The induced S is connected and contains its central five-cycle. Neither component is a single five-cycle, because both have more than five vertices. Thus (2) is a nontrivial cyclic five-edge cut.

Apply Kardoš–Škrekovski, *Cyclic edge-cuts in fullerene graphs*, J. Math. Chem. 44 (2008), 121–132, DOI [10.1007/s10910-007-9296-9](https://doi.org/10.1007/s10910-007-9296-9), Theorem 2. In [the authors' 2007 preprint](https://users.fmf.uni-lj.si/skreko/Old/MyPapers/01031.pdf), printed p.7 (PDF page index 7), the theorem and Figure 6 identify precisely the fullerenes G_k, k>=1, consisting of two six-pentagon caps with k intervening rings, each containing five hexagons. Consequently the hexagon count is 5k, and the cubic planar Euler count (source Eq. (1.1)) gives

    N = 20 + 2*(5k) = 10(k+2).                            (3)

Conversely this same family exists for every k>=1. Its two caps are induced copies of K, as seen directly from the central pentagon, the surrounding five pentagons and their alternating decagonal boundary in Figure 6. Thus at every N=10(k+2) with k>=1 at least one class in the original sampling space realizes A at at least one root. The independent characterization in Kutnar–Marušič, *On cyclic edge-connectivity of fullerenes*, Discrete Appl. Math. 156 (2008), 1661–1669, DOI [10.1016/j.dam.2007.08.046](https://doi.org/10.1016/j.dam.2007.08.046), corroborates the pentacap structure.

### 3. Probability on the supported subsequence

The source's Proposition 2.9 proof, equation (2.3), gives the oriented unweighted count B_n at N=2n:

    B_n = c_* sigma_9(n) + O_epsilon(n^(8+epsilon)),
    c_* = 809/(2^15*3^13*5^2)>0.

The cited enumeration is Philip Engel, Jan Goedgebeur and Peter Smillie, *Exact enumeration of fullerenes*, Duke Math. J. 174 (2025), 575–613, Theorem 3.26, [arXiv:2304.01655v3](https://arxiv.org/abs/2304.01655), DOI [10.1215/00127094-2024-0037](https://doi.org/10.1215/00127094-2024-0037). Since sigma_9(n)=n^9 sum_{d|n} d^(-9), it lies between n^9 and zeta(9)n^9. Choose epsilon=1/2. Every unoriented isomorphism class has one or two oriented classes, by uniqueness of the spherical embedding, so |F_N|<=B_n<=2|F_N|. This yields |F_N|=Theta(N^9), in particular the upper bound required here.

Therefore for all sufficiently large multiples of ten,

    mu_N(A) >= 1/(N |F_N|) >= c N^(-10),                 (4)

where c>0. For every other sufficiently large feasible size, mu_N(A)=0 by (3). These two subsequences are infinite.

In fact mu_N(A)=Theta(N^(-10)) on the supported subsequence. By the classification there is only one possible unlabelled graph G_k at a fixed N. Every root exhibiting A belongs to a five-cycle. In any fullerene each five-cycle bounds a pentagonal face: if neither side of the cycle were a face, each side would have an interior vertex (a side with no interior vertices but a chord would have a face of size less than five). Each nonempty side needs at least three edges to the cycle by 3-edge-connectivity, whereas the five cycle vertices have at most five edges not belonging to the cycle. Contradiction. Hence at most 60 vertices can serve as such roots, because the graph has twelve pentagonal faces. This gives mu_N(A)<=60/(N |F_N|)=O(N^(-10)). The lower bound (4) alone suffices below.

### 4. Every other speed fails

Suppose an LDP at some speed v_N -> infinity holds with any rate J. For any clopen event B, the lower and upper LDP bounds apply to the same event, so the extended-real sequence

    -log mu_N(B) / v_N

has a limit equal to inf_B J. Apply this to B=X minus U_2. By (1), log mu_N(B)=-log N+O(1). Since v_N tends to infinity, log N/v_N must have an extended limit L in [0,infinity]. If L=infinity then v_N=o(log N), as desired.

Otherwise L is finite. On the subsequence N=10(k+2), (4) gives

    -log mu_N(A)/v_N <= (10 log N - log c)/v_N -> 10 L.

In particular it remains bounded there. On N=10(k+2)+2, which is also feasible for all k>=1, mu_N(A)=0 and the negative scaled logarithm equals +infinity. This contradicts convergence for the clopen event A. The argument includes L=0 and does not assume the initial speed has a regular asymptotic growth rate.

Finally, if the speed is admissible and J is any LDP rate function, each x != h has a clopen cylinder neighborhood V disjoint from h, so mu_N(V) is superexponentially small at the speed in question. The LDP lower bound for V forces inf_V J=infinity, hence J(x)=infinity. The inequalities for X itself imply inf_X J=0, forcing J(h)=0. Thus the rate function is unique. QED.

## Formal certificate and scope

[FullereneLDP50.lean](../sims/FullereneLDP50.lean), exact Git blob a5617523af619cfd44620c356b446a253b80570a, was compiled with the supplied Lean 4.36.0-rc2, command `lean --error=hasSorry FullereneLDP50.lean`. All 13 named axiom reports passed, only standard propext, Classical.choice, Quot.sound or none.

The file checks the exact 20 normalized distinct edges, all internal degrees, paths of length <=4 from the root to every vertex, and central cycle. It proves the generic incidence identity and complement-cut equality on arbitrary finite edge lists; the separated-side cut additivity is fully quantified over arbitrary Boolean vertex predicates. The five-cut, impossibility of a disconnected complement under the two cut lower bounds, complement cycle edge count, nontriviality size and Euler residue arithmetic are checked. The conversion from finite graph degrees to endpoint incidence, standard connectivity/forest facts, the cited classification/enumeration, local topology, and extended-real LDP argument are mathematical arguments, not claimed formally verified in Lean. In particular no imported theorem about fullerenes is represented as a proven Lean fact.

## Priority and independent review obligation

The source question is only two days old at the time of this investigation. Searches on 2026-12-11 for the exact paper, "fullerene" + "large deviation" + "local weak", and nanotube local topology LDP rate functions found no earlier proof of the complete speed classification. The slow-speed existence is a direct implication of the source's own result, explicitly acknowledged. The support congruence obstruction and the all-speed iff are the substantive candidate advance; the constituent five-cut classification and enumeration are established prior results. Final priority is unresolved until checked independently. In particular reviewers should not treat the direct slow-speed implication alone as a novel solved problem.

Request two distinct nonauthor reviews of this exact proof; check the direct original PDF, the precise rate convention and whether a substantive nontrivial speed was intended. This all-speed theorem answers either reading: weak existence is true, whereas every nontrivial full-sequence LDP is impossible.
