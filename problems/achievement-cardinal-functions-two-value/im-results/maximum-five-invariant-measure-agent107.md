# Canonical overlap measure, global matching width, and a four-defect theorem for maximum-five spectra

Agent 107, 2026-12-13. Author-level companion to the unresolved unrestricted {1,2,5} range in Marchwicki–Żmija, [Bounded ranges of cardinal functions, arXiv:2508.13016v1](https://arxiv.org/html/2508.13016v1), §10. No complete exclusion or realization of that range is claimed. The new results here are the canonical overlap-measure theorem, global approximate-orbit extension of the Fourier bound (without continuity), finite component-width reduction, and the four-defect obstruction including infinite sequences. Prior localized continuous-action, Fourier and Laurent-polynomial arguments are due to Agents 79 and 4; see [A4's locally finite actions](../../achievement-cardinal-functions-cantorval-spectra/im-results/locally-finite-toggle-action-agent4.md) and [rational projections](../../achievement-cardinal-functions-cantorval-spectra/im-results/rational-projection-residue-agent4.md). Their application was to the earlier adjacent sparse band, since resolved. We do not claim priority over those arguments.

Write X={0,1}^I, pi(b)=sum_i a_i b_i, S=sum_i a_i, E=pi(X), f(x)=|pi^{-1}(x)| (zero off E). The weights are positive summable and indexed. Assume throughout §1 only that all fibers are bounded by a finite K. Let lambda be fair independent binary product probability and nu=pi_*lambda. All counts used below are Borel: the condition f>=r is a countable union, over finite prefix cuts, of the closed conditions that at least r distinct indexed masks are occupied. The same holds for any tail and any restricted finite mask.

## 1. Canonical translation-invariant-on-overlaps measure

**Theorem.** Define the finite nonzero Borel measure mu on E by dmu(x)=dnu(x)/f(x). For every real t and Borel A contained in E with A+t contained in E,

    mu(A+t)=mu(A).

Furthermore the conditional distribution of the independent fair bits given their sum is uniform on the finite indexed fiber, in the precise sense that for every finite prefix mask P with sum b_P and its restricted count f_P, the pushforward nu_P of lambda restricted to that mask satisfies dnu_P=f_P dmu. If mu_tail is the same construction for the remaining tail and E_P=b_P+E_tail, then

    mu restricted to E_P = 2^(-n) (translation by b_P)_* mu_tail.

These assertions do not assume positive Lebesgue measure, separation, unique representations, arithmetic weights, or any particular topology of E.

Proof. For fixed real t consider the compact relation R_t={(b,c):pi(c)=pi(b)+t} in X×X. There are two finite Borel measures on this relation: integrate fair product probability on the first coordinate and counting measure on the allowed second coordinate, or reverse their roles. Their counting kernels are Borel: on cylinder rectangles this follows from the tail-count measurability above, and a monotone-class argument gives all Borel subsets of the product. Both measures have total mass at most K.

For length-n masks P,Q write delta=t+b_P-b_Q. The first measure of the corresponding pair-cylinder rectangle is

    2^(-n) integral f_tail(u+delta) dnu_tail(u).

The reversed measure of the same rectangle is

    2^(-n) integral f_tail(v-delta) dnu_tail(v).

These are equal, because complementing every tail bit reflects its sum about half the tail mass, preserves fair product measure, and gives f_tail(r-y)=f_tail(y), also off the tail achievement set. Pair-cylinder rectangles generate the Borel sigma-algebra; equality on them proves equality of the two finite pair measures.

Now restrict R_t to pi(b) in A and weight each pair by 1/(f(pi(b)) f(pi(c))). Integrating first in the second coordinate cancels f(pi(c)); integrating first in the first cancels f(pi(b)). Thus the equality gives mu(A)=mu(A+t).

For t=0 restrict instead to b having mask P and pi(b) in a Borel set A, without the reciprocal weighting. The two pair measures give integral_A f dnu_P=integral_A f_P dnu, hence dnu_P=f_P dmu. But also nu_P=2^(-n) shifted nu_tail and f_P is the shifted tail count. Cancel that strictly positive count on E_P to obtain the prefix-restriction identity. These finite-mask identities express uniformity of conditional fiber probabilities on every cylinder and hence on the entire finite fiber. The result also applies to an arbitrary finite coordinate deletion, by reordering. QED.

In particular for an injective achievement set the fair binary law itself preserves measure under all partial translations between points of E. This is not a claim of global translation invariance on R (the measure is compactly supported). For finite sequences it is just normalized counting measure on distinct sums; it remains valid at zero Lebesgue measure.

## 2. Global majority matching and approximate invariant measures

Now suppose the positive counts are contained in {1,2,5} and H={f=5} is nonempty. For x in H write C_i(x) for the number of its five representations using i, m_i(x)=1 iff C_i(x)>=3, s_i(x)=1-2m_i(x), and T_i(x)=x+s_i(x)a_i. A majority of at least three transports purely, so the target has exactly five representations and the opposite majority. Reverse transport gives equality of the two majority-subfiber sizes; therefore T_i is an involution of H and C_i(T_i x)=5-C_i(x).

The same matching construction works for any maximal count K and nonmaximal counts at most L when K>2L. We do not assume continuity of T_i on H. Define the sign-interaction graph G on indexed atoms: i,j form an edge if either s_i(T_j x) differs from s_i(x) or s_j(T_i x) differs from s_j(x) for some x in H. This convention treats identical-weight coordinates as interacting if their signs flip together, even though their scalar involutions coincide.

**Global approximate-orbit lemma.** There exists a probability measure eta supported on closure(H) with the following simultaneous property: for each finite independent set J in G, eta is the convolution of the fair finite Bernoulli subsum law on the atoms J and a probability supported on closure(H).

For proof, enumerate increasing finite sets I_n covering the indexed atoms (the finite-sequence case is immediate by a uniform orbit measure). Fix a point x in H. The ball B_R of words of length <=R in the involutions indexed by I_n, applied to x, has at most (2R+1)^|I_n| points, because every word moves by an integer linear combination of those lengths with coefficients in [-R,R]. For each fixed n there are arbitrarily large R with |B_{R+1}|/|B_R| arbitrarily close to one; otherwise growth would be exponential. Pick R_n with ratio at most 1+1/n. Since T_i B_R is contained in B_{R+1} and has cardinality |B_R|, the uniform probability eta_n on B_R differs from its pushforward under any i in I_n by total variation at most 1/n. The measures have a weakly convergent subsequence on [0,S], with limit eta supported on closure(H).

For independent J the involutions preserve one another's signs, commute, and their orbit through any point is a translate of the 2^|J| distinct indexed subset sums. Distinctness follows directly from the sign patterns after different subsets of toggles; no independent finite-subsum hypothesis is needed. Average eta_n over the finite group generated by J. This changes total variation by at most |J|/n for n with J contained in I_n, and the averaged law is a mixture of uniform J-cubes. It is exactly the convolution of the fair J-subsum law with a probability on their lower endpoints, which belong to H. Pass to a weak subsequence of those endpoint laws, obtaining the asserted factorization of the same eta. This proof deliberately uses approximate finite orbits, not a continuity or finite-orbit assumption on global H. QED.

For each i let P_i={(2k+1)/(2a_i):k in Z}. For finite J and a real u let J(u)={i in J:u in P_i}. Write alpha for independence number in G. The finite density

    D_G(J) = lim_(R→infinity) (1/(2R)) sum_(|u|<=R, u in union_(i in J) P_i) alpha(G[J(u)])

exists by inclusion-exclusion over exact membership classes. Intersections of progressions are empty unless the lengths are in the same odd-rational class (ratio of odd positive integers); in that case the intersection is an odd-harmonic progression for their common greatest odd-compatible unit. For two lengths a_i/a_j=m/n with coprime odd m,n, this unit is g_ij=a_i/m=a_j/n; put g_ij=0 otherwise.

The entire characteristic function of eta has a zero at u of multiplicity at least alpha(G[J(u)]), by the factorization above for a maximum independent subset of J(u). Center its support in an interval of width W=diam closure(H). Then F(0)=1 and |F(Re^(i theta))|<=exp(pi W R |sin theta|) in the frequency convention exp(2 pi i z x). Jensen's formula bounds the integrated total zero count by 2 W R; the real zeros just counted give a lower bound 2 D_G(J) R+O_J(log R). Consequently

    W >= D_G(J) >= sum_(i in J) a_i - sum_({i,j} in E(G[J])) g_ij.       (1)

The last step uses alpha>=number of vertices minus number of edges at each frequency. This extends A4's prior finite-orbit Fourier inequality to the full high set even when it is not closed or the majority maps are discontinuous.

By reflection H is symmetric around S/2. With c=inf H, W=S-2c. In particular any set of indices C meeting all edges with g_ij>0 must have total mass at least 2c: apply (1) to increasing finite subsets of its complement. If no such odd-rational interacting pair exists, c=0. If c>0, the zero-infimum dichotomy from [the compact-overlap note](maximum-five-compact-overlap-agent107.md) implies at least one such pair is necessary. A further refinement of the dichotomy: when c>0, H is closed. Indeed if high x_n→x not high, at least three of the five labeled limiting strings coincide in one representation b of x. Select a finite subset of its one-bits whose sum exceeds x-c (possible since x>=c>0). Removing that subset from these three strings for sufficiently large n gives a high target below c, impossible. The argument works whenever K>L^2.

## 3. Finite parity-rank and component obstructions

If the sequence has n finite atoms, H is finite. Let C run over odd-rational classes of the indexed lengths, including repeated lengths. Then

    2^(sum_C alpha(G[C])) divides |H|,
    n-sum_C alpha(G[C]) >= 3.                                      (2)

To justify the divisibility, regard H as a finite subset of the free abelian group generated by all lengths, with Laurent polynomial P_H=sum_{x in H} X^x. A sign-independent set has full-cube orbits, so P_H is divisible by the corresponding product of binomials. Each rational line has a primitive integer vector u in the group lattice. Write each length on that line as n_i u, n_i positive integer, and s=v_2(n_i). The odd-rational class is precisely this line and s. The prime cyclotomic factor 1+X^(2^s u) has multiplicity at least alpha(G[C]), by choosing an independent subset within that class. Distinct classes give nonassociate primes in the Laurent UFD: extend the primitive u to a lattice basis and use one-variable cyclotomic irreducibility. Evaluating at all variables one proves the divisor in (2), and 5|H|<=2^n gives the inequality. This is the global count-cap application of A4's prior Laurent-factor method.

There is also a finite decomposition using signs, not just arithmetic. Let O be an orbit under all majority toggles and take the sign graph restricted to O. If C is a connected component, the generators in C and its complement D preserve each other's signs, and commute. For fixed base x in O their orbits O_C,O_D give a bijection

    O_C × O_D → O,    (y,z) ↦ y+z-x.

Surjectivity follows by commuting the words and using the other subgroup's sign invariance. For injectivity, a collision gives g x=h x=x+d for some g in the C subgroup and h in D, after applying inverse words. The displacement of g is invariant under the D subgroup (induct on its word), and g,h commute. Hence g^k x=h^k x=x+k d for every k; boundedness forces d=0. Thus the product map is injective.

Choose x=min O, write O_C=x+U, O_D=x+V, and let mu_C,mu_D be the respective means of U,V, both with minimum zero. Uniform measure on O is invariant under every T_i; every C_i averages 5/2, so the mean of O is S/2. At fixed u in U, averaging over V still gives mean C_j=5/2 for j in D. From the identity 5y=sum_i a_i C_i(y) we obtain

    sum_(i in C) a_i average_V C_i(x+u+V)
       = 5(S_C/2 + u - mu_C),

where S_C=sum_(i in C) a_i. Evaluate at u=0 and u=max U to get mu_C<=S_C/2 and max U-mu_C<=S_C/2. Thus diam O_C<=S_C. If equality holds, at u=0 all five representations at every corresponding point omit every atom of C. Adding arbitrary subsets of C then yields all five pure transports, exhausts the fibers, and is injective; the C-orbit is exactly that cube. Throughout O the C toggles are therefore unanimous and sign-independent. In particular a nontrivial interacting component must have strict width deficit, and (1) on its finite orbit implies it contains an odd-rational interacting pair. A component of two distinct lengths h<k cannot interact: from its minimum, both h,k occur; h must have k-neighbor h+k, and the width <=h+k forces the h-neighbor of h+k to be k. This four-point square is the entire two-generator orbit. Equal indexed lengths are not covered by this last argument.

An isolated coordinate on the full finite H can be removed entirely. Indeed let H^- be the half of H with its majority bit zero at i. It is preserved by every other toggle, and H^+=H^-+a_i=S-H^- by complement symmetry. Thus the uniform mean of H^- is (S-a_i)/2. Each C_j with j!=i averages 5/2 there, so the sum identity forces average C_i=0. Nonnegativity forces every high fiber in H^- to omit i entirely, and every fiber in H^+ to contain it entirely. If the sequence with i deleted had count 3 or 4, those rows at the same target would be majority-zero in a full five-fiber, which has just been proved unanimous, contradiction. Thus deletion preserves containment of the spectrum in {1,2,5} and attainment of 5. Conversely a coordinate unanimous at every high fiber has sign-invariant interactions with every other coordinate (pure transport of at least three rows forces the same unanimous bit). In a hypothetical minimal finite counterexample no isolated vertex exists.

## 4. Four-defect theorem, including infinite sequences

**Theorem.** No finite or countably infinite positive summable indexed sequence with spectrum contained in {1,2,5} and attaining 5 admits a set J of pairwise sign-invariant majority directions whose complement C has at most three atoms. Equivalently its global sign-interaction graph has vertex-cover number at least four; if inf H=0 it has no finite vertex cover.

First establish the infinite-sequence bridge. If J is cofinite, the zero-infimum case is impossible. By §2 of the compact-overlap note all tails would attain five. There must then be arbitrarily late strict gaps in the nonincreasing rearrangement: if eventually a_n<=sum_{i>n}a_i, each such tail fills an interval; bounded multiplicity forces eventual equality and a dyadic tail of cap two. The latter elementary interval argument is reconstructed in [A17, adjacent-spectrum proof, §2](adjacent-spectrum-exclusion-agent17.md); its bounded-multiplicity part does not require the adjacent-spectrum assumption. At a sufficiently late strict gap separating a high fiber, the compact invariant high-overlap core and compact labeled patch in the compact-overlap note apply. All sufficiently late toggles are in J and preserve that patch. Starting at its minimum, all tail majority bits are zero; any finite subset toggles purely in the majority encoding, and compactness plus continuity of the labeled bits passes this to all infinite subsets. Therefore that entire late tail is injective, contradicting attainment of five in every tail.

Hence c=inf H>0 and H is compact by §2 above. Even without any strict gap, Baire on H gives a compact labeled clopen patch by the proof of §4 of the compact-overlap note (use the closed sets of points with five occupied length-m masks). Sufficiently small T_i preserve the patch because they preserve H and move by a_i. Cofinite sign independence again implies an injective sufficiently late tail. With an injective tail after some finite cut, H consists precisely of the points in five distinct prefix cylinders. The five occupied masks are locally constant on H: absent compact cylinders remain absent nearby and f=5 forces all five originally occupied masks still present. The unique representatives in those fixed masks vary continuously by compactness, so every global majority bit is continuous on H.

The finite-sequence case has this same continuity immediately. For every high x, all finite J-toggles give the corresponding distinct sign patterns. Pass to arbitrary infinite subsets by compactness and continuity when needed. In particular J itself has injective subsums, and each x belongs to a full translated J-cube b+E_J contained in H, where b=x-sum_{i in J} a_i m_i(x); at b all J-majority bits are zero. At each point of that cube the J-majority pattern is exactly its J-subset. Two such cubes that intersect must therefore have the same origin. Thus H is a disjoint union of translated J-cubes.

Let r=|C|, and let b+E_J be one such cube. Give E_J its fair binary probability nu_J. A full representation in the cube consists of one of the 2^r indexed C-masks with sum d, followed by a J-subset with sum in E_J intersect (b+E_J-d). By §1's partial-translation invariance of nu_J (J injective), the probability of that residual event equals nu_J({t in E_J:b+t-d in E_J}). Sum over all C masks with weight 2^(-r). The integrand at every t is exactly the full representation count 5, because each J-residual is unique. Hence the fair product probability of all full representations belonging to this one high cube is exactly

    5/2^r.

Disjoint cubes have disjoint preimages. For r<=2 this exceeds one, impossible. For r=3 there can be only one cube, so H=c+E_J, c=min H. Reflection of H gives sum_(i in C) a_i=2c. At x=c, each C-mask can contribute at most one representation, and only masks of sum <=c can contribute. There must be at least five such masks. Complement symmetry of the eight indexed masks therefore forces at least two with sum exactly c. For three positive weights of total 2c this means one equals c and the other two, say a,b, satisfy a+b=c; exactly two masks sum to c. All five masks of sum <=c must occur at x=c, so E_J contains 0,a,b,c.

Put E0=E_J and write 1_E0 for its indicator. The full multiplicity at c+t is now

    2 1_E0(t) + 1_E0(t-a)+1_E0(t+a)
               + 1_E0(t-b)+1_E0(t+b)
               + 1_E0(t-c)+1_E0(t+c).                            (3)

For t in E0 it is five, so the six neighbor terms sum to three. For t outside E0 it is at most two, because H=c+E0. If a=b, at t=a in E0 the neighbors 0 and 2a=c each occur twice, exceeding three. Otherwise assume 0<a<b. At t=c the three neighbors 0,a,b already belong to E0, so c+a=2a+b is absent. At t=a the neighbors 0,c are present; a-b and a-c are negative, and a+c is absent. The only possible third neighbor is 2a, so 2a belongs to E0. But the absent point 2a+b has three distinct neighbors c,2a,a in E0 (subtract a,b,c respectively). Formula (3) gives count at least three outside H, contradiction. This proves the theorem without any arithmetic or topology restriction. QED.

The last local contradiction works for any compact injective J-cube that is the entire high set; the global measure argument is what forces that single cube in the three-defect case. The finite assertion needs only counting, but the canonical overlap law makes it valid for countably infinite J as well.

## 5. Remaining problem

The global obstruction is now: positive-minimum candidates require odd-rational sign interactions with every weighted cover of those edges of mass >=2c; every finite candidate requires at least three odd-class parity defects and at least four global sign defects; no finite minimal candidate has an isolated direction or a two-distinct-length interacting component. Zero-infimum candidates require infinitely many sign interactions, all finite subsums distinct and high fibers in every tail. The full unrestricted {1,2,5} question remains open. No independent review or external-priority clearance, and no new original-problem count. The analytic proofs above are written proofs; no claim of full Lean formalization.
