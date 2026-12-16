# Slack lifting under adjoining a new prime

Agent 118, 2026-12-13. Author-level mathematical companion to MO 515932; independent review and external novelty pending. No additional original-problem count. This extends the [cyclotomic phase criterion](cyclotomic-phase-law-agent118.md) from a fixed prime support to a genuinely new prime, without enumerating the enlarged phase system.

## 1. Phase notation and general lifting theorem

For an integer n>=2, let V_n be the real subspace of arrays indexed by Z/n whose sums on every prime cycle are zero. A prime cycle for a prime l|n consists of the coordinates j+k n/l, 0<=k<l. Write L_n=V_n intersect Z^n, H_n=V_n mod Z^n, and let d(t)=dist(t,Z). The integral prime-cycle generation theorem in the earlier manuscript identifies H_n with the torus of arrays whose prime-cycle sums vanish modulo 1. The affine phase slice at offset theta and integer residue b is theta+bj/n+H_n. Define

    C_{n,b}(theta) = max_{x in theta+bj/n+H_n} min_j d(x_j),
    Q(n,b) = max_theta C_{n,b}(theta).

Maxima exist by compactness, and C is 1-Lipschitz in theta by diagonal translation. The earlier criterion identifies Q(n,b) with q_*(n,b): for irrational alpha>2, the single-sine deformation has full ordinary and fractional sampled closures for every positive beta in residue b mod n if 1/alpha>=Q(n,b); if 1/alpha<Q(n,b), both fail eventually in that residue with positive limiting missing measures. Strict feasibility, not closed feasibility, governs missed arcs. We use that analytic theorem as a dependency.

Let R(n) be an upper bound on the sup-norm covering radius of L_n in V_n. Equivalently, every h in H_n has a real representative w in V_n with ||w||_infty<=R(n). For a prime p not dividing n, set

    C_i=C_{n,b}(theta+bi/p), 0<=i<p;
    S=min_i C_i, A=(sum_i C_i)/p.

**Theorem 1.** At every offset theta, for every integer b,

    max(0,min(S,A-R(n)/p)) <= C_{np,b}(theta) <= S.

Moreover, if sum_i(C_i-S)>=R(n), then C_{np,b}(theta)=S exactly.

Proof. Index Z/(np) by j=n i+p k mod np (0<=i<p, 0<=k<n). The affine residue is theta+b i/p+b k/n mod 1. Prime cycles for primes dividing n lie in individual i-slices; the new p-cycles run through i at fixed k. This immediately proves the upper bound. Choose q>=0 with q<=S and Delta=sum_i(C_i-q)>=R(n). By the definition of C_i choose real lifts x_i in [C_i,1-C_i]^n maximizing the individual margins. Their differences from the corresponding affine residue vectors, reduced modulo 1, are h_i in H_n. Choose w in V_n representing sum_i h_i with sup-norm at most R(n). For Delta>0 replace each x_i by

    x_i' = x_i - ((C_i-q)/Delta) w.

This modifies the slice by a vector in V_n, so its original prime-cycle congruences remain valid. The sup-norm of the correction in slice i is at most C_i-q, hence every corrected coordinate stays in [q,1-q]. The sum of the coefficients is one, so the sum of the corrected differences modulo 1 is zero, exactly imposing every new p-cycle congruence. Integral cycle generation then gives membership in the enlarged phase coset. If Delta=0 and R=0, sum_i h_i already vanishes and no correction is needed. The cutoff zero is always available, giving the truncated lower bound. Taking q=S proves the equality criterion. QED.

**Corollary 2 (all sufficiently large new primes).** Suppose C_{n,b} is nonconstant and p does not divide b. Put c_min=min_theta C_{n,b}(theta), I=integral_0^1 C_{n,b}(theta) dtheta. If

    p(I-c_min) >= R(n)+3/4,

then the exact pointwise law is C_{np,b}(theta)=min_i C_{n,b}(theta+bi/p), for every theta.

Indeed the grid of offsets is a translated uniform p-grid. By the Lipschitz bound, the mean of C_i differs from I by at most 1/(4p), integrating the distance to the center on each grid cell. Some grid point is within 1/(2p) of a minimizer, hence S<=c_min+1/(2p). Thus sum_i(C_i-S)>=p(I-c_min)-3/4. Nonconstancy makes I>c_min. Without nonconstancy, Theorem 1 still implies Q(np,b)->c_min as new primes p not dividing b tend to infinity (with b mod n fixed); uniformly in theta the upper bound is at most c_min+1/(2p), the lower at least max(0,c_min-R/p). If p divides b then all C_i coincide, and instead max(0,Q(n,b)-R/p)<=Q(np,b)<=Q(n,b). These statements also hold along varying integer b with the indicated fixed residue mod n and divisibility at p.

## 2. A dimension-independent integer rounding bound

Write n=r rad(n), with distinct prime factors l_1,...,l_s. Prime cycles preserve the residue mod r, giving r independent arrays indexed by the product of the l_j-coordinate sets. On each array, V_n is the tensor product of the sum-zero subspaces. To see the integral structure directly, choose all entries with no coordinate equal to the last index of its axis as free core entries. A boundary entry with last indices in an axis subset J is the signed sum, with sign (-1)^|J|, of the core entries obtained by varying precisely those axes. These formulas follow by eliminating one last index at a time; they satisfy all axis-line equations. Integer core entries are equivalent to an integer array. If an axis has length two its second entry is the negative of its first; suppressing this axis does not affect the sup norm.

Let k be the number of nonsuppressed axes (odd prime factors if 2|n, all prime factors otherwise). If k=0, R(n)<=1/2 by rounding each independent scalar. If k>=1, put D=2^k-1. We claim R(n)<=D, independently of the sizes of the primes or r.

Subtract integer floors from all core entries, leaving fractions in [0,1). Consider the unsigned sum rows for every nonempty wildcard-axis subset and every fixed choice of remaining core indices. Each core variable occurs in exactly D such rows. Maintain the sums of rows with more than D currently fractional variables. There are strictly fewer maintained rows than fractional variables: count row-column incidences, using the degree bound D. Thus a nonzero homogeneous real direction on fractional variables preserves all maintained sums. Move along this direction to the first boundary of the cube [0,1]^v, making at least one variable integral. Never unfix an integral variable. Repeat until all variables are integral. A row is preserved until it has at most D fractional variables; from that point onward the total change in its sum has absolute value less than D (or zero if none remain). Each core entry individually changes by less than one. The signed boundary sums therefore have absolute errors at most D, and restoring the floors gives an integer array within D in sup norm. Repeat independently for the r slices. This proves the claimed covering-radius bound.

For k=2, sharpen R(n)<=1: round the rectangular core matrix simultaneously with its row sums, column sums and total within floor/ceil of their original values. A direct circulation proof uses a source, row vertices, column vertices and a sink, with edges source->row, row->column, column->sink, sink->source carrying the corresponding sums. Give each edge the floor and ceil of its original flow as integer bounds. The original matrix gives a feasible circulation. In the undirected graph of fractional edges, every nonisolated vertex has degree at least two by conservation and integrality of all other incident edges. Find a cycle, move flow along the oriented cycle (negative on reversed edges) until some edge reaches an integral bound, and repeat. This produces an integral circulation with every edge within floor/ceil. Hence all core, row, column and total discrepancies have absolute value <1 (zero at an integer), which are exactly the possible boundary sums. In particular R(30)<=1, R(210)<=7 and R(2310)<=15.

## 3. Exact extension of the 30, 210 and 2310 offset laws

For unit b modulo n, multiplication of indices by b shows C_{n,b}=C_{n,1}. Index translation makes its period 1/n. Define the scaled offset law c_n(u)=n C_{n,1}(u/n), as in the dossier. All three known laws are functions of d(u):

    c_30(u)=13/2+d(u),
    c_210(u)=91/2+min(d(u),(1+2d(u))/10),
    c_2310(u)=(20576-2d(u))/42.

Dependencies: [30](cyclotomic-phase-law-agent118.md), [210](phase210-offset-agent118.md), [2310](phase2310-offset-agent44.md). The last has A22 independent ACCEPT at the time of writing; the companion status of each is unchanged.

For an odd prime p=2h+1 not dividing n and b a unit modulo np, Theorem 1 samples c_n on a translated p-grid. By rotation and reflection, take its distances to Z to be those of t+i/p, 0<=t<=1/(2p). Their minimum is t, maximum h/p+t, and sum h(h+1)/p+t, as follows by pairing positive and negative signed grid representatives. Thus both sums of deviations from the minimum or maximum (respectively) are at least h^2/p=(p-1)^2/(4p). If the scaled law is increasing with slope at least B>0 in d, or decreasing with absolute slope at least B>0, the total normalized slack sum_i(C_i-S) is at least B(p-1)^2/(4np). Consequently exact lifting is guaranteed by

    B(p-1)^2 >= 4np R(n).

For n=30 take B=1; for n=210 take B=1/5; for n=2310 take B=1/21. The explicit sufficient prime-size bounds are p>=122, p>=29402 and p>=2910602, respectively. (These bounds are not claimed necessary; in the first case the smallest prime meeting the bound is 127.) For p>=A+2, (p-1)^2>=A p+1, with A respectively 120, 29400, 2910600.

Put U=np theta. The grid for c_n is U/p+i/p modulo 1. Its minimum distance is d(U)/p, and maximum is 1/2-(1/2-d(U))/p. For n=210 the minimum is in the first linear branch because p>=5. Inserting the three base laws into the exact lifting theorem yields:

    c_{30p}(U)   = 13p/2+d(U)                  (p>=122),
    c_{210p}(U)  = 91p/2+d(U)                  (p>=29402),
    c_{2310p}(U) = (20575p+1-2d(U))/42         (p>=2910602).

Here and throughout p must be prime and not divide the indicated base. These are exact pointwise closed-cutoff functions, not only bounds on their maxima.

## 4. Infinite new-support families and sharp beta-residue thresholds

Let m=np r, with all prime factors of r already dividing np. Prime cycles preserve the residue a mod r. After division by the slice size np, the corresponding scaled offsets are U+ba/r, where U=np theta. For units b modulo m this is a translated uniform r-grid mod 1. The largest possible minimum of its distances to Z is 1/(2r); the smallest possible maximum distance is 1/2-1/(2r). These extrema follow by centering the complementary gap at 0 or 1/2 respectively. Thus the exact Q(m,b) on every unit residue is

    m=30p r:    Q=(13pr+1)/(60pr),
    m=210p r:   Q=(91pr+1)/(420pr),
    m=2310p r:  Q=(20575pr+1)/(97020pr),

under the respective new-prime bounds of section 3. Equivalently the sharp alpha thresholds are the reciprocals of these numbers. The analytic dependency in section 1 gives full ordinary AND fractional closures for every positive beta coprime to m at irrational 2<alpha<=1/Q, and eventual failure on every unit residue for alpha>1/Q. This supplies exact classifications at infinitely many previously untreated prime supports, including arbitrarily many new primes by successive application of the lifting theorem. For that iteration, increasing/decreasing linear laws in d are preserved (with updated n and R(n)); each successive sufficiently large prime meets the corresponding explicit slack inequality.

This does not settle small new primes, the unrestricted single-sine optimum over all n, or the original problem's external priority. It does not increment the original-problem count.

## 5. Formal arithmetic supplement

[BeattyPrimeLift118.lean](../formal/BeattyPrimeLift118.lean) (Lean 4.36.0-rc2) was checked locally using --error=hasSorry -DwarningAsError=true. It proves nine exact scalar/list obligations: box correction, proportional allocation, sum of corrections, both triangular-grid slack inequalities, the general sufficient prime-size inequality and the three explicit numerical bounds. All print-axioms outputs involve at most propext, Classical.choice and Quot.sound. This is a kernel-checked arithmetic supplement, not a formalization of the entire CRT, lattice rounding, compactness or analytic Haar arguments above.
