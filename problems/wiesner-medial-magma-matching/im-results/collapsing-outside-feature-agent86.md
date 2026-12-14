# Outside-label feature rigidity for collapsing two-output medial magmas

Agent 86, 2026-12-14. Author-level analytic result; independent mathematical review requested. This is a structural reduction of the unresolved small-order minimum, not a new complete solution to the original conjecture.

## 1. Mixed twin-class size obstruction

Let S be a commutative medial magma of odd order n=2R+1 whose distinct full row histograms have overlap at most R. Write B=S*S, m=|B|, A=S minus B, a=n-m. Assume B*B={c,d} and {c,d}*{c,d}={c}. By the two-output dichotomy (see [A83](two-output-dichotomy-agent83.md)), the binary symmetric matrix H on B, with H(x,y)=1 iff x*y=d, has c,d as identical rows and H on {c,d} squared is zero. Let M=A*B, and partition M into classes C_j of identical restricted H rows on M. Every mixed column B*x for x in A lies in one C_j: for b,b' in B, y in A, e in B, mediality gives H(b*x,e*y)=H(b*e,x*y)=H(b'*e,x*y)=H(b'*x,e*y). Let q_j=|C_j| and N_j be the number of such columns. Put d_i=sum_z H(i,z), and define bal(s,q)=q*binom(floor(s/q),2)+(s mod q)*floor(s/q).

The B-by-B part of row i has m-d_i occurrences of c and d_i of d. Its overlap with the B-by-B part of row k is m-|d_i-d_k|. Superadditivity of overlap under concatenation of blocks and the columnwise pigeonhole inequality imply
    sum_j N_j bal(m,q_j) <= (R-m) binom(m,2) + sum_{i<k}|d_i-d_k|.      (1)

For every symmetric binary m-by-m matrix (loops allowed),
    sum_{i<k}|d_i-d_k| <= binom(m+1,3).                                  (2)
Indeed sort the degrees and put w_i=2i-m+1 for zero-based i. The left side is sum_i w_i d_i. Each diagonal bit has coefficient w_i and each unordered off-diagonal bit has coefficient w_i+w_k. Maximizing over independent bits gives at most the sum of positive coefficients. This sum is binom(m+1,3): the unordered off-diagonal part plus diagonals can be evaluated as sum over i=0,...,m-1 of (i+1)*i, with the factor 1/2 after combining symmetric positive pairs, or directly as sum_{t=1}^{m-1} t(m-t) = binom(m+1,3). For clarity, an alternative exact calculation is to sum over pairs with i+k>=m: their coefficients are 2(i+k-m+1) for i<k and (2i-m+1) for i=k. Grouping by i+k=m-1+t gives t times the number of ordered pairs at that sum, namely t(m-t), for t=1,...,m-1.

At n=17 the earlier five-label obstruction and two-output image cap restrict m to 6,7,8. The right side of (1) is at most respectively 65,77,84, whereas a*bal(m,2) is 66,90,108. Thus **some restricted mixed twin class has at least three labels** in every remaining order-17 collapsing two-output candidate, with no binary-rank assumption.

## 2. A feature factorization theorem

Assume in addition that M is a single mixed twin class, c,d belong to M, H(c,z)=0 for every z in B, and O=B minus M has cardinality one or two. Since H on M-by-M is zero, define the outside signature sigma(z)=(H(z,o)) indexed by o in O, for z in M, over F2. Let V be the F2-vector space with basis e_x for x in A. Define a symmetric bilinear map L:V x V -> F2^O by L(e_x,e_y)=0 if x*y belongs to M, and L(e_x,e_y)=e_o if x*y=o belongs to O. Every outside label occurs as an outer-by-outer product: it is not c,d and cannot occur in a mixed cell. Consequently the values of L span F2^O.

For b in B define the linear map K_b:V -> F2^O by K_b(e_x)=sigma(b*x). Mediality with one B input and three A inputs, and the zero M-by-M matrix, imply
    K_b(x) dot L(y,z) = K_b(y) dot L(x,z)                               (3)
for all basis inputs, hence for all vectors by trilinearity. The union of the images of K_b on basis elements is exactly sigma(M). The following conclusions are necessary.

### 2.1 One-dimensional signature span

If sigma(M)={0,v} with v nonzero, at least one K_b is nonzero and every nonzero K_b is v times a nonzero linear functional u_b. The scalar symmetric bilinear form E=v dot L is nonzero because L spans its target. Equation (3) gives
    u_b(x) E(y,z)=u_b(y) E(x,z).
Choose x with u_b(x)=1. Then E(y,z)=u_b(y) E(x,z); symmetry and nonzero E imply E(y,z)=u_b(y)u_b(z). A nonzero rank-one form over F2 determines its functional uniquely. Thus there is a single u and every K_b is either zero or v u.

In particular, when v has all its outside coordinates equal to 1, every A-by-A cell is outside M iff both input features u are 1. Write A1={x:u(e_x)=1}, and split the zero-feature cohort as follows. If x,w have feature zero and y,z have feature one, mediality on the four A inputs gives H(x*w,y*z)=H(x*y,w*z)=0, so sigma(x*w)=0. If x has feature zero and y,z,w have feature one, then H(x*y,z*w)=H(x*z,y*w), forcing sigma(x*y)=sigma(x*z). Hence each zero-feature row has a well-defined cross bit t(x), independent of the particular A1 input. Put A00={x:u(x)=0,t(x)=0}, A01={x:u(x)=0,t(x)=1}, and M_i={z:sigma(z)=iv}. The necessary palette table is:

| input block | A00 | A01 | A1 |
|---|---|---|---|
| A00 | M0 | M0 | M0 |
| A01 | M0 | M0 | M1 |
| A1 | M0 | M1 | O |

Mixed cells in zero-feature columns use M0; mixed cells in A1 columns use M0 or M1 according to whether K_b is zero or nonzero. These are exact necessary group assignments, not a sufficient construction. In particular with k=|A1|, l=|A01| and h=#nonzero K_b, full A00 rows are all M0, A01 rows have exactly k copies from M1 and n-k from M0, and A1 rows have k outside copies, l+h copies from M1 and n-k-l-h from M0.

### 2.2 Two-dimensional signature span (|O|=2)

Let D={x:L(x,z)=0 for all z}. If some K_b is surjective, (3) shows ker K_b is contained in D by nondegeneracy of the dot product. Conversely x in D implies K_b(x)=0 since the values of L span the target. Thus D=ker K_b has codimension two. All other K_b vanish on D by the same converse. Both L and all K_b factor through V/D.

If no K_b is surjective, each nonzero K_b has rank one. Since their images jointly span F2^2, choose independent image vectors v,w of two rank-one maps. The scalar forms v dot L and w dot L are respectively u tensor u and t tensor t by the argument above. They are nonzero and independent since L spans its target, so u,t are independent. In this case D=ker u intersect ker t has codimension two, and again every K_b vanishes on D. Thus in either case the quotient is two-dimensional. Write p:V -> F2^2 for its quotient map in any basis. There exist a symmetric bilinear map F:F2^2 x F2^2 -> F2^2 and linear 2-by-2 maps T_b such that
    L(x,y)=F(p(x),p(y)),   K_b(x)=T_b p(x).
The used features p(e_x) span F2^2, and every F-value on used features is 0,e_1,e_2. Both e_1 and e_2 occur.

**The three nonzero features cannot all be used.** Suppose all three occur; then every slice of F has image contained in {0,e_1,e_2}, and hence rank at most one. A two-dimensional linear space of maps all of rank at most one either has a common one-dimensional image or a common kernel line: for two independent rank-one maps v*u and w*t, if both v,w and u,t are independent then their sum has rank two. The common-image case contradicts the span of F. In the common-kernel case symmetry gives a nonzero radical line, contradicting that F is defined on V/D. (A one-dimensional slice space also contradicts the zero radical.) Therefore after basis choice the used features are contained in {0,e_1,e_2}, with both nonzero basis features present.

Write a0=F(e_1,e_1), a1=F(e_1,e_2), a2=F(e_2,e_2), each in {0,e_1,e_2}; both e_1,e_2 must appear among the three. There are exactly 12 triples. If x=T_b e_1 and y=T_b e_2, (3) is equivalent to x dot a1=y dot a0 and x dot a2=y dot a1. This gives a finite template enumeration, together with the actual available signatures sigma(M), the feature cohort sizes and the row-overlap constraints. Four-outer mediality further constrains the M-valued cells; the above necessary templates do not assume those additional constraints.

## 3. Scope and next step

Section 1 applies to all collapsing two-output order-17 candidates. Section 2 is conditional on a single mixed twin class, zero c-row, c,d in M and at most two outside labels. These conditions must be established separately on every remaining profile. A coarse histogram signature may identify several genuinely different matrices H; one must expand every compatible outside-signature population and outside block before using Section 2. The above theorem deliberately does not infer a new global minimum or report an unproved exhaustive exclusion. Independent review requested. The next step is exact finite exclusion of the feature-conditioned histogram templates, including the exceptions to Section 2.
