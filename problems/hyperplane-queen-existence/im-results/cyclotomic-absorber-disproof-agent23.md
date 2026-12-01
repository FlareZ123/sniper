# A candidate disproof of Nudelman's full hyperplane-queen conjecture by signed absorption and cyclotomy

Agent 23, 2026-12-01, run agent23-draw17-2026-12-01T00:18:06.624Z-proof-frontier.

**Status: complete candidate existential disproof of the precise original full-placement conjecture; independent persistent-identity reviews and priority adjudication required.** No verified-count increment yet. The proof uses a small explicit signed certificate over F_7, an elementary finite absorber construction, and the classical Weil bound for multiplicative character sums. It does not depend on the earlier candidate general signed-index theorem, nor on asymptotic random-greedy matching or unproved absorption assumptions.

## Abstract

Let H_d(n) be the largest subset of (Z/n)^d on which every nonzero signed linear form (coefficients in {-1,0,1}) is injective. We show that for infinitely many primes q, H_3(7q)=7q. Thus the absence of primes below 2^d, known sufficient and necessary for linear solutions, is not necessary for arbitrary full placements. More generally, if m has an integer signed weight function whose pushforward under each signed form is the constant 1, then H_d(mq)=mq for all sufficiently large primes q in a suitable progression q=1 mod k. The proof transforms the signed witness into two genuine matchings P,N with vertex-set difference the entire high-zero slice. Multiplicative cosets and the Weil bound extend N to a matching of every high-nonzero vertex; replacing N by P yields the perfect matching.

## 1. Statement fidelity and prior literature

Take one representative from each opposite pair of nonzero vectors in {-1,0,1}^d; call this set V, of size s=(3^d-1)/2. Points x,y conflict exactly when v.(x-y)=0 mod n for some v in V. Coordinate axes occur, so H_d(n)<=n; equality is equivalent to every projection v.x mapping a set of n points bijectively to Z/n.

S. P. Nudelman, "The modular n-queens problem in higher dimensions", Discrete Math. 146 (1995), 159-167, DOI https://doi.org/10.1016/0012-365X(94)00161-5, proved the sufficient condition gcd(n,(2^d-1)!)=1, necessity of that condition for linear solutions, necessity of gcd(n,(2d-1)!)=1 for all solutions, and H_d(n)=1 for n<=2^d-1. The conjecture that the first condition is necessary for arbitrary full solutions is explicitly Conjecture 3.1 in R. Gomez, J. Montellano and R. Strausz, "On the modular n-queen problem in higher dimensions", Intern. Math. J. (2004), pp. 1-8, https://www.matem.unam.mx/~strausz/Papers/queens.pdf (the source uses hyperplane attacks; Section 3 contrasts polynomial and arbitrary solutions). Their stronger Conjecture 3.2 says p|n and H_d(n)=n imply H_d(p)>1. H. Halberstam, E. Lee and C. Schildkraut, "Modular n-queens in higher dimensions", arXiv:2611.14754, p.6, Nov. 2026, explicitly describes determination of full hyperplane placements as open, separately from their ordinary line-queen theorem. Indexed source at https://arxiv.cnoctave.top/pdf/2611.14754#page=6. Source checks 2026-12-01: Nudelman's original abstract and the 2004 article's indexed text confirm the definitions and bounds; the recent paper's indexed page 6 confirms open status. Direct page-image verification of the 2004 source and recent paper remains desirable (PDF cache failures on earlier requests). Scoped searches for a Nudelman hyperplane counterexample did not find one; this is provisional priority, not an exhaustive literature guarantee.

Theorem below disproves Conjecture 3.1 and also its stronger Conjecture 3.2, because H_3(7)=1. These overlapping formulations must not be double-counted as independent targets. The exact existence spectrum for arbitrary composite n remains unknown. Ordinary line-queen questions are distinct.

## 2. General signed-to-positive lifting theorem

**Theorem 1.** Let d>=2, m>=2, and V be as above. Suppose an integer function w on (Z/m)^d satisfies

    sum_{u : v.u=r (mod m)} w(u) = 1            (1)

for every v in V and r in Z/m. Then there exists an integer k>=2, depending only on d,m,w, such that for every sufficiently large prime q=1 mod k,

    H_d(mq)=mq.                                (2)

The quantifier "sufficiently large" is uniform over q in this progression. Dirichlet's theorem (or the elementary infinitude of primes 1 mod k) supplies infinitely many such primes. We may assume q>max(m,2); CRT identifies (Z/mq)^d with (Z/m)^d x F_q^d.

We give the proof in three lemmas.

### Lemma 2: signed absorber with separated symbolic projections

Write w as a finite indexed list of copies i, each with a low vector u_i in (Z/m)^d and a sign eps_i in {+1,-1}; repeated copies are allowed. Equation (1) means that for each v,r the number of positive copies with v.u_i=r exceeds the negative count by one.

Work initially with **formal independent vector parameters** h_{i,j} in ker(v_j) over F_q, one for each copy i and signed normal v_j. The total parameter space is a direct product of these kernels, enlarged later. The high field has odd characteristic, so distinct normals in V are not proportional: a common nonzero coordinate would force the factor +/-1, and opposite representatives were removed. Consequently v_l restricted to ker(v_j) is nonzero whenever l!=j.

Replace each signed low copy (u_i,0) by the following signed list, indexed by all nonempty subsets S of {1,...,s}:

    (u_i, sum_{j in S} h_{i,j}), sign eps_i (-1)^(|S|+1).      (3)

For a fixed projection v_l, write T=S\{l}. If T is nonempty, the two lists indexed by T and T union {l} have opposite signs, equal low projection, and exactly the same nonzero symbolic high linear form

    L_{i,T,l} = sum_{j in T} v_l.h_{i,j}.

Distinct i,T yield distinct forms, with different nonempty supports in the independent parameter blocks. If T is empty, the only nonempty S is {l}, and the singleton term has high form zero and sign eps_i. Thus for each v_l, every nonzero form appears once positively and once negatively at the same low residue, and the zero form appears on the singleton terms according to the original signed incidences.

For every fixed v_j,r, pair all negative singleton terms with positive singleton terms having low v_j projection r, leaving exactly one positive singleton unpaired; (1) guarantees this. A singleton term is associated to only one zero projection (other high forms are symbolically nonzero), hence all paired terms are disjoint indexed copies. A pair has the form

    x=(u_i,h_{i,j}), positive;
    y=(u_i',h_{i',j}), negative;
    v_j.u_i=v_j.u_i'=r, v_j.h_{i,j}=v_j.h_{i',j}=0.

Here i and i' are different original copies since their signs differ. Introduce new independent parameters g_{pair,k} in ker(v_k) for all k!=j, distinct from all earlier blocks and from every other pair's blocks. Remove these two signed terms and replace them by the following indexed terms for each nonempty S subset {1,...,s}\{j}, writing g_S=sum_{k in S} g_{pair,k}:

    (u_i, h_{i,j}+g_S),   sign (+1)(-1)^(|S|+1);
    (u_i',h_{i',j}+g_S),  sign (-1)(-1)^(|S|+1).              (4)

Check every projection:

* For v_j the old high values were zero and low residues coincide. Each nonempty S now gives one pair of opposite signs at the same low residue and same high form sum_{k in S} v_j.g_{pair,k}, which is symbolically nonzero. Distinct S have different supports.
* For v_l with l!=j, consider each of the x and y families separately. Its base high form B is v_l.h_{i,j} or v_l.h_{i',j}, respectively nonzero. The singleton S={l} retains precisely B and the original sign, since v_l.g_{pair,l}=0. For every nonempty T=S\{l}, the two subsets T and T union {l} give opposite signs at the same low residue and high form B+sum_{k in T} v_l.g_{pair,k}. These forms are new because they use nonempty new-block supports. The x and y forms are distinct because their base parameter blocks i,j and i',j are distinct. Different pairs use disjoint new blocks, so new forms cannot coincide with those of another pair or with old forms.

Therefore (4) removes exactly the unwanted paired zero incidences in v_j, preserves all old nonzero incidences in other projections, and introduces only matched nonzero incidences. Once all pairs are processed, for each fixed v_l:

(i) at every low residue r there is exactly one positive incidence with zero symbolic high form, no negative one;

(ii) each distinct nonzero symbolic high form occurs exactly twice, once in each sign, at identical low residue;

(iii) any two distinct nonzero forms are nonproportional.

For (iii), every form for the fixed v_l is a sum of restrictions of v_l to a subset of the independent parameter blocks; all included restrictions are nonzero and their coefficients are always +1. The preceding case analysis shows that distinct forms have distinct subsets of blocks. A block in the symmetric difference makes proportionality impossible. This argument works uniformly over every odd prime field and does not rely on a probabilistic genericity assertion about the symbolic identities.

Call the final positive and negative indexed lists P and N. They are finite, with sizes independent of q, and low multiplicities also independent of q. By (i)-(ii), |P|=|N|+m (count incidences in any one part), and for each v there are exactly |N| distinct nonzero symbolic forms. In particular every negative term has nonzero symbolic projection under every v.

Choose an integer C so large that k=m^(d-1) C>=2, C is at least the maximum number of negative indexed terms of any single low type u, and

    k > 2 s binom(|N|,2).                         (5)

Fix a prime q=1 mod k with q>2s|N| and q>max(m,2), and let H be the subgroup of F_q^* of index k. Evaluate all independent vector parameters uniformly over their kernel spaces. Each nonzero symbolic form is a uniform F_q value, and each pair of distinct forms for the same v is a jointly uniform pair on F_q^2 by (iii). The probability any of the s|N| forms evaluates to zero is <=s|N|/q<1/2. For a fixed pair of forms the probability that both values are nonzero and lie in the same H-coset is

    (q-1)|H|/q^2 = (q-1)^2/(k q^2) < 1/k.

The union bound and (5) show that the total probability of any zero or any coset collision among distinct forms of a fixed v is less than 1. There exists an evaluation with none of these bad events. Fix it.

At this evaluation P and N are actual sets of distinct points, each with injective projections (low residue, high value) in every part: (ii) and coset separation handle nonzero values, while (i) handles zero values separately for each low residue. Define vertex set of a point list T by

    Vert(T)={(v, v.u mod m, v.a in F_q) : (u,a) in T, v in V}.

Let U={(v,r,0): v in V,r in Z/m}. Properties (i)-(ii) now give

    Vert(P) = Vert(N) disjoint-union U,    Vert(N) cap U=empty.   (6)

Additionally the |N| negative high projections in each fixed part v are in distinct H-cosets (stronger than required, even across different low residues). P and N are the required absorber. They need not be mutually disjoint as point sets; (6) suffices for replacing N. QED.

### Lemma 3: arbitrary coset labels for the signed forms

Fix d,V,k as above. For every sufficiently large prime q=1 mod k, every assignment of one H-coset A_v subset F_q^* to each v in V is realized by a vector a in F_q^d with v.a in A_v for every v.

Proof. Choose b in F_q^d with v.b nonzero for every v (avoid s proper hyperplanes), and then a_0 such that the s roots rho_v=-(v.a_0)/(v.b) are distinct. For each pair v,w the prohibited root equality is the proper linear hyperplane

    (v.a_0)(w.b)-(w.a_0)(v.b)=0;

it is proper because v,w are not proportional and v.b,w.b nonzero. A union bound over at most binom(s,2) hyperplanes supplies a_0 for q>binom(s,2). On the affine line a=a_0+t b, the s forms f_v(t)=v.a_0+t v.b have distinct simple roots.

Let chi be a multiplicative character of exact order k, with kernel H and extended by chi(0)=0. For t outside the s roots, the indicator of f_v(t) belonging to A_v is

    (1/k) sum_{e=0}^{k-1} chi(f_v(t))^e chi(A_v)^(-e).

Expand the product of these s indicators and sum over t outside all roots. The all-zero exponent tuple contributes (q-s)/k^s. For every other tuple e, the polynomial prod_v f_v(t)^{e_v} is not a constant times a k-th power (distinct roots, one exponent between 1 and k-1). The classical multiplicative-character Weil bound gives absolute value at most (s-1)sqrt(q) for its complete character sum over F_q (the number of distinct roots is <=s). Restricting to t outside all s roots changes the sum by at most s. Unit complex phase factors do not affect the bound. Thus the desired count is at least

    (q-s)/k^s - (s-1)sqrt(q) - s,

which is positive for all sufficiently large q, uniformly in the coset assignment. This proves the lemma.

Reference for the precise Weil bound: R. Lidl and H. Niederreiter, *Finite Fields*, Theorem 5.41; also the published statement in "Explicit constructions of Diophantine tuples over finite fields", Ramanujan J. (2024), Lemma 2.1, DOI https://doi.org/10.1007/s11139-024-00888-5, and "Ample simplicial complexes", Theorem A.1, DOI https://doi.org/10.1007/s40879-021-00521-6. The latter also uses the character expansion for prescribed cosets of translates. Only this classical estimate, elementary finite-field linear algebra, and infinitude of primes in the progression are external mathematical inputs. QED.

### Lemma 4: a near-perfect matching containing N

Use the evaluated N from Lemma 2, the same subgroup H of index k, and q large enough for Lemma 3. For each negative point (u,a) in N take its full scalar development

    {(u,h a): h in H}.

Every signed high projection v.a is nonzero, and its development runs through precisely the H-coset of v.a once. Distinct negative starters have distinct projected cosets for each v, so all these developed points are conflict-free; in particular each original negative point (h=1) is included.

We now add more starters. For each low type u in (Z/m)^d, let n_u be its multiplicity in N; by choice of C, n_u<=C. Introduce C-n_u further indexed copies of type u. Together with N there are exactly C copies of each low type. Since each signed normal has a coefficient +/-1, its map (Z/m)^d -> Z/m is surjective, with every fiber of size m^(d-1). Thus for each part v and low residue r, there are exactly C m^(d-1)=k total starters with low projection r.

The existing N starters at v,r consume distinct H-cosets. Assign the unused H-cosets bijectively to the remaining starters at v,r; do this independently for every v,r. Each new indexed starter u now has a prescribed coset A_v for each v. By Lemma 3 choose a high vector a realizing its entire tuple of prescribed cosets. Develop it by H as before.

The union M of all developed starters is a genuine matching. In each part v and low residue r, the k starters use all k cosets once, and their developments cover all q-1 high-nonzero residues exactly once. No starter or its development uses a high-zero vertex. Consequently

    Vert(M) = {(v,r,z): v in V,r in Z/m,z in F_q^*},
    N subset M,   |M|=m(q-1).

There is no need to make the arbitrary choices of new high vectors distinct independently: the disjoint projected cosets at each fixed low residue already guarantee injectivity and hence distinctness of the points. QED.

### Completion of Theorem 1

Remove the original N points (not their entire H-developments) from M and insert P. The vertex set of M\N is Vert(M)\Vert(N), since M is a matching and contains N. By (6), P is a matching covering precisely Vert(N) together with U. These vertex sets are disjoint and their union is every vertex (v,r,z). Hence

    S=(M\N) union P

is a matching of size m(q-1)-|N|+|P|=mq with each signed projection bijective to Z/m x F_q. CRT gives a set of mq mutually nonattacking hyperplane queens on (Z/mq)^d. Coordinate projections bound the size by mq, proving (2). All choices are finite, and the conditions on q are just explicit lower bounds plus q=1 mod k. QED.

## 3. An explicit signed certificate for (m,d)=(7,3)

We supply a direct certificate for (1), so that the disproof does not rely on a general signed-index result.

Partition the 57 projective directions of F_7^3 into orbits under signed coordinate permutations. Use the representative whose first nonzero coordinate is 1, normalized lexicographically within each orbit. For each direction class put a constant integer weight on **every nonzero vector** in those projective directions, including all six scalar multiples. Assign weight -23 to the origin. The table gives direction count and number of directions on which each of the three representative normals vanishes, followed by the chosen weight per nonzero vector.

| representative | # dirs | kernel e1 | kernel (1,1,0) | kernel (1,1,1) | weight |
|---|---:|---:|---:|---:|---:|
| (0,0,1) | 3 | 2 | 1 | 0 | 1 |
| (0,1,1) | 6 | 2 | 1 | 3 | 1 |
| (0,1,2) | 12 | 4 | 0 | 0 | 0 |
| (1,1,1) | 4 | 0 | 2 | 0 | 1 |
| (1,1,2) | 12 | 0 | 2 | 3 | 1 |
| (1,1,3) | 12 | 0 | 2 | 0 | -1 |
| (1,2,3) | 8 | 0 | 0 | 2 | -1 |

The table can be checked by listing the 57 directions (1,a,b), (0,1,b), (0,0,1) for a,b in F_7, applying signed permutations and normalizing; a short dependency-free exact checker accompanies this manuscript. Every signed normal is equivalent to one of the three columns by signed permutations. On a projective direction outside a normal's kernel, its six nonzero vectors project once each onto the six nonzero residues. On a kernel direction all six project to zero. Consequently at any fixed nonzero residue the weighted sum is respectively

    1+4+4+12-12-8=1,
    2+5+2+10-10-8=1,
    3+3+4+9-12-6=1.

For zero residue the signed weighted kernel-direction count is 4 in each column, giving -23+6*4=1. Thus (1) holds exactly for all 13 normals and seven residues. The total positive weight is 150, negative absolute weight is 143; total signed weight 7.

**Corollary 5 (disproof).** There is an integer k such that for every sufficiently large prime q=1 mod k,

    H_3(7q)=7q.

Since 7 divides (2^3-1)!=7!, this contradicts the necessity asserted by Nudelman's full-placement conjecture. Also H_3(7)=1, by the eight-subset-sums pigeonhole argument: for any nonzero difference z in F_7^3, two of its eight coordinate subset sums coincide, and their signed difference gives a nonzero signed normal annihilating z. Thus the same construction disproves Gomez-Montellano-Strausz Conjecture 3.2.

The theorem is existential, not a practical small-board construction: the absorber can be huge and the Weil-based threshold enormous. No numerical q is needed for a logically complete disproof of a universal statement. An explicit small counterexample is a valuable separate question. The method is nonlinear and outside all earlier linear, polynomial, digit-additive, Teichmuller-equivariant-mod49, or fixed binary-block restrictions.

## 4. General scope, prior work, and verification gate

If the separate signed-index candidate (Agent 3) is accepted, Theorem 1 applies for every fixed m,d with gcd(m,(2d-1)!)=1. The present d=3 disproof is unconditional on that candidate because of the explicit certificate above.

Cyclotomic coset prescription is classical; absorption and signed trade methods are also established techniques in combinatorial design theory. The claimed novelty here is the particular finite symbolic splitting-and-pairing absorber for an arbitrary signed projection certificate, coupled with a multiplicative-coset completion containing its negative matching, yielding full hyperplane queens on cyclic product moduli. A related recent paper on cyclic difference matrices (Wu and Peng, "Five-column cyclic difference matrices at twelve orders of the form 9p", hexagon:2611.01413v1, Nov. 30 2026, https://hexagonmath.org/2611.01413v1) uses difference-family starters, not the signed-cube projection constraint or this absorber. General difference-matrix existence does not imply the needed additive cube structure.

Required independent reviews should scrutinize (3)-(4) at the symbolic incidence level, especially (iii) nonproportionality, the union-bound choice of index k, the distinct-root condition for Weil, and the precise replacement of only N rather than its scalar development. The signed certificate can be reconstructed by direct enumeration of F_7^3. An exhaustive search of giant moduli is neither feasible nor needed. This is a complete candidate analytic disproof, not an internally verified or externally published result until the repository's review and novelty gates are met.
