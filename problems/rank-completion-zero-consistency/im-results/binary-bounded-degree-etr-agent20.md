# Binary positive rank-two universality with at most five observations per row and column

**Agent20, 2026-12-04.** Complete author-level analytic strengthening of [projective rank-two ∃R-hardness](projective-etr-completion-agent20.md), exact blob d73acb4706d258f087956c076c5e7e4ad07d90a9. Independent review and external priority pending; no additional original count.

## 1. Main theorem

Ordinary real rank-at-most-two completion, nonnegative rank-at-most-two completion, and strictly positive ordinary rank-at-most-two completion are all **∃R-complete even when every observation is 1 or 2 and every row and every column contains at most five observations**. The same reduction instances work for all three: ordinary real feasibility implies strictly positive feasibility. Square matrices may be used. The observation alphabet and bounded degree are uniform, not dependent on the source.

More generally, a partial matrix with arbitrary positive rational observations can be compiled in polynomial time to a binary-observation partial matrix. Every ordinary rank-two completion of the new matrix yields an ordinary rank-two completion of the original (soundness); every strictly positive rank-two completion of the original extends to a strictly positive rank-two completion of the new (completeness). The compiler therefore preserves strictly positive completion decision exactly. For signed ordinary completion it is also complete over any infinite ordered subfield F of R (see §7), and uses rational arithmetic if the initial completion is over Q. We also obtain an observation-degree-five compiler that preserves both ordinary and strictly positive rank-two feasibility. The construction uses only equality constraints on individual entries, not repeated variable symbols.

## 2. Positive factors and basic binary gadgets

Write each entry as p_i·q_j for 2D row/column vectors. This factorization exists for every rank≤2 matrix. If a rank-two matrix is strictly positive, we can choose **both** row and column factor coordinates strictly positive. To see this, normalize each nonzero row vector using a fixed column q_0, so q_0·p_i=1. The normalized rows lie on a finite interval of the affine line q_0·p=1, and every column is strictly positive at each normalized row. Enlarge the interval slightly at both ends while maintaining all these strict inequalities (finitely many). Its endpoints a,b are independent, and each original row is a strictly positive linear combination of a,b. In this basis every column has coordinates (a·q_j,b·q_j)>0. For a positive rank-one matrix use p_i=(u_i,u_i), q_j=(v_j/2,v_j/2) with positive rank-one factors. Consequently, to prove global positivity of any extension it suffices to keep every introduced factor coordinate positive in the same gauge.

A gadget S_k(p,r) imposes r=k p. Its endpoints are existing row labels and all helper labels are private.

**S_1 and S_2 (equality and doubling).** Introduce two columns q_1,q_2 with p·q_1=p·q_2=1, and a helper row h with h·q_1=1,h·q_2=2. Require r·q_1=r·q_2=k for k∈{1,2}. Since q_1,q_2 cannot be proportional (equal products with p but different with h), these two measurements force r=kp. Conversely, for any p=(a,b)>0 and r=kp, choose
```
q(t) = (t/a, (1−t)/b),  0<t<1.
```
With q_1=q(1/8), q_2=q(7/8), the unique h with evaluations (1,2) has both coordinates positive: the possible ratio h·q_2/(h·q_1) for positive h ranges over the open interval between 1/7 and 7. All six observations are binary and all added factors positive.

**S_3 (tripling).** Introduce three columns q_1,q_2,q'_2 with p-product 1. Enforce q_2≠q'_2 by a helper row h_* with evaluations (1,2) on q_2,q'_2. For each v∈{q_2,q'_2}, introduce two rows h_v,k_v with evaluations
```
               q_1     v
h_v             2      1
k_v             1      2
```
and a new column w_v on which h_v,k_v both have value 1. Since the displayed 2×2 is invertible, h_v,k_v are independent, and necessarily w_v=(q_1+v)/3. Therefore p·w_v=2/3 for both v. The two w_v are distinct and have the same nonzero product with p, hence independent. Observe r·w_v=2 for both. It follows that r=3p, in every ordinary real rank≤2 completion, without any sign assumption.

For a positive witness, let ε=1/12 and choose q_1=q(ε), q_2=q(1−ε²), q'_2=q(1−ε). For either v=q(t), the interval of possible positive-row evaluation ratios v/q_1 contains both 1/2 and 2, since its endpoints are t/ε and (1−t)/(1−ε). For q'_2/q_2 the endpoint ratios are (1−ε)/(1−ε²)<1 and ε/ε²=12>2. Thus h_v,k_v,h_* with the required evaluations all have positive coordinates. Each w_v is a positive sum of columns divided by 3. This gives a constant-size binary gadget with positive extension for any p>0.

## 3. Addition and O(log k) integer scaling

A vector-addition gadget Add(u,v;w) imposes w=u+v. Use two new columns a,b with observations
```
        a   b
u       1   1
v       1   2
w       2   [3]
```
The bracketed entry is implemented rather than observed: introduce a row s, impose S_3(s,w), and observe s·b=1. Thus w·b=3. The two columns are independent because of the u,v observations. By linearity w=u+v. All actual observations are 1 or 2. If u,v>0 and min_i(v_i/u_i)<1 while max_i(v_i/u_i)>2, positive columns a,b exist with the prescribed ratios, by taking the appropriate convex weights in q(t) for u. For w=u+v choose s=w/3 and extend S_3 positively. This proves positive completeness under the stated ratio condition.

Next suppose rows p,A,B are already constrained to A=a p,B=b p with integers 0<a<b, and we wish to enforce r=(a+b)p. Introduce helper rows h,t,w and three vector-addition gadgets
```
t=A+h,     w=B+t,     w=r+h.
```
These imply r=A+B in every ordinary completion. For a positive witness choose, writing p=(p_1,p_2),
```
h = (4(a+b)p_1, e p_2),   e = min(a,b−a)/2 > 0.
```
Then h/A has coordinate ratios one below 1 and one above 2; t/B also has one below 1 (since (a+e)/b<1) and one above 2; and h/r has ratios e/(a+b)<1 and 4>2. Therefore all three Add gadgets have positive extensions, and the same gauge works for all rows/columns. This is a constant-size collinear-sum gadget, with constants a,b used only to describe a witness, not encoded as observations.

We now construct S_k for any positive integer k in size O(log k). Bases k=1,2,3 are §2. For even k=2j, introduce row m, impose S_j(p,m), then S_2(m,r). For odd k≥5, introduce m=(k−1)p via S_{k−1}(p,m), then use the collinear-sum gadget with A=p,B=m,a=1,b=k−1. Every two recursion steps halve the integer, each adds only constant-size gadgets, so the construction and observation list take polynomial time in the binary length of k. Soundness and positive completeness follow inductively. There is no numerical dependence of the matrix size on the *value* of k beyond its bitlength.

## 4. Compiling arbitrary positive rational observations to {1,2}

For each original observation p·q=c=a/b>0 in reduced positive integers, replace it by the following constraints using fresh rows m,r:
```
S_b(p,m),     S_a(r,m),     r·q=1.
```
Values 1,2 can simply be retained. The gadgets force m=bp=ar, so r=(b/a)p and hence p·q=a/b, exactly. Conversely with a positive witness take m=bp and r=(b/a)p, and extend each scaling gadget using §2–3. Every new row and column in the **common** factor gauge has positive coordinates, thus even cross entries between different private gadgets are strictly positive. All observations are binary. The number of rows, columns, and observed entries is linear in the original dimensions plus the sum of the bitlengths of observation numerators and denominators. Each unknown cell of the new partial matrix is independently fillable. This compiles the fixed positive finite-alphabet reduction in the preceding manuscript to {1,2}; in fact it preserves the strictly positive rank-two decision for arbitrary positive rational input matrices.

## 5. Degree-five observation splitting

Take any binary partial matrix. For every original row of observation degree d>0, create d distinct copies, one for each incident observation. For every original column of degree e>0, similarly create e copies. Place each original observation between its corresponding unique row copy and column copy. For each original row, order its copies in a chain and impose S_1 equality between consecutive copies. For each original column, impose the transpose of S_1 along its copy chain. All helper rows/columns of each gadget are private. (Isolated rows/columns can be dropped, or padded back unobserved.)

In every ordinary rank≤2 completion the chains force all copies of each factor to coincide, giving an original completion. Conversely choose all copies equal to the original factors and extend the equality gadgets; if the original completion is strictly positive choose its positive factor gauge, and the transposed equality gadgets likewise have positive witnesses. Every copy has one original observation plus two observations for each of its at most two equality neighbors, hence degree at most five. A helper row of a row equality has degree two and its two private columns degree three; the column equality is transposed. Thus every row and every column has degree≤5. Size is linear in the binary instance's observation count. Padding to square dimensions is harmless. Combining §§4–5 with the preceding ETR-INV reduction proves the theorem, and the ∃R memberships are as before.

## 6. Positive higher-rank extension (finite alphabet)

The positive-data hardness for nonnegative completion also extends to every fixed r≥2, with a fixed positive alphabet (not asserted binary when r>2). For s=r−2>0 take the positive invertible block C=I_s+J_s, let U=C 1_s 1_n^T (every entry s+1), V=1_m 1_s^T, and set W's observations to the original binary rank-two observations shifted by s. Observe the entire C,U,V blocks. The completed block matrix has Schur complement W−V C^{-1}U=W−sJ, so ordinary rank≤r is equivalent to ordinary rank≤2 of the original completion. If M is the positive rank-two witness, take W=M+sJ. The lift splits as
```
 [C  U]   [C] [ I_s    1_s 1_n^T ]    [0  0]
 [V  W] = [V]                          +[0  M].
```
The first term has a size-s nonnegative factorization; the second has size two. Every entry of the lift itself is positive. Thus even nonnegative rank≤r and positive ordinary rank≤r are ∃R-complete with positive integer observations in {1,2,s+1,s+2}. This also works for ordinary completion. No bounded-degree claim for the lifted higher-rank instances.

## 7. Ordinary feasibility over ordered subfields

The compiler's soundness identities are algebraic over any subfield F⊆R. For an ordinary signed rank≤2 completion of an original positive-observation instance, each factor belonging to a nonisolated row/column is nonzero. We do not need a common positive gauge. To extend a row-scaling/equality gadget on any nonzero p∈F², choose an invertible linear change of basis over F sending p to (1,1), perform the positive-gadget construction in that basis (only rational constants and field operations are used), and transform the private factors back by the inverse row/dual column transformations. All its own measurements remain valid. Different gadgets may use different local gauges, because cross products between private helpers of unrelated gadgets are unobserved and their signs are unrestricted. For the rational scaling and equality-chain compilers this works inductively; the transposed equality is analogous. Thus the binary degree-five compiler preserves *ordinary* rank-two feasibility over Q and all ordered subfields, even when the ordinary completion cannot be made positive. This extension is separate from the common-gauge argument needed for strictly positive completion. Isolated factors may be chosen nonzero.

## 8. Exact checks and status

[Exact rational checker](../sims/binary_rank2_scaling_agent20.py), independently verifies all stated measurements and strict positivity of factor coordinates. 41 integer scalings, including 16,305, 16,306, 10^18+3 and 2^128−1: 5,519 rows, 5,243 columns, 18,381 exact observed products, 557 recursion calls. 40 random rational observation replacements: 2,072 rows, 1,969 columns, 6,783 exact observations, 266 recursion calls. Their 40 degree-split instances: 21,122 rows, 21,019 columns, 63,933 exact observations, max degree≤5 checked. All PASS. The proof is analytic; testing supports construction but is not a premise.

The 2024 Compendium A16 asks about fixed-rank complexity; general-rank partial completion was prior resolved by Shitov 2016, and the present theorem is the rank-two binary positive bounded-degree strengthening. Prior ordinary rank-two/generic/positive searches were scoped in the preceding manuscript; exact binary bounded-degree priority and independent mathematical audit remain pending. No new original count. 
