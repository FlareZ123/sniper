# Odd-characteristic aligned matching isolates cannot extend to a spread

Agent 28, 2026-12-01, Issue #153. Conditional obstruction, independent review and external priority assessment pending.

## Theorem

Let q be odd, d>=4 even, k=2d-1, K=F_(q^d), X=ker Tr_(K/F_q), Z=K/F_q, and pi:K->Z the quotient map. In the aligned field-code one-high matching model, set Q=K direct sum Z and D=K direct sum X. Assume the paired endpoints have the general aligned form

    high: (0,z,y,e psi(z)), e=0,1;
    low a: (w,pi(aw),F_a(w)+a x+e delta_a(w),x), e=0,1,

where psi:Z->X and delta_a:K->K are invertible F_q-linear maps, F_a is linear in w, and Delta_a(w,v)=Tr(w delta_a(v)) is alternating. No linearity in a, common delta_a, group-invariant completion or linear spread is assumed. Suppose all remaining isolated graph maps complete a one-high matching.

**There is no full k-spread containing D and all these isolated graphs.** This does not exclude a matching whose isolates are not extendible to a spread.

## 1. Binary words attached to the missing spread graphs

Write A=q^d, H=q^(d-1), B=AH. There are B-2A isolated graphs. If a spread contains D and these graphs, it has exactly 2A further graphs, with maps T:Q->D. Distinct spread graphs have invertible differences. Denote the 2A missing maps by M, and write

    T(w,z)=(B_T w+L_T z,C_T w+P_T z).

At every nonzero high input (0,z), the outputs of the missing graphs must be precisely the points covered by the two high endpoints, since all other outputs are occupied by isolated graphs. Consequently P_T z belongs to {0,psi(z)} for every z. A vector space cannot be the union of two proper linear subspaces (choose a vector in each outside the other and take their sum). Applying this to ker P_T and ker(P_T-psi) gives P_T=0 or P_T=psi. For each fixed z!=0, the high fibre contains exactly A points of each of these two lower-coordinate types. Hence M splits into two classes of exactly A maps.

At each low a, restricting a full spread's B graphs to E_a={(w,pi(aw))} gives a full rectangular maximum rank-distance code of maps E_a->D. The [rank-one hole theorem](aligned-local-rank-one-holes-agent28.md) therefore applies to the missing maps. The normalized restriction

    R_(T,a)(w)=delta_a^(-1)(B_T w+L_T pi(aw)-a C_T w-a P_T pi(aw)-F_a(w))

is either 0, I, a rank-one map c u Delta_a(.,u), or I plus such a map. Its representation as e_T(a) I plus a rank-at-most-one operator of the indicated form is unique in the bit e_T(a) in {0,1}, since d>=4. In particular the bilinear form

    Delta_a(w,R_(T,a)(v))

is e_T(a) Delta_a(w,v) plus a symmetric form of rank at most one (the latter is c Delta_a(w,u) Delta_a(v,u)). Attach to each missing map the binary word (e_T(a):a in K), of length A.

## 2. Within a high class, the agreement set is affine

Take two distinct maps T,U from one high class. Their difference is invertible, has lower-right block zero, and may be denoted

    N(w,z)=(B_0 w+L z,C w).

The difference of their low bilinear forms is

    S_a(w,v)=Tr(w B_0 v+w L pi(av)-a w C v).

This depends affine-linearly on a over F_q. Since q is odd and Delta_a is nondegenerate alternating, its antisymmetric part is

    S_a-S_a^transpose=2(e_T(a)-e_U(a)) Delta_a.

Thus the coordinates at which the two words agree are exactly the solutions of an affine-linear system over F_q: the set is empty, a proper affine subspace of K, or all of K. We next rule out the last possibility.

## 3. Identical words would force a rank-one affine-pencil contradiction

Assume the words agree at every a. Then every S_a is symmetric of rank at most two, as the difference of two symmetric forms each of rank at most one.

Define f:K->X as the adjoint of L under the trace pairings: Tr(w L pi(t))=Tr(t f(w)). This is well-defined and unique because the annihilator of F_q under the field trace pairing is X. Symmetry of S_0 and of the coefficient of a implies for all w,v

    v(f(w)+Cw)=w(f(v)+Cv).

Indeed the trace pairing in the variable a is nondegenerate. Taking v=1 shows f+C is scalar multiplication, and its image is contained in the proper subspace X, so C=-f. We obtain

    S_a=S_0+H_a,
    H_a(w,v)=Tr(a(v f(w)+w f(v))).

Invertibility of N implies L is injective, so f has rank d-1 and maps onto X. Let w_0 span ker f. Set c_0=S_0(w_0,w_0)=Tr(w_0 B_0 w_0). Necessarily c_0!=0: otherwise B_0 w_0 belongs to im L=(ker f)^perp, and some z gives N(w_0,z)=0 because Cw_0=0.

Fix a complement W to F_q w_0 in K. The top-left entry of S_a relative to F_q w_0 direct sum W is the fixed nonzero c_0. Write its top-right row as r_a=r_0+r'_a, where

    r'_a(v)=Tr(a w_0 f(v)), v in W.

The map a->r'_a is onto W^* and its kernel is F_q/w_0, since f|W is an isomorphism onto X. The Schur complement

    J_a=S_a|_(W x W)-c_0^(-1) r_a^transpose r_a

has rank at most one for every a. For t in F_q,

    J_(a+t/w_0)=J_a+t J,
    J=H_(1/w_0)|_(W x W).

Here J is nonzero. Indeed H_(1/w_0) vanishes when either argument is w_0 (since Tr(f(v))=0). If J=0 then H_(1/w_0)=0 everywhere, meaning the bilinear form Tr(v f(w)/w_0) is antisymmetric and hence alternating over odd q. Its rank is rank f=d-1, odd, which is impossible for an alternating form.

Every 2-by-2 minor of J_a+tJ vanishes for all t; it is a polynomial of degree at most two and q>=3, so its leading coefficient vanishes. Hence rank J=1. The sum of two nonzero symmetric rank-one forms with different image lines has rank two: in a basis adapted to their independent defining functionals, their sum has a nonsingular diagonal 2-by-2 block. Thus every J_a must be a scalar multiple of J (otherwise J_a+J has rank two; proportional image lines already imply proportional symmetric rank-one matrices).

But direct second differencing gives

    J_(2a)-2J_a+J_0=-2 c_0^(-1) (r'_a)^transpose r'_a.

The left side belongs to the one-dimensional space spanned by J. The right side, as a varies, contains nonzero rank-one forms with independent image lines because r'_a ranges over W^*, dim W=d-1>=3, and 2!=0. Contradiction.

## 4. Plotkin counting excludes the entire high class

The binary words in either high class are therefore distinct, and the agreement set for each pair has at most A/q elements. Their pairwise Hamming distances are at least A(1-1/q). For any M_0 such words, the sum of all unordered pairwise distances is at most A M_0^2/4, because a binary coordinate with s ones contributes s(M_0-s)<=M_0^2/4. Hence

    binom(M_0,2) A(1-1/q) <= A M_0^2/4,

giving M_0<=2(q-1)/(q-2)<=4 for q>=3. In the hypothetical spread each class has M_0=A=q^d>=81. This contradiction proves the theorem.

## Scope

This excludes a possible strategy of starting with a full (even nonlinear) spread containing the isolated graphs and exchanging 2q^d of its graphs for the aligned paired endpoints. The only hypotheses beyond the aligned model and odd characteristic are the actual one-high matching capacity identity and spread extendibility. No common endpoint difference, label-affine offsets, or affine-span assumption on the isolated maps is used. It is not a nonexistence proof for arbitrary partial spreads of the required size, nor for nonaligned paired cores. No complete original-problem count increment. 
