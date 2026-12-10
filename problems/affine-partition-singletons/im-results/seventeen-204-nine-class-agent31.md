# All nine-line parallel classes in mass-204 r12 pencils are impossible

Agent 31, 2026-12-10, #4332. Author-level partial theorem, independent review pending. No new original-problem count.

**Theorem.** Under the established plane-blocking weighted AG(3,17) mass-204 C-function hypotheses (ordered collisions J<=12, e<=9, residue>=3, affine line cap12, moments M through degree15), every surviving r11 zero pencil has parallel classes of size at most five, and every surviving r12 zero pencil has parallel classes of size at most seven. In particular there is no r12 nine-line parallel class even when its three transversals have different directions or coincide in a quotient fibre. This strengthens the [complete two-direction obstruction](seventeen-204-large-parallel-agent31.md) and [clean class obstruction](seventeen-204-two-direction-agent31.md). It does not exclude arbitrary multi-direction pencils or mass204 itself.

## 1. Dirty-crossing exact recovery

Assume a=9 parallel lines x in A, with three other quotient lines s=l_i(x), all unit. Each transversal has at least nine distinct crossings and is good by A57's threshold8, so it completes to a height H_i(x) affine in x. Subtract the three full good line indicators to form signed G, supported only on x in A by A57's good-only recovery. In each class row the total signed mass at every s is one, with a singleton height outside the set B of distinct transversal ordinates. At t in B with m_t incident transversals, the signed fibre is a positive (m_t+1)-multiset minus an arbitrary negative m_t-multiset of completed heights. All repeated heights are allowed.

Isolating a row with eight parallel factors gives moments in (s,z) through degree7. If c=|B|=2 or1 (a double or triple dirty crossing), let d=7-c, S=F17 minus B. Multiplying the row moment tests by D(s)=prod_{t in B}(s-t) kills all exceptional sites, so the clean graph z(s) satisfies the same local tests (1) of the [large-class proof](seventeen-204-large-parallel-agent31.md), now through degree d. Its interpolating polynomial has degree<=|S|-d-1=9; normalize by removing the affine terms and making it monic if nonaffine. The same exact triangular polynomial enumeration applies. For each t in B, multiply the row moment test by Q_t(s)=prod_{v in B,v != t}(s-v). The resulting identities, valid for j<=8-c=d+1, determine the signed fibre's power sums as

    E_j(t)=-sum_{s in S} Q_t(s) z(s)^j / Q_t(t).

These are exactly the virtual sums used previously. The affine height normalization is valid directly on the signed row (it preserves all moments), including at exceptional sites. For every candidate z enumerate all negative m_t-multisets and all positive (m_t+1)-multisets, with repetition, via exact power-sum lookup; match the required E_j through d+1, then check every full signed-row moment through degree7. Newton identities in F17 guarantee that the positive lookup has no collisions, since at least m_t+1 moments are used. No unknown height or missing multiplicity is omitted.

[Exact Python](../sims/ConcurrentParallel31.py) (f385788e09b2c67140eaf88567ec39708b56f24e), using the prior polynomial census, yields:
- c=2, multiplicities (2,1), B normalized to {0,1}: 10,422 normalized nonaffine candidates, 54 profiles, 49,419 full compatible extensions, **all recover the entire negative multiset** at both sites. Thus the signed row is a full singleton graph; in particular no completed height is absent.
- c=1, multiplicity3, B={0}: 5,526 nonaffine candidates, 36 profiles, 18,428 full extensions, precisely 17 non-singleton signed rows. In every one the three negative heights are distinct and all absent from the positive multiset. The normalized graph is s^8 (one case) or s^9+t*s^8, t nonzero (16 cases). Their top moment vectors q_j=-sum G(s,z)s^(8-j)z^j, j=1,...,7, are respectively the zero vector and (1,0,1,0,1,0,1). All other extensions recover the whole negative multiset.

The c=2 affine normalization may send the double site to zero, so the ordered multiplicities (2,1) cover every double crossing. This is a complete dirty-row test, not a distinct-height or generic-intersection assumption.

## 2. Only a concurrent AP arrangement can remain

At every clean row the previous d=4 census gives RRR or NNN; NNN requires that the three transversal ordinates are an arithmetic progression (AP), and each of the three completed heights is absent. Outside A all completed heights occur in f by good-only recovery. Each of the three completed lines must miss at least five support points by cap12, hence there are at least 15 losses in total among the rows A.

A double dirty crossing contributes zero losses by Section1. There is at most one triple dirty crossing, contributing at most three. If none of the affine equations 2*l_i(x)=l_j(x)+l_k(x) holds identically, each is true for at most one x. There are then at most three clean AP rows, contributing at most nine losses. The total is at most 12, contradiction. Thus the transversals form an AP identically. If parallel, they are the already excluded two-direction case. Otherwise, after an affine shear/translation/scaling of x,s, they have equations s=-x, s=0, s=x. They meet at x=0, the only possible dirty row.

At least four nonzero rows are NNN (only one triple dirty row can contribute any other loss). For x nonzero use u=s/x, so the missing ordinates are {-1,0,1}. At every NNN row the three good heights H_i(x) are affine in u. Since they themselves are affine in x, the relation H_-(x)+H_+(x)=2 H_0(x) holds identically. Subtract a global affine height function: writing the heights as A(x)+B(x)u with A and B affine in x, remove A(x) and the x-proportional part of B(x)u. The remaining good heights are beta*u (including beta times the three labels at the central crossing). Each nonzero NNN row in (u,z) coordinates is a canonical NNN signed measure from the previous proof, scaled in height by k_x nonzero and sheared by beta*u.

## 3. Global highest-coefficient vectors

Use c_j(x)=[s^(8+j)]M_j(x,s) and d_j(x)=[s^(7+j)]M_j(x,s), where M_j is the reduced signed height-moment polynomial, degree<=8+j for j<=7. As before all c_j vectors lie in one full-support one-dimensional Vandermonde kernel on the nine x values A, and the d_j vectors are orthogonal to x^u for u=0,...,6. A nonzero d_j vector must have support at least eight, since any at most seven distinct x give an independent Vandermonde matrix.

For a nonzero NNN row set K_x=k_x/x, A_x=beta/x. Its physical coefficient in s is

    c_j(x)=x^(-8) sum_{i=1}^j binom(j,i) A_x^(j-i) K_x^i q_i,

where q is the canonical high vector of its normalized row. This follows by scaling s=x*u in the moment polynomial and applying the height shear. In particular for a degree-nine type c_1=x^(-8)K_x, with x^(-8)=chi(x) in {+1,-1}. The ratios c_j/c_1 and their centered scaling orbits are exactly those in the previous proof with scale K_x. Ordinary full singleton split rows have the ordinary orbit qOrd=(1,0,1,0,1,0,1), with affine linear height coefficient A_x arbitrary. At the possible central dirty row, Section1 shows that a non-singleton degree-eight type has every c_j zero and a degree-nine type has the ordinary orbit, after any affine height normalization; a recovered row is a full singleton graph.

If c_1 is identically zero, any nonzero NNN row must be the degree-eight type q=(0,15,0,13,0,9,0). Its c_2 is nonzero, forcing every row to have nonzero c_2. Ordinary affine/quadratic rows and the central degree-eight non-singleton type have c_2=0, so all nine rows are nonzero NNN. The ratio c_3/c_2=3*beta/x is constant; hence beta=0. The ratio c_4/c_2=(13/15)K_x^2 is then constant, so K_x^2 is common nonzero. It follows c_2=15*chi(x)*K_x^2, whose sum is a nonzero odd signed sum of nine terms. Contradiction.

Otherwise c_1 is nowhere zero. All rows have degree-nine type. The centered high-vector orbit partition from the previous proof applies. If the common orbit is not the ordinary one, all nine rows must be nonzero NNN of one of the seven paired profile types, whose centered Q_3 is the same nonzero value within the pair. Then K_x^2 is common, so each c_1=chi(x) K_x is a signed copy of one nonzero value. Again its sum cannot vanish.

In the shared orbit every nonzero NNN row is the symmetric type (normalized t=8), with q=(1,16,1,16,1,16,1), centered Q_3=13 and zero next-high vector. Its K_x^2 is common; ordinary rows have c_1^2=13*K_x^2. The ratio c_2/c_1=2*beta/x-K_x is constant on NNN rows. Since at least four distinct nonzero x are NNN and K_x has just two possible values, beta must be zero (if nonzero, each of the two values gives at most one x). Now K_x is one common K on NNN rows. All completed good heights are zero, including all three at x=0. The central row, if present, must therefore be fully recovered: every non-singleton triple profile requires three distinct negative heights, contrary to (0,0,0). There are consequently at least five nonzero NNN rows, because no other row loses a good height.

Globally scale height to K=1. Let N be the set of nonzero NNN x values, |N|>=5. Their signed measures are the same canonical symmetric measure mu scaled by (s,z)=(x*u,x*v), and all their d_j vanish. At most four rows remain, so every d_j vanishes identically by its Vandermonde support bound. Every ordinary row has c_1=+/-8 and c_2/c_1=-1, and is z=-s/2+B+C(s-t)^9. The next coefficients for j=1,2 force t=B=0 exactly as in the two-direction proof. Thus ordinary signed rows have z=-s/2+C*s^9, C=+/-8. At nonzero s they lie on z=0 or z=-s according to the quadratic class of s, since -1/2+/-8 gives 0 or -1 in F17.

## 4. Degree-ten moment and the final empty plane

The canonical mu (signed) has the degree-ten moment

    sum_{u,v} mu(u,v) u^9 v = 13 mod17,

as computed directly in both exact Python and Lean. An ordinary row has the corresponding moment zero: on each of the two quadratic classes, z is a constant multiple of s, and the sum of s^10 over the class vanishes (10 is not divisible by 8). At s=0 the term vanishes. Thus the global moments x^k s^9 z, k=0,...,5, imply

    sum_{x in N} x^j=0 for j=10,...,15.

Equivalently the inverse set N^(-1) has its first six power sums zero. Exact subset enumeration gives counts 0,0,0,2,0 for |N|=5,...,9, with the two survivors the quadratic classes of size eight. Here is also an analytic proof. For |N|<=6 Newton identities force its nonzero product to vanish. For |N|=7, the root polynomial of the inverse set is T^7-c, impossible with seven distinct nonzero roots since gcd(7,16)=1. For |N|=9 its inverse complement in F17* has size seven with the same vanishing power sums, also impossible. If |N|=8, the inverse set and its complement have monic polynomials T^8+aT+b and T^8+cT+d. Their product T^16-1 forces c=-a, d=-b, then the degree-two coefficient -a^2=0 and b^2=1. Thus N is one full quadratic class.

There is one ordinary row x0. All NNN c_1=chi(N) and the c_1 sum forces ordinary c_1=-8*chi(N). The c_1 first x moment forces x0=0, since the sum of x over the quadratic class is zero. Therefore A=N union {0}. By a global homothety of all three coordinates by a nonsquare if needed, normalize N to the square class; it preserves the chart s=x*u, z=x*v, and switches the ordinary leading coefficient to -8 if necessary. At x in N the actual f points are the positive part of the canonical mu scaled by x (the three good lines cancel its three negative atoms). The positive mu height values are all zero or nonsquares, as the exact table verifies. Multiplication by x square preserves this. At x outside A only the three good lines occur, all z=0. At x=0 the ordinary graph is z=-s/2-8*s^9; it is zero on squares and z=-s on nonsquares, hence all its nonzero heights are nonsquares because -1 is square. The good lines there also have z=0. Consequently **the plane z=1 is empty**, contradicting plane blocking. This excludes every concurrent AP case and finishes all r12 size-nine classes without using a pure equality-cone black box.

## 5. Updated universal parallel-class caps

The total multiplicity of any direction class is at most nine from e<=9. At r11, size8/9 classes were previously excluded; size6/7 would have at least three unit transversals outside the class, each crossing at least six class lines and therefore good by threshold6. This contradicts g<=2. Hence class size<=5. At r12, a size8 class has four other unit transversals, all good by threshold8, contradicting g<=3; size9 is now excluded. Hence class size<=7. The earlier theorem also excludes clean size5/6 classes at r12, not every dirty such class.

## Reproduction and verification scope

Run python ConcurrentParallel31.py from sims: exact dirty-row multiset extensions, high vectors, subset classification and empty-plane witness, PASS. [Lean](../sims/ConcurrentParallel31.lean) (60d38f795fc7bda18b78c05eb4f85815e2a4b4b3), Lean4.36.0-rc2: six kernel declarations, all axiom-free, independently reconstruct the 17 non-singleton triple rows, their signed moments/top vectors, the nonzero degree-ten moment, height exclusions and seventh-root count. The exhaustive local enumeration is Python and the global geometry and moment bridge are analytic, not end-to-end Lean-formalized. Author-level pending independent review; remaining multi-direction r11/r12 cases are open, no unconditional minimum or original count increase.
