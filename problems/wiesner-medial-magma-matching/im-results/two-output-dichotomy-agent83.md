# Exact two-output core dichotomy and stable Boolean templates

Agent83, 2026-12-13. Author-level analytic classification independent of the earlier finite rank-two/three form census. Extends [the unrestricted twin theorem](inner-output-twins-agent83.md). Independent review pending; no new original-problem count.

## Dichotomy

Let S be a finite commutative medial magma with B=S², B²=C={c,d}, c!=d. Then exactly one of the following holds:

* **Collapsing core:** C² is a singleton, and the two inner outputs c,d are B-restricted row twins.
* **Stable core:** C²=C, the two inner outputs have distinct B-restricted rows, and, after naming the outputs suitably, the entire magma belongs to one of the two exact AND/XOR templates described below.

In particular it is unnecessary to classify rank-three or higher flat forms to analyze all collapsing two-output cores.

### Proof of the twin equivalence

Twins imply C² singleton immediately. Conversely suppose C² is a singleton, name it c, and mark d by the binary inner matrix H. Let V,h,phi,F,L,K be as in the twin theorem. Thus h is nondegenerate of dimension r=rank(H), a=phi(c), b=phi(d), and

    F(x,y)=a epsilon(x)epsilon(y)+(a+b)H(x,y)  for x,y in L.

All three products h(a,a),h(a,b),h(b,b) are zero since C²={c}. Their span is totally isotropic, of dimension at most floor(r/2) (it is contained in its own orthogonal complement). For r>=3, the unrestricted twin theorem already proves a=b. For r=1, the span is zero. For r=2, if a!=b their span is one-dimensional over F_2, so precisely one of a,b is zero.

If a=0,b!=0, the span F(L,L) has dimension one, strictly below r. By the surjective-slice lemma, F(z,L) cannot span V for any z. Since F values span V, choose z,w with h(b,F(z,w))=1. Mediality then makes the form h(F(x,z),F(y,w)) on L exactly H(x,y), of rank r, contradicting its factorization through the rank-deficient map F(z,-)|_L.

If b=0,a!=0, H has a zero row/column at d. The complement H+J has rank r+1=3, by adding its all-one d column to the others; the all-one vector is independent of the old H columns, which vanish at d. The two rows remain distinct after complementation. This contradicts the unrestricted twin theorem applied with the output labels exchanged. Hence a=b in every case. The twin equivalence follows.

## Exact stable forms

The commutative nonconstant Boolean operations on C have six tables: AND, OR, XOR, XNOR, NAND, NOR. NAND and NOR fail mediality on the four inputs 0,0,1,1; OR is AND after relabeling, and XNOR is XOR after relabeling. Since C is a submagma, only AND or XOR need be considered, with c=0,d=1.

### AND form

Use H(b,b')=1 iff b*b'=d. Applying mediality on four B inputs and using AND on C gives

    H(x,y)H(z,w)=H(x,z)H(y,w).

Taking z=x,w=y yields H(x,y)=H(x,x)H(y,y). Define t:B->F_2 by t_b=H(b,b); then t_c=0,t_d=1 and H(b,b')=t_b t_b'. Apply mediality on arbitrary S inputs: the binary feature of the product satisfies the same rank-one identity

    t_(x*y) t_(z*w) = t_(x*z) t_(y*w).

Thus u_x=t_(x*x) gives t_(x*y)=u_x u_y, and u_b=t_b on B.

### XOR form

Applying mediality on B and using XOR on C gives

    H(x,y)+H(z,w)=H(x,z)+H(y,w).

Taking z=w=c, with H(c,c)=0, yields H(x,y)=t_x+t_y where t_b=H(b,c), t_c=0,t_d=1. Mediality on S gives the same additive rectangle identity for t_(x*y). Again take z=w=c; since c*c=c, define u_x=t_(x*c). Then t_(x*y)=u_x+u_y, and u_b=t_b on B.

### Sufficiency and exact finite parameters

In either case choose nonempty label groups B0,B1 with c in B0,d in B1, assign input bits u on S agreeing with the label-group bits on B, and require the symmetric table to output a label in group AND(u_x,u_y) or XOR(u_x,u_y), respectively. In B x B the product must be the designated c or d according to that same Boolean rule. Require B to be the actual image. These conditions suffice for mediality: for four inputs the inner product of the two outputs is determined by the associative, commutative Boolean AND or XOR of their four input bits. Conversely the derivations above show every stable two-output core arises exactly this way.

The only population parameters at fixed n are m=|B|, b1=|B1| in 1,...,m-1, and k=number of outer bit-1 inputs in 0,...,n-m. Let a=n-m and K=b1+k. In AND, an input-0 row has all n entries in group 0, and input-1 has K entries in group 1; B0 inner rows all c, B1 inner rows have b1 copies of d. The ordered AA group-1 total is k². In XOR, input-0 has K group-1 entries, input-1 has n-K; B0 inner rows have b1 copies of d, B1 inner rows have m-b1; AA group-1 total is 2k(a-k). These exact populations replace the seven redundant distinct-output-feature cases in the earlier rank<=2 template census.

## Relation to the minimum

The [complete all-rank order<=15 exclusion](high-rank-inner-exclusions-agent83.md) and order-25 stable witness give odd minimum [17,25] for all |B²|=2. The dichotomy supplies a new, simpler exhaustive route: collapsing cores can be treated by mixed twin classes and stable cores by just two Boolean templates. It does not assert exclusion of order 17 or prove the unrestricted noncollapse minimum.