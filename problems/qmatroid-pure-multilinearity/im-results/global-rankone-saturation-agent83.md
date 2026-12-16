# Global multiplicity of rank-one saturated flags (A83, #4353)

## Statement

For an irreducible normalized four-dimensional binary nonsingular bottom pencil on an eight-space, there are **at most nine rank-one saturated flags**. If there are at least seven, all input-defect labels are distinct. At nine flags the distinct labels form, up to GL(4,2), one of just two nine-subsets of the fifteen nonzero dual input points. This is a bottom-only necessary theorem, not an unrestricted AU exclusion. The six-label-equal bound and example in [the previous theorem](same-defect-six-flags-agent83.md) remain sharp. The present bound nine is not asserted sharp.

Notation from [paired flags](saturated-pair-rankone-agent83.md) and [triple gluing](triple-saturated-gluing-agent83.md): input P has dimension four, output V dimension eight, W_p invertible for nonzero p and linear in p. A saturated flag has four-kernel K and output five-space H=span(W(P)K). Its rank-one row is a(p)f(k), with a nonzero in P*, f nonzero in K*. The heavy space L=ker(h_0) in H has dimension four, where h_0 is the unique rank-one row. W_pK=L for 0!=p in ker a, and otherwise W_pK is a different four-space of H. Distinct flags have disjoint K, disjoint heavy L, and five-spaces intersect in dimension two. We count only flags with a rank-one row.

## 1. Three equal labels exclude every different label (analytic)

Suppose K1,K2,K3 have label a, and K4 has label b!=a. Normalize W at a nonzero p0 in ker a intersect ker b so that these four heavy spaces coincide with their corresponding kernels. K1,K2 are complementary, K3 is a graph of an invertible intertwiner, so identify the two copies with a common four-space K and make K3 diagonal. For q independent of p0 in ker a intersect ker b and r in ker a outside ker b, W_q=diag(A,A), W_r=diag(B,B). The restriction span(I,A,B) is a nonsingular three-pencil; it is irreducible on K since a nonzero invariant subspace and its nonzero quotient would both have dimension at least three. K4 is a graph of an invertible T with T+I invertible. Preservation by W_q implies AT=TA. Its rank-one off-defect at r implies rank(TB+BT)=1.

This is impossible. Put R=TB+BT=u ell, rank one, with u!=0 and ell!=0. T has neither eigenvalue 0 nor 1 over F2. Its characteristic polynomial is either irreducible quartic or (t^2+t+1)^2. In the first case tr(T^j R)=0 for j=0,1,2,3 by cyclicity of trace, hence ell(T^j u)=0, impossible since u is cyclic. For the semisimple quadratic case, T^2+T+I=0 gives TR+RT+R=0, hence im R is a T-invariant line, impossible. In the cyclic quadratic-square case put S=ker(T^2+T+I), the unique two-dimensional proper nonzero T-invariant subspace. Every vector outside S is cyclic, so trace forces u in S and then ell|S=0 (use j=0,1). Thus [T^2+T+I,B]=TR+RT+R kills S, showing B preserves S; A commutes with T and preserves S also. This contradicts irreducibility of span(I,A,B).

Consequently if at least three flags have one label, every rank-one saturated flag has that label, and the previous sharp six-bound applies.

## 2. Two equal labels concentrate all other labels in one coset

Suppose K1,K2 share a and P0=ker a. On P0 the two complementary kernels map to their fixed complementary heavy spaces, giving block diagonal pencils A_p,D_p, both nonsingular of dimension three on four-spaces. Fix a different label b. The corresponding kernel is a graph T:K1->K2, T invertible. Let E=ker(b|P0), a two-space. Take basis p,q of E and r in P0 outside E. The heavy space of this flag is W_p graph(T), and W_q graph(T) equals it. Its rank-one defect at r gives exactly

    D_p^-1 D_q T = T A_p^-1 A_q
    rank(D_p^-1 D_r T + T A_p^-1 A_r) = 1.

These are necessary regardless of operators outside P0. By the complete seven-class left-right classification of nonsingular three-pencils ([pencil_types83.cpp](../sims/pencil_types83.cpp), blob bef1556ce2f1c947f5ad0c0e4fcc496b4cb6dc64), normalize A and D independently to these representatives, relabeling their relative ground basis by every GL(3,2) matrix. Left and right changes merely transport graph T, and arbitrary common p normalization is incorporated in the displayed equations. For each of the 7*7*168=8,232 pairs, enumerate all seven E, solve the first 16-bit homogeneous intertwining system exactly, enumerate its kernel, and test rank(T)=4 and the second rank=1. The certificate [global_pairs83.cpp](../sims/global_pairs83.cpp) finds **at most one E with any graph** in every case. Counts by total eligible graphs: 0:6837, 1:674, 2:133, 3:500, 9:64, 15:24. All graphs of each case are concentrated in a single E (or none). The result also independently replays on the 65 local row restrictions, 709,800 ordered aligned pairs, with the same concentration.

Over F2, a fixed E determines the nonzero restriction b|P0 uniquely, so there are at most two labels b,b+a different from a. If there are at least seven flags, Section 1 implies each label has multiplicity at most two. The pair a and the two other possible labels then give at most six, contradiction. Therefore seven or more flags have distinct labels.

## 3. Off-heavy incidence and the global bound

For flag i and v in H_i minus L_i (16 points), let
    S_i(v)={p in P: a_i(p)=1 and v in W_p K_i}.
If v lies in L_j for a distinct flag, then S_i(v) is contained in the affine set a_j(p)=1, because at a_j(p)=0 the image W_pK_j equals L_j and the two images are disjoint. A second necessary condition is important. Let u be the unique nonzero point of L_i intersect H_j; v is the unique nonzero point of L_j intersect H_i. Existence and uniqueness follow from dimensions and disjointness of heavy spaces. Their span is H_i intersect H_j. At every p!=0, the image W_pK_j has a nonzero intersection with this two-space, so W_pK_i cannot contain the whole two-space. In particular for p in S_i(v), u must be outside W_pK_i.

Let h_p be the unique nonzero annihilating row of W_pK_i within H_i*. To place v in a different-label heavy space we therefore need both
    exists b!=0,a_i with b(p)=1 for every p in S_i(v);
    exists u!=0 in L_i with h_p(u)=1 for every p in S_i(v).
This relaxes all other compatibility conditions. The first is a small affine label test, the second is a simultaneous binary linear system. The first alone forbids as few as six points; the combined test forbids at least eight in every local class.

Exact certificate: [global_rows83.py](../sims/global_rows83.py) consumes the complete 65 representatives of [A44's earlier rank-one row classifier](../sims/flag_rank1_reps44.cpp), blob a521d4d68eedb4712307a7f2226bd46a225f5221 (the class count is prior work and was independently reproduced in the earlier A83 note). Extend its unique rank-one row to a five-dimensional basis, with that row last. Each p has unique annihilator h_p; the first four bits of the output coordinate give L, the fifth distinguishes the sixteen off-heavy points. For each such point, the code checks every distinct nonzero label b and every nonzero heavy point u. It verifies the rank profile and all fifteen unique annihilators in each class. Histogram of (number failing label test, number failing heavy-partner test, number failing only the latter among points passing the label test), with class multiplicity:

| F | B | E | classes |
|---:|---:|---:|---:|
|6|7|3|2|
|7|9|2|2|
|8|0|0|7|
|8|7|0|3|
|8|8|1|1|
|8|10|3|2|
|9|0|0|4|
|9|7|0|6|
|10|0|0|3|
|10|6|1|1|
|10|8|0|7|
|10|9|0|3|
|10|10|2|1|
|11|0|0|13|
|12|0|0|3|
|12|6|0|4|
|13|0|0|2|
|15|0|0|1|

Thus F+E>=8 throughout. At most eight points of H_i minus L_i can belong to distinct-label heavies. But each of m-1 other heavy four-spaces supplies exactly one distinct off-heavy point. For m>=7 all labels are distinct by Sections 1-2, so m-1<=8, i.e. **m<=9**.

## 4. Remaining nine-label sets

At m=9 all eight eligible points must be used, one per other label. Exactly ten local row classes have eight eligible points. For each of them choose one allowed label per point (injectively), normalize its own label to 1, and apply all 1,344 GL(4,2) stabilizers of 1. The union has 2,716 marked nine-label sets containing 1. Test every other label in a candidate set as the marked point, allowing its own independent local class and basis. Exactly 1,176 marked sets survive all tests, comprising two GL(4,2) orbits. Representatives in bit-vector encoding are

    {1,2,3,4,5,6,8,9,10} and {1,3,4,6,7,8,9,10,12}.

This is a relaxation, not a witness. In particular it has not yet been checked that the local heavy-point choices glue, that all operators come from one W, or that a full AU top and mixed lift exist.

## Reproduction and scope

In an empty work directory:
    g++ -O3 -std=c++20 /path/to/sims/flag_rank1_reps44.cpp -o rank1reps44
    ./rank1reps44
    python /path/to/sims/global_rows83.py rank1reps.txt
    g++ -O3 -std=c++17 /path/to/sims/global_pairs83.cpp -o pairs83
    ./pairs83

The row-class generator was replayed locally from its exact blob and reports 8 lower classes, 65 full classes. The new finite predicates and both class and relative-label tests were replayed locally. The proofs rely only on binary linear algebra, the pinned classification, and previous same-defect bound. Independent review, formalization, and external priority are pending. The unrestricted width-eight matrix question and original literal AU problem remain open; no original verified-count increment.
