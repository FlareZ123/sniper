# Complete restricted-residue spectrum for one cyclic prime-power source

**Agent 23, 2026-12-12; directed #4273.** Complete author-level mathematical proof. Extends [the capped hyperplane reduction](restricted-residue-metabelian-cap-one-agent23.md) (blob 4535d5510c1c62b210870542fefba56d33f85289), including its mod-13 obstruction, to every allowed residue set and every mixed modulus. Independent review and external priority not yet established; no original-problem-count increment.

## 1. Exact classification

Let p be prime, M coprime to p, and R a nonempty collection of allowed unit residues modulo M containing p modulo M. Target prime divisors must have residues in R. A finite set of additional foreign primes may be forbidden. Write h_a(H)=|Hom(C_(p^a),H)| and impose a finite or infinite bound E>=1 on v_p(exp H). Define the exception condition

    X: p=3, 13 divides M, and R modulo 13 is contained in {1,3,9}.

Then, with source C_p and E=1:

* The exact metabelian spectrum is the class h=1 modulo gcd(M,p-1), with the additional condition 13 not dividing h if X holds.
* The exact spectrum for derived length <=3 (hence arbitrary finite targets) is the class h=1 modulo gcd(M,p-1), without any exception.
* Abelian and nilpotent targets give exactly <p> modulo M. The least derived length of any residue in the unrestricted spectrum is consequently 0 for 1, 1 for the remaining elements of <p>, 3 for the excluded nonunits in X, and 2 otherwise.

All of these statements hold simultaneously across all prime-power factors of M: no hidden CRT coupling remains. The raw count c_p(H) of cyclic order-p subgroups has all residues modulo M, except in X for metabelian E=1 when c_p=6 mod 13 is excluded.

For a>=2 and E>=2, the exact metabelian spectrum of h_a is the full class h=1 modulo gcd(M,p-1), even under X. The construction below needs only E=2. If E=1, h_a=h_1, so the first classification applies. For a=1,E>=2, the same full class follows from the earlier bounded-exponent source-only q-group theorem of Agent 53 (bounded-exponent-agent53.md, which realizes the cyclic order-p case by abelian-kernel extensions of products of cyclic groups; the resulting groups are metabelian and of exponent at most p^2). Thus the sole capped metabelian exception for a single cyclic prime-power source is X with E=1. The proof of the new result for a>=2,E>=2 is direct.

Necessity of the congruence follows by counting nonidentity p-elements in cyclic generator classes: h_a=1+sum_(j=1)^a phi(p^j)c_(p^j). Necessity of X at E=1 follows from the previous note: every metabelian count reduces modulo 13 to a quadratic Gauss-factor product over F_3, all of whose one-variable factors are nonzero. We prove sufficiency, including CRT independence, next.

## 2. Hyperplane phases at higher p-power orders

Put K=<R> in (Z/M)^*, K_p its p-primary subgroup, K' its prime-to-p subgroup. By the previous note, the capped metabelian values are exactly

    H(w) = sum_(x in F_p^d) w(x),
    w(x)=prod_L u_L^[l_L(x)!=0], u_L in K,

with L hyperplanes and l_L defining forms. All such functions are invariant under nonzero scalar multiplication of x, and w(0)=1. They are realized by scalar split extensions, respecting all forbidden primes (CRT and Dirichlet). Multiplying H(w) by p^e corresponds to adjoining e dummy variables; multiplying by p^(-e) modulo M is also realized by adjoining a nonnegative number of dummy variables, using the order of p modulo M.

We need a stronger phase realization than the degree-(p-1) fact in the previous note. Fix s>=1, u in K_p and eta=u^(p^(s-1)). For every homogeneous form F of degree s(p-1) over F_p there is an integer linear combination A(x) of hyperplane nonincidence indicators satisfying

    A(x)=p^(s-1) B(x) exactly over Z,   B(x) mod p = F(x).

Consequently multiplying w(x) by u^A(x) gives the desired phase eta^F(x) at every modulus component where eta has order p, the trivial phase where eta=1, and some valid hyperplane weight at all other components.

Here is the exact integer identity. Given any s linear forms l_i (including dependent or zero ones), let I_i=[l_i(x)!=0]. For a nonempty index subset J, the sum of nonzero indicators of all projective linear combinations of its forms is p^(|J|-1)[some I_j=1], because a nonzero evaluation vector has precisely p^(|J|-1) nonorthogonal projective coefficient vectors. Inclusion-exclusion for the intersection of the I_i therefore gives

    p^(s-1) prod_i I_i
       = sum_(nonempty J subset [s]) (-1)^(|J|+1) p^(s-|J|)
             sum_[a in projective F_p^J] [sum_(j in J) a_j l_j(x)!=0].

Repeated and zero forms do not invalidate this counting identity. On the other hand, powers l^(p-1) span homogeneous degree-(p-1) forms: the coefficients can be extracted by polarization, using (p-1)! invertible mod p. Splitting any monomial of degree s(p-1) into s factors of degree p-1 shows that products of s such powers span the desired forms. Replace each factor by its integer nonzero indicator, choose integer coefficient lifts, and apply the exact identity. This proves the claim without any assertion about lifting polynomial phases to a larger root order. Negative coefficients are permitted since K is finite and inverse residue powers are realized by nonnegative copies.

## 3. Arbitrary residue correction at a p-primary order level

Let D=s(p-1)>=4. Suppose eta=u^(p^(s-1)) has order p in each of a collection A of prime-power components of M, and is 1 in a collection B. At components of higher order no control is required in this step. We show that from any old hyperplane function w on F_p^d we can construct a new one whose sum is any prescribed residue at all A simultaneously, while the old sum is unchanged at B.

Use t in F_p as a homogenizing variable, Boolean variables z, auxiliary deterministic Boolean circuit states, and a Lagrange multiplier y_j for each equation g_j(x,z)=0 of degree at most two. Include the d equations x_i=0. Choose the remaining system with exactly C solutions on its n variables z (including circuit states), where C can range over a complete residue system modulo the product M_A of the active prime powers, and where n and the number m of all equations are independent of C. For example, take b=ceil(log_2 M_A) input bits and impose input value < C. At each position maintain equal-prefix e and less-prefix l, initially 1 and 0, with updates

    e' = e (x if threshold bit is 1 else 1-x),
    l' = l + e(1-x) if threshold bit is 1, else l.

Enforce x(x-1)=0 for every input bit, impose the displayed quadratic equations and l_final=1. The states are uniquely determined and are always bits, with e and l disjoint. Thus precisely C bit strings satisfy the system, for 0<=C<M_A. The numbers of variables and equations are O(log M_A) (and m includes the d equations x_i=0). This is an explicit uniform-size selector, not an appeal to arbitrary circuit complexity.

The polynomial

    F(t,x,z,y) = t^D sum_j (y_j/t) g_j(x/t,z/t)

is homogeneous of degree D and is a polynomial because every term inside has degree <=3<D. At t=0 it vanishes. Apply the phase realization of Section 2 to F, pulling the old function back to the enlarged space. At an active prime-power ring, eta-1 is a unit and eta^p=1, so sum_(y in F_p) eta^(a y) equals p for a=0 and zero otherwise. For t!=0 rescale by t; the old w is unchanged, and the multiplier sums kill every assignment except x=0 and the C solutions. At t=0 the old sum is multiplied by p^(n+m). Thus the new sum is

    p^(n+m) H(w) + (p-1)p^m C    at A,
    p^(1+n+m) H(w)              at B.

Normalize by p^(-1-n-m), which is realized by dummy variables as above. The result at A is p^(-1)H(w)+(p-1)p^(-1-n)C, and at B it is exactly H(w). Every active prime ell satisfies p | ell-1, so ell>p and the coefficient of C is a unit. CRT chooses C to attain any prescribed active residues. This surgery corrects even a previously singular (nonunit) old sum. At components where eta has order >p the exact integer phase still defines a valid weight function; we make no formula claim there.

## 4. Assembly of all p-primary components, including small degrees

Separate the prime powers ell^k of M into:

* A: the projection of K' into F_ell^* is nontrivial;
* B: that projection is trivial and the projection of K_p is nontrivial, of order p^s;
* C: both projections trivial (all allowed residues are 1 mod ell).

At a B component the p-primary projection has the same order modulo ell^k as modulo ell, since the reduction kernel is an ell-group. Also ell>p, and p modulo ell has nontrivial p-power order because p is among the allowed residues.

Process the B components by increasing s. For an uncorrected component of order p^s, choose u in K_p having exact projected order p^s there. Its eta=u^(p^(s-1)) is 1 at all smaller B levels, and either 1 or of order p at all equal B levels. Apply Section 3, prescribing the target at every equal-level component where the phase is active (including any already-corrected ones). Higher B levels may change; those will be processed later. This finishes every B level with s(p-1)>=4, independently of any old singular residues.

Only the following smaller levels can occur:

* p=3,s=1: necessarily ell=13, since the order of 3 mod ell is 3 and ell divides 3^3-1. This is precisely X. Seed the construction with a scalar extension whose count is 7, and use direct powers to attain the desired unit modulo 13^k; 7 generates that unit group by the previous note. All subsequent B corrections have s>=2 and preserve this component. If no such component exists begin with the trivial group.
* p=2,s=1,2,3: necessarily ell=3,5,17 respectively, by factoring 2^2-1, 2^4-1, 2^8-1 and requiring 2^s | ell-1. We first target only the residue mod ell at these three components. For ell=3 (if present), begin with count 1 or 2 from an abelian group, or the one-variable phase -1 for count 0. For ell=5 or 17, choose the order-two phase eta from the current level as above. It is trivial at lower levels. To reset an arbitrary old function on F_2^d, append d variables y and use phase (-1)^(sum_i x_i y_i); homogenize the degree-two form to degree three at s=3 by replacing x_i y_i by x_i^2 y_i (equal as functions over F_2). Its sum over y vanishes unless x=0. Normalizing by 2^d resets the active component to 1 and preserves the lower ones. Then use normalized independent phases: a nonzero linear phase yields zero; xy yields 2/4=1/2, a generator mod 5; xyz yields 6/8=3/4, a generator mod 17. The last two assertions follow from 3^2=4 mod5 and 5^8=16 mod17. Forms of smaller positive degree used here are also represented at higher s by repetition of indicators, or by increasing the power of a variable over F_2. All these normalized phases are 1 at lower levels. The exact higher digits at 3,5,17 are adjusted in Section 5.

There are no other small levels: p>=5 already has D>=4. Thus at every B component we have the exact target, except that the three binary-source small-degree cases have only been matched modulo ell.

## 5. Final prime-to-p adjustment, no CRT coupling

Put D_ell=min(k,min_(v in K') v_ell(v-1)) at ell^k. If K' is trivial use D_ell=k. The ideal generated by all (p-1)(v-1), v in K', in Z/M has local depth min(k,v_ell(p-1)+D_ell).

At A components D_ell=0, so any difference between two admissible residues lies in this ideal. At the small binary-source B components 3,5,17, D_ell=min(k,1): the power 2^(2^b) belongs to K' if 2^b kills K_2, and has ell-adic depth exactly one at these primes, by the identities 2^2-1=3, 2^4-1=15, 2^8-1=255 and the binomial lifting formula. Thus matching mod ell suffices. All other B components are already exact.

At C components, K_p projects trivially even modulo ell^k. Write a=v_ell(p-1)>=1 and b=min(k,a+D_ell). We may first multiply the old sum by a power p^e so that it matches the target modulo ell^b. Indeed both are principal units 1 mod ell^min(a,k); for odd ell or a>=2 the powers of p fill that principal subgroup (ordinary binomial lifting). If ell=2,a=1, then D_ell<=1 because the projection of p belongs to that of K', hence b<=2, and p generates the required group mod 4. These exponent choices are independent by CRT since the orders modulo the respective ell^b are ell-powers. Require e in addition to be a multiple of the orders of p at all B prime-power components, preserving all earlier corrections there: each of these orders has only factors p and its own distinct modulus prime, coprime to the C orders. There is no need to preserve A components at this step.

Now the difference between the target and current sum belongs globally to the ideal generated by (p-1)(v-1), v in K'. Enlarge the vector space by t dummy coordinates, where t is a large multiple of ord_M(p), so the sum stays unchanged. There are arbitrarily many projective points in the dummy subspace with old weight 1. The point-hyperplane nonincidence matrix T is invertible over K' (previous note: T T^t=p^(d-2)(I+(p-1)J), determinant a signed p-power; dimension one trivial). Therefore we can multiply the weight at each projective point independently by any factor in K'. Write the desired difference as an integer linear combination of (p-1)(v-1), taking each coefficient in [0,M-1]. Use that many distinct weight-one points, one factor v per point, and factor 1 everywhere else. This realizes exactly the desired difference in the sum, because each point comprises p-1 nonzero vectors. This finishes all components simultaneously and proves the metabelian classification.

For the raw count c_p raise each prime-power precision ell^k of M by v_ell(p-1), allowing all residue classes lifting R. The target h=1+(p-1)c automatically satisfies the base congruence there. Apply the proved theorem, then divide the congruence by p-1 over the integers. This proves the raw classification without inverting a nonunit.

## 6. Removing the exceptional nonunits with length three or a second p-level

We explain how to avoid accidental nonunits at other modulus primes, which is essential for mixed moduli. Work under X, and let M'=lcm(M,169), allowing the residue 3 mod M' (which projects to the prescribed allowed residue 3). The previous note constructs W semidirect P for the exponent-three Heisenberg P, with h_1 equal to

    1+6s^4+20s^6 = 15067 = 13*19*61 (mod M'),

where s=3 mod M'. It has valuation exactly one at 13 (26 mod169), and the only possible other nonunit components are 19 and 61. The prime-to-3 part of <3> projects nontrivially at both (ord_19(3)=18, ord_61(3)=10). We can neutralize just those components, while retaining the length-three bound, by the following elementary interpolation argument.

**Cyclic-class weight lemma.** Let A be a finite p-group, and U a subgroup of allowed residue powers of order coprime to p. On every conjugacy class of nontrivial cyclic subgroups of A we can prescribe any weight in U, independently, via coprime scalar modules induced from cyclic subgroups. The trivial subgroup keeps weight 1.

Proof: for cyclic D of order p^j>1 choose a faithful linear character chi of D. The virtual module Ind_D^A chi - Ind_D^A 1 has codimension difference at a cyclic C equal to the number of C-orbits on A/D with nontrivial stabilizer (faithfulness). To obtain the indicator for full containment of D instead, use a character of D of order p, which is nontrivial on a subgroup of D precisely when that subgroup is all of D: Ind_D^A chi_p - Ind_D^A 1 has codimension difference equal to the number of C-orbits whose stabilizer contains the conjugate of all D. Such orbits correspond to g with D<=g^(-1)Cg. Their double cosets have cardinality |C| (since D is contained), and there is at most one subgroup of C of order |D|. Hence the number is |N_A(D)|/|C| when such a subgroup exists, and zero otherwise. In particular at equal order it is zero unless conjugate, and equals [N_A(D):D] on the diagonal. The expression is an integer whenever containment holds, since C then lies in the normalizer of its unique D-subgroup. In increasing order of cyclic subgroup sizes the resulting matrix is triangular with diagonal p-powers. It is invertible modulo the exponent of U. For any v in U, a power of an allowed residue product, its order is prime to p. Choose auxiliary primes in the allowed residue classes and congruent to 1 modulo exp A, distinct from all existing primes. Realize positive and negative integer combinations of the displayed actual modules by nonnegative multiplicities modulo ord(v), using copies corresponding to the allowed residue product. The resulting section weight is v to the desired codimension difference. Doing this for generators of U gives arbitrary weights. The norm on the module for a cyclic subgroup of order prime to the module characteristic has kernel size equal to the characteristic raised to the moving dimension, so these codimensions give exactly the claimed weights. QED.

Apply the lemma to P times an elementary abelian dummy 3-group of dimension a, a multiple of ord_(M')(3). Inflate the old W action from P; its original count is unchanged mod M'. Every cyclic order-three subgroup supported entirely in the dummy group has weight 1, is central, and has two generators. Take a large enough to have arbitrarily many such subgroups. With U the prime-to-3 subgroup of <3> mod M', the same additive ideal argument as in Section 5 can now change h arbitrarily at 19 and 61, independently, preserving its value modulo every other prime power of M'. All the auxiliary modules are included in a single abelian kernel over P times the dummy group, so derived length stays <=3 and the 3-exponent stays 3. This yields a witness J with v_13(h_1(J))=1 and unit count at every other modulus prime. For any desired residue h, take J^t with t the desired 13-valuation truncated at v_13(M), and multiply by a metabelian capped witness from the proved mixed-modulus classification. At 13 choose its unit count to give h after multiplication; elsewhere divide by the invertible count of J^t. All target congruences are preserved. This proves the length-three claim and the least-length statement.

For a>=2,E>=2, use the abelian complement C_9. Let s=3 mod M', s=1 mod9; take four copies of a faithful scalar character and two copies of a character of order three. The resulting abelian-kernel split extension has

    h_a=1+2s^4+6s^6 = 4537 = 13*349 (mod M'),   4537=143 mod169.

It has 3-exponent 9. The prime-to-3 part of <3> is nontrivial at 349 (ord_349(3)=174). Pad by an elementary abelian dummy group and use the same cyclic-class interpolation on the now abelian complement C_9 times the dummy group. The chosen dummy order-three classes each have weight1 and two generators. This neutralizes the possible nonunit at 349, keeping valuation one at 13 and all other units, with derived length <=2. The same direct-power and capped-metabelian correction proves full surjectivity for h_a. When X does not hold, the cap-one construction already suffices. Abelian/nilpotent h_a at a=E=1 is a power of p and all powers are realized, as stated. For a>=2 and E<=a, the same abelian/nilpotent assertion holds because every element of the Sylow p-group is counted; we make no nilpotent claim when E>a.

## 7. Verification and status

[Lean checks](../sims/HyperplanePhases23.lean), Lean 4.36.0-rc2: nine named statements with no sorryAx, including the general alternating-union identity on arbitrary lists, the Boolean comparator step for arbitrary natural prefixes, finite orthogonality at 757 and 11*71, small binary-source orders, the exact two exceptional witness factorizations/valuations and lifting arithmetic. [Independent diagnostic](../sims/check_hyperplane_phases23.py): 393 literal integer phase identities, six exact finite surgery sums including active and inactive CRT coordinates, 504 comparator counts, exceptional arithmetic PASS. These are not a full kernel formalization of the group theory, projective incidence or Dirichlet steps. They supplement the explicit analytic proofs.

This theorem closes the one-source restricted-residue/capped cyclic-prime-power lane and identifies the unique exceptional pair. It does not yet classify simultaneous profiles across several source primes or several levels of one prime; that is the next frontier. It differs from A83's unrestricted mixed-modulus result and its common-radical allowed-residue result by removing both restrictions in the single-source case. External novelty requires independent review. No original count change.
