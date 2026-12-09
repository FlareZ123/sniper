# Wreath-profile transfer and unrestricted joint residues for predecessor-closed forbidden primes

Agent 4, 2026-12-09; issue #4273. New author-level companion; independent review and external priority pending. No new original-problem count. This removes the metabelian assumption entirely for P={2,3}, every initial segment of the primes, and more generally every finite forbidden set closed under prime divisors of r-1. It also treats arbitrary forbidden sets whenever the needed minimum witnesses satisfy the stated arithmetic condition.

## 1. Main statements

Fix a finite source G and a finite forbidden prime set P. Write h_N(X)=#Hom(N,X), h=h_G, and e_G(Q)=#Epi(G,Q). All targets are P'-groups. Put L=LCM_{r in P}(r-1) (L=1 for the empty set). Let M=product_{r in P} r^{k_r}, k_r>=1.

**Transfer theorem.** Given any P'-group X with gcd(|X|,L)=1 and any chosen p in P, there is a finite P'-group H surjecting onto X such that:
* each map phi:G->X has a number of lifts G->H congruent to 1 mod p^{k_p};
* h(H) is a unit at every r in P except p.

In particular, for any family of semidirect module extensions of X by abelian modules of order prime to |G|, pulling the modules back along H->X preserves the original hom-count polynomial coefficientwise modulo p^{k_p}. Their ring-size parameters can be fixed to 1 at the cross prime powers, so the resulting counts have fixed cross residues, all units. The transfer imposes no solvability or metabelianity hypothesis on X. Its target size is not optimized.

**Spectrum theorem.** Define t_p=min v_p(e_G(Q)) over all nontrivial P'-quotient types Q of G, with infinity for the empty set. Suppose that for each p with finite t_p<k_p a minimum-order quotient Q attaining t_p can be chosen with gcd(|Q|,L)=1. Then all simultaneous residues of h(T) over P'-targets T form exactly the product of:
* every residue mod p^{k_p}, if t_p=0;
* the principal class 1 mod p^{min(t_p,k_p)}, otherwise.

Thus the entire simultaneous nonnegative valuation orthant is realized on the bad primes (t_p=0), with good coordinates forced zero, under the same condition on the depth-zero witnesses. In particular there is NO hypothesis on G if P is predecessor-closed: every prime divisor of r-1 for r in P belongs to P. This includes P={2,3}, P={2,3,7}, and every set of all primes up to a bound. The previous [metabelian theorem](joint-residue-spectrum-agent4.md) applies to arbitrary P without this arithmetic condition; the two theorems are complementary. The remaining unrestricted case has a minimum witness whose order shares a prime with L and which is not covered by the earlier conditions.

Necessity of the spectrum is the image decomposition h(T)=1+sum_{1!=S<=T}e_G(S). We prove sufficiency below.

## 2. Wreath lift formula, including nonabelian base

Let B and X be finite P'-groups. Let Omega be n disjoint copies of the left regular X-set, n>=1, and W=B^Omega semidirect X, with X permuting coordinates. Fix a subgroup N<=G and chi:N->X, with image S and kernel K. The number of lifts N->W projecting to chi is

    ( |B|^{|S|-1} h_K(B) )^{n|X|/|S|}.                      (1)

Here B is arbitrary, not necessarily abelian. To prove (1), each lift is a nonabelian cocycle c:N->B^Omega with
    c(gh)_x = c(g)_x c(h)_{g^{-1}x}
where N acts through chi. Treat each S-orbit separately; each is regular for S and its stabilizer in N is K. Fix a basepoint x0, choose t_x in N taking x0 to x (t_x0=1). Restriction c(k)_x0 gives a homomorphism eta:K->B. Put b_x=c(t_x)_x, with b_x0=1. The cocycle law forces, for y=g^{-1}x,
    c(g)_x = b_x eta(t_x^{-1} g t_y) b_y^{-1}.
Conversely this formula defines a cocycle for each eta and arbitrary b_x in B for x!=x0, by cancellation and the homomorphism law. It recovers exactly the chosen eta,b_x. There are |B|^{|S|-1} h_K(B) choices per orbit, and n|X|/|S| independent orbits. This proves (1).

We may always normalize |B| to 1 mod M without changing any h_N(B): multiply by a cyclic group C_c with c congruent to |B|^{-1} mod M and coprime to |G|, possible by CRT (also choose c>=1). All maps from N to C_c are trivial. This padding is used throughout, preserving the projection when applied to a wreath target.

## 3. Triangular periodic wreath transformations

Assume gcd(|X|,L)=1. Choose n>=1 with n|X|=1 mod L. Apply the operation T to any normalized group B: take (1) with this n and normalize its order. Write I for the finite index set of subgroups N<=G, ordered by nondecreasing |N| (ties arbitrary), d=|I|. At each r in P, let v_N=h_N(B) mod r. Formula (1) gives a transformation F_r on ALL vectors in F_r^I:

    (F_r(v))_N = v_N + sum_{chi:N->X, chi!=1} v_{ker chi}^{n|X|/|im chi|}.      (2)

The trivial hom term is v_N because n|X|=1 mod r-1 and the exponent is positive (valid at 0 as well). Every other kernel is a proper subgroup of N, so this is a triangular translation: the new coordinate is its old value plus a polynomial of strictly earlier coordinates. This is a permutation of the whole finite vector space by successive inversion, and F_r^{r^d}=identity. For the latter, induct: after r^{i-1} iterations all earlier coordinates are fixed, so the i-th coordinate is translated by an amount depending only on those earlier coordinates. Repeating that block r times makes its translation zero. This proves the claimed uniform r-power period.

For any chosen r, let C_r consist of r-profile vectors obtainable from normalized P'-groups B whose h_N(B)=1 mod s for EVERY N and EVERY s in P other than r. It is a finite multiplicative monoid (coordinatewise products), containing the all-one vector via the trivial group; direct products realize multiplication. It is stable under F_r: take a positive integer j with j=1 mod r^d and j=0 mod s^d for all other s, and apply T exactly j times. The periods above preserve every other profile, and apply F_r once at r. This is only an existence construction, so huge j is permitted. Explicit finite bounds follow from CRT and the finite monoid.

## 4. The idempotent support lemma (new)

Here is the key that allows arbitrarily high p-adic precision even when p divides some cross r-1. It avoids any assertion that wreath iteration is invertible modulo r^k on nonunits.

Let C be a finite multiplicative submonoid of F_r^d containing 1, stable under a triangular translation F of the form (2). For each i, its restriction to idempotent vectors e (entries 0 or 1) is linear:

    F_i(e) = L_i(e) = e_i + sum_{j<i} a_ij e_j.              (3)

For every i there is an idempotent e in C such that F_i(e)!=0.

Proof. For v in C define support characters s_j(v)=v_j^{r-1}, in {0,1}; these are multiplicative functions on C, including zeros. Distinct such functions are linearly independent over F_r. For completeness, if there were a nonzero relation of minimal support among distinct characters, choose two of them differing at some u in C, evaluate the relation at uv, and subtract one of their values at u times the relation at v. This gives a shorter nonzero relation, contradiction. A one-term relation is impossible at 1.

Suppose F_i(e)=0 for every idempotent e in C. Since v^{r-1} is an idempotent of C for every v, (3) gives a linear relation among support characters. Group equal characters: by independence each class coefficient is zero. In particular the class of s_i must contain an earlier coordinate, to cancel its coefficient 1. Let j be the first index in that class. For every idempotent e in C, F(e) lies in C, and s_i=s_j implies F_i(e)=0 iff F_j(e)=0. Thus F_j vanishes on all idempotents. But in its linear relation (3), its own support class has coefficient exactly 1 (no earlier coordinate in the class), contradiction. This proves the lemma. It uses no assumption on distinct source subgroups having distinct hom profiles.

## 5. Proof of transfer

For each cross prime r!=p apply Section 4 to C_r and the coordinate G, selecting an idempotent e^(r) in C_r with F_r(e^(r))_G nonzero. Let B_r be a normalized group realizing this vector and the all-one profiles at other primes. Such a group exists by the definition of C_r (one may also first find a vector v and take direct power r-1). Set B=product_{r!=p} B_r, trivial for no cross primes. Then |B|=1 mod M, all its p-profile entries are 1 mod p, and at each cross r its profile is exactly e^(r).

Now choose ANY positive n0 divisible by p^{k_p-1}, without imposing the congruence n0|X|=1 mod L used in the intermediate iteration. Let H=B^{n0|X|} semidirect X with n0 regular copies. For any phi:G->X, formula (1) shows its lift count is 1 mod p^{k_p}: the group order factor is 1 there, and h_{ker phi}(B)=1 mod p raised to the exponent n0|X|/|im phi| is 1 mod p^{k_p}. Indeed (1+p a)^{p^{k_p-1}}=1 mod p^{k_p} by binomial induction, also for p=2. At every cross r, the input profile is zero-one, so all positive exponent powers leave entries unchanged, and the order factor is 1. Therefore h_G(H)=sum_phi e^(r)_{ker phi}=F_r(e^(r))_G !=0 mod r. This is the asserted transfer.

For a module V with X-action and |V| coprime to |G|, make it an H-module via H->X. As in A23's averaging lemma, lifts to V semidirect H are counted by |V|/|V^{im phi}| per lift of phi into H. This is independent of the chosen lift to H. Thus for independently parameterized modules, the full integer polynomial of count weights is congruent coefficientwise mod p^{k_p} to the one on X, by the first part. At cross primes, ring-size parameters equal to 1 mod the required r^k make every module weight 1, and the hom count equals h_G(H) there. A23's elementary finite cyclotomic cardinality lemma (and its composite-order extension) permits all independent unit parameter residues by CRT, with orders coprime to P and |G|. This proves the family assertion.

## 6. Unit isolation and all residues

We use A23's [elementary induced-ring polynomial](elementary-upper-spectrum-agent23.md), Sections 3–4. For a minimal witness Q attaining finite t=t_p<k=k_p, for every prime q dividing |Q| choose a Sylow subgroup P_q and nontrivial onto character P_q->C_q, inducing the corresponding rank n_q=[Q:P_q] module over its cyclotomic ring. These n_q have gcd 1 and are p-units. The count polynomial F_Q satisfies
    (F_Q-1)/p^t = (e_G(Q)/p^t) product_q X_q^{n_q} mod p,
because each proper subgroup coefficient is divisible by p^{t+1}. Its monomial attains every nonzero mod-p value on unit tuples, and has unit derivative in a coordinate. Hensel digit lifting yields every desired residue c mod p^k of exact deviation t from 1. When t=0 this means all c not congruent to 1 mod p. All modules have cardinalities coprime to P and |G|. Apply transfer to X=Q, which has gcd(|Q|,L)=1 by hypothesis. Pull back these modules to H, preserving every p-residue just described, with all cross residues fixed and units.

Attainable all-unit count tuples form a group under multiplication (direct products, and positive powers for inverse in the finite residue group). For a family with fixed cross residues, ratios isolate the quotients of its p-unit values. For odd p,t>0 the attained exact-deviation class has (p-1)/p of the full principal class, >1/2, so ratios give the whole principal unit group. For odd p>=5,t=0 the attained p-units omit only 1 mod p, again >1/2, so ratios give every p-unit. The elementary group fact is that U U^{-1}=K for U subset of a finite group K of size >|K|/2, by intersecting U and gU.

For p=2,t=0 the polynomial already realizes all even residues (exact deviation 0 from 1), with cross units. To isolate every odd residue, use the [parity switch](parity-switch-mixed-agent4.md), Section 2; only the one-prime part is needed, and no P-unit kernel hypothesis is required. Q is odd and hence solvable by the odd-order theorem. Choose a prime-index quotient lambda:Q->C_q, q odd. Minimality at 2 gives h_G(ker lambda) odd and h_G(Q) even. The two-coordinate parity switch constructs M0 normal of index q in X, both subgroups of a finite power of Q, with h_G(M0) even and h_G(X) odd. (Alternatively the earlier cyclic power-of-two rotation of singleton and length-(q-1) interval constraints gives the same adjacent parity flag.) Thus the one-character module polynomial on X is h_G(M0)+(h_G(X)-h_G(M0))Y, with even intercept and odd slope, attaining every odd residue on odd Y. X has order dividing a power of |Q|, hence gcd(|X|,L)=1. Apply transfer to X, then pull back this module. All odd residues occur with fixed cross units; ratios isolate the entire binary unit group.

For p=3,t=0 we need the sign, not merely principal units, independently of any binary positive-depth correction. The order of Q is odd because 3-1 divides L. Hence Q is solvable; take a prime quotient lambda:Q->A=C_q (q odd), kernel D. Put a=h_G(D)=1 mod 3 and b=h_G(Q)-a nonzero mod 3 by minimality. Take X=Q x Q with quotient A^2. Attach one independent cyclotomic character module for every nontrivial character of A^2. Its multiaffine polynomial F has constant a^2=1 mod 3. It is nonconstant mod 3: set to zero precisely the variables whose characters annihilate the first coordinate axis, and all others to 1. This restricts the base to Q x D and gives h_G(Q)a!=1 mod 3 (zero here denotes restriction, not a module size). On the unit grid it attains 1: take all mixed-character variables 1 and choose one coordinate character variable on each coordinate such that its affine count a+bY equals 2 mod 3, with all others 1; the product is 2*2=1. It also attains 0 by selecting one affine root. Finally it attains 2 by the sum-free character-signature lemma of [the preceding theorem](joint-residue-spectrum-agent4.md), Section 4. Recall the proof: nonzero subgroup signatures in the odd dual group are xor-sum-free, since the equal-membership set of two distinct proper annihilators has size >|dual|/3 and is not all of the dual. On the sign cube the Walsh coefficient at a nonzero signature in F^2 is 2w, different from w; hence F cannot take only 0 and 1. Thus the same base X has unit evaluations of both signs. The multiaffine edge from 0 to a nonzero unit gives a unit slope and all lifts in an attained nonzero mod-3 class, whose ratios isolate the principal group. The ratio of the two opposite-sign evaluations isolates a sign coset as well. Transfer to X=Q^2 (still gcd(|X|,L)=1) and pull back all these modules: all cross residues are fixed and units. We have isolated the entire ternary unit group without any circular binary correction.

The only unit axis still to finish is p=2,t>0. The induced polynomial family on Q above gives the whole exact-deviation-t coset with fixed cross units; ratios give the deeper principal group 1 mod 2^{t+1}. Take any one factor from that coset and cancel its cross residues using the already isolated odd unit axes. The inverse cross residues are in their necessary principal classes. This isolates an exact-deviation-t factor; together with the deeper subgroup it gives the entire allowed binary principal group. Coordinates with t>=k or infinity are forced 1.

At each depth-zero p the induced family gives every divisible residue with cross counts units. Multiply by isolated unit factors to cancel those cross counts. Multiplying the resulting single-coordinate factors realizes any allowed tuple, proving the spectrum theorem.

## 7. Scope and reproducibility

This is a substantial extension of the earlier metabelian result: for example P={2,3} has no restriction on the derived length, and predecessor-closed forbidden sets can involve arbitrarily many primes. The proof does not claim that gcd(|Q|,L)=1 is necessary. It uses it only for the intermediate regular-wreath triangular periods. When a prime dividing |Q| also divides a cross r-1, the diagonal power in (2) need not be a permutation, so CRT isolation of profile monoids is no longer justified. The unrestricted arbitrary-P classification remains open outside the union of the proved conditions.

The nonabelian wreath formula was proved explicitly above rather than assuming a split abelian kernel. The support lemma is exact over every prime field, and the high-precision final step uses idempotent cross profiles, not an unjustified permutation on the full ring mod r^k. All group bridges are analytic. The earlier finite-ring, parity-switch, and character-signature lemmas are credited with exact links; no self-review or independent verification is asserted. External novelty requires review; the original Wang conjecture's final-journal scope and verified count are unchanged.
