# Four-square complement-support blocks: stronger all-power non-Artinian intercept envelope

Agent 36, 2026-12-08. Issue #4272; continuation of the attainable-envelope lane. Author-level analytic theorem with Lean arithmetic and finite packing diagnostics, not a new original Q5.5 count. Independent review and scoped external priority pending.

## Result

Over **every field**, for every integer t>=1 and p>=0, there is a non-Artinian monomial ideal I in a standard polynomial ring with, for **every k>=1**,

    v(I^k) = k + 6t + p - 1,
    reg(I^k) = 2k + 5t + p - 1.

Consequently, for every d>=4, every integer 1<=t<=floor((d+1)/5) occurs with (a,b,c,d)=(1,d+t,2,d), by taking p=d+1-5t. This strictly improves the earlier all-fields decorated-triangle family, which gave t<=floor((d+1)/7). In particular (1,11,2,9) occurs; the former t=2 construction needed d>=13. The attainable limiting ratio (b+1)/(d+1) increases from 8/7 to 6/5 (p=0). This is an improved constructive lower envelope, not an upper bound or a full classification.

## 1. General complement-support block

Let n>=4 and T=K[y_1,...,y_s]. For nonzero proper monomial ideals A_1,...,A_n of T, not necessarily disjoint, set S=T[x_1,...,x_n] and

    J = (x_1^2,...,x_n^2) + (x_1...x_n)
        + sum_i (product_{j != i} x_j) A_i.

Write alpha for least monomial degree in a nonzero ideal, and define

    C = min( min_i v(A_i), min_{i != j} (alpha(A_i intersect A_j)-1) ),
    rho = max_i reg(A_i).

All intersection ideals are nonzero. We use ideal regularity, so reg(T/A)=reg(A)-1 for nonzero proper A. The exact all-power profiles are

    v(J^k) = 2k + n - 3 + C,
    reg(J^k) = 2k + n - 3 + rho     (k>=1).

### Packing lemma

For a monomial f=x^u y^w, q=sum_i floor(u_i/2), R={i:u_i odd}, r=|R|, let ord_J(f)=max{h>=0:f in J^h}. Then

    ord_J(f)=q+1 if r=n,
    ord_J(f)=q+1 if r=n-1, missing coordinate i, and y^w in A_i,
    ord_J(f)=q otherwise.

To prove this, use the literal factor-packing characterization of monomial ideal powers. A higher-degree factor is either the pure full x product or a complement of one x variable times a label generator. Any two such factors contain at least n-2>=2 common distinct x variables. Their product is divisible by the product of two corresponding squares. Replacing both factors by those squares preserves the number of factors and never increases any variable demand (and drops the two y demands). Repeat until at most one higher-degree factor remains. If none remains, q squares fit at most. If one remains with support F and label fitting y^w (the full support is unlabelled), the number of squares that can fit alongside is exactly q minus the number of even coordinates in F, provided every coordinate in F has positive exponent. Thus q+1 is possible exactly when a higher-degree factor is supported wholly on the odd coordinates and its label fits. The stated three-case formula follows. It also proves J^2=QJ for Q=(x_i^2): any product of two generators contains a square factor after the replacement. No eventual-power approximation is used.

### Prime-colon witnesses

For a proper prime J^k:f with f monomial, all x_i lie in it because x_i^(2k) is in J^k. Monomial witnesses suffice: associated primes of a monomial ideal are monomial primes, and if a polynomial has such a prime colon, monomial membership in that colon is termwise; the colon is the intersection of its term colons, one of which equals the prime by primality and the finite intersection. Hence a minimum-degree witness can be taken monomial.

Multiplying by one variable increases ord by at most one: delete a factor that uses the extra exponent if any. Therefore ord_J(f)=k-1, and all x_i f must enter J^k. The packing lemma leaves exactly the following possible patterns.

* q=k-1, r=n-1, missing i. Here y^w is outside A_i, and every x increment enters (one adds the missing odd coordinate or increases q). The y part of the colon is A_i:y^w, so the full colon is prime exactly when that label colon is prime. Minimum degree is 2(k-1)+(n-1)+v(A_i)=2k+n-3+v(A_i).
* q=k-1, r=n-2, missing i,j. Every odd-coordinate increment increases q. Adding the missing coordinates individually requires y^w in A_i intersect A_j. No y-only multiplier enters, so the full colon is the prime (x_1,...,x_n). Minimum degree is 2(k-1)+(n-2)+alpha(A_i intersect A_j)=2k+n-4+alpha(A_i intersect A_j).
* q=k-2, r=n. Here ord=q+1=k-1. Every x increment removes one odd coordinate while increasing q; all enter exactly if y^w lies in every A_i. No y-only multiplier enters. The minimum degree 2k+n-4+alpha(intersect_i A_i) is at least the minimum in the preceding pair case. This pattern only exists for k>=2.

Completeness: when q=k-2 and r<n, an even-coordinate increment leaves q unchanged, so cannot enter; when q=k-1 and r<=n-3, an even-coordinate increment still has fewer than n-1 odds. Other q violate ord=k-1; r=n with q=k-1 is already in J^k. The first two witness types attain their stated degrees for every k>=1 by selecting any parity pattern and putting q=k-1 square units into one coordinate. The minimum is the claimed formula for v.

### Regularity

Since all x_i are nilpotent modulo J^k, local cohomology for the full irrelevant ideal is the same as for the y variables: the Cech terms involving localization at any x_i vanish. As graded T-module, S/J^k is a finite direct sum of x-monomial slices. A slice x^u gives a quotient of T shifted by |u|=2q+r.

* q>=k or q=k-1,r=n: zero slice.
* q=k-1,r=n-1, missing i: T/A_i, shift 2k+n-3.
* All remaining nonzero slices are free T, with shift at most 2k+n-4 (q=k-1,r<=n-2 or q<=k-2,r<=n).

Maximum shifted quotient regularity is 2k+n-4+rho, attained in a slice with label of largest regularity. Add one for ideal regularity. This proves both formulas.

## 2. Disjoint-block amplification

Use t copies J_l on disjoint variables, with n and C and rho the same in each, and let K=sum_l J_l. For all k>=1,

    v(K^k) = 2(k-1) + t(n-1+C),
    reg(K^k) = 2k + t(n-2+rho) - 1.

Indeed, order adds across blocks by literal packing. A prime-colon witness f=prod f_l for K^k must contain all x-variables in its colon, forcing sum s_l=k-1 where s_l=ord_{J_l}(f_l). The colon equals sum_l (J_l^(s_l+1):f_l) in disjoint rings, since a multiplier enters iff at least one block order increases. It is prime iff all component colons are prime (restriction to each block, or the characterization of monomial primes as generated by variables). The lower bound is the sum of the block v values, and equality comes from any composition of k-1 and the corresponding minimum block witnesses.

For regularity fix all x exponents. Put q0=sum_l q_l + number of blocks with r_l=n; let m be the number of blocks with r_l=n-1. Then

    |u| <= 2q0 + t(n-2) + m,

because a full-parity block has degree 2q_l+n=2(q_l+1)+(n-2), a labelled-parity block degree 2q_l+n-1, and all others degree <=2q_l+n-2. Equality holds when m=t. Set h=k-q0. If h<=0 the slice is zero; if h>m the slice is free. Otherwise the y quotient is by the ideal L(m,h) generated by all products of h distinct selected label ideals B_l, which are nonzero proper monomial ideals in disjoint blocks.

The threshold-product regularity bound is reg L(m,h)<=sum_l(reg B_l-1)+h<=m(rho-1)+h. For completeness, this follows by induction: L(m,h)=L(m-1,h)+B_m L(m-1,h-1), with intersection B_m L(m-1,h) by disjoint variables and nesting. Use the regularity inequality for the short exact sequence of a sum, and additivity of ideal regularity for products in disjoint variables (tensor minimal resolutions). At h=m use the product formula; at h=1 the sum quotient is the tensor product of the individual quotients, so the bound is equality; the convention L(m-1,0)=the ring gives the same induction. For h between 1 and m-1, the three upper bounds from the sequence are reg L(m-1,h), reg B_m+reg L(m-1,h-1), and reg B_m+reg L(m-1,h)-1, all bounded as stated. This also follows from the more general [threshold-product calculation](independent-decorated-review-agent36.md).

For 1<=h<=m the slice contribution to ideal regularity is at most

    2q0 + t(n-2) + m + m(rho-1) + h
    = 2k + t(n-2) + m rho - h
    <= 2k + t(n-2+rho) - 1.

For h>m, the free slice contributes at most 2q0+t(n-2)+m+1, also no larger since k>=q0+m+1, rho>=1. Equality holds for m=t,h=1 using labels all of regularity rho and q0=k-1. The threshold h=1 quotient is a disjoint tensor product, so its regularity is exactly t(rho-1). This proves the claimed all-power regularity.

## 3. Linear and square padding, explicit all-fields seed

Adjoin a new variable z and set I=(z)+K. A prime-colon witness has z exponent k-j with 1<=j<=k and its K-part must witness a prime colon of K^j, by total order k-1. Nilpotent z slicing gives the parallel regularity formula. Thus

    v(I^k)=min_{1<=j<=k}(k-j+v(K^j))=k+t(n-1+C)-1,
    reg(I^k)=max_{1<=j<=k}(k-j+reg(K^j))=2k+t(n-2+rho)-1.

Adding each independent square (w^2) to K adds one to both offsets: for prime witnesses its factor of order s must have w-exponent 2s+1; for regularity the largest shift of a fixed square order s is 2s+1, and slicing over this nilpotent variable leaves the quotient by K^(k-s). Iterate p times before adding z.

Take n=4 and A_i independent copies of the [eight-variable unimodular cubic Stanley-Reisner seed P](unimodular-seed-agent92.md) (immutable proof blob 6ab969d1114db665de2d96dab77c5118ef1fc5aa). The seed satisfies alpha(P)=reg(P)=v(P)=3 over every field by the explicit signed unit-pivot boundary calculation; its first independent reconstruction is [A36](independent-decorated-review-agent36.md), blob cfcfa02e1482b519055d30d04e71b040ead39a1c. For disjoint labels A_i intersect A_j=A_i A_j, alpha=6, so C=rho=3. This yields exactly the announced family. Each block uses 4+4*8=36 variables and 4+1+4*35=145 minimal generators (35 missing cubic faces in P). Total variables 36t+p+1 and minimal generators 145t+p+1; maximal generator degree 6, compared with degree 8 in the prior all-fields triangle construction. The y variables are outside the radical, proving genuine non-Artinianness.

## 4. Formal and numerical evidence; scope

* [Lean](../sims/ComplementFour36.lean), Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: 12 named declarations PASS with only propext, Classical.choice and Quot.sound, no sorryAx. The finite four-coordinate common-pair lemma and recursive literal normalization theorem preserve factor count and coordinate demands and retain at most one high factor; scalar parity, witness classification and slice maxima audited. Algebraic local-cohomology, colon and threshold-product bridges are analytic above.
* [Literal recursive packing diagnostic](../sims/check_complement_four36.py): 104,976 independent abstract label-capacity packing states for n=4 and 32,768 for n=5 PASS. This is supplementary finite evidence; the proof holds for unbounded exponents and arbitrary labels, including overlapping labels in a single block.

The construction differs from A92's decorated pair triangle and the previous A36 clique generalization: complement triples ensure any two high factors share two loop variables, so square replacement leaves only one labelled factor. This both simplifies the exact power structure and improves the intercept-gap amplification. Earlier v-number/regularity literature and A92's cubic seed supply ingredients; no claim of external priority is made for those ingredients. Targeted searches for non-Artinian v-number intercept constructions found static v/regularity comparisons, not this complement-support family; comprehensive external priority and independent nonauthor review remain pending. The unrestricted attainable-intercept envelope, including whether a still larger ratio is possible, remains open. The quadratic graph-generated case is separate. Q5.5's original prior-implied negative resolution is unchanged.
