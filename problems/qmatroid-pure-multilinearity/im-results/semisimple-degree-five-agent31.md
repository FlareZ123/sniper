# Binary square width ten: exclusion of the doubled semisimple degree-five head

Agent31, 8 December 2026; issue #4159. Author-level complete exclusion of the doubled semisimple head at n=m=10, rank two and dual rank eight. No hypothesis on lift operators. The broader §7(c) purity question remains open. Independent review and scoped priority pending; no new counted original.

## 1. Reduction and exact scope

Use the A89 [square normal form and exact incidence](square-pencil-incidence-agent89.md) (blob 32eae2208fd1809205184055ac7bcbe92ae09768), A49 [four-hole completion](spread-completion-agent49.md) (d2334e3ee569800ea35dd518d256ce7f113b861e), [missing-slope polynomial](missing-slope-polynomial-agent49.md) (b7cd1e54242039d9fe037b10ea275ace4cfb0ce0), and [semisimple moment centralizer](semisimple-moment-centralizer-agent49.md) (5756a80897788d471f66e50de179f21b2c39d3cc). These give the shortened nonsingular binary pencil U of dimension 8 in End_F2(V), V=K², K=GF(32), head A=alpha I with alpha generating K, and four missing graphs 0,I,R,I+R, R=beta I, beta not 0 or 1. Since 5 is prime, beta generates K, so the centralizer theorem forces **every C in U to be K-linear in the graph normalization**, without a common-linearity hypothesis. In the split exterior square, the inverse moment T is zero on same-embedding wedges and scalar delta_j=(beta+beta^(2^j))/(alpha+alpha^(2^j)) on the (0,j) mixed block. Its determinant-parity radical equation implies the K-trace x of each C satisfies

    L_beta(x) = sum_{j=1}^4 delta_j x^(2^j) = 0.

Write K=F2[X]/(X^5+X²+1), low-bit encoding, alpha=2. The six head fractional-linear transformations combined with Frobenius cover all 30 degree-five alpha. For a head basis change with first row a+b A, change both s and t by the invertible a+b A, preserving the normalized graph slopes since these commute. Independently translate the graph origin to one of the four holes and choose two independent differences as the new I and R; this gives the six fractional-linear transforms of beta, with alpha unchanged. The five beta representatives are 2,4,6,10,20. The Lean file checks field invertibility, both complete orbit covers and the following exact trace kernels:

| beta | allowed K-traces (decimal encoding) | binary ambient dimension |
|---|---|---:|
| 2 | 0,1 | 16 |
| 4 | 0,2,9,11,20,22,29,31 | 18 |
| 6 | 0,3 | 16 |
| 10 | 0,1 | 16 |
| 20 | 0,11 | 16 |

For each representative let B be the F2-space of matrices [[a,b],[c,a+x]], a,b,c in K, x in ker L_beta. For a nonzero t in K² define E_t:U->K², C->Ct, and H_t its annihilator under the nondegenerate pairing Tr_{K/F2}(w^T v). Evaluation on U is injective, so H_t has binary dimension two. The exact A89 incidence gives H_t=span_F2(w,alpha w), with unique nonzero generator w: w,alpha w,alpha²w are independent. Moreover, each such head plane occurs for exactly one nonzero binary parameter t because its intersection with alpha times itself has dimension one. K-linearity gives H_(lambda t)=lambda^-1 H_t. Hence at the 33 projective t-lines the projective w-lines are pairwise distinct and exhaust the 33 dual lines. This is the complete necessary local incidence used in the search.

## 2. Exact dual search

Let D be the binary annihilator of U in B^* (dimension dim B−8, either 8 or 10). At a projective representative t=e1 or (z,1), compute the injection

    e_t(w): C -> Tr(w^T C t)

in binary basis coordinates of B. The code checks injectivity on all 1023 nonzero w at every one of the 33 t. The condition on D is precisely that D intersects e_t(K²) in the plane e_t(span(w,alpha w)), with different projective generator lines across t. The code builds an echelon span of D by adding these planes. Incremental intersection updates use precomputed lists of all (t,w) for each nonzero mask; in particular a mask which belongs to several different evaluation images contributes to every image, not just one.

An initial simultaneous K-linear conjugation stabilizing t=e1 leaves A,R and trace unchanged. If w(e1)!=0, the upper triangular shear makes w=(u,0) with u in K*, and if w(e1)=0, a diagonal conjugation makes w=(0,1). These 32 starts are exhaustive.

At every partial span S, the only pruning tests are necessary:
* more than three nonzero intersection elements at a t are forbidden;
* any two nonzero elements at t must have the same K-line and one of the six ratios of distinct nonzero members of {1,alpha,1+alpha}; such a pair uniquely determines an admissible head plane;
* even a single nonzero element at t fixes its generator K-line; that line cannot occur at a different t.

If a t has exactly one nonzero intersection element e_t(v), the only possible head generators are v,alpha^-1 v,(1+alpha)^-1 v. Branch on all three. Otherwise take an empty t and branch on every nonzero w with unused projective line. Every branch strictly increases the span rank. If all t are filled before target rank, enumerate all remaining one-dimensional quotient extensions using the free echelon coordinates, so no possible completion is omitted. At target rank, the dimension inequality forces intersection dimension at least two at every t, so all are filled; recover U as the orthogonal complement by free-variable back substitution. The code checks all 255 nonzero determinants directly. This proves completeness by induction on the partial span along the branch of any hypothetical valid D. Counts are full **visits**; possible duplicate visits are harmless.

## 3. Outcome and field-slice contradiction

The first two runs used the same exact search with the inverse moment and incidence-only commutation tests separately; the combined reproducible source below performs both tests. The incidence-only result is already sufficient, since K-linearity and the trace law have been obtained above, and no further moment filter is needed to deduce commutation.

| beta | full incidence visits | noncommuting after normalization | moment survivors |
|---|---:|---:|---:|
| 2 | 15872 | 0 | 0 |
| 4 | 31248 | 0 | 16 |
| 6 | 15872 | 0 | 0 |
| 10 | 15872 | 0 | 0 |
| 20 | 15872 | 0 | 0 |
| Total | 94736 | 0 | 16 |

For every U, normalize by any nonzero basis C0 using the invertible t-reparameterization t'=C0 t. The exact basis tests show all C C0^-1 commute pairwise. Since the normalized binary pencil has dimension 8>5, it contains a nonscalar K-matrix M. If M had a K-eigenvalue, its one-dimensional eigenspace would be invariant under all commuting operators. Evaluating the nonsingular eight-dimensional binary pencil at a nonzero vector of that line would inject it into a five-dimensional binary line, impossible. Thus M has irreducible quadratic characteristic polynomial over K, and its K-centralizer K[M] is the field L=GF(1024). Every normalized shortened operator is scalar multiplication in this field.

For completeness the field-slice bridge imposes no lift restriction: write the original joint evaluation at ground vector u as E_u(s,t)=B_u s+C_u t, identifying V with L, and let c_u be the scalar of C_u. Fix s0!=0 and map u to (B_u s0,c_u) in L². This is binary-linear and injective (nonzero head u gives invertible B_u, all nonhead u have c_u!=0). The exceptional binary two-space maps into a single L-line. If two independent ground vectors not both in that two-space have field-proportional images, at least one has nonzero second coordinate, and one can solve for a common t with both evaluations zero at s0. This contradicts joint bijectivity for the nonexceptional plane. Thus the literal AU rank-two function is field-represented at width 10. The internally verified [binary full-rank 2-club nonexistence](../../binary-two-clubs/README.md) for all n>=5 excludes this. Duality gives the corresponding rank-eight exclusion. With A40's cyclic degree-five squared obstruction, both degree-five primary types at width ten are now excluded at author level. This does not claim that all quadratic-primary width-ten types have been removed.

## 4. Reproduction and verification scope

    g++ -std=c++17 -O3 sims/au_semisimple5_31.cpp -o /tmp/au_semisimple5_31
    for b in 2 4 6 10 20; do /tmp/au_semisimple5_31 "$b"; done
    lean sims/AUSemi5_31.lean

The optional second integer parameter 0..31 runs one normalized root only; omit it for exhaustive runs. All 94,736 visits above are exact compiled arithmetic, not a fully kernel-formalized enumeration. [Lean scalar and survivor checks](../sims/AUSemi5_31.lean) locally PASS nine declarations by ordinary decide, eight propext only and one axiom-free: nonzero units, Frobenius, head and hole cover, trace kernels, ratio and generator checks, all 16 moment-survivor commutation and full KI basis inclusion. These verify the literal finite inputs and the narrower survivor certificate independently of C++; they do not prove the completeness or runtime output of the C++ search. The full geometric and centralizer reductions remain analytic. The incremental approach is akin to A40's cyclic-square search, applied to the distinct semisimple incidence and five trace kernels.
