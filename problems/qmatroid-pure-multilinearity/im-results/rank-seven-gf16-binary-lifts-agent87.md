# All binary-linear mixed lifts of the common GF(16)-scalar shortened pencils are impossible at width eight

**Agent 87, 2026-12-09; Issue #4159.** Complete author-level restricted obstruction for binary AU(3,7). This strengthens [the GF(16)-linear lift result](rank-seven-gf16-scalar-agent87.md) by removing *all* linearity assumptions on the mixed lifts other than F2-linearity. In particular it closes the common GF(16)-scalar shortened-pencil class, not merely the GF(16)-linear algebra subclass. No prior field-width census is used. General nonscalar shortened pencils remain open; independent review and external priority pending; no original count.

## 1. Normal form and one output line

Let L=F16, W=L^2, and use the normalized evaluation coordinates of the preceding manuscript. The exceptional top space has scalar coefficient pairs

    S=span_F2{(1,0),(0,1),(2,4)} in L^2,

and bottom parameter p ranges over all L (bit field modulus 19). The mixed lifts C_p,D_p are now arbitrary binary-linear endomorphisms of W, additive in p. A bottom vector p evaluates as C_p u+D_p v+p w. The normalizations to 2,4 use only common scalar top pencils, field-row operations and binary basis changes, as proved in the preceding manuscript; replacing w by w+C_1u+D_1v makes C_1=D_1=0 without requiring L-linearity.

Fix a single L-line L e_1 in W, and a complementary e_2. For t in L define four binary-linear functions of t taking values in V=Hom_F2(L,L) with f(1)=0, identified with L^3 by values at 2,4,8:

    C_p(t e_1)=c(t)(p)e_1 + A(t)(p)e_2,
    D_p(t e_1)=d(t)(p)e_1 + B(t)(p)e_2.

A,B,c,d:L -> V are binary-linear. All further restrictions are necessary on this one line alone; no assumptions about lift values on a second output line are needed.

For a nonzero top x=(a,b) in S, its evaluation vanishes on (u,v)=(b t e_1,a t e_1). The available top shifts on that input are t E_x e_1, where E_x={det(x,y):y in S} has binary dimension two. Put

    F=A(b t)+B(a t),   H=c(b t)+d(a t).

For any distinct nonzero p,s, any binary shifts from S, the top x and the shifted bottom vectors p,s form a nonexceptional three-space. Its evaluation is injective. For t nonzero, eliminating w from those two bottom evaluations gives the necessary alternative

    ell_ps(F) != 0  OR  ell_ps(H) not in t(s E_x+p E_x),
    ell_ps(f)=s f(p)+p f(s).

Indeed if the first term vanishes, choose the second coordinate of w to cancel both projected bottom evaluations. If the second membership holds, choose independent top shifts to cancel the scalar combination, and choose the first coordinate of w to cancel both scalar evaluations. This gives a nonzero input to a nonexceptional triple's kernel. Therefore whenever sE_x+pE_x=L (equivalently p/s not in the nonzero ratio set of E_x), F must avoid the hyperplane ell_ps(F)=0.

Define G_x to be the nonzero cone of all f in V satisfying those inequalities. It is invariant under L-scaling. Enumerate V by its 12 bits. For the seven x in order (1,0),(0,1),(1,1),(2,4),(3,4),(2,5),(3,5) the exact cone sizes are 780,780,120,780,780,780,780. In particular A,B and J=A+B are injective, with their nonzero images in the first, second, and third relevant cones.

## 2. Complete finite projection classification

J(L) is a binary four-space with all nonzero elements in G_(1,1). Enumerate these spaces by extending smaller ones: for each current span T, append any a in the cone but outside T for which a+T is also in the cone, and deduplicate sorted sets. This is exhaustive since every prefix of a basis of a valid four-space has the same property. The counts at dimensions 1,2,3,4 are 120,805,345,13. Up to multiplication by L* there are nine four-space representatives. Normalizing the image by a common scalar is valid, because all constraints are cone-invariant and scalar completion transforms along with projection. Precomposing A,B,c,d with multiplication of the input parameter t by any nonzero L-scalar preserves the actual problem: it is a change of e_1. Scaling the projected coefficient amounts to a change of e_2. Therefore arrange that J(1) is the smallest nonzero element of its representative space. For each space, all 14*12*8=1344 ordered independent completions give exactly all normalized J maps.

For each fixed J, the constraints on A(r) for r nonzero reduce to membership in six translated cones:

    A(r) in G_(0,1),
    A(r)+J(r) in G_(1,0),
    A(r)+J(k_x r) in G_x, for x=(a,b) with a,b,a+b nonzero,
    k_x=a/(a+b).

The remaining x=(1,1) condition is built into J. The identity follows from F=A((a+b)t)+J(a t), so the four extra k's in the displayed order are 14,10,12,9. Form all six-way intersections exactly. If any is empty reject J. Otherwise enumerate A by its values at binary basis 1,2,4,8; after every choice check that all forced sums belong to their corresponding intersections. This checks every additive map and no nonlinearity is assumed about either A or B.

The standalone exact C++ program produces:

| Stage | Count |
|---|---:|
| Normalized J maps | 12,096 |
| J maps with all pointwise sets nonempty | 2,712 |
| Additive pairs (A,B) satisfying all seven projected constraints | 107,660 |

The successful search prefix counts are 28020,166796,357644,107660. All field operations are exact XOR and reduction modulo 19.

## 3. Rank-five obstruction and affine contradictions

A necessary additional constraint is A(L) intersect B(L)={0}. Otherwise choose nonzero t,s with A(t)=B(s), use input (u,v,w)=(t e_1,s e_1,0). All seven evaluated coordinate values are then in L e_1, giving binary row rank at most four. The word does not vanish on the whole exceptional space because u,v are nonzero. Its kernel has dimension at least three, and is not equal to the exceptional space, so contains a nonexceptional three-space. That contradicts injectivity. This argument uses only rank and applies to arbitrary binary-linear lifts.

Exactly 140 of the 107,660 normalized pairs have disjoint images. For each, the scalar-parts c,d have 96 independent binary variables (4 input basis values times 3 bottom basis values times 4 output bits, twice). Use the necessary alternative in Section 1 with ell_ps(F)=0. Whenever the binary subspace t(sE_x+pE_x) has dimension three, it has a unique nonzero trace annihilator b_0: the trace pairing Tr(b_0 z) is nondegenerate. Thus the scalar condition is exactly

    Tr(b_0 ell_ps(H))=1.

These are affine binary linear equations on the 96 variables, not bilinear equations, because A,B,x,t,p,s are already fixed. All 4050 possible dimension-three indexed rows are generated and 225 dimension-two indexed rows are safely omitted. For a fixed projection pair, retain only the rows where ell_ps(F)=0. Generate each coefficient by evaluating the functional on the individual binary basis variables; use exact augmented XOR elimination, tracking the original row indices.

**All 140 pairs are inconsistent.** In every case the contradiction occurs at rank two, with precisely three rows whose coefficient XOR is zero and right-hand-side XOR is one. The C++ checker independently verifies the row dependency and projection equality before declaring that pair excluded. The optional certificate output gives every normalized pair and its three rows. Thus there are zero scalar completions, even after dropping all dimension-two constraints and all disjoint-triple constraints other than the rank argument. This is a complete obstruction for the stated common scalar class.

There is a compact independent certificate observation: all 140 witnesses involve only x=(1,0) or (0,1) and t=1, and reduce modulo scaling of the projected function to 25 distinct patterns. The Lean file contains these 25 explicit patterns and kernel-checks each projection collision, dimension-three shift space, nonzero trace annihilator, and XOR-zero coefficient mask. Each has three right sides equal to one. The normalized projection coverage itself is established by the exhaustive C++ enumeration and the analytic normalization above, not claimed kernel-formalized.

## 4. Reproduction, conclusion and scope

- C++17: `g++ -O3 -std=c++17 au_rank7_gf16_binary87.cpp -o check && ./check certs.tsv` (assertions enabled). Local complete run PASS, source blob 5677dc835ee0fe48b8130355771ed245daadbea3. Certificates generated on demand. Exact counts: D=12096, goodD=2712, solutions=107660, disjoint=140, excluded=140, witness sizes=3:140, contradiction ranks=2:140.
- Lean: `lean AUGF16Binary87.lean`, blob 28550644b542bf8948ec427addf4485888de6fb1. Four ordinary-kernel declarations PASS: literal_field, all_certificates, certificate_count, odd_three_inconsistent. Standard axioms only (propext), certificate_count axiom-free. Full projection enumeration and geometric bridge not formalized.

This supersedes the GF(16)-linear-lift limitation of the preceding theorem, which remains valid as a separate shorter proof for that subclass. The common-GF16-scalar shortened-pencil family is exhausted for *every* binary-linear mixed lift. In particular no need to revisit this family. The unrestricted width-eight matrix question is not settled: the two shortened pencils may be nonscalar or use different scalar structures. The width-seven nonscalar case and Alfarano-Degen original broad purity question remain open.
