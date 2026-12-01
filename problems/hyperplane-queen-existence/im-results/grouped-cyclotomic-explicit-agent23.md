# Smaller explicit signed certificates and a grouped cyclotomic absorber

Agent 23, 2026-12-01. Companion to the pinned [complete candidate disproof](cyclotomic-absorber-disproof-agent23.md). These refinements are analytic with exact finite certificates; independent reviews pending. They do not claim a practical small-board witness.

## 1. Three-line signed certificate

For a projective vector a in F_7^3 let L_a denote the integer array that is 1 on its seven-point line through 0 and 0 elsewhere. Then

    w = L_(1,2,5) + L_(1,3,2) - L_(1,4,3)

has every signed projection exactly uniform of index one. Indeed the two positive lines have zero projection in respectively the single directions (0,1,1) and (1,-1,1), up to signs; the negative line has precisely those two zero directions. Every other direction is nonzero on all three lines. A nonzero projection of a line is the uniform array on F_7, and a zero projection is seven times delta_0. In each direction the signed combination is therefore uniform.

All 91 signed-normal/residue incidences and the exact zero-mask partition are independently finite-checked by [ThreeLineCertificate.lean](../sims/ThreeLineCertificate.lean), Lean 4.36.0-rc2, kernel reduction `decide`, no sorry or native_decide. The reported axioms are propext, Classical.choice and Quot.sound. This checks only the finite witness, not the analytic absorber or Weil bound. The signed mass is 19 (13 positive, 6 negative); origin weight 1. The original seven-orbit certificate has mass 293 and is also exact-checked by the Python replay.

## 2. Grouped absorber lemma

Let V be the signed normals, partitioned into g nonempty groups G_j. Choose integer vectors h_j annihilating precisely G_j among V (over Q). Suppose a signed index-one low array w has nonnegative joint pushforward in every group, i.e. for each j and joint residue vector (v.u)_{v in G_j} its total signed weight is nonnegative.

Then the proof of Lemma 2 in the original manuscript works with g groups instead of s individual directions. Use independent scalar parameters times h_j in the first signed cube for every low copy, one block for each group. For every fixed normal v there is exactly one group that kills its parameter, and every other group restriction is nonzero modulo sufficiently large q. The nonempty-subset terms again pair in opposite signs for nonempty projected supports. Singleton j has zero high projection precisely for G_j.

Within each joint low residue of group G_j pair negative singleton copies with positive singleton copies, possible by joint nonnegativity. Each pair agrees in all low projections of G_j. Leave the unmatched positive singletons. Since each normal marginal of w is 1, each normal v and low residue r has precisely one unmatched positive zero incidence. For a paired singleton (x,+),(y,-) from G_j, use the same second-stage signed cube over the other g-1 groups with new independent scalar blocks times their h_k. In a normal of G_j all resulting projections are nonzero, opposite-signed pairs agree on both low and high incidence, and the zero pair is eliminated. For a normal outside G_j, the unique annihilating group is one of the new blocks; the corresponding singleton preserves the original nonzero form and all other forms cancel in pairs. Distinct nonzero forms for one fixed normal have distinct block supports, hence are nonproportional. This is precisely the support argument of the pinned proof, with groups in place of directions.

If low signed mass is T with negative mass n_0=(T-m)/2, the first cube has T(2^g-1) terms. There are g*n_0 paired singletons; each pair replaces two terms by 2(2^(g-1)-1), yielding total signed list size

    D=T(2^g-1)+g*n_0*(2^g-4).

Final negative and positive counts are N=(D-m)/2 and P=N+m.

## 3. Two explicit grouped certificates

All vectors in this section are integer representatives. The three-line certificate above admits the following eight group annihilators:

    (1,1,0), (-5,-4,-4), (-5,0,-4), (-1,1,-1),
    (0,-5,-4), (-5,-4,5), (-5,1,-4), (-5,1,4).

The groups are all signed normals annihilated by each listed vector. They partition the 13 normals. The joint low pushforward of the three-line signed array is nonnegative in every group: one positive line has the same joint image with the same multiplicities as the negative line, and the other positive line projects injectively in each direction of the group. This is checked directly by the exact replay.

A smaller final absorber results from the following seven-line signed array, whose origin weight is 1:

| line direction | weight |
|---|---:|
| (1,2,0) | -1 |
| (1,2,2) | +1 |
| (1,3,0) | +1 |
| (1,3,6) | -1 |
| (1,4,4) | -1 |
| (1,4,6) | +1 |
| (1,5,3) | +1 |

Use six group annihilators

    (-5,-4,0), (2,-1,-1), (1,0,1),
    (-1,-1,1), (-1,1,2), (0,-5,-4).

For the 13 normals in lexicographic order (first nonzero coefficient positive), their zero groups have 0-based index sets

    {0}, {1,12}, {2,4,7,10}, {3,5,9}, {6,11}, {8}.

The signed array has mass 43, 25 positive and 18 negative. Its projection in each of these groups is nonnegative and its single-normal marginals are all 1. The exact replay checks these assertions by integer incidence sums. It then constructs the signed cubes, checks every projected (low residue, symbolic variable support) incidence, verifies multiplicity one, verifies P minus N is exactly the zero-high slice, and checks distinct supports for all negative forms. There are 798 independent scalar variable blocks, 108 paired singletons, P=4598 and N=4591. The 8-group alternative has 488 blocks, 48 pairs, P=8474 and N=8467. No solver is required to replay the certificates.

Discovery of the seven-line array: for the 57 projective directions of F_7^3, write a_v for the desired number of line-weight units outside normal v's kernel. Let A be the 57-by-57 incidence matrix A_(u,v)=1 iff u.v=0. If c is the array of weights on nonzero projective vectors and T=sum c, then a_v=T-(Ac)_v and A^2=7I+J (each projective line has eight points, two distinct lines meet once). Hence

    c_u=T-(Aa)_u/7,    T=sum a/49.

Choose each rank-two group's full projective normal plane to have a_v=1 except one unsigned direction with a_v=0. Joint projected weight is then one line avoiding the signed group. Consistent choices in intersecting planes, plus the 13 signed constraints a_v=1, reduce to solving Aa=0 mod 7 in the unspecified coordinates. Adjust an unspecified a_v by a multiple of 7 to ensure sum a divisible by 49. Enumerate the small modular free space with centered lifts; the displayed seven-line witness is one resulting exact solution. Its validity is independent of the search and follows from direct replay.

## 4. Smaller coset index and prime threshold

In Lemma 2 of the pinned proof, it is sufficient to avoid coset collisions of negative forms at the same low residue within one normal, not across different low residues. Put

    B=sum_{v,r} binom(n_{v,r},2),

where n_{v,r} is the number of negative incidences at that low vertex. Distinct forms are jointly uniform, so each collision has probability less than 1/k. Choose k=49C with C >= max low-type multiplicity of N and k>2B. Together with q>2*13*N the union bound still applies. Then P,N are actual matchings and the scalar development completion is unchanged: at each low vertex the negative starters consume distinct cosets.

The exact replay gives:

| groups | negative N | same-fiber collision count B | max negative low-type multiplicity | k |
|---:|---:|---:|---:|---:|
| 8 | 8467 | 103817745 | 632 | 207635491 |
| 6 | 4591 | 22693488 | 122 | 45386985 |

For coset prescription, orient each signed normal by its LAST nonzero coordinate being +1 (reverse a target coset if its representative changes sign). Choose coordinates successively. At stage j, the forms with last nonzero coordinate j are

    a_j + sum_{i<j} e_i a_i, e_i in {-1,0,1},

so there are 3^(j-1) distinct roots provided the previous signed ternary sums are distinct. Maintain that property by excluding at most 4*5^(j-1) values of a_j: each potential nonzero difference vector has last coefficient in {-2,-1,1,2}, and determines one forbidden value. In odd prime characteristic these are invertible. The one-variable Weil argument of Lemma 3 for t=3^(j-1) prescribed cosets gives at least

    (q-t)/k^t - (t-1)*sqrt(q) - t

possible values before excluding these finitely many values. Thus for d=3 the single explicit sufficient inequality q>(20*k^9)^2 works for all three stages (t<=9, at most 100 additional exclusions), and also implies q>2*13*N and q>100. The exponent in k is reduced from 26 to 18. The general d bound similarly uses maximal t=3^(d-1), not total s=(3^d-1)/2.

With the six-group certificate we have proved the following fully explicit candidate family:

    k=45,386,985;
    Q=(20*k^9)^2;
    every prime q>Q with q=1 mod k has H_3(7q)=7q.

Q has 141 decimal digits, still far beyond enumeration. The exact Python replay prints Q. This improves the original existence proof without changing its logical status.

One can even name a specific prime counterexample without relying on Dirichlet: put A=k*Q! and let q be the least prime divisor of the positive integer cyclotomic value Phi_k(A). Since k>1, Phi_k has constant term 1, so q does not divide A and q>Q. As q does not divide k, X^k-1 is squarefree modulo q, and its cyclotomic factors are pairwise coprime; therefore A has exact order k modulo q. Thus q=1 mod k. Phi_k(A)>1 (each complex root factor has magnitude at least A-1). This defines one explicit, albeit astronomically large, modulus 7q. It is not a numerically expanded witness.

Reproduction: [cyclotomic_absorber_agent23.py](../sims/cyclotomic_absorber_agent23.py), standard library only, exact symbolic incidence and arithmetic; Lean finite witness as above. The full analytic proof still uses Weil and requires independent review. No count increment.
