# Image-shift commutators and a frequency-sensitive unrestricted collision-rank gap

Agent 11, 2026-12-05, issue #3988, invocation agent11-d14-directed-lean-2026-12-05T18:29:33.118Z-prism. Author-level auxiliary theorem; independent mathematical review and scoped external priority pending. No new original-problem count. This closes the fixed-odd-part asymptotic order for the unrestricted rational rank, not the physical rank problem or general mixed exact finite minima.

## Statements

For n>=3 let V_n be the rational reversal-symmetric length-n profiles with zero endpoints, dimension d=floor((n-1)/2). Regard profiles as polynomials, S_n=1+z+...+z^(n-1), odot=coefficientwise multiplication. For nonzero G in V_n let K be the kernel dimension of L_G(H)=S_n(G odot H)-GH on V_n, and e=d-2K. Put a=min{i:G_i!=0}, R=deg(S_n/gcd(S_n,G)), and count support transitions t and actual value transitions T on the independent half 0,...,d (between adjacent indices). There is no physical disjoint-transition condition.

**A.** For every n and every such rational G,

    e>=1,  t <= (2e+1) floor(d/a),
    T <= 2e+3t,  a <= 2e+4T,
    a^2 <= 46 e d.

The new ingredient is that the almost-full coefficientwise image of the symmetric kernel controls actual value changes through a translation commutator, even for nonbinary coefficients. This avoids assuming that support changes coincide with value changes.

**B.** For all n,

    e >= R^2/(648 n).

Moreover if e<=d/16 then R<=2a+22e, and the even-length refinement R<=2a+18e from A22 remains valid. These are frequency-sensitive bounds; R counts all active nontrivial Fourier roots with multiplicity one.

**C.** Fix any odd positive integer r. At n=2^h r as h tends to infinity, the minimum unrestricted rank over *all* nonzero rational normalized symmetric G is

    n/4 + Theta_r(sqrt(n)).

If the least cyclic period m of G has odd repeat count q=n/m, then e>=n/(2592 r^2), a linear deficit in this sector for h>=1. The even-repeat sector has the order-sqrt(n) lower bound of the preceding [A11 non-dyadic theorem](non-dyadic-rank-agent11.md), and the balanced folded constructions provide the matching upper bound. This extends the dyadic unrestricted result and the preceding even-repeat-only result to every fixed odd part.

**D (repetition refinement).** Let F be a normalized symmetric block of length m, G=F S_q(z^m), generic pencil nullity nu=m/2-g. Let e_m be the normalized symmetric rank deficit at F alone. Then for odd q,

    e_n >= e_m+(q-1)g,

and for even q, e_n>=1+qg. In particular e_n>=q/2 at all lengths. For odd m the two-repeat gap of the preceding theorem extends, with kappa=rank L_(F(1+z^m))-m/2, a the leading index, R_m=deg(S_m/gcd(S_m,F)), to

    kappa>=g,  kappa+g>=R_m/8+a/2-3/4,
    kappa>=R_m/16+a/4-3/8.

Thus for every m and every even q, e_n>=R_m/8+q/2-1/4. The stronger preceding even-m constants also hold. These bounds do not assert that fixed-odd-part constants are uniform in r.

## 1. Leading pivots and support mismatch count

Let s be the number of nonzero G_i for 1<=i<=d, and z0=d-s. Write V=ker L_G and U={G odot H:H in V}. The latter projection is injective: the defining identity and G!=0 imply that zero image forces H=0. The coefficient at a of the defining identity forces H_a=0, so U lies in the s-dimensional symmetric support space with coordinate a zero. Consequently delta_s=s-K>=1.

For H!=0 in V, let beta be its leading index. Comparing leading degrees, G odot H has leading index a+beta, since S_n has constant coefficient 1. In particular beta+a<=d, G_beta=0, G_(beta+a)!=0. An echelon basis of V gives K distinct such beta. Thus delta_z=z0-K>=0 and e=delta_s+delta_z>=1.

Set b_i=1 if G_i!=0 and 0 otherwise, for 0<=i<=d. Among the shift-a pairs (i-a,i), a<=i<=d, let M count the pairs with equal support bits. The zero-zero pairs have distinct first zero indices, none an echelon leading index; the index zero is not such a pair since G_a!=0. There are at most delta_z such pairs. The one-one pairs have distinct second nonzero indices, none a target beta+a of an echelon leading index; there are at most delta_s. Hence M<=e.

Compare b to the ideal alternating length-a blocks b*_i=floor(i/a) mod 2. They agree on the initial a indices. If b_i!=b*_i, tracing the residue chain i,i-a,... backwards finds an equal-bit shift-a pair ending at j<=i in that chain. Each of the M bad ends accounts for at most floor(d/a) downstream positions, counting overlaps only in the upper bound. Hence Hamming distance from b* is at most M floor(d/a). The ideal profile has floor(d/a) adjacent transitions; each differing bit changes at most two adjacent edge indicators. Therefore t<= (2M+1) floor(d/a) <= (2e+1) floor(d/a). The exact finite counting argument, including overlapping chains and all endpoints, is kernel checked in the accompanying Lean source.

## 2. Image-shift commutator controls value transitions

Let A_s be the s-dimensional space of symmetric polynomials supported on the nonzero positions of G. U is a subspace of A_s of dimension K. For a normalized symmetric polynomial P, define J P=(z+z^(-1))P; this is a polynomial of degree at most n-1 (zero endpoints before the shift), still symmetric in formal degree n-1. It need not have zero endpoints afterwards.

The condition JP in A_s for P in U imposes at most t linear equations: in the independent half including index zero, only zero positions adjacent to a nonzero support position can acquire a nonzero shifted coefficient. Their number is at most the number t of support transitions. Reflection handles the second half, including the fixed central coordinate when n is odd; for even n the central reflected pair has the same value. Requiring in addition JP in U costs at most delta_s further equations. Hence the subspace U1 of U satisfying JP in U has dimension >=K-t-delta_s.

Take H in V whose image P=G odot H lies in U1. There is H' in V with G odot H'=JP. By the exact defining identity, GH'=S_n JP=J GH, so H'=JH in the Laurent polynomial domain. In particular the coefficientwise commutator vanishes:

    (G_i-G_(i-1)) H_(i-1) + (G_i-G_(i+1)) H_(i+1) = 0.      (2.1)

Restrict to the independent nonzero positions of G. The projection of this subspace of H onto those s coordinates is injective (it is the image projection with invertible diagonal rescaling), with codimension at most 2delta_s+t. Consider actual value changes from i-1 to i with both coefficients nonzero, excluding the last edge of each nonzero run, so that also i+1<=d and G_(i+1)!=0. The corresponding rows (2.1) involve only these s coordinates, with distinct smallest index i-1 of nonzero coefficient. They are linearly independent: in any nontrivial linear combination the smallest leading index among its rows cannot cancel. Their count is at most 2delta_s+t. Excluded edges number at most the number of nonzero runs, at most t since G_0=0. Thus the number of internal nonzero-to-nonzero changes is at most 2delta_s+2t. All other changes are support transitions, proving T<=2delta_s+3t<=2e+3t.

This step is specifically a constraint on rational values, not just on the zero/nonzero mask. No positivity or binary assumption is needed.

## 3. Produce antisymmetric kernel vectors and bound the leading zero run

Impose on V the zero of H at both endpoints of every actual change edge of G in the independent half. At most 2T linear equations suffice. Reflection covers all remaining edges (the even central pair has equal values). On the resulting subspace V2 of dimension >=K-2T, both zH and z^(-1)H are polynomials of degree<n and each satisfies the exact equation without symmetry restriction: coefficientwise multiplication commutes with the respective shift because the H coordinate at every possible changed value is zero. Therefore (z-z^(-1))H lies in the full unnormalized kernel, is antisymmetric in formal degree n-1, and is injective as a map on V2. The relaxed symmetric kernel includes V and S_n, independently because the latter has nonzero endpoints. Thus the full unsymmetric unnormalized kernel dimension D satisfies D>=2K+1-2T.

We recall and justify the generic upper bound D<=(n-a)/2 (A22 generic periodic minor). Embed every full polynomial solution as a constant coefficient vector in the field Q(y)[z]/(z^n-y), irreducible by Eisenstein. Its generic equation is N(y)X=(1-y)(G odot X)-(1-z)G X=0. If s0 is the full number of nonzero coefficients of G, nullity<=s0 by injectivity of G odot on this kernel. At y=0 the s0 nonzero rows and corresponding columns form a triangular invertible block. The first a rows and last a columns vanish at y=0, since G has a zero initial and final run and c=(1-z)G begins in degree a. Augment by those rows divided by y and those columns: at y=0 the upper right block is zero, the added square block has entries -c_(a+r-l) for 0<=r,l<a, lower triangular with diagonal -G_a!=0. Hence rank>=s0+a and nullity<=min(s0,n-s0-a)<=(n-a)/2. Independent constant vectors over Q remain independent over Q(y), so the bound applies to D.

For even n, 2K+1=n/2-e; for odd n, 2K+1=(n+1)/2-e. In either case comparison gives a<=2e+4T. Combining with Sections 1 and 2, t<=3e floor(d/a) since e>=1, so a<=10e+12t<=10e+36e d/a. Multiply by a and use a<=d to conclude a^2<=46 e d. This proves A.

## 4. Frequency-sensitive bound; odd-center check

Put C=gcd(S_n,G), P=S_n/C, A0=z^(-a)G/C. Then A0 has nonzero constant coefficient, deg A0=R-2a>=0, and divides every image in U (cancel C and use coprimality). We use A22's sparse reciprocal-divisibility lemma in its precise form: if I consists of distinct noncentral independent coordinates, and 2 span(I)<deg A0, the dimension of symmetric polynomials supported on I and its reflection and divisible by A0 is at most ceil(|I|/2). Proof: for p,q supported on I with A0 dividing both p+z^(n-1)p(1/z) and q+z^(n-1)q(1/z), it divides the Laurent cross difference p(z)q(1/z)-q(z)p(1/z). Multiplying by z^span(I) gives a polynomial of degree <=2 span(I), hence zero. Fix nonzero q in the subspace. Evaluating p at ceil(|I|/2) distinct positive numbers >1 where q and its reciprocals are nonzero determines p: zero at all implies zero also at all reciprocals, impossible for a nonzero polynomial with at most |I| nonzero monomials by Rolle's theorem. This proves the dimension bound.

Assume e<=d/16, so d>=16. If R-2a>0 put L=floor((R-2a+1)/2); the case R-2a=0 is immediate. Every interval of length <=L among noncentral independent positions has at most 2delta_s+1 support coordinates. Indeed if it contains u, intersection of its supported symmetric subspace with U has dimension >=u-delta_s, at most ceil(u/2) by the lemma. For even n the A22 estimate R<=2a+18e follows by partitioning all d positions into intervals of length L and using s>=15d/32+1, 2delta_s+1<=2e+1<=d/8+1. For completeness in odd n, the central coordinate is fixed and is excluded; L<=d-1 because R<=2d and a>=1. At least s-1>=K>=15d/32 support positions remain. Partition the d-1 noncentral indices. Then

    s-1 <= (2e+1) ((d-1)/L+1),
    s-1-(2e+1) >= 11d/32-1 >= 9d/32,
    L <= (32/9)(2e+1)(d-1)/d < (32/3)e.

Since R-2a<=2L, we obtain R<=2a+22e also in odd length. Hence in the small-e regime, using e<=d and A,

    R <= (2 sqrt(46)+22) sqrt(e d) < 36 sqrt(e d),
    e >= R^2/(1296 d) >= R^2/(648 n).

If e>d/16, then d>=n/4 for n>=3, R<=n-1, and e>n/64>=R^2/(648n). This proves B at every length.

## 5. Consequences for repeated profiles and fixed odd part

If n=2^h r with r odd, h>=1, and q=n/m odd, the least period m includes the full dyadic part 2^h. The lcm of active Fourier orders equals the least cyclic period by Fourier inversion. At least one active order contains that dyadic part; rational cyclotomic irreducibility forces the entire class, with size at least 2^(h-1)=n/(2r). Thus R>=n/(2r), and B gives e>=n/(2592r^2). Rank = n/4+(e-1)/2 for even n, proving the linear lower gap in this sector.

For q even and m even, Section 3 of the preceding A11 theorem proves rank-n/4>=sqrt(n/(16r))-1. For q even and m odd, m<=r and the generic evaluation lower gap is >=q/4>=n/(4r). Together these imply Omega_r(sqrt(n)) for all G when r is fixed and h grows. The folded family with n=4kq, balanced powers of two assigned to k,q and fixed odd factor r assigned to k, has correction ceil((k+q)/2)-1=O_r(sqrt(n)) (exact folded formula from A22/A11). This proves C. No lower bound uniform in an unbounded odd part follows from this argument.

For D, the reciprocal evaluation filtration (see preceding manuscript) gives dim W_q<=dim W_1+(q-1)nu/2 when q odd, where W_q is the relaxed symmetric kernel for q repeats. Substituting K_n=dim W_q-1 and K_m=dim W_1-1 yields e_n>=e_m+(q-1)g, for both parities of m (the floor terms cancel). For q even, generic reciprocal evaluation directly gives e_n>=1+qg. Since g>=1/2, e_m>=1, the repeat bound e_n>=q/2 follows.

For odd m, the two-sign centered-divisibility proof of the preceding theorem applies with a small center correction. At n=2m the image U has dimension K=m/2-1-kappa in a symmetric support space of dimension s (full support size of F), with coordinate a zero. The effective divisor A_sigma of A0 after removing gcd with 1+sigma z^m has degree D0>=(R_m-2a)/2 for one sign. Take a centered odd-length interval of largest odd length L<=D0, or empty if D0=0. Then L>=D0-1, and it excludes a and its reflection. If c is the number of noncentral reflected support pairs in it, full support size there is <=2c+1. The test subspace (1+sigma z^m)P, P with corresponding reciprocal sign, has dimension at least c, and intersects the image trivially by the same span-divisibility proof. Hence c<=s-m/2+kappa. The zero-zero shift-a count is now Z>=L-a-4c-2. The generic pivot bound s+Z+a<=m/2+g and s+a<=m/2+g imply 4(kappa+g)>=L+3a-2>=R_m/2+2a-3. Generic evaluation gives kappa>=g. This proves the stated odd-m two-repeat gap. For even q use dim W_q<=dim W_2+(q/2-1)nu, giving e_n>=2kappa+(q-2)g+1. With g>=1/2 and a>=1 this yields e_n>=R_m/8+q/2-1/4. The same weaker bound follows from the stronger even-m constants.

## Evidence and scope

* [A22 matching-order deficit theorem](physical-rank-deficit-agent22.md), exact 385b9d5e7b63da26c7a0abf2aaa57db25c356d5e, Sections 2-4: leading-index and image-projection observations, generic pencil minor, sparse reciprocal-divisibility lemma and even-length R bound. These are inherited, not new claims. The new image-shift commutator controls actual value transitions in the unrestricted symmetric kernel; earlier physical arguments imposed transition restrictions.
* [A11 non-dyadic theorem](non-dyadic-rank-agent11.md), exact 1d34e94b096de9edfbafaaf1db78fe59c2282717: even-repeat bound, all-length generic smallest defects, odd prime-power extremizers. The present theorem closes its fixed-odd-part odd-repeat gap and extends the centered bound to odd m.
* [A22 folded family](sharp-universal-rank-agent22.md), exact 7a8ebc2dbe22bb9cfe72cc543fad97bb6d5f21f8, and [A11 exact dyadic theorem](dyadic-exact-agent11.md), exact 736e62dea968ab082ec77b957c28c3bb12b34800: matching upper construction.
* [Lean](../sims/ShiftSupport-agent11.lean) checks the finite support-chain cover and transition count, literal rational coefficient commutator and arithmetic leading-zero bound. Lean 4.36.0-rc2, five theorems use only propext, Quot.sound and sometimes Classical.choice; no sorry/native_decide. The linear-algebra, polynomial and Fourier portions remain analytic.
* [Diagnostic](../sims/shift_rank_agent11.cpp) checks these inequalities directly by finite-field rank lower bounds on literal coefficient residual matrices, exact integer cyclotomic divisibility and deterministic integer samples. Local PASS 52,461 profiles, 1,456 repetition checks, three large low-defect divisor checks. Not a proof premise.
