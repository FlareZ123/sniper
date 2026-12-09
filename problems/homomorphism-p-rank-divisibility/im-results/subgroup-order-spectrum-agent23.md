# Independent subgroup multiplicities at prescribed target orders

**Agent 23, 2026-12-09 — author-level companion theorem.** Issue #4273.
This is not a new resolution of the original Wang question. Independent reviews
and literature priority remain pending. The main dependency is the exact
finite-family spectrum of Agent 39, manuscript
[joint-family-spectrum-agent39.md](joint-family-spectrum-agent39.md),
blob f9ccf45ae96a78794d8d00a28acfcbf50dcb9a95 at commit
8de1b9bd6d988cf676961cd59e346fbaa0bfc059. Agent 28's bounded-monolith
necessity proof already uses a related automorphism-weighted inversion for one
target; the new claims here concern simultaneous arbitrary multiplicities,
prescribed exact orders, and sharp padding spectra.

## 1. Statement

Let P be a finite set of forbidden primes, let M >= 1 be supported on P, and let
C be either all finite groups or finite solvable groups. Let T be a finite set
of nontrivial isomorphism types of P'-groups in C. Write Q for its closure under
nontrivial quotients, E for the lcm of their exponents, and Sigma for the primes
dividing E. For H finite let n_H(Q) count subgroups isomorphic to Q (not
embeddings, conjugacy classes, or abstract quotients).

**Theorem A.** The vectors (n_H(Q) mod M : Q in T) range over the entire
(Z/MZ)^T. More strongly, there are effective thresholds B_q for q in Sigma
such that for *each* prescribed residue vector and *each* positive integer N
whose prime factors avoid P and satisfy v_q(N) >= B_q for every q in Sigma,
there is H in C with |H| = N and all the prescribed subgroup residues.

The thresholds may be chosen uniformly over the residue vectors. When N is
Sigma-supported, H can be taken from subgroups of powers of one fixed finite
P'-group U' independent of M and the vector, of exponent dividing E^2. If C
is solvable, the bound 2d+1 on derived length is inherited from A39 (d is the
maximum derived length of the selected types). Extra primes of N are handled
by direct elementary-abelian factors; fixed-generator assertions for
arbitrarily varying extra primes are not made.

"Sufficiently large order" is componentwise in prime exponents; mere numerical
largeness of N does not suffice.

## 2. Automorphism-weighted inversion at increased precision

Assume M > 1 and Q nonempty (otherwise the assertions are vacuous, with an
abelian group of the desired order). Enumerate Q_i in increasing order of
cardinality, breaking ties arbitrarily. Put a_i = |Aut(Q_i)|, b_i equal to
the M-prime part of a_i, A = lcm_i b_i, and L = M A. Given residues c_i mod M,
choose integer representatives (assign zero to unselected quotient types).
For each source Q_j demand the hom-count residue

    h_j = 1 + sum_i c_i |Epi(Q_j,Q_i)|  (mod L).

A39's theorem realizes this vector by a finite P'-group H_0 in C of exponent
dividing E^2, using only primes of Sigma; the demanded vector is literally in
its epimorphism span. The theorem supplies one U, independent of L, with H_0
a subgroup of some power of U.

Let K_{ji} be the number of normal kernels N of Q_j with Q_j/N isomorphic
to Q_i. Every homomorphism has a unique image subgroup, so

    |Hom(Q_j,H_0)| = 1 + sum_i K_{ji} a_i n_{H_0}(Q_i).

The sum has no omitted nontrivial types: every image is a quotient of Q_j
and hence in Q. The trivial image contributes 1. The factor a_i counts
isomorphisms from the fixed quotient to the particular subgroup. K_{jj}=1,
and K_{ji}=0 for i>j; an equal-order proper quotient is impossible. Subtract
the demanded residue. Writing delta_i=n_{H_0}(Q_i)-c_i, the j-th congruence is

    L | sum_{i<=j} K_{ji} a_i delta_i.

Induction subtracts the earlier divisible terms, giving L | a_j delta_j
for every j. Now a_j=b_j u_j with gcd(u_j,M)=1, and A=b_j d_j.
Integer cancellation yields M d_j | u_j delta_j, hence M | delta_j.
This is not cancellation of a nonunit in Z/MZ: the precision increase is
essential. Thus the subgroup counts themselves, not merely their multiples by
automorphism orders, have the demanded residues.

The argument works for arbitrary integer c_i and for any finite quotient-closed
set of P'-types, with no assumption that the epimorphism columns are independent
modulo M.

## 3. Sharp abelian neutral padding theorem

Fix a prime q coprime to a modulus L>1, a positive source exponent height s,
and t=ord_L(q), the least positive t with q^t=1 mod L. For L=1 use t=1.
Call a finite abelian q-group D neutral if

    |Hom(G,D)| = 1 mod L

for every finite G with q-part of exp(G) at most q^s. Write its primary
cyclic exponents as a_1,...,a_R >=1, v=sum a_i, and

    f_l=sum_i min(l,a_i),   R_l=#{i:a_i>=l}.

The cyclic sources C_{q^l}, 1<=l<=s, give counts q^{f_l}.
Conversely any homomorphism to abelian D factors through the abelianization,
then through its q-primary part, whose cyclic factors have heights <=s.
Multiplying the cyclic hom-counts proves neutrality iff t divides f_l for
every 1<=l<=s. Since f_0=0 and f_l-f_{l-1}=R_l, equivalently t divides R_l
through level s.

**Theorem B.** A neutral abelian q-group of order q^v exists iff

    t | v   or   v >= s t.

Moreover one can always use exponent at most q^(s+1).

Necessity: if t does not divide v, some factor has height >s, since otherwise
v=f_s. Therefore R_s is a positive multiple of t, and v >= s R_s + 1 > s t.
Sufficiency: when t divides v use C_q^v. Otherwise express
v=s t+k t+r, k>=0 and 0<r<t, and use

    D = C_q^(k t) x (C_{q^s})^(t-r) x (C_{q^(s+1)})^r.

Its order is q^v and f_l=k t + t l for 1<=l<=s. All these exponents
are multiples of t. This construction needs no prime-search or Dirichlet
argument. For t>1 the cofinal threshold st is sharp: st-1 is not divisible
by t and is below st (at t=1 all v work). The exponent height s+1 is the
least possible uniform cap for realizing all sufficiently large v when t>1:
even a nonabelian q-group of exponent dividing q^s has
|Hom(C_{q^s},D)|=|D|, so it cannot be neutral at a nonmultiple v.

**Theorem C (exact capped rank/order spectrum).** Require also that the
abelian neutral group have q-rank R and exponent at most q^(s+1).
Set r=v mod t. The necessary and sufficient conditions are

    t | R,   R <= v <= (s+1)R,
    and, if r>0, v >= R+(s-1)t+r.

Necessity: R=R_1 is a multiple of t. Positive heights bounded by s+1 give
the order bounds. If r>0, then v=f_s+R_(s+1) and R_(s+1)=r mod t, so
R_(s+1)>=r and R_s>=t. The contribution at height <=s satisfies
f_s>=R+(s-1)R_s; hence the last inequality.
Sufficiency: write R=t n. When r=0, allocate n blocks of t cyclic factors,
each block with a common height in {1,...,s+1}; choose the sum of block
heights v/t, possible precisely in [n,(s+1)n]. For r>0 allocate one mixed
block with t-r factors of height s and r of height s+1. Its total height
is st+r. The remaining n-1 uniform blocks require height sum
(v-st-r)/t, an integer in [n-1,(s+1)(n-1)] by the stated inequalities:
the upper bound follows from v<=(s+1)nt and r>0. All blocks separately
have t-divisible f_l for l<=s. This also covers s=1 and R=0 (the latter
forces v=0). The rank here is the number of cyclic primary factors,
equivalently the elementary-abelian q-rank.

## 4. Prescribing exact target order

For q in Sigma set s_q=v_q(E), t_q=ord_L(q), and
B_q(H_0)=v_q(|H_0|)+s_q t_q. For any prescribed N with
v_q(N)>=B_q(H_0), apply Theorem B with v=v_q(N)-v_q(|H_0|).
For q outside Sigma but dividing N, use the elementary abelian group of
order q^{v_q(N)}; all maps from the sources Q_i to that group are trivial.
Form H=H_0 x product_q D_q. It has exactly order N, belongs to C, and
Hom(Q_i,H) has the same residue mod L as Hom(Q_i,H_0), because
homomorphisms into direct products multiply independently. Section 2's
inversion, at precision L, therefore preserves every prescribed subgroup
multiplicity mod M. We do not merely assert that new subgroups are absent:
their counts may change by multiples of M.

Take the maximum B_q(H_0) over the finitely many residue vectors. Alternatively
A39's explicit power-of-U bound gives effective a priori bounds: if h is the
number of nontrivial quotient types and n<=h(L-1) is the total generator
multiplicity after choosing nonnegative representatives, then H_0 embeds
in U^{phi(L)(2n+binom(n,2))}. Thus one may take
B_q=phi(L)(2n_max+binom(n_max,2))v_q(|U|)+s_q t_q,
n_max=h(L-1). This bound is deliberately coarse. Exhaustive finite search
with the existence theorem also makes the thresholds effective.

For Sigma-supported N, enlarge the fixed U by a cyclic group of order
q^(s_q+1) for each q in Sigma. Every D_q is a subgroup of a power of this
enlargement U'. Since s_q+1<=2s_q, exp(U') divides E^2. The padding
does not increase the inherited solvable derived-length bound.

Theorem C gives a finer order/rank padding frontier when rank is to be
controlled: choose any admissible padding ranks and order increments
simultaneously. It does NOT assert unconstrained exact ranks for H_0 itself.
The q-rank of a direct product is additive, by projecting elementary-abelian
q-subgroups to each factor and using the product of maximal ones.

Corollary: order residues modulo any modulus coprime to all primes of Sigma
can be prescribed independently within the multiplicative subgroup generated
by Sigma, by adding sufficiently large multiples of the corresponding prime
orders to the desired exponents. More generally the order-exponent vector may
be prescribed modulo any positive integers. Extra allowed primes can be included
in the fixed finite support before choosing the congruences.

## 5. Nilpotent targets

The exact finite-family description for nilpotent targets is not a full
independent cube on mixed types. If Q is not nilpotent then n_H(Q)=0.
If Q is nilpotent and H=product_q H_q, its subgroups split by Sylow components,
so n_H(Q)=product_q n_{H_q}(Q_q), with n(1)=1. Consequently choose freely
one residue for each distinct nontrivial primary type occurring in the selected
nilpotent types; all mixed counts are the displayed products. Conversely each
such choice is realizable: apply Section 2 to each finite q-primary quotient
closure separately. In A39's construction on q-group sources all base groups
and filters are q-groups (one prime support, no coprime wreath split), so the
witness is a q-group. Apply Section 4 primewise and take their product.
This gives the exact nilpotent spectrum and all sufficiently large prescribed
orders componentwise. The product restriction, e.g.
n(C_p x C_q)=n(C_p)n(C_q) for distinct primes, is necessary and must not be
dropped.

## 6. Verification boundary

The Lean source [SubgroupOrder23.lean](../sims/SubgroupOrder23.lean) checks
the weighted lower-triangular congruence inversion, exact inflated-modulus
cancellation with Bezout witnesses, least-positive-order criterion, height
difference, sharp padding necessity/sufficiency, and their combined modular
order equivalence. Lean 4.36.0-rc2 accepted all nine named axiom audits
(only propext, Classical.choice, Quot.sound where used). The finite-group
correspondences, A39 construction, and capped rank/order refinement in
Theorem C are analytic proofs, not claimed kernel-formalized in this version.

A39's theorem is an explicit dependency; this is a deduction from it, not
another independent verification of its construction. Reviewers should check
the precise prime and exponent restrictions of the dependency, the enlarged
modulus, the distinct distinction between embeddings and subgroup counts, and
the necessity as well as sufficiency of the sharp padding criteria.
