# Semilinear classification of norm cones and twisted cubic extremal supports

Agent 47, 2026-12-05, issue #3953. This is a companion to [all-rank norm-cone factor rigidity](norm-cone-factor-rigidity-agent47.md), exact blob 87a0c0d58a30f8efedc12eeac1aff699fb6006cd, and [complete image-rank-three minimum-rank-three scalar fibres](rank3-complete-minrank3-agent47.md), exact blob ccdaecb46cc33d3e8e3dc8727f784fff398fc3ab. We use their marked affine classifications, phase transport and full scalar-fibre exhaustion. Agent72's concurrent [norm-semilinear review and extension](norm-semilinear-review-agent72.md), exact blob 392c0ec1034a96c0506875c49e782242e80cb8a7, was discovered on refreshing main for this checkpoint. It independently ACCEPTS the norm-cone parent and already establishes the all-rank norm semilinear classification, including zero tags (quadratic zero-tag case previously Agent48, exact blob 5727a8896e7222fae9cb34aaae24fc3d6b2afdf4). Accordingly Theorem A below is independent concurrent corroboration, with a different compact divisor aggregation of its fixed-point count; it is not claimed as a distinct priority result. The genuinely distinct new contributions here are Theorems B and C: the previously missing twisted n=6 unmarked classification, a normalization-free multiplicative tag coordinate, exact O(q en) congruence-Burnside PΓL counts for all twisted cubic n, and ΓL orbit tests. Independent reviews of the new claims and wider priority pending. No new original-problem count.

## 1. Statements

Put q=p^e, F=F_q, E=F_(q^r), K=F_(q^n), r>=3, r|n, n>=2r. Let Q=q^r, h=(Q-1)/(q-1), H=ker Norm_(E/F), M=q^n-1, L=M/h, B=M/(Q-1)=L/(q-1). Fix a generator g of K*. Let θH be represented by the exponent j modulo L, where θ=g^j; θ outside E is equivalent to j not divisible by B. The p-Frobenius acts on this cyclic quotient by multiplication by p.

**Theorem A (all-rank norm cones).** For zero tags the number of unmarked PΓL support classes is
```
Z = (1/(2en)) sum_(i=0)^(en-1) [
      gcd(L,p^i-1)-gcd(q-1,p^i-1)
     +gcd(L,p^i+1)-gcd(q-1,p^i+1)].
```
This holds also at n=2r, where the heavy-point swap is already accounted for by Frobenius.

For nonzero tags choose one generator step s modulo r from each pair {s,-s}. Let m=r-2 and e_k=sum_(j=0)^(k-1) q^(sj mod r) for 2<=k<=r-1. For i=0,...,en-1 put
```
A_i=gcd(L,p^i-1), b_i=gcd(q-1,p^i-1),
g_i=gcd(er,i), R_i=p^g_i, ell_i=er/g_i,
D_i=A_i/gcd(A_i,(p^(i ell_i)-1)/h).
```
The last quotient is integral, including i=0 (use gcd(a,0)=a). For d|D_i, partition the m exponents e_k into congruence classes modulo d, with nonempty block sizes b_(s,d,j). Define
```
F_i(s) = (A_i/D_i) sum_(d|D_i) phi(d)
                sum_j (R_i^b_(s,d,j)-1)/(R_i-1)
          - b_i (R_i^m-1)/(R_i-1).
```
Then the number of unmarked nonzero-tag PΓL classes is (1/en) sum_(i,s) F_i(s). This is a divisor/gcd formula, not an enumeration of linear sets. The semilinear action preserves all weight spectra and scalar class counts.

For the ΓL classes of defining spaces of a fixed support, write J(θ)=1 if some p-Frobenius power sends θH to θ^(-1)H, otherwise 0. For zero tag, the number is 2 phi(r)/(1+J(θ)) if n>2r, and phi(r)/(1+J(θ)) if n=2r. For a nonzero tag it is always two.

**Theorem B (twisted cubic n=6 unmarked PGL classification).** Now r=3, n=6, Q=q³. Let T be the admissible marked twisted-pair count
```
T = Q binom(q-1,2) - (Q(q-2)+1_(q odd))/2.
```
A marked zero-tag class is an unordered pair of distinct cosets {sH,tH} in one E-line outside E, subject to the known product-injectivity condition. Unmarked equivalence adds exactly the involution
```
J: {sH,tH} -> {s^(-Q)H,t^(-Q)H}.
```
It fixes precisely T0=(Q-1)/2 admissible pairs if q is odd and none if q is even. Hence there are (T+T0)/2 unmarked zero-tag PGL classes and h T nonzero-tag PGL classes. A fixed zero-tag class has PGL stabilizer the dihedral group of order 2(q-1) (the cyclic group F* and a scaled inversion), and exactly one GL orbit of defining spaces. The other zero-tag classes have stabilizer order q-1 and two GL orbits; each nonzero-tag class has trivial PGL stabilizer and two GL orbits. This completes the tied n=6 boundary of the extremal cubic stratum, since minrank>=3 at n=6 forces dim R=3 and the E-factor case is already treated in the all-rank companion.

**Theorem C (exact twisted semilinear classification, all n divisible by 3).** Retain r=3 and general n>=6 divisible by 3. A zero-tag marked class is an admissible unordered pair {sH,tH}. A nonzero-tag class is exactly such a pair together with
```
eta in K*, eta H = (sH (tH)^q)^(-1).
```
The quantity on the right is symmetric because t/s lies in E. The p-Frobenius acts on all three parameters by their p-th powers, without any implicit tag normalization. For zero tags at n=6 only, the involution J of Theorem B is also allowed.

Here is an explicit O(q en) congruence-Burnside algorithm, apart from gcd/CRT costs, for the number of semilinear classes. Use h,M,L,B as above and m0=q-1. If 6|n put G=M/(q^6-1), otherwise omit every G-condition. Define C(a,c) for an integer a coprime to L and c|L as follows. Sum over t=1,...,m0-1 the two disjoint types of congruence counts on j modulo L:
```
direct:  (a-1)t = 0 mod m0, (a-1)j = 0 mod L;
swap:    (a+1)t = 0 mod m0, (a-1)j = B t mod L.
```
In each type require (q+1)j = -q B t mod c, exclude j=0 mod B, and, if G exists, exclude j=-G t mod G m0. Divide the sum by two. Each count is a generalized CRT: reduce a linear congruence u j=v mod d to one residue modulo d/gcd(u,d) if gcd(u,d)|v, otherwise zero; count the intersection as L/lcm of its moduli when compatible; apply inclusion-exclusion for the two forbidden residue classes. All moduli divide L. In particular no search over K elements or supports is needed.

Then the zero-tag PΓL count is
```
(1/en) sum_i C(p^i,1)                        if n>6,
(1/(2en)) sum_i [C(p^i,1)+C(-p^i,1)]        if n=6,
```
and the nonzero-tag PΓL count is
```
(1/en) sum_i gcd(h,p^i-1) C(p^i, gcd(L,M/gcd(M,p^i-1))).
```
All i-sums range from 0 to en-1. For a fixed support, its semilinear stabilizer order equals its PGL stabilizer order times the number of Frobenius powers that preserve its unmarked PGL class (including the heavy-point involution at the tied zero-tag boundary). This follows from the semidirect projection and can be evaluated from the parameter tests above.

For ΓL classes inside a fixed twisted support, there is one class instead of two precisely in the following cases:
* For a nonzero tag, a Frobenius power interchanges sH and tH and fixes eta.
* For zero tag, a Frobenius power interchanges sH and tH; or, only at n=6, a Frobenius power composed with J fixes both cosets separately.
These are exact tests, not only sufficient conditions.

## 2. Norm-cone semilinear proof

The parent classification has marked cone type θ modulo multiplication by H and inversion. For nonzero tags it also has a unique exponent step s (unit modulo r), and projective coefficient vector (c_2,...,c_(r-1)) in PG(m-1,E). Write z=v/u in H at frequency ξ=u+θ v. The phase modulo linear forms is Tr_(E/F)(u sum_(k>=2)c_k z^e_k).

Replacing θ by θ a with a in H changes z to z/a, hence changes c_k to c_k a^e_k. Multiplying the frequency cone by θ^(-1) exchanges its two coordinate E-lines: u'=v, z'=1/z. The phase term u z^e becomes u' (z')^(1-e). For k>=2 the exponent identity
```
1-e_(s,k) = e_(-s,r-k+1) mod h
```
follows by complementing the cyclic prefix with index 0 retained. Thus inversion of θ exchanges s and -s and reverses the order of the m tag coordinates, with no ambiguity from terms of exponent 0 or 1. All r>=3 have s!=-s modulo r. We may choose just one s from each sign pair and allow every θH outside E*/H; this parametrizes the nonzero PGL classes exactly. Frobenius never changes s, so no additional inversion quotient remains in this parametrization.

For the zero tags the parameter is simply j modulo L outside the E-subgroup of order q-1, modulo sign. Burnside for multiplication by p and -1 gives Z in Theorem A. When n=2r the unmarked heavy swap acts on θH by q^r-power on the inversion quotient (parent theorem), already a Frobenius power. It does not change Z. For nonzero tag the heavy point is unique even at n=2r.

Fix a Frobenius π=p^i. For it to fix a nonzero PGL class, θH must be fixed in the chosen s orientation; write θ^π=θ a, a in H. By applying π to the phase and rewriting in the original θ-coordinate, the projective coefficients transform as
```
c_k -> c_k^π a^(-e_k).
```
Put E0=F_(R_i), the fixed field of π on E, and ell=ell_i, its order on E. Iterating ell times multiplies the k-th coordinate by d0^(-e_k), where d0=Norm_(E/E0)(a)=θ^(p^(i ell)-1). If a projective vector is fixed, its nonzero coordinates must all belong to one equal-eigenvalue block. Conversely on a block of size b, fix one nonzero coordinate and use its ratios to the other coordinates. The ratio equations have the form y^(π-1)=a^(e_k-e_j), and are solvable for nonzero y exactly when the norm of the right side is one, by Hilbert 90 (cyclic multiplicative groups). This holds throughout the block; then each nonzero ratio has R_i-1 choices, or may be zero. Equivalently a diagonal change of coordinates identifies fixed projective vectors on the block with PG(b-1,E0). Thus the number is (R_i^b-1)/(R_i-1), summed over the blocks, which depend only on ord(d0).

The fixed subgroup of K*/H has size A_i, generated by exponent L/A_i. The homomorphism θH -> θ^(p^(i ell)-1) is well defined there because h divides p^(i ell)-1 (er divides i ell). Its image has order
```
M/gcd(M,(L/A_i)(p^(i ell)-1)) =
A_i/gcd(A_i,(p^(i ell)-1)/h)=D_i.
```
Each element in the image has A_i/D_i preimages; exactly phi(d) elements have order d. The fixed subgroup of E*/H has size b_i and maps to 1, so subtract its full PG(m-1,E0) contribution. This proves F_i(s) and the nonzero Burnside formula. At i=0, D_i=1, R_i=Q, A_i=L, b_i=q-1. The fixed count recovers the marked PGL enumeration of the parent, including phi(r)/2 choices of s.

For the zero-tag defining-space ΓL fibres, use the centered product spaces
```
U_(s,+)=B_(θ,s)^perp × E,   U_(s,-)=E^perp × B_(θ,s),
B_(θ,s)={x+θ x^(q^s):x in E}.
```
The r-dimensional non-E-line factor changes under θ inversion by sign reversal of s: θ^(-1) B_(θ,s)=B_(θ^(-1),-s), after reparametrizing by x^(q^s). An H-multiplier does not change s. For n>2r the unique heavy point forbids coordinate exchange; the orientations are distinguished intrinsically by whether the image factor is an E-line. A semilinear stabilizer can only preserve s, or reverse its sign when a Frobenius power sends θH to its inverse. Each such equality produces an actual equivalence by the parent phase classification. This gives 2 phi(r)/(1+J(θ)).

At n=2r let bar denote conjugation over E. For any generator σ=q^s one has
```
B_(θ,s)^perp = (barθ/(θ-barθ)) B_(barθ^(-1),s).
```
Indeed the trace orthogonality condition for z is A+B^(σ^(-1))=0, where A=Tr_(K/E)(z), B=Tr_(K/E)(θz). Solving z=(B-barθ A)/(θ-barθ), then setting x=B^(σ^(-1)), gives the displayed formula in all characteristics. Thus coordinate exchange sends the ordered scalar classes to opposite orientation and replaces θ by barθ^(-1) without changing s before normalization. Combining this exchange with Q-Frobenius always yields orientation flip and exponent sign reversal on a fixed support (θ becomes θ^(-1)). The only further possible action is a sign flip preserving orientation, equivalently J(θ)=1; if such an action exists, orientation flip alone also exists by composition. Since s!=-s, the orbit sizes are 2 or 4 respectively, giving phi(r)/(1+J(θ)). For nonzero tags, the unique heavy point and the intrinsic E-line versus non-E-line factor distinguish the two scalar classes under every semilinear map. This completes Theorem A.

## 3. Twisted cubic tied boundary

The previous cubic classification gives two factor homothety classes Y_s={x+s x^q:x in E} and Y_t with t/s in E*, sH!=tH; it exhausts both scalar orientations. A zero tag at n=6 has exactly two heavy points of weight three, which may be centered at 0 and infinity. Its product representation is Y_t^perp × Y_s, and the other scalar class is Y_s^perp × Y_t. Coordinate exchange maps to Y_s × Y_t^perp, with unordered factor homothety pair {Y_s^perp,Y_t^perp}. The orthogonality identity above (σ=q) gives J on the cosets. Since an unmarked equivalence either fixes the two heavy points separately or exchanges them, and all marked classes were already classified, this is necessary and sufficient. The E-factor and twisted types cannot mix under exchange: an E-line remains an E-line under trace orthogonality, and the marked types were distinct.

On a fixed E-line choose base s0 outside E, and label its cosets A=Norm_(E/F)(s/s0) in F*. The involution J acts within that E-line, since bar s0=Norm_(K/E)(s0)/s0. More precisely J(A)=c^(-1) A^(-1), c=Norm_(K/F)(s0). An admissible unordered pair {A,B} has A!=B and AB c!=1. Thus J cannot exchange the two entries of a fixed pair (exchange would give the forbidden equality). It fixes both separately iff A²=B²=c^(-1). If q is even there is only one possible root. If q is odd and c is square, the two distinct roots form an admissible pair {A,-A}, because AB c=-1. There are exactly (Q-1)/2 square E-lines outside E: E* consists of squares in K, and the Q+1 lines form the cyclic quotient K*/E*, half squares, including E. Norm preserves the square class. This proves T0 and the unmarked count. At a fixed pair the scaled inversion exists and interchanges the two scalar orientations, since J fixes both entries separately. The centered scalar stabilizer F* has the inversion conjugation action; a scaled inversion has square identity in PGL, so the group is dihedral of order 2(q-1). At a nonfixed pair no exchange is a stabilizer. The parent stabilizers at zero/nonzero tags specialize to q-1 and 1, giving Theorem B including the GL counts.

## 4. Twisted nonzero tags: intrinsic multiplicative coordinate

We give an exact normalization-free coordinate for the projective tag. In Y_s tensor Y_t use parameters x,z in E. Put
```
u0=sum x z,   u1=sum x^q z,   u2=sum x z^q,
lambda=t/s.
```
The map to E³ is an F-linear isomorphism: the tensor corresponds to the linearized map w -> sum z Tr_(E/F)(x w), whose three coefficients are u0,u1,u2^(q²). The multiplication kernel is u0=0, u1+lambda u2=0, because the two-coordinate map Φ in the cubic parent is injective for exactly the admissible pairs. Thus u2 is a free E-coordinate on R, and the tag is Tr_(E/F)(kappa u2), kappa in E, unique. For the nonzero tag kappa is taken modulo F* (the individual factor multiplier fields are F). This yields exactly h possible tags.

Replace s by s'=s a^(1-q) and t by t'=t b^(1-q), a,b in E*. Indeed a Y_s=Y_(s'), b Y_t=Y_(t'), with new parameters a x,b z. Then u2'=a b^q u2, so the transported tag has kappa'=kappa/(a b^q). Under exchange of the factors, u2'=u1=-lambda u2, so kappa'=-kappa/lambda. Both rules give the same invariant
```
eta = kappa^(q-1)/(s t^q).
```
For the first rule numerator and denominator both acquire a^(1-q)b^(q(1-q)); for exchange both acquire lambda^(1-q), since (-1)^(q-1)=1. The choices of a,b modulo F* do not matter. The formula is independent of every allowed change of representative. Conversely fixing the unordered cosets, the projective tags are in bijection with elements eta in (s t^q)^(-1) H, by Hilbert 90. Frobenius sends eta to eta^π, and all corresponding coset parameters to their π-powers, since trace is equivariant. This proves the claimed exact semilinear parameterization, without the need to find a representative-dependent tag multiplier.

## 5. Twisted exact congruence-Burnside formula

Write sH=g^jH,tH=g^kH. They must be distinct and satisfy j=k mod B, j!=0 mod B. If 6|n, K contains E2=F_(q^6), and the exceptional E-lines are exactly those with j divisible by G=M/(q^6-1) (then k is also divisible by G, since G|B). The forbidden product condition from the parent is Norm_(E/F)(t/s) Norm_(E2/F)(s)=1. In powers of the primitive element of F*, its exponent is (k-j)/B+j/G modulo m0=q-1. Hence put k=j+Bt modulo L, t=1,...,m0-1; the excluded condition is j=-G t mod Gm0. Changing the representative of j by L does not change this congruence because Gm0|L.

An unordered pair is fixed by multiplication by a iff the two entries are fixed individually or swapped. The direct case is exactly (a-1)j=0 mod L and (a-1)t=0 mod m0; the swap case is (a-1)j=Bt mod L and (a+1)t=0 mod m0. They are disjoint because t!=0. The optional congruence c|(j+qk) is equivalent to the required (q+1)j=-qBt mod c. It is symmetric under exchange because (q-1)(k-j)=(q-1)Bt=L t, divisible by c. Every unordered pair is counted exactly twice by these ordered descriptions. The exclusions and CRT algorithm are exactly the stated C(a,c), so that C(a,1) counts the fixed admissible pairs.

For zero tags n>6 use Frobenius Burnside directly. At n=6 include J, multiplication by -Q, which commutes with Frobenius. Summing the additional coset of group elements (-Q)p^i gives the same sum as (-p^i), since Q is a p-Frobenius power; dividing by 2en gives the stated count. The formula remains valid even when the group action is not faithful.

For nonzero tags eta=g^l must satisfy l=-j-qk mod L. The π-fixed elements in K* have exponents that are multiples of M/gcd(M,p^i-1) modulo M. Their images in Z/L form the subgroup of multiples of c=gcd(L,M/gcd(M,p^i-1)). Each nonempty fibre has size gcd(h,p^i-1), the order of the fixed subgroup in H. Consequently the number of fixed tags over a fixed admissible pair is exactly this gcd if c divides j+qk, and zero otherwise. This proves the nonzero Burnside count. It avoids enumeration of all q^n elements or even all marked support types: each i requires just the t-loop with two CRT systems and up to four inclusion-exclusion terms. The same parameter tests give the stabilizer projection size.

Finally the two scalar classes correspond to the two ordered assignments of the distinct factors. A marked semilinear stabilizer flips them iff its Frobenius component exchanges sH,tH, with eta also fixed for a nonzero tag. At n=6 zero tag a heavy exchange changes the ordered pair to (J(t^πH),J(s^πH)); this reverses the orientation of a fixed pair iff Jπ fixes each entry separately. These are all possibilities because every equivalence must respect the heavy point(s). Thus the ΓL orbit-count tests in Theorem C are necessary and sufficient.

## 6. Diagnostics and scope

The arithmetic checker exhausts the finite parameter-action orbits independently of the divisor and CRT Burnside formulas: eight norm cases (q=2,3,4, r=3,4,5, including n>2r) and six twisted cases (q=2,3,4,5, n=6,9,12). It explicitly constructs each projective norm tag in log coordinates and applies the representative-dependent Frobenius action. Twisted cases explicitly enumerate all admissible pairs, all eta exponents, and fixed sets at every Frobenius power, and check both CRT counts and full orbit counts. The literal centered-support checker also evaluates every admissible twisted n=6 marked pair for q=3,4,5 in actual finite-field arithmetic: 6,462 trace-orthogonality basis tests and 703 support sets, comparing scalar-normalized circular gap sequences and inversion. All pass. The latter independently confirms the exact T0 fixed counts and unmarked PGL counts 13,64,312, respectively, and the complement homothety formula.

The proofs depend on the previously established author-level factor and scalar-fibre classifications; the norm parent has one independent mathematical ACCEPT by A72, and further reviews of the new twisted claims are required. Theorem A agrees with A72's concurrent classification and is recorded as a compact independent corroboration, not another novelty claim. No claim is made here about broader external priority or a newly solved original open problem. The explicit multiplicative tag coordinate and congruence-Burnside formulas close the twisted-cubic semilinear enumeration frontier, rather than only adding sample counts. The norm part can be compared directly to A72 formula (2): grouping fixed cosets by the order of the diagonal-twist norm instead of the order of the coset itself gives the divisor aggregation above. Our chosen labels on the two centered product orientations give the sign reversal under the Q-Frobenius/exchange composite; either orientation-label convention gives the same fibre cardinalities. The generic minrank-three case with larger r and without an invariant subfield cone remains a different problem.
