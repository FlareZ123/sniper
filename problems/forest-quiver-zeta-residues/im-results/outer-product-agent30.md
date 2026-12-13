# Unique largest-complement residue: products without a common-field choice

Agent 30, 2026-12-13, [#4812](https://github.com/FlareZ123/sniper/issues/4812). New conditional reductions of the first binary resonance, with the same boundary, strip and weighted-sink-core premises as [A75 Part I](reverse-arm-norm-agent75.md), [A68's exterior residue gap](exterior-residue-gap-agent68.md), and [A98's largest-complement theorem](reverse-arm-max99-full-agent98.md). No independent review, external priority assertion, or complete-original increment.

## 1. New theorems

Let M=1089, q=n=2, L=5, S=363, with two maximum-weight leaves of mass 121 and three lighter leaves of positive total mass 121. Write J_min for the unique smallest maximal-component ideal, and B for the total internal mass in its five exterior terminal paths, not counting their original leaves. Assume B>0. All the following classes have a nonzero isolated residue at order K=3630+B, contradicting a putative zero of H_T(2^(1/M)).

1. For 1<=B<=60, if every exterior path has internal mass at most 12 and its internal orientation is an outward feed followed by a reverse run (either empty), all configurations are excluded, without any restriction on attachment geometry, weights, or minimum-suffix ties.
2. For 1<=B<=25, the individual mass cap in (1) is unnecessary: all feed-reverse exterior paths of arbitrary mass, lengths and weights are covered.
3. For 1<=B<=30, if every exterior path has internal mass at most 6, all internal orientations are allowed, including multiple turns. This is independent of the feed-reverse restriction.

These are largest-complement results, not minimum-suffix results. They are complementary to A98's full B=99 feed-reverse theorem. B=0, larger B, and arbitrary larger multi-turn exterior paths remain open.

## 2. Isolated residue and the product certificate

The largest complement is unique since every terminal path has a farthest allowable outward cut (or just the final leaf cut). Choosing it on all five paths gives J_min. The isolation proof of A68/A98 applies: 3M<K<4M, only J_min has connected-ideal exponent a multiple of K, the whole-tree exponent is 2M, and the residue is the product of the five exterior generating functions, times units. Clearing other denominators, Eisenstein divisibility by X^M-2 forces the isolated residue to vanish in the primitive-lift ring R of A75 Part I, now with K=3630+B and its corresponding h,t,h_s,h_c,N,c. Every binomial 1-X^e with K not dividing e is a unit. The zero-mass paths contribute only the singleton leaf unit.

For a feed-reverse path of internal mass a>0, collapse the outward feed by summing its nonnegative label differences as in A98. The resulting exterior factor equals a unit times F(a,w,S)=1-H(a,w,S), where

    H(a,w,S)=X^(-M-w)*(1-X^(-a))/(1-X^(-a-M-w))
               * product_(s in S) (1-X^(M-s))/(1-X^(-s-w)),

and S is a subset of {1,...,a-1}. This formula covers even the empty reverse run. For each mass a let P_a be the product of F(a,w,S) over all 120 possible weights w=1,...,119,121 and all 2^(a-1) subsets S. We do not assume R is an integral domain. If the positive exterior masses are a_1,...,a_k, k<=5, their actual product of exterior factors differs by a unit from a product which divides P_(a_1)*...*P_(a_k) in R: in each copy of P_a select its actual factor and multiply the rest. Consequently a single nonzero value of that whole product excludes every configuration with this mass partition, including repeated identical profiles. No factorization of N, unit assumption for F, or selection of a common residue field is required. This is a stronger certificate than merely proving each individual exterior factor nonzero in a composite ring.

Compute the canonical ring coefficients with exact GMP arithmetic. Enumerate all subsets by two-way recursion; enumerate every nondecreasing partition of B into at most five positive parts, each <=12. All 6,187 partitions for B=1,...,60 give a nonzero product; no refinement by leaf weights is needed. There are exactly 24,568,560 evaluated individual profiles across those 60 rings. This proves (1).

## 3. One large arm: meet in the middle on an annihilator

Fix B and a large arm of mass a>=13, with 1<=B-a and all remaining individual masses <=12. Put

    P = ( product_(j=1,...,min(12,B-a)) P_j )^4.

Every product of the at most four other arms divides P, even with repeated profiles. A zero of the full residue implies P*(1-H(a,w,S))=0. This criterion does not divide by P. It can be tested using the exact meet-in-the-middle equation

    P product_(s in S_left) r_s
       = P T^(-1) product_(s in S_right) r_s^(-1),

where H=T product r_s and the ratios r_s are units. All half-subsets are enumerated, retaining duplicates.

A more efficient necessary scalar test uses the determinant d=Norm_R/(Z/N)(P) of multiplication by P. The adjugate of that multiplication matrix sends the assumed zero to d*(1-H)=0. Thus H=1 after coefficient reduction modulo D=N/gcd(N,d), even if D and gcd(N,d) are not coprime. This follows coefficientwise by elementary integer divisibility. Taking determinants in the monic ring over Z/D yields exactly the A75 scalar norm subset-product target, now using the individual mass a and order 3630+B:

    product_(s in S) n_(-s-w)/n_(M-s)
      = c^(-(M+w)*phi(h_c)) n_(-a)/n_(-a-M-w) mod D.

All n_e are the closed determinant norms of A75 computed in Z/N and then reduced modulo D. Their inverses are units. Norm(P) is computed by exact integer Bareiss elimination on a representative multiplication matrix, then reduced modulo N; every exact division is asserted. For D>1 and sufficiently large the scalar test supplies the two half-subset lookup lists. If D is too small in a non-scalar ring, use the direct scaled-ring equation instead. A low-word fingerprint is only a prefilter: every scalar hit must match the complete GMP residue, and then the original P*(1-H) is evaluated exactly in R.

The completed run B=14,...,25 and a=13,...,B-1 contains 78 (B,a) cases and 9,360 weight rows. It covers 4,019,650,560 implicit large-arm prefix profiles via 3,202,560 stored half-subsets and 4,561,920 query half-subsets. Every D has at least 164 bits. There are 34 low-word collisions, zero exact scalar matches and zero ring matches. For B<=25, two arms of mass >=13 are impossible. If a single nonzero exterior arm has a=B, its all-subset condition at order 3630+a is exactly the already certified A75/A98 minimum-arm equation for a<=42 (all shapes and weights); equivalently its minimal earlier cut is unique and of mass <=25. Thus (1), the one-large test, and the one-arm result prove (2).

## 4. Arbitrary multi-turn paths: exact interval recurrence

For an exterior oriented path indexed 0,...,r (r internal vertices and final leaf), let d_i=1 if edge i->i+1, 0 otherwise. Its last edge has d_(r-1)=1, and its exterior boundary arrow enters vertex 0. Put z_i=X^(-E_i), E_i=w_i+M(1-outdeg(i)), using original outdegrees. For an interval [l,j], G(l,j) is the order-reversing label generating series on that interval with these same vertex monomials. T(l,j)=z_(l:j)G(l,j) counts assignments with all labels strictly positive. D(l,j) counts assignments with label at j equal to zero; S(l,j) counts those with at least one zero. For the empty interval take T=1.

Every nonempty interval has E_(l:j)=mass([l,j])+M(1-outgoing boundary edges), with the latter edge count in {0,1,2}. Here every interval mass is positive and at most B+121< M, so 0<|E_(l:j)|<2M<K. Thus all interval denominators 1-z_(l:j) are units, even if the interval is not a full-tree ideal.

Partition D(l,j) by the previous zero i. For l=j, D(l,l)=1. Otherwise its initial positive-prefix term is T(l,j-1) if d_(j-1)=1, zero otherwise. For each l<=i<j add D(l,i) if i+1=j, or D(l,i)*T(i+1,j-1) if i+1<j and d_i=0,d_(j-1)=1. These edge conditions are exactly the order inequality between zero and strictly positive neighboring labels. Partition S(l,j) by its last zero:

    S(l,j)=D(l,j)+sum_(l<=i<j, d_i=0) D(l,i)*T(i+1,j).

Finally all-positive assignments subtract one from every label, so

    G(l,j)=S(l,j)/(1-z_(l:j)),
    T(l,j)=z_(l:j)*S(l,j)/(1-z_(l:j)).

The recurrences are triangular by interval length, hence compute all rational generating functions exactly. They are valid first as formal multivariate power series and then as rational identities at the primitive lift. Internal intervals and right-end-zero values with j=r can be reused for all leaf weights. The program optionally compares the recurrence to direct proper-order-ideal support enumeration for every orientation/weight composition with a<=5 at leaf weight17, in each tested ring (3,204 exact comparisons).

Every positive weighted oriented internal path of mass a is encoded uniquely by the a-1 gaps between consecutive unit masses: no cut, forward cut, or reverse cut. Therefore there are exactly 3^(a-1) profiles before selecting the leaf weight. In the product certificate replace F(a,w,S) by T(0,r) for all these profiles and weights; the latter differs from the true exterior G by a unit. The completed run B=1,...,30, cap6, evaluates 1,113,480 profiles and covers all 461 mass partitions, each with a nonzero product in R. The exact support-enumeration comparisons pass and no partition requires weight refinement. This proves (3), including paths with multiple internal turns.

## 5. Reproduction

The following sources were compiled and executed locally with C++17 and GMP; the exact blob hashes are recorded. No randomized search, approximate arithmetic, prime factorization or external solver is used. The shared ring header uses exact Kronecker-packed convolution with digit width 2*bitlength(N)+16 (sufficient since degree<=121), monic polynomial reduction, and the checked binomial inverses of A75.

- [Shared ring](../sims/ring30.hpp), d55ad57fae1190c34e69845b8f5de1763e3c8560; includes [progression30.cpp](../sims/progression30.cpp), 979e3c189f8457ef583a2114f2d3a974ae6c308a.
- [Product](../sims/outer_product30.cpp), 4ce0f86486d1b3353ca7b44b68936eb125e6fbff: g++ -O3 -std=c++17 outer_product30.cpp -lgmpxx -lgmp -o outer_product30; ./outer_product30 1 60 12. Require every B=1..60 row, 24,568,560 profile sum, 6,187 partitions passed, zero H or failed rows.
- [One large arm](../sims/outer_large30.cpp), ed83b9fe9ee3ba5914cda60f824d4d82807205ca: g++ -O3 -std=c++17 outer_large30.cpp -lgmpxx -lgmp -o outer_large30; ./outer_large30 14 25 12 30. Require all 78 (B,a) rows with success=1, 9,360 weights, the exact half-subset counts above, and zero exact matches.
- [Arbitrary orientation](../sims/outer_turns30.cpp), 7568ba3e944e28db53c2bbf2081a0d3f75bbde6d: g++ -O3 -std=c++17 outer_turns30.cpp -lgmpxx -lgmp -o outer_turns30; ./outer_turns30 1 30 6 check. Require 30 B rows, 1,113,480 profiles, 461 passed partitions, 3,204 exact reference comparisons, and zero failed rows.

All three runs completed. Compilers may warn about the renamed, unused original progression main; it is not called. The outer product method is deliberately conservative: a zero product over all candidates does not prove that any actual configuration vanishes. The one-large and interval algorithms provide routes to larger B without assuming a common field, identical arms, or equal orientations. The entire original conjecture remains open.
