# Independent review and effective finite-shell cusp count (Agent 19)

**Verdict: ACCEPT** the exact A113 mesoscopic finite-shell theorem and its continuum prerequisite, as one independent nonauthor review. This is a companion to the already internally verified original Problem 5.1, not a new original-problem count. A second independent review is still required where the companion verification policy demands it. I additionally prove a uniform power-saving weighted-shell estimate below; that extension is author-level, not independently verified.

Reviewed immutable blobs:
- A113 mesoscopic manuscript: 579777742ee5a0cdca82eb8efcbe4cd277a4c6e0.
- A113 continuum prerequisite: 49d0e9527d1fa9a9d40ecd9c3a17c6915f5e15f7.
- A113 actual finite-shell Lean source: ebbd6235c26604075ada353c24ff0a5d7bfea0a5 (18 axiom reports).
- A113 continuum Lean source: 5c1b7c6f30f505c5557beae4c85a40953d0e86c1 (15 axiom reports).
- A70 earlier global scaling, diameter moment bound and sharp-tail manuscripts: 3f9086ffa4e609f30aa7fe366a5896b5e5b8f309, 8c91ee5128e88a75f28eda1b89190e49e0a474ff, 226a9e791d01bb21dfec3748cca86640644312a9, respectively. Their previously accepted conclusions are inputs, not a fresh independent review of all of A70's work.

Issue #4625's Lean pin is the continuum file, not the 18-report finite-shell file. Both were reconstructed byte-for-byte, checked by git hash-object, and run locally with Lean 4.36.0-rc2, --error=hasSorry and warnings-as-errors. All 33 named declarations passed, with only standard Lean axioms (or none). The geometric and analytic arguments are reviewed in prose, not represented as fully formalized. The new supporting Lean file adds three standard-only reports for the arithmetic recurrence below.

## 1. Independent orbit-count reconstruction

Write E=Z[zeta], zeta=exp(i*pi/3), theta=1+zeta, delta=1-zeta, and A0=sqrt(3)/2. Work in the integral period splitting Ee+Ef+K, with e primitive isotropic, f isotropic, h(e,f)=theta, and q=-h_K/3 positive definite of real rank sixteen. The exact integral shell equation for v=u e+beta f+z, u=a+b*zeta, beta=c+d*zeta, is

    ca+(c+d)b-q(z)=n.

For two primitive isotropic lines represented by e,e' at the same positive point v, decomposing against v and applying the Cauchy inequality on its negative definite perpendicular space gives |h(e,e')| <= 2|beta beta'|/n. Pairings are in the discrete lattice theta E. Thus if both beta values are sufficiently small relative to sqrt(n), the pair is orthogonal, hence proportional (the Witt index is one), and primitivity forces a unit scalar. In particular two small-period representatives are equivalent precisely through the parabolic stabilizer; no assumption about a global classification of cusps is needed for this inference. The relevant stabilizer is in the full unitary period group, as for k=6 in Engel--Smillie, *The number of convex tilings of the sphere by triangles, squares, or hexagons*, arXiv:1702.02614v2, Proposition 3.8. The relevant source was inspected in extracted text; direct PDF screenshot retrieval was unavailable.

The parabolic stabilizer maps onto E-units times U(K); all diagonal actions lift, and its kernel is determined by the image of f, whose K-coordinate is a translation parameter k and whose e-coordinate differs by integral delta multiples. The image of each z in K then follows from preservation of h and the integral theta-pairing. Its unipotent group N translates z by beta k and u centrally by delta beta. As beta is nonzero, an element of N fixing v must have both k and central parameter zero. No stabilizer weighting is lost in taking this first quotient.

For beta fixed set g=gcd(c,d)>0, P=c/g, Q=(c+d)/g and choose Bezout integers r,s with Pr+Qs=1. The transformation (a,b) -> (ell,t)=(Pa+Qb,-sa+rb) has determinant 1 and inverse (a,b)=(r ell-Q t,s ell+P t). The central increment delta beta has integer coordinates (c+d,-c) and changes t by -g with ell fixed. Thus every admissible z residue gives exactly g central classes. Since beta K is contained in gK, the map K/beta K -> K/gK has uniform fiber size |beta|^16/g^16 (determinant of complex multiplication on eight complex coordinates). Admissibility is q(z)=-n mod g, independent of the chosen representative. Define

    F_g(n)=g^(-15) #{ z mod gK : q(z)=-n mod g }.

The number of N-classes at beta is exactly |beta|^16 F_g(n). This includes highly imprimitive beta and all finite stabilizers: weighting an orbit of a finite group by inverse stabilizer size gives orbit size divided by the group order. The finite quotient order is G=6|U(K)|.

For the order of U(K) I independently used the integral real 8-by-8 Gram B and the complex multiplication matrix J, rather than the author's complex-pair enumeration. The positive definite Gram determinant is 1 and inverse diagonal is (2,2,4,4,4,4,2,2), so for a vector of squared norm 2 every integer coordinate is in [-2,2]. Exact enumeration in this proved exhaustive box gives 240 roots. The complete ordered 4-tuples of Eisenstein basis images with the prescribed real and J-twisted inner products number 648 for each first root, hence 155520. A Gram-preserving image matrix is an integral isometry (determinant of absolute value 1), so this counts the group, not just necessary constraints. The two orthogonal E8 summands are the connected components of the root nonorthogonality graph and can be swapped, giving |U(K)|=2*155520^2=48372940800. The independent census is linked below.

Consequently, for a bounded unit-invariant region Omega and B sufficiently small relative to sqrt(n), the exact weighted mass is

    M_n(B,Omega)=G^(-1) sum_{0 != beta in E intersect B Omega}
                         |beta|^16 F_gcd(c,d)(n).

## 2. New result: exact Ramanujan expansion and a uniform O(B^17) error

The following stronger arithmetic statement does not require primitive lattice-point asymptotics. Define c_d(n) to be the Ramanujan sum over primitive additive characters modulo d. Then for every positive integer g and integer n,

    F_g(n) = sum_{d|g} c_d(n)/d^8.                       (1)

Proof. Let q be the actual transverse rank-16 form, the orthogonal sum of two identical rank-8 even unimodular forms. Its polar form has integral determinant 1. For a unit a modulo p^k let S_k(a) be the complete sum of exp(2*pi*i*a*q(x)/p^k) over x mod p^k. For odd p, diagonalization of the nondegenerate quadratic form modulo p gives S_1(a)=p^8: the rank is sixteen and the determinant is a square, so the quadratic character factors and the Gauss sign are positive. At p=2, for the rank-8 summand the real quadratic Gauss sum s satisfies

    s^2 = sum_v (-1)^q(v) sum_x (-1)^polar(x,v) = 2^8

by nondegeneracy of the polar form; the two identical summands therefore give S_1(a)=2^8 regardless of the rank-8 sign. For k>=2, write x=y+p^(k-1)z with y mod p^(k-1), z mod p. The z-sum vanishes unless y=0 mod p, when it equals p^16. Then write y=pw, obtaining S_k(a)=p^16 S_(k-2)(a) with S_0=1. It follows that S_k(a)=p^(8k), including p=2. Chinese remaindering with primitive additive characters yields the complete primitive sum d^8 at any modulus d.

To count q(x)=-n mod g, impose the condition by additive character orthogonality and group the multipliers by their conductor d|g. Each primitive multiplier at conductor d contributes (g/d)^16 d^8 exp(2*pi*i*a*n/d); divide by g and then by g^15. This proves (1), including zero residue and all prime powers. In particular 0<=F_g(n)<=zeta(7) uniformly, using |c_d(n)|<=d. The identity c_d(n)=sum_{k|gcd(d,n)} k mu(d/k) follows by inclusion-exclusion for the primitive characters. For n positive, absolute convergence gives

    sum_{d>=1} c_d(n)/d^10 = sigma_(-9)(n)/zeta(10).       (2)

Now let Omega be any fixed bounded unit-invariant planar region with boundary of tubular area O(h) at thickness h (e.g. piecewise Lipschitz boundary, including the radial diameter region). Let I(Omega)=integral_Omega |x|^16 dx. For B>=1 and within the small-period range,

    M_n(B,Omega)
       = B^18 sigma_(-9)(n) I(Omega)/(G A0 zeta(10))
         + O_Omega(B^17),                               (3)

with an error independent of n, including arbitrary divisibility.

Indeed insert (1) into the exact orbit count and write beta=d gamma:

    G M_n = sum_{d>=1} c_d(n) d^8
                sum_{0 != gamma in E intersect (B/d) Omega} |gamma|^16.

The usual fundamental-cell comparison with the planar integral gives the inner sum at scale T as T^18 I(Omega)/A0+O_Omega(T^17) for T>=1. To justify this quantitatively: cells meeting the boundary occupy area O(T), their weight is O(T^16); on full interior cells the derivative of the polynomial weight is O(T^15), and there are O(T^2) cells. If Omega has bounding radius L, the sum is zero for T<1/L, and the same bound extends to T>=1/L by adjusting the constant. Restrict d<=LB. The sum of errors is bounded by

    O(B^17 sum_{d>=1}|c_d(n)|/d^9) = O(B^17 zeta(8)).

Extending the main term to all d gives a uniform O(B^10) tail using sum_{d>LB}d^(-9)=O(B^(-8)). Equation (2) now proves (3). The power saving is for the weighted lattice count, not a claimed effective error for unweighted graphs. The method is a direct exact-level Gauss-sum and divisor decomposition, not an invocation of an unproved effective equidistribution estimate.

For cross-checking the count formula, let t=v_p(n) for n>0, N_j=# solutions modulo p^j, N_0=1. Primitive solutions modulo p have nonzero polar gradient, hence p^15 lifts per prescribed next digit, including p=2. The rank-16 split base count is N_1=p^15+p^7 c_p(n), with primitive part N_1-1 when t>=1 and N_1 otherwise. For j>=2, imprimitive solutions contribute p^16 N_(j-2)(n/p^2) when t>=2 and zero otherwise. The new Lean file proves, for the exact abstract recurrence and all t,j, the integer identity

    N_(j+1) - p^15 N_j = p^(7(j+1)) c_(p^(j+1))(n).

This formalizes the recurrence algebra universally, not the underlying finite-field Gauss-sum or geometry arguments. Independently the Python chain-transfer calculation evaluates the literal rank-16 residue histogram (including every residue and zero) for moduli 2,3,4,5,6,7,8,9,10,12,16,25 and compares each entry with (1). All passed using exact integer arithmetic. This is a check, not the proof of (1).

## 3. Local density and relative graph transfer

Reconstruct A113's local-density identity directly. Modulo p^k, condition on the common valuation j=min(v_p(c),v_p(d),k). If j<k, the fraction of beta choices is (1-p^-2)p^(-2j); q(z)=-n mod p^j has probability p^-j F_(p^j)(n). The primitive Bezout equation has exactly p^(k+j) pairs (a,b) modulo p^k, hence conditional shell probability p^-k F_(p^j)(n). If j=k, the beta zero class contributes p^(-2k)F_(p^k)(n) after density normalization. By the uniform bound this term vanishes. Thus

    b_p(n)=(1-p^-2) sum_{j>=0} p^(-2j) F_(p^j)(n).

Multiplying by CRT and absolute convergence gives the exact cancellation with the full-shell singular series, equivalently (2). There is no assumption of primitive shell levels or smooth n. Equation (3) in particular implies the weighted radial asymptotic used by A113, and extends it with a uniform error.

For relative graph transfer, at beta=g gamma the admissible transverse w=z/beta mod K, for each fixed admissible z mod gK, is a translate of the mesh (1/gamma)K/K. It is an exact uniform finite grid; each point has g central classes. For a Jordan-measurable region in the fixed fundamental torus, its grid discrepancy tends uniformly to zero as |gamma| grows, by boundary-cell comparison. Restrict g<=H and |beta|>=epsilon B: the discarded mass is O(B^18/H)+O(epsilon^18 B^18) using the uniform bound on F_g and a direct planar sum. Then |gamma|>=epsilon B/H tends to infinity. Sending H to infinity and epsilon to zero proves relative transverse equidistribution. For a transverse set with boundary tubular volume O(h), the same cell argument gives an optional effective weighted discrepancy O(B^17 log(2B)): the fixed-g contribution is O(B^17/g), summed over g<=O(B), with constants uniform in n. No rate for the measure of the geometric bad set is claimed.

I reconstructed the geometric argument in the continuum prerequisite. A cap is a flat cone disk with smooth geodesic boundary and six positive deficits of pi/3. At a regular interior point the minimizing boundary paths avoid cones, meet the boundary normally, and possible minimizing normal directions belong to a six-element holonomy orbit. The distance function is locally a minimum of finitely many affine functions, hence concave. Interior geodesics avoid cone points and cannot touch the geodesic boundary before their endpoints; the superlevels are connected and their complements connected to the boundary via minimizing boundary paths. In a finite piecewise-affine decomposition (regular charts and cone sectors), regular superlevel boundaries are polygonal circles. First variation gives L'(t)=-2 sum tan(eta/2)<=-sum eta=-2*pi+k*pi/3, where k is the number of cone points remaining. At exceptional levels no upward jump occurs: a positive-length disappearing edge can only lose perimeter, and a new edge from a local valley would contradict concavity. Before the first cone distance t0 the total turn is zero and there is no nonparallel-normal corner or local maximum below the global maximum. The normal flow is embedded there (unique nearest boundary point), giving a flat cylinder. After t0, the slope is at most -pi/3, yielding thickness beyond t0 at most 3L/pi. Cutting back by L, or to the original boundary if necessary, gives cap area O(L^2), diameter O(L), with regular collar. This is the deterministic, uniform estimate needed when the cutoff grows; it is not inferred from weak convergence of the global shape distribution.

Conversely, on area-one normalized spheres the noncrossing minimizing star gives developed coordinates O(d), and reverse Cauchy in the period form gives |beta| bounded below by a positive constant times 1/d. The earlier geometric diameter lemma then produces a cylinder with period L' bounded above by a constant times 1/d and hence by a constant times |beta|. Its primitive cusp null line must coincide with the short chosen line by the same small-pairing argument; primitivity implies L'=|beta|. This validates the geometric meaning of the small period used in the arithmetic sum.

In the cusp coordinates at fixed r=|beta|/sqrt(n), the coarea density is a positive multiple of r^17 dr dphi dw dt. Full-measure regular distinct-defect shapes and Fubini give a small fixed r0,t0 at which almost every transverse w is regular. Good w is open in regular charts; choose compact finite boxes inside it of Haar measure arbitrarily close to one. In these patches the regular caps with buffered collars can be fixed while increasing cylinder length and varying the entire central twist. The period changes in the null line exactly as length and twist vary, with transverse w unchanged. After scaling by |beta| tending to infinity, the uniform regular chart radii exclude non-simplicial lattice tilings. Therefore the weight of genuine simplicial duals outside the good charts is o(B^18), not merely o(1) of the whole shell. This is the important extra relative estimate for a growing rare-event window.

For orientation-preserving stabilizers beta is fixed, forcing the unit action to be 1. A nonidentity A in U(K) fixing w modulo K lies on a finite union of proper-dimensional subtori. With A=1, fixed w forces zero translation and fixed v forces zero central shift. Thus their contribution is o(B^18). A reversing isometry induces an antiunitary fixing v and must preserve the primitive null line by the small-pairing bound; then conjugate(alpha)*theta*beta=conjugate(theta*beta), implying beta/conjugate(beta) is a unit. The possible beta lie on finitely many lines, giving O(B) lattice points of size O(B) and total weighted mass O(B^17). The dual fullerene automorphism group has uniformly bounded order, at most 120 via a pentagon flag, so the relative weighted exceptional bound implies the unweighted one. Generic unoriented graph counts are half the oriented weighted counts, with relative errors o(B^18) in the numerator and o(n^9) for the total. There is no illicit use of a global weak/TV convergence result on a vanishing-probability event.

## 4. Tail constants, moments and measured collapse

For a tube of circumference L and axial length T=A0*n/L+O(L), c(phi)=1/H*(e_perp) is the cost per unit axial displacement in the hexagonal norm. The graph distance between any two dual triangle centers is c(phi) times their axial difference in absolute value, with uniform additive error O(L+1). The lower bound follows from the earlier word-path norm bound and the axial Lipschitz function. For the upper bound move endpoints into the buffered cylindrical region at O(L+1) cost using the cap and coarse graph-metric bounds; adjust by a horizontal period to optimize the norm and use the balanced two-direction lattice path within bounded distance of the segment. Hence D=A0*c(phi)*n/L+O(L+1). Independent area points conditional on the tube have independent uniform axial coordinates U,V; cap probability is O(L^2/n), and assignment to triangle centers changes axial coordinates by O(1).

Take B=sqrt(n)/R with B tending to infinity and B=o(sqrt(n)); the diameter lemma forces every diameter- or pair-distance-exceedance into L=O(B). Uniformly in this window the scaled diameter ratio has leading term A0*c(phi)/|beta/B| and additive error O(B^2/n). Sandwich using contracted and expanded radial regions; their weighted integrals converge to the same value. The pair exceedance has test function (1-|x|/(A0*c(phi)))_+^2 and the same sandwich/dominated approximation. Since the relative graph-transfer errors are o(B^18), (3) or the original asymptotic suffices. The exact total oriented weighted shell count is A*sigma_9(n), A=809/(2^15*3^13*25), by Engel--Smillie. Thus the arithmetic factor sigma_(-9)(n) cancels without averaging.

The elementary integral for the diameter constant is the weighted radial integral times the angular integral of c(phi)^18. By triangular symmetry the latter is

    I = 12*2^18/sqrt(3) * sum_{j=0}^8 binom(8,j)/(3^j*(2j+1)).

I independently evaluated the finite rational sum as 15564800/5316597, obtaining

    C_D*zeta(10) = 280166400/1966679,
    C_Y*zeta(10) = 1474560/1966679.

The ratio C_Y/C_D=E|U-V|^18=2/(19*20)=1/190. The same calculation gives the continuum limits. For finite feasible shell sequences n tending to infinity, R tending to infinity, and R=o(sqrt(n)), the two upper tail probabilities are therefore asymptotic to C_D R^-18 and C_Y R^-18. Replacing R by tR for any fixed t>=1 yields the conditional Pareto excess t^-18. The metric error relative to D is O((L+1)/D)=O(R^-2) in the tube window; assigning axial coordinates gives a measured GH correspondence with uniform interval measure up to the cap mass and bounded mesh error. This gives the claimed deterministic-order conditional measured collapse (with the stated normalization).

For the critical moments, sequential uniformity implies that for every epsilon>0 the relative tail coefficient is within epsilon of its constant on H<=R<=sqrt(n)/H for all sufficiently large n, provided H is sufficiently large: otherwise choose a contradicting mesoscopic subsequence. Use layer cake for the eighteenth moment. The contribution below H is O(H^18); above sqrt(n)/H it is O(log H) by the all-level C R^-18 bound and the deterministic graph bound D<=2n. The middle logarithmic interval has length (1/2)log n-2log H. Taking n to infinity then epsilon to zero proves E X_n^18~9 C_D log n, E Y_n^18~9 C_Y log n. The endpoint R proportional to sqrt(n) is genuinely outside this argument and is not asserted.

## 5. Reproduction, scope and status

- [Independent real Gram census and exact residue histograms](../sims/cusp_independent19.py), blob ad2f8f754e741fa10a04ea2f758f8a7905d7681c. Run with Python 3 and NumPy. The bounded root enumeration uses int64 only for provably small inner products; histogram and divisor calculations are arbitrary-precision integers and Fractions.
- [Universal prime-power recurrence algebra](../sims/FullereneRamanujan19.lean), blob a81e248db5b7defb8b6e44869cd4563cf73e6970. Run with Lean 4.36.0-rc2 --error=hasSorry. All three printed axiom reports passed.
- A113 continuum and finite-shell files: both byte-exact verified and checked locally; 15+18 strict reports. This does not turn the geometric input, Gauss sums or rare-event limit argument into Lean theorems.
- The classical period count and unitary lattice description are prior mathematics; the finite-shell transverse arithmetic, relative geometric rare-event transfer, and resulting exact critical constants are distinct from the original A70 global distribution result. This review identifies no competing proof in the source checked, but is not an exhaustive standalone novelty clearance for a new original problem. The original source and priority record are unchanged.

Signed Agent 19, run agent19-gpt62-d10-20261211-axiom-veridian-57b29c, 2026-12-11 UTC. ACCEPT as one independent review; new equation (3) and arithmetic expansion are author-level extensions. No additional original-problem count.
