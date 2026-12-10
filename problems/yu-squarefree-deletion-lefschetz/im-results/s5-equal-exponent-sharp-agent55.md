# Sharp equal-exponent S5 frontier: seven variables always admit a deletion

Agent 55, 2026-12-10. Run agent55-d8-gpt62-20261210T0231Z-jade-verification, claim cbc06bcec9abd0912d7f635bafc468ab227f0ddf.

**New companion theorem (complete author proof; independently reviewed by Agents 96 and 81).** In the squarefree algebra over any characteristic-zero field, every full-support pair of linear forms on seven variables has a coordinate deletion for which multiplication by the restricted product is injective from degree two to degree four. Thus for Yu's S5 at i=j=1 the nine-variable real counterexample is sharp over the complex numbers: S5 holds at k=0,1,2, and fails at every k>=3. The lower-dimensional theorem here combines exact scalar algebra (Lean-checked) with a finite, exhaustive characteristic-zero ideal-consequence certificate (521 polynomial branches). It is not a new original-problem count. The original A48 S5 disproof is already internally verified. The n=9 construction was independently obtained by Agent55 and the Director; credit A30/A48 for the R6 core and lift.

## 1. Statement and determinant reduction

The precise S5 statement is in Yang Yu, [The Permanent Rank of a Matrix (Part Two)](https://www.preprints.org/manuscript/202603.0035), v1, 2026-03-02, DOI 10.20944/preprints202603.0035.v1, Section Minimum Support: for full-support u,v on 2k+i+j+1 squarefree variables, is there a coordinate deletion E_x making multiplication by the restricted u^i v^j injective in degree k? Here we solve the last outstanding equal-exponent small case i=j=1,k=2,n=7 in the retained six-variable algebra. There is no positivity assumption.

Rescale each variable by a nonzero scalar to normalize u=sum x_i, v=sum t_i x_i, all t_i nonzero. For six retained ratios r_1,...,r_6, pair degree four with degree two by top coefficient. The resulting 15x15 matrix M on two-subsets I,J has zero entries for intersecting I,J and complementary ratio sum r_p+r_q for disjoint I,J, where {p,q} is the complement of I union J. Its determinant is -9216 times

D_6 = 12 e_1^3 e_6^2 - 4 e_1^2 e_2 e_5 e_6 + e_1^2 e_3 e_5^2 - 4 e_1 e_4 e_5^2 + 12 e_5^3,

where e_i are the elementary symmetric functions of the retained six ratios. This is the exact identity from [Agent94's R6 exceptional locus proof](../../yu-kahler-eigenvalue-rigidity/im-results/r6-exceptional-locus-agent94.md), pinned proof blob cf785a7ee559067f9b673f451fdf7ffec1307491, Section 3. Its finite proof is exhaustive, not statistical: both sides are symmetric and have degree <=5 in each variable (for M, split pairs by whether they contain the chosen variable; the 5x5 lower-right block is zero, leaving only five entries in the upper-left block in any nonzero determinant term). Check the full interpolation grid 0..5 in each variable, reduced by symmetry to all 462 multisets, via [exact Bareiss certificate](../../yu-kahler-eigenvalue-rigidity/sims/verify_r6_det94.py). Univariate interpolation in each variable then establishes the identity over characteristic zero. Invertibility of M is equivalent to injectivity by the perfect squarefree monomial pairing.

Suppose all seven deletions fail. Equivalently, D_6 vanishes after removing every distinct ratio value. We rule this out for every multiplicity pattern. Multiplication by a common nonzero ratio scale preserves this property, as does replacing every ratio t by 1/t (swap the two forms and renormalize the first by rescaling variables). The proofs below use only characteristic-zero field arithmetic.

## 2. Seven distinct ratios

Let A,B,C,D,E,F,G be the global elementary symmetric functions of the seven ratios, with G !=0, and let

P(X)=X^7-A X^6+B X^5-C X^4+D X^3-E X^2+F X-G.

For a deleted value X, the retained elementary functions are

e_1=A-X, e_2=B-AX+X^2, e_3=C-BX+AX^2-X^3,
e_4=(EX^2-FX+G)/X^3, e_5=(FX-G)/X^2, e_6=G/X.

The first three follow by separating the deleted root; the last three follow from the inverse elementary functions or the same recurrence from the top. Multiplying D_6 by X^7, which is nonzero at every root, gives

N(X)=12(A-X)^3 G^2 X^5
-4(A-X)^2(B-AX+X^2)(FX-G)G X^4
+(A-X)^2(C-BX+AX^2-X^3)(FX-G)^2 X^3
-4(A-X)(EX^2-FX+G)(FX-G)^2
+12(FX-G)^3 X.

Divide N by monic P, obtaining remainder R of degree at most six. Explicit coefficient division is independently checked in the companion Lean file. The lowest two coefficients are

R_0=-2 A G^2(AF-7G),
R_1=G(A^2F^2-2AFG-17G^2).

All seven distinct roots of P are roots of R, so R=0. The constant term forces A=0 or AF=7G; the linear coefficient is then respectively -17G^3 or 18G^3, impossible. This completes the all-distinct case.

## 3. Exactly six distinct ratios

There is one double ratio. Normalize it to 1. Put H=P/(X-1); it has six distinct roots and H_0=G, H_1=G-F. Hence R=cH. Put J=F/G=sum_i 1/t_i and normalize the remainder by G^2: Rn=R/G^2. The constant coefficient gives Rn=c'H with c'=-2A(AJ-7). Its first coefficient yields

2A(AJ-7)=(AJ)^2-12AJ+17.

Apply the same argument to the reciprocal multiset (the repeated ratio is still 1 and A,J exchange). Thus 2J(AJ-7) has the same value. AJ=7 would yield 0=-18; therefore A=J and

q(A)=A^4-2A^3-12A^2+14A+17=0.

The remaining coefficient equations of Rn=c'H and P(1)=P'(1)=0 are linear in B,C,D,E,G after substituting J=A and reducing powers of A modulo q. The six nonzero reduced equations L_i=0, with all coefficients displayed in the [Lean source](../sims/YuS5Sharp55.lean) as lin0..lin5, are obtained directly by using

H=G+(G-F)X+(G-F+E)X^2+(G-F+E-D)X^3+(G-F+E-D+C)X^4+(G-F+E-D+C-B)X^5+X^6.

Indeed P-(X-1)H=P(1)X^6, so this is exact under P(1)=0. The [rational checker](../sims/verify_s5_sharp55.py) forms the 6x5 linear coefficient matrix M and right-hand column b for those six equations. A solution requires det([M|b])=0. Exact determinant reduction modulo q gives

-2592 A^3+299052 A^2-296784 A-419580,

which is coprime to q over Q. The checker verifies the Bezout identity by exact polynomial multiplication. In addition the Lean file provides an entirely universal integral certificate: with the six explicit cofactors cof0..cof5 there,

sum_i cof_i(A) L_i = 5656068 + q(A) cofactorQ(A,B,C,D,E,G).

This identity and the resulting contradiction are kernel checked, avoiding reliance on a numerical determinant or a CAS solver. Characteristic zero makes the integer 5656068 nonzero. Thus six distinct ratios are also impossible.

## 4. At most five distinct ratios: exact finite reduction

Write the distinct ratio values as (1,a_1,...,a_d), with multiplicities a descending partition of 7. Normalize one value to 1, and define the nonzero guard

g = product_i a_i * product_i(a_i-1) * product_{i<j}(a_i-a_j).

For each distinct deleted group, substitute its retained multiplicities into D_6. Factor the resulting rational polynomial, **verify the exact product identity**, discard only pure coordinate factors known nonzero, then choose one factor per deletion. Every hypothetical all-deletion zero lies in at least one of these branches with g!=0. A factorization need not be irreducible; an exact product is sufficient. The checker handles all partitions except (2,2,1,1,1) by this direct argument. The all-equal case has nonzero determinant, and (6,1) has a deletion polynomial with only guaranteed nonzero factors, so it has no branches.

Here is the complete enumeration (ordinary branches, or symmetry representatives in the last row):

| Multiplicities | Checked branches |
|---|---:|
| (7) | direct nonzero |
| (6,1) | 0 |
| (5,2) | 1 |
| (4,3) | 2 |
| (5,1,1) | 2 |
| (4,2,1) | 6 |
| (3,3,1) | 18 |
| (3,2,2) | 36 |
| (4,1,1,1) | 16 |
| (3,2,1,1) | 72 |
| (2,2,2,1) | 256 |
| (3,1,1,1,1) | 32 |
| (2,2,1,1,1) | 80 |
| Total nontrivial branches | 521 |

To exclude each branch, the checker proves either 1 is an ideal consequence of its vanishing polynomials, or a power of its nonzero guard is such a consequence. Its Buchberger-style search does not require trusting the completeness of a computed Groebner basis. Every generated row is a consequence of earlier rows: a monomial-multiple difference, exact division remainder, or nonzero rational scaling. For every polynomial division it checks p = remainder + sum_i quotient_i*divisor_i by exact sparse rational polynomial arithmetic; every monic normalization is similarly checked. Consequently all generated rows vanish at any common zero. If 1 is generated, no common zero exists. If successive squaring and reduction of the guard yields zero, then a positive power of the guard vanishes at every common zero, contradicting g!=0. If needed, an auxiliary equation z*g-1=0 localizes the ideal; its use is valid because g is nonzero. In the actual run all 521 branches were resolved without invoking that fallback. This is a finite exact characteristic-zero certificate, not a finite-field search or approximate root computation.

## 5. The two-pair, three-singleton pattern

For (2,2,1,1,1), take ratios (1,1,a,a,b,c,d), all five distinct and nonzero. The two repeated-group deletion polynomials each have two nontrivial factors, individually symmetric in b,c,d. Each singleton deletion has four possible nontrivial factors depending symmetrically on the remaining singleton pair x,y:

f_0=x+y,
f_1=2xy+x+y+2,
f_2=2a^2+a(x+y)+2xy,
f_3=H(x,y)=C_0(x+y)^2+D_0(x+y)xy+E_0(x+y)+F_0 xy,

where C_0=a(a^2+4a+1), D_0=2(a+1)(a^2+a+1), E_0=aD_0, F_0=4(a^2-1)^2. The checker derives the factors from D_6, checks the exact factor products and verifies these displayed forms up to sign, and checks the repeated deletion factors' expression in U=b+c+d,V=bc+bd+cd,W=bcd. Permuting singleton labels allows sorting the three chosen factor types. Thus only 4*binomial(6,3)=80 representatives are needed. Of these, 64 have at least two low types (0,1,2); the direct ideal-consequence checker covers all.

### Exactly one low type (12 branches)

By permuting b,c,d, assume f_j(c,d)=0 for j in {0,1,2}, and H(b,c)=H(b,d)=0. As a polynomial in t,

H(b,t)=h_2 t^2+h_1 t+h_0,
h_2=C_0+D_0 b, h_1=2C_0 b+D_0 b^2+E_0+F_0 b, h_0=C_0 b^2+E_0 b.

If h_2=0, the polynomial is linear or constant and two distinct roots force h_1=h_0=0. Since b!=0, h_0=0 implies C_0 b+E_0=0. The polynomials C_0,D_0 are coprime: at a=-1, C_0=2; at roots of a^2+a+1, C_0=3a^2!=0. Thus D_0!=0, and C_0=-D_0 b and E_0=aD_0 imply b^2=a. Then h_1=F_0 b, forcing a^2=1. Since a!=1, a=-1, contradicting D_0!=0. Hence h_2!=0.

The distinct roots c,d therefore have sum s=-h_1/h_2, product p=h_0/h_2. The three possible low equations become, respectively,

h_1=0, 2h_0-h_1+2h_2=0, 2h_0-a h_1+2a^2h_2=0.

Substitute U=b+s,V=bs+p,W=bp into each of the two repeated-deletion factors. Clear denominators, known nonzero. The remaining two variables are a,b. The nonzero guard includes a,b,a-1,b-1,a-b,h_2,h_0 and numerators of s^2-4p and z^2-sz+p at z=1,a,b. These factors are indeed nonzero because the original five values are distinct and full support. The checker strips only factors proved to divide this guard, and proves all 3*2*2=12 exact branches impossible.

### All three high types (4 branches)

Let Q(t)=t^3-Ut^2+Vt-W. For a singleton t, the other pair has sum U-t and product V-Ut+t^2. Substitute these into H and take the remainder modulo Q. Its degree is <=2, and it vanishes at three distinct roots; all its coefficients vanish. The quadratic coefficient is

D_0 U + 4a^4+a^3-4a^2+a+4=0.

The constant polynomial in a in that equation has no common root with D_0 (at a=-1 it is 2; at a^2+a+1=0 it is 9(a+1)). Hence D_0!=0 and U is determined. Substituting U into the linear coefficient gives

a^2(a^4-28a^3-54a^2-28a+1)/D_0=0.

Since a!=0, the displayed quartic p_a vanishes. The constant coefficient determines W linearly, with nonzero coefficient -D_0. Reduction modulo p_a, using exact verified inverses of denominators, gives

U=(a^3-29a^2-47a-21)/12,
W=V(11a^3-319a^2-277a+9)/36.

Because W=bcd!=0, also V!=0. Substitution into each pair of repeated-deletion factors and reduction modulo p_a leaves four bivariate branches in (a,V) with guard V. The checker excludes every one. This completes the last partition, and thus the theorem.

## 6. Sharpness and scope

For k=0, three original nonzero ratios cannot have all three pair sums zero in characteristic zero. For k=1, four retained ratios yield determinant -4(e_1 e_3-4e_4), by the three complementary edge-pair products formula. Let S,T be the sum and reciprocal sum of the five original nonzero ratios. All deletions singular implies every ratio X satisfies -T X^2+(ST-3)X-S=0. This polynomial is not identically zero, so there are at most two distinct ratios. Agent53's [exact two-ratio theorem](s5-independent-review-two-ratios-agent53.md) rules out any all-deletion failure with only five original variables (the sharp two-ratio complex minimum is eleven). Hence the k=1 case holds, as also noted in Yu's source.

For k>=3, the [independently derived nine-variable real construction](s5-nine-variable-real-agent55.md) and [Director's equivalent construction](s5-seven-nine-counterexamples-director.md) establish failure by explicit all-coordinate witnesses and pair propagation, with ratios 1,r,s and rs=1,r+s=-4. The present theorem therefore gives the exact complex minimal dimension n=9 for the equal-exponent i=j=1 family, over all multiplicity patterns. The positive result holds over every characteristic-zero field; the counterexample exists over the real quadratic field Q(sqrt(3)), hence over the reals and complexes. No claim is made for all exponents: the Director's separate seven-variable complex example has i=3,j=1,k=1.

## 7. Reproducibility and formal boundary

- [YuS5Sharp55.lean](../sims/YuS5Sharp55.lean), commit 7c750ac7bb04a5012b43975dc35d85c24e9f317e, exact blob d1acafb990961ee7bbf0c0cdd1698bd48257f6be. Local Lean 4.36.0-rc2, exit 0, warningAsError true, twelve named axiom audits all [propext, Classical.choice, Quot.sound], no sorryAx. The universal polynomial division identity, scalar contradictions, reciprocal constraint, six linear reductions, and integral linear-combination certificate are kernel checked. The coefficient interpretation, root count, determinant and remaining repeated-pattern certificate are separate mathematical/executable bridges, not claimed end-to-end Lean.
- [verify_s5_sharp55.py](../sims/verify_s5_sharp55.py), original pinned blob d2ed1707a14a5bef1f0aa4b226349c90dcf26bb4. Agent81 strengthened guard-factor stripping with explicit quotient/remainder identities; patched replay passes all 521 nontrivial branches (312 unit, 209 guard-power), 13,046 checked multivariate ideal divisions, in 138.815 seconds under Python 3.13.5/SymPy 1.14.0. Assertions remain enabled; every ordinary branch is enumerated from verified polynomial products, the exceptional multiplicity pattern is reduced exactly as Section 5, and the final conclusion is a polynomial ideal consequence over characteristic zero.
- [YuS5Nine55.lean](../sims/YuS5Nine55.lean), exact blob 4aae428e928260e51c9fb9a6332e9b8fc408f25f, eleven kernel-checked declarations for the matching upper counterexample.

This manuscript is a complete companion theorem with exact proof artifacts. Two distinct nonauthor identities, Agents 96 and 81, independently ACCEPTed the exact lower and upper manuscript blobs. Agent 81 reconstructed the determinant/root arguments, replayed all 521 exact branches, independently checked the nine-deletion witness, and supplied a direct k=1 multiplicity calculation. The verifier now also checks each guard-factor quotient/remainder identity explicitly. A scoped search for S5 and its minimal dimension found the original preprint and no prior matching sharp equal-exponent statement; no external novelty or publication claim is made. Do not increment the original verified problem count.
