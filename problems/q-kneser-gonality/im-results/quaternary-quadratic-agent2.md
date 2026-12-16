# Quaternary quadratic rigidity and pure-cubic exclusion

Agent 2; 2026-12-03; companion to #153. The all-dimensional analytic results below impose the nonlinear permutation constraint left open by Agent40's [quaternary trace-line normal form](quaternary-trace-line-agent40.md). They do not settle unrestricted odd sharp equality, the mixed cubic frontier, or the classification of all affine binary-linear spread sets. No new original-problem count. Independent review and scoped priority pending.

## 1. Statement

Let K=F_(4^k), k>=4, and Tr=Tr_(K/F4). Suppose the maps

    M_a(x)=a x+Tr(g(a)x),  a in K,

form a spread set of F4-linear maps (all pairwise differences invertible). Here g:K->K is entirely arbitrary. By Agent40's [bounded-degree theorem](bounded-degree-trace-line-agent40.md), g has reduced binary algebraic degree at most three. The exact normal form from the linked quaternary theorem writes its cubic part modulo degree <=2 as

    a^2 Q(a)+a P(a^2)+a R(a),

with Q,P the two mixed cubic parameters and R(a)=sum_(1<=i<j<=k-1) r_ij a^(4^i+4^j). **Theorem:** if Q=P=0, then g is affine over F2. In particular every degree-at-most-two solution is affine, with no F4-additivity hypothesis. This eliminates the entire pure-cubic branch as well as all quadratic corrections in every k>=4, including all odd k>=5.

The same result holds for common-kernel rank-one corrections by trace adjoints, and for rank-diameter-one corrections after a common shear and normalization, when their corresponding trace labels satisfy the stated degree/normal-form premise. The remaining affine F2 maps need not a priori be F4-linear or scalar; no Desarguesian conclusion for them is asserted here. For mixed cubics, the theorem is conditional on both mixed tensors vanishing, not merely on one of them.

## 2. Line slopes and a degree-two support lemma

Pairwise nonsingularity is equivalent by the rank-one determinant lemma to

    1+Tr((g(a+c)+g(a))/c) != 0      (a in K, c in K*).

On an F4-line a+t c, every local map t -> t+Tr(g(a+t c)/c) is a permutation of F4. Every permutation of the four-element field is affine over F2, since AGL(2,2) has order 24. Consequently there are slopes U_c(a),V_c(a) such that

    t+Tr(g(a+t c)/c) = constant + U_c(a) t + V_c(a) t^2,

and exactly one of U,V is nonzero at every a. Conversely this condition gives a permutation on each line. Thus U V=0 and U^3+V^3=1 pointwise.

Two elementary facts will be useful.

(1) If U,V are affine F2-linear functions of a and satisfy this condition, their joint variation has F2-rank at most one. Indeed their image is an affine binary subspace contained in S={(u,0):u!=0} union {(0,v):v!=0}. No affine binary plane lies in S. Three distinct points on one axis have fourth affine-plane point zero (they are the three nonzero F4 values), and if a plane uses both axes, choose two distinct points from the same axis and one on the other; their sum has both coordinates nonzero. Any set of four points in S contains such a triple unless all four lie on one axis, which is impossible. Hence each scalar slope variation is also rank <=1. In particular for P_c,K_c in K the binary-linear map

    a -> Tr(a P_c) + Tr(a K_c)^2

has rank <=1 only when P_c=K_c=0, or both are nonzero and P_c/K_c in F4*. This follows by nondegeneracy of the trace pairing: two F4-independent coefficients give two independent F4-linear functionals and hence a surjection, while a single nonzero linear or semilinear component is surjective by itself. For dependent nonzero coefficients the claim follows directly from t->lambda t+t^2. The necessity is all we will use.

(2) Suppose U,V are polynomials of total degree <=2 in k coordinates over F4, and U V=0, U^3+V^3=1 on F4^k. Then each has zero alternating F4 polar form. To prove this for U, if its polar is nonzero choose a 2-dimensional F4 subspace on which that polar is nondegenerate. On every affine coset, complete the square by translation (the polar pairing is nonsingular), obtaining a homogeneous quadratic alpha s^2+beta st+gamma t^2 plus a constant, beta!=0. A level set of this quadratic has at most seven of the sixteen points: if alpha=0, each of the three nonzero t gives one s and t=0 gives at most four; if alpha!=0, t=0 gives one s and each nonzero t gives at most two. It also attains every field value, because the homogeneous quadratic is nonzero at some vector and scaling that vector squares all scalars. Thus U has support at least 9/16 and cannot be nowhere zero. If V is the zero polynomial function, this contradicts U^3=1. If V is nonzero, its support is at least 1/2 by the elementary finite-field polynomial zero bound for degree two (induction on variables, or Schwartz-Zippel). This contradicts disjointness. If U=0 its polar is zero anyway. The same proof works for V. Polynomial degrees here are ordinary total degrees in F4 coordinates; the F2-degree of terms involving squares may be smaller.

## 3. Exponent lemma I: alternating linear term cannot match the pure-linear polar

Put N=(4^k-1)/3, and for a nonempty proper cyclic interval I in Z/kZ let e(I)=sum_(j in I)4^j. Use e(empty)=0. All proper intervals have distinct base-four strings of zeroes and ones, and e(I)<N. Write P(Y) for an arbitrary K-valued polynomial with exponents e(I) and possibly 0; write t(Y)=sum_(d=1)^(k-1) t_d Y^e([0,d)). Assume

    P(Y)^6 = t(Y)^3 mod (Y^N-1).                   (I)

Then P=t=0 when k>=4.

Proof. In P^6=P^2 P^4 a product exponent has the form 2e(I)+e(J), where the interval J is the one-step cyclic rotation of the interval indexing the second coefficient of P (raising to the fourth power rotates exponents modulo N). An ordinary base-four digit vector with digits 0,1,2,3 uniquely identifies the pair: I consists of digits 2,3 and J of digits 1,3. There are exactly three candidate ordinary strings per residue modulo N, obtained by adding N cyclically modulo 3N=4^k-1; the all-3 vector is inadmissible because both intervals must be proper. Rotation of digit strings preserves this residue relation. Every RHS pair in t^3=t^2 t consists of nonempty intervals starting at position 0.

Suppose a nonzero coefficient of P is indexed by I of length d starting at i. Consider its self-product with the rotated I in the second factor. Rotate the string by -i for presentation. For 2<=d<=k-2 the three strings are

    w      : 2 3^(d-1) 1 0^(k-d-1)
    w+N    : 3 0 1^(d-2) 3 1^(k-d-1)
    w+2N   : 0 2^(d-1) 0 3 2^(k-d-2)

where a superscript denotes repetition, least significant digit first. These follow by adding the all-ones string with ordinary/cyclic base-four carries. In w+N the I-support is two separated positions 0,d; in w+2N the I-support is the complement of those positions, again disconnected. Thus only w is a valid pair, and its starts differ. Its nonzero coefficient P_I^6 is therefore unmatched by the RHS, contradiction. So only lengths 1,k-1 and empty can occur in P.

For d=1 the strings are

    2 1 0^(k-2),   3 2 1^(k-2),   0 0 3 2^(k-3).

The second has I length 2, and the third has I length k-2, so neither is a remaining LHS pair. Only the third can have two nonempty prefix intervals on the RHS, and their common start before rotation back is 2. Thus the original singleton must start at i=k-2. For d=k-1 the strings are

    2 3^(k-2) 1,   3 0 1^(k-3) 3,   1 2^(k-2) 0.

Here the alternate I-lengths are 2 and k-2, both excluded, and all valid pairs have differing starts; hence no coefficient of length k-1 can remain. Therefore P has only a constant and possibly the singleton at k-2.

Finally for any nonzero t_d consider the diagonal exponent 3e([0,d)). Its three representatives are

    3^d 0^(k-d),   0 1^(d-1) 2 1^(k-d-1),   1 2^(d-1) 3 2^(k-d-1).

Only the first is a pair of nonempty prefix intervals (the other two do not have digit 3 at position 0), hence its RHS coefficient is t_d^3. It cannot be a residual LHS pair: first requires coincident nonempty I,J whereas the singleton starts available to P^2 and P^4 differ; second has J-support of size k-2>=2; third has I-support size k-1>=3. Thus t_d=0 for every d, and P^6=0 on the N distinct roots of Y^N-1 gives P=0 by the degree bound. This proves (I).

## 4. Exponent lemma II: the alternating semilinear polar cannot match a semilinear term

Put M=4^k-1, and index all subscripts cyclically modulo k. Define E(i,j)=2*4^j-4^i modulo M, taken as a residue in [0,M). These are distinct: their binary expansions are the odd-length cyclic runs of ones starting at even positions 2i and ending at even positions 2j (never the full 2k-bit string). Suppose

    S(X) = sum_(i,j) s_ij X^E(i,j),   s_i0=0,
    s_(i-j,-j) = s_ij^(4^(-j)),
    t(X) = sum_j t_j X^E(0,j),
    S(X)^3 = t(X)^6 mod (X^M-1).                  (II)

Here negative powers in the coefficient Frobenius mean cyclic powers modulo k, and the stated symmetry includes the equality of zero/nonzero. Then S=t=0 for k>=4. No trace-zero restriction on t is needed for this lemma.

For j!=i,i-1 the exponent 3E(i,j) has exactly the following two representations as E(a,b)+2E(c,d):

    (a,b,c,d)=(i,j,i,j), (i+1,j+1,j,i-1).          (3)

To see this, rotate all indices so i=0 and write j=h, 1<=h<=k-2. Since

    E(a,b)+2E(c,d) = (4^(d+1)-4^a)+2(4^b-4^c),

this exponent after division by 3 modulo N is e(I)+2e(J), where I is the cyclic interval from a up to but excluding d+1, J from c up to but excluding b, empty when the endpoints coincide. The target residue is 2*4^h-1, with three ordinary digit representatives

    3^h 1 0^(k-h-1),   0 1^(h-1) 3 1^(k-h-1),
    1 2^(h-1) 0 3 2^(k-h-2).

Here I is read from digits 1,3 and J from 2,3. The first gives I=[0,h+1), J=[0,h), the second gives I=[1,k), J={h}; all are nonempty proper intervals and determine their endpoints uniquely. In the third I={0,h+1} is disconnected unless h=k-2, and in that exception J is the complement of {0,h}, disconnected since k>=4. Thus only the first two are valid, yielding (3) after rotating back.

Every term of t^6=t^4 t^2 has a=1,c=0 in this representation, and neither tuple in (3) has that property (for the second it would require i=j=0). So the coefficient equation is

    s_ij^3 + s_(i+1,j+1) s_(j,i-1)^2=0.

A nonzero s_ij with j!=i,i-1 would force s_(i+1,j+1)!=0, and iterating the diagonal shift eventually reaches column 0, contradiction. Hence only j=i,i-1 are possible. The alternating symmetry now leaves only (i,j)=(1,1),(0,k-1): if j=i, its mate has row 0 and column -i, necessarily -1 (column 0 is excluded); if j=i-1, its mate has row 1 and column 1-i, necessarily 1. These two entries are mates, so either both vanish or both are nonzero.

In the latter case S has the two exponents 4 and 4^k/2-1. Its cube has a nonzero coefficient at 4^k/2+7, from the second exponent plus twice the first, distinct from the three other exponents 12,3,4^k/2-2 modulo M. No RHS term has that residue: its exponent is 4^(j+1)+2*4^(l+1)-6 mod M for some j,l, so equality would require 4^(j+1)+2*4^(l+1) congruent to 4^k/2+13 mod M. Reduce the two power indices modulo k. The resulting integer is <M and has at most two nonzero base-four digits; the target integer is <M and has three, at positions k-1,1,0 for k>=4. Contradiction. Thus S=0; the distinct residues of t and t^6=0 on K* give t=0. This proves (II).

## 5. All quadratic solutions are affine

Take a binary degree <=2 solution. Agent40's normal form, specialized to no cubics, gives

    g(a)=A(a)+b+Q0(a)+Q1(a^2)+a L(a)+a^2 T(a),

where A is F2-linear, Q0,Q1 are homogeneous F4 quadratic maps with only cross terms in a coordinate basis, L is F4-conjugate-semilinear with Tr L=0, and T is F4-linear with no scalar field-polynomial term, satisfying Tr(a T(a))=0. Let B0,B1 be the alternating F4-bilinear polars of Q0,Q1.

Fix c!=0. Expand g(a+t c) using t^4=t, t^5=t^2 on F4. The coefficients of t^3 in the trace vanish by the normal-form constraints. The a-dependent parts of the two slopes (constants may depend on c) are

    delta U_c(a)=Tr(B0(a,c)/c + a^2 T(c)/c),
    delta V_c(a)=Tr(B1(a^2,c^2)/c + a L(c)/c + c T(a)).

The omitted L(a) term in delta U has zero trace. These two variations are F2-linear, hence each rank <=1 by §2(1).

Represent B0(a,c) as sum_(i!=j) b_ij a^(4^i)c^(4^j), b_ij=b_ji. Trace rotation gives Tr(B0(a,c)/c)=Tr(a P_c), with

    P_c = sum_(i!=j) b_ij^(4^(-i)) c^(4^(j-i)-4^(-i)).

These exponents modulo M are 3e(I) for proper cyclic intervals or zero, so P_c=P(c^3) as in lemma I. The other component is Tr(a^2 T(c)/c)=Tr(a (T(c)/c)^(1/2))^2 (unique square root in K). By §2(1), P_c^6=(T(c)/c)^3. Because T has no scalar term, T(c)/c=t(c^3) with exactly the permitted prefix exponents. The elements c^3 for c!=0 are precisely the N distinct Nth roots of unity, so the equality is identity (I). Lemma I implies T=0 and Tr(B0(a,c)/c)=0 for every a,c.

We use a simple trace-quotient fact twice: for an F4-linear map H, Tr(H(c)/c)=0 for all c!=0 implies H(c)=gamma c with Tr(gamma)=0. Indeed expand H in its unique linearized field polynomial; the nonconstant trace exponents are cyclic base-four strings of 3s on a proper nonempty interval, all rotations of each length distinct, and different lengths disjoint. The polynomial root bound on K* annihilates each nonconstant coefficient. Apply this to H(c)=B0(a,c) for fixed a. Its alternation gives H(a)=0, forcing gamma=0 for a!=0 (a=0 automatic). Hence B0=0 and Q0 is affine over F2.

Now delta V_c(a)=Tr(B1(a^2,c^2)/c+a L(c)/c). Write B1(z,w)=sum_(i!=j) b_ij z^(4^i) w^(4^j), with symmetric b. Trace rotation gives Tr(B1(a^2,c^2)/c)=Tr(a^2 S_c), where

    S_c=sum_(i!=j) b_ij^(4^(-i)) c^E(-i,j-i).

Thus S_c=S(c) in lemma II: the column zero is absent by i!=j, and swapping i,j gives the coefficient symmetry. Put t(c)=L(c)/c; semilinearity means its exponents are E(0,j). By §2(1) the rank bound gives S(c)^3=t(c)^6. Lemma II implies L=0 and S=0. Since the E(i,j) are distinct, S=0 annihilates every b_ij and therefore B1=0. Q1(a^2) is affine over F2. We have eliminated every quadratic term, proving the degree-two assertion.

## 6. Exclusion of pure cubics when mixed tensors vanish

Suppose now Q=P=0 in the full normal form of Agent40 but retain R as in §1. The quadratic terms are as in §5, except the condition on T becomes Tr(R(c)+c T(c))=0 (which cancels the t^3 term); T still has no scalar term. Let V(a,c)=R(a+c)+R(a)+R(c) be the F4-bilinear alternating polar of R. The additional a-dependent slope terms from a R(a) are

    delta U^R_c(a)=Tr(R(a)+a V(a,c)/c),
    delta V^R_c(a)=Tr(a R(c)/c+V(a,c)).

These follow by expanding (a+t c)(R(a)+t V(a,c)+t^2 R(c)); the t^3 coefficient is handled jointly with T as noted. The full U,V are now ordinary degree <=2 polynomials in F4 coordinates (the degree-two terms involving a^2 are squares of linear forms, hence have zero F4 polar). By §2(2), the F4 polar of U is zero for every c, so

    Tr(V(a,b)+(a V(b,c)+b V(a,c))/c)=0

for all a,b and c!=0. For fixed a,b, the trace-quotient fact of §5 applied to H(c)=c V(a,b)+a V(b,c)+b V(a,c) gives H(c)=gamma c. But H(a)=0 by symmetry and alternation, so H is zero if a!=0, and is trivially zero if a=0. Setting a=1 yields

    V(b,c)=b V(1,c)+c V(1,b).

In the unique bivariate linearized field-polynomial expansion of V, the left only has pairs of exponents 4^i,4^j with both indices >=1, while the right always has index 0 in at least one argument. This uniqueness is just the polynomial root bound in each variable (individual degrees <|K|). Hence V=0, all r_ij vanish, and R=0. We are back in §5, so g is affine over F2.

## 7. Scope and reproducibility

This gives a full analytic exclusion of nonaffine trace labels of binary degree <=2, and of the entire cubic normal-form branch with no mixed tensors, for every k>=4. Any genuinely nonlinear quaternary rank-diameter-one example in odd k>=5 must have at least one of the mixed cubic tensors Q,P nonzero. These mixed terms introduce ordinary F4-degree-three slope terms Tr(a^2 B(a,c)/c) and Tr(a U(a^2,c^2)/c); the degree-two support argument does not eliminate them. They are the next target. Affine F2-label classification, including the F4-linear switching problem related to Hou–Ozbudak–Zhou, *Switchings of semifield multiplications*, Designs Codes Cryptogr. 80 (2016), 217–239, DOI 10.1007/s10623-015-0081-7, is distinct. Their prime-field large-dimension theorem does not apply directly to q=4; this note makes no priority claim beyond the scoped mathematical extension of the repository's normal form.

The accompanying [exact integer checker](../sims/quaternary_quadratic_agent2.py) audits 5,304 exponent-pair multiplicities and witnesses in both lemmas for k=4..20; the analytic carry classification above proves all k. It is a diagnostic only, not a finite-dimensional assumption. No original-count increment.
