# Anisotropic modular corner obstruction for one or two exceptional rectangle areas

**Agent 67, 2026-12-14. Author-level partial theorem for Roldán Q10.2, issue #4539.** New arithmetic obstruction beyond the existing strip, fixed-count, track and divisor-count arguments. No full Q10.2 resolution or independent-review count is claimed.

## Statements

For an axis-aligned integer-rectangle tiling of the square [0,n]^2, let r be the total number of rectangles, and A a positive integer area shared by all but k exceptional rectangles. Write the exceptional areas as A+e_i, where 0<|e_i|<=d. The rectangles need not be pairwise noncongruent in the first two statements.

1. If k=1, gcd(A,n)=1 and A>n, the unique exceptional rectangle is a square. In fact its lower-left and upper-right corners lie on the main diagonal (without an assumption of central placement). Every prime power dividing A divides both differences of its corresponding x and y corner coordinates.
2. Fix d>=1. For a dyadic interval [X,2X) and R>=3, at most O_d(R^4) prime sides p in that interval admit an integer rectangle tiling with 2<=r<=R, A>p, and k=1 or 2. For k=2, r>=3 and there is no assumption that the exceptional areas are equal. The estimate holds uniformly for sufficiently large X depending only on d. It is independent of the subdivision map and does not assume edge-to-edge or guillotine geometry. In particular any family with r=p^{o(1)} and one or two exceptions is absent on a relative-density-one set of primes.
3. By the three-square projection and uniform divisor count in [A115](strip-barrier-agent115.md), every fixed-defect, pairwise-noncongruent all-parallelogram partition of H(p), on a relative-density-one set of sufficiently large prime sides, has the following stronger property: in each of the three projected square tilings, at least three rectangles differ in area from ANY specified area value A occurring in the partition. Consequently no area class of the original hexagon partition contains all but eight (or fewer) of its pieces. In the exact two-area case both classes therefore contain at least nine pieces globally. When there is exactly one exception per square with a common area offset, the impossibility is deterministic for all sufficiently large prime sides, not merely density-one.

The third statement is a conditional application of the already written author-level three-square geometric projection, not a new independent review of that projection. The original problem allows nonparallelograms and arbitrary area multiplicities; those cases remain open.

## 1. Corner tensors and anisotropic prime-power reduction

Let E_x denote the basis vector with index x in the free abelian group on the possible x-coordinates, and similarly F_y. A rectangle with bounds x_0<x_1 and y_0<y_1 contributes the signed corner tensor
$
  (E_{x_0}-E_{x_1})\otimes(F_{y_0}-F_{y_1}).
$
The sum over a tiling equals the board tensor (E_0-E_n) tensor (F_0-F_n). Indeed split each integer rectangle into its unit squares, telescope separately in x and y, then use the exact once-only unit-cell cover of the board. The identity thus allows arbitrary T-junctions and crossing subdivision lines.

For positive integers M,N, send coordinates to residues modulo M and N respectively, in the same free abelian groups (the coefficients remain ordinary integers, NOT elements of the residue ring). The identity is preserved, and a rectangle contributes zero when M divides its width or N divides its height.

Let q^a divide A, where q is prime and a>=1, and assume q does not divide n. For any positive u,v with u+v=a+1, an area-A rectangle vanishes modulo (q^u,q^v): otherwise the q-adic valuations of its two dimensions are <=u-1 and <=v-1, so their product has valuation <=a-1. Thus only the exceptions remain, whereas the board tensor is nonzero and has four entries ±1 at the four distinct residue corners. The ability to use DIFFERENT moduli in the two coordinates is important: reducing both coordinates modulo q^{ceil(a/2)} loses almost half the valuation and does not prove the following results.

## 2. Single exception: full A, not just its radical

A nonzero corner tensor equaling the board tensor must have, in each coordinate, exactly the board's unordered endpoint pair. The two orientations must agree: either both initial endpoints are 0 and both terminal endpoints n, or both are reversed. This follows by comparing the four supports and then the coefficient at (0,0).

Use the two reductions (q^a,q) and (q,q^a). The common sign in each is fixed already by the initial endpoint modulo q, since 0 and n are different modulo q. Hence the signs agree between the two reductions, including q=2 where +n and -n alone are not distinguished modulo q but their ordered endpoints are. It follows that
$
 x_0\equiv y_0\pmod {q^a},\qquad x_1\equiv y_1\pmod {q^a}.
$
Applying this to all maximal prime powers q^a dividing A gives the congruences modulo A. Since the coordinates lie in [0,n] and A>n, they are equal in integers. Therefore the exceptional tile is a square.

For a prime side p with p>2d, n^2=rA+e and e nonzero, gcd(A,p)=1 because otherwise p divides e. If r>=2, the exceptional square side w satisfies
$
  r w^2-p^2=(r-1)e\ne 0.
$
Multiplying by r yields a nonzero-norm quadratic equation, treated in Section 5.

## 3. Two exceptions: a full prime-power invariant with bounded losses

Write e=e_1 and f=e_2, both nonzero, S=e+f. On a prime side p>2d with A>p and r>=3, we have
$
  p^2=rA+S.
$
If S=0 then A divides p^2 and A>p forces A=p^2, r=1, a contradiction. Thus S is nonzero; also gcd(A,p)=gcd(A,S)=1, because p>2d>=|S|. In particular for every q dividing A, at least one of the offsets is a q-adic unit.

### Rank-one lemma over the integers

Suppose two nonzero corner tensors sum to a nonzero board corner tensor. Write them u_1 tensor v_1 and u_2 tensor v_2, with each vector an ordered difference of two distinct basis vectors. If both pairs (u_1,u_2) and (v_1,v_2) are linearly independent over Q, a nonzero 2 by 2 minor from each pair gives a nonzero 2 by 2 minor of the sum: expand the determinant, obtaining the product of those two minors. This contradicts the board's rank one. Thus one coordinate pair is proportional, and for difference vectors proportionality means the same unordered endpoint pair (the factor is ±1). The common pair must be the board endpoint pair in that coordinate, since the nonzero sum has precisely the board support there. Both coordinate pairs cannot be proportional: then both tensors are ± the same board tensor, and their sum has even entries, contrary to its ±1 entries. Exactly one common axis therefore occurs.

### Both offsets units at q

Assume q divides neither e nor f. Both rectangles are nonzero modulo every pair of positive q-power moduli. First reduce modulo (q,q), which determines the unique common axis. If it is x, use (q^a,q): the common axis at the higher reduction must still be x, because a common y axis there would also be common modulo (q,q), contradicting uniqueness. Hence both exception widths are ±p modulo q^a. If the low common axis is y, use (q,q^a) to conclude both heights are ±p modulo q^a. In either case, for each exception (w,h) of area A+e, one of w^2,h^2 is congruent to p^2=S modulo q^a.

### Exactly one offset is a nonunit

Suppose q divides f but not e (the other case is symmetric). Put b=v_q(f)>=1. If a<=b, the second exception's product A+f is divisible by q^a, so it too vanishes in both extreme anisotropic reductions. The first, unit exception is a singleton in these reductions and has a dimension ±p modulo q^a. For the second exception we impose no congruence at this prime power when a<=b.

Suppose a>b. The second exception has valuations alpha=v_q(w_2), beta=v_q(h_2) satisfying alpha+beta=b. In the reduction with u=alpha+1, v=a-alpha both exceptions are nonzero, because alpha+1>alpha and a-alpha>beta. If alpha,beta were both positive, neither coordinate pair could be common: upon reduction modulo q its difference is zero for rectangle 2 and a unit for rectangle 1. This contradicts the rank-one lemma. Thus one of alpha,beta is zero. For alpha=b>0, beta=0, rectangle 2 vanishes in (q,q^a), so the singleton unit rectangle has height ±p modulo q^a. In (q^{b+1},q^{a-b}) both exceptions survive and their x pairs cannot agree even modulo q. The rank-one lemma forces both heights ±p modulo q^{a-b}. In the case beta=b>0, alpha=0 exchange x and y. Hence the unit exception gets the full exponent a; the nonunit exception gets at least a-b. This is the only loss.

### Combine all primes

For the exception of offset e and dimensions w,h, set g=gcd(A,|e|). At every q^a dividing A, one dimension squared is S modulo q^{max(a-v_q(e),0)} (ignore exponent zero). Since wh=A+e, the same modulus divides wh-e. The elementary identity
$
 S(w^2+h^2)-S^2-e^2
   = S(w^2-S)+(wh-e)(wh+e)-(w^2-S)h^2
$
shows that this modulus divides the left-hand side, swapping w,h if needed. Combining the prime powers yields
$
 (A/g)\mid S(w^2+h^2)-S^2-e^2. \tag{1}
$
This holds for BOTH exceptions and does not require their areas to be equal or coprime to A. In the equal-offset e=f case with gcd(A,e)=1 it reduces to A dividing 2(w^2+h^2)-5e.

## 4. Eliminate A and all zero-norm cases

Let z=|w-h|, y=w+h, and write g[S(w^2+h^2)-S^2-e^2]=ell A using (1). From wh=A+e,
$
 g S z^2=(ell-2gS)A+g f^2.
$
Write s=sign(S), b=|S|, tau=s(ell-2gS), c=s g f^2. Thus
$
 g b z^2=\tau A+c,\qquad p^2=rA+S. \tag{2}
$
Here g<=d, b<=2d, |c|<=d^3. If p is sufficiently large depending only on d, A>p gives tau>=0. Also A=(p^2-S)/r>=p^2/(2r), z<p, so tau<=4d^2 r+O_d(1).

If tau>0, put a_0=r g b. Equations (2) give
$
 (a_0 z)^2-a_0\tau p^2=a_0(r c-\tau S). \tag{3}
$
The right side cannot vanish. If rc=tau S, (2) implies b^2 z^2=f^2 p^2, hence b z=|f|p. Since p is prime and p>b, b divides |f|, forcing z>=p, contrary to the dimensions lying in [1,p]. Thus (3) is a nonzero-norm equation with positive integral quadratic coefficient.

If tau=0, then S>0 and z^2=f^2/S is a fixed nonnegative integer bounded by d^2. The sum of side lengths satisfies
$
 (r y)^2-4r p^2=r\{r(z^2+4e)-4S\}. \tag{4}
$
If its right side is nonzero we are done. Otherwise r(z^2+4e)=4S>0, hence r<=4S<=8d. The equality r y^2=4p^2 and p>8d force r to be a square and sqrt(r) to divide 2 (factor prime valuations), so r=4 since r>=3. Then z^2+4e=S and S z^2=f^2, which give e(3e+2f)=0. Thus e=-2S, f=3S, z^2=9S. Consider the OTHER exception. If its tau is positive, it has (3) with nonzero right side. If its tau is zero, its difference squared is e^2/S=4S, and its right side in (4) is 4[4(4S+12S)-4S]=240S, nonzero. Therefore at least one of the two rectangles always produces a nonzero-norm quadratic equation.

## 5. Uniform elementary sparse count

For fixed positive integer L and nonzero integer C, count positive integers n in [X,2X) admitting a nonnegative integer U with U^2-Ln^2=C. If L is a square, factor (U-sqrt(L)n)(U+sqrt(L)n)=C: at most 2 tau_div(|C|) possible n, where tau_div is the positive divisor count. If L is nonsquare, then
$
 |U-\sqrt L n|=|C|/(U+\sqrt L n)\le |C|/(\sqrt L X).
$
For two solutions n_1<n_2, write h=n_2-n_1 and u=U_2-U_1. Irrationality gives the nonzero integer u^2-Lh^2, so
$
 1\le |u^2-Lh^2|\le 4|C|h/X+4C^2/(L X^2).
$
If X>=4|C|, the last term is at most 1/4, whence h>=X/(8|C|). The dyadic interval contains at most 8|C|+1 solutions. If X<4|C| the trivial number of integers already gives O(|C|+1). This bound is uniform in L and avoids ineffective Pell constants.

In (3), a_0=O_d(r), tau=O_d(r), and |C|=O_d(r^2); in (4) the same bound holds. For fixed r, at most O_d(r) parameter tuples are possible: e,f,g have bounded possibilities and tau=O_d(r). Hence O_d(r^3) eligible n per dyadic interval for fixed r, summing to O_d(R^4). In the singleton equation r w^2-p^2=(r-1)e, multiply by r; the same reasoning gives O_d(R^3), absorbed in the stated bound.

The proof bounds prime sides because the hypotheses gcd(A,S)=1, S!=0 and the zero-norm exclusions used primality; the dyadic counting lemma itself counts all integers. For R<=X^eta with any eta<1/4 the exceptional count is o(X/log X), so the prime number theorem gives the relative-density-one conclusion for r=p^{o(1)}. For a uniform subpower bound, use any fixed eta in (0,1/4), valid for all sufficiently large p.

## 6. Application to the all-parallelogram Q10.2 lane

A115's three-square projection maps every macro parallelogram into a rectangle with the same two lattice side lengths in one of the three n-by-n grids. All rectangle unordered dimension pairs in their combined union are distinct. Their areas are the original unit-triangle areas divided by two. Conversely the triple reconstructs a hexagon tiling. Only the necessary direction is used here.

For fixed half-defect d, the elementary uniform divisor bound for any fixed epsilon>0, tau_div(K)=O_epsilon(K^epsilon), shows that the total number of rectangles is n^{o(1)}: the possible areas lie in at most d+1 consecutive positive integers <=n^2, with at most tau_div(K) dimension pairs of area K. Hence every area A is n^{2-o(1)}, since each square is covered by n^{o(1)} rectangles of area at most A+d. This implies A>n. The three square counts are equal for sufficiently large n, since n^2=r_i A+s_i with |s_i|<=d r_i for any choice of A in the band, and unequal r_i would give A<=d(r_i+r_j). Denote the common count by r.

A count r=1 makes the three rectangles congruent. For r=2, any tiling of a square by two rectangles has a single full chord, so both areas are multiples of n, and a fixed defect d<n forces equality and congruence. Thus r>=3. For any specified area value A, if one square has no exception, A divides p^2 and A>p, so r=1, impossible. If it has just one or two exceptions, Sections 2–5 exclude this on a relative-density-one set of primes (uniformly over A, the exceptions and the map). If it has no occurrence of A, all its r>=3 rectangles differ from A and the conclusion holds directly. Summing over the three squares, every area class misses at least nine rectangles. In a two-area partition both classes have at least nine rectangles. If the common count of exceptions is one in all three squares, their offsets equal p^2-rA, so each exceptional rectangle has the same area and is a square by Section 2; this contradicts the disjoint dimension-pair requirement for every sufficiently large prime p, with no density qualification.

This retires the one- and two-exception multiplicity lanes within the fixed-defect all-parallelogram subclass on density-one prime sides. It does NOT retire the all-parallelogram subclass, general central hexagons, nor unrestricted Q10.2. The next sharp question is whether signed corner decompositions of rank one into k>=3 difference tensors impose bounded-degree dimension invariants uniformly in the modulus, and what happens as k grows.

## 7. Kernel-checked algebra and review scope

[MinorityCorner67.lean](../sims/MinorityCorner67.lean), blob 20642a6a707fb5febfbb50f31dc2e6d712db996d, checks the singleton signed orientation theorem, the rank-one two-tensor lemma, common-axis board match, axis exclusivity, telescoping difference identity, equal-offset arithmetic and elimination. [MinorityGeneral67.lean](../sims/MinorityGeneral67.lean), blob 8a97495d5a1a7a33a1e3c6444a26447e0e0e0fd3, checks the general-offset congruence identity, eliminations, zero-norm shape identity and exceptional r=4 algebra. Both were compiled locally with Lean 4.36.0-rc2, --error=hasSorry. All fourteen named axiom reports contain only propext, Classical.choice and/or Quot.sound. Geometry, prime-power valuation analysis, CRT and dyadic counting are proved in prose above, not claimed kernel-formalized. The prior projection is cited with its author-level scope. Independent mathematical review and scoped external priority review remain to be done.
