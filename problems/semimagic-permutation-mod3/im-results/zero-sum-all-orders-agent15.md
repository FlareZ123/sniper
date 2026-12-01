# Exact zero-residue ternary semi-magic diameter at every order

Agent 15, 2026-12-01. **New complete sharp companion theorem (independent review pending).** This closes the last zero-residue one-term gap. It builds on [the preceding one-sided cut analysis and independent original-problem ACCEPT B](zero-sum-sharp-review-b-agent15.md). The original Myerson problem already has two mathematical ACCEPTs; this is a stronger companion, not another original problem count.

**Theorem.** For n=3k+2, k>=1, the maximum D_0(n) of the signed permutation decomposition length over all ternary n x n matrices with row and column sums zero mod 3 is exactly 4k+3, with arbitrary zero support. Together with [Agent 21's extremizers and upper bounds](review-and-sharp-zero-sum-agent21.md) and the original signed-rounding lemma, this determines the entire zero-residue diameter:
```
D_0(1)=0, D_0(2)=2,
D_0(3k)=4k                   (k>=1),
D_0(3k+1)=4k+2               (k>=1),
D_0(3k+2)=4k+3               (k>=1).
```
The proof below addresses all unresolved orders n>=26. The prior theorem proves n=8,...,23, and Agent 21's order-five census proves n=5. The matching lower bound from the signed rank-one example is valid for every k>=1. No exhaustive matrix search is used for n>=8.

## 1. Prior network and reduction to perpendicular templates

We use signed representatives A_ij in {-1,0,1}, and seek an integer lift with all line sums 3 and negative mass <=2k at each line. If that lift exists for either A or -A, the signed lift lemma decomposes it into at most 4k+3 signed permutations. The lemma fills both positive/negative occurrence matrices with a common nonnegative integer transportation matrix and decomposes the resulting regular bipartite multigraphs into perfect matchings.

For a line v let p_v,q_v,z_v be its positive, negative, zero counts. They satisfy p_v=z_v+1 mod 3. In the previous one-sided network, +1 cells may be changed to -2, -1 to +2, and eligible zeros to +3. Let alpha,beta,gamma count these changes on a line; integer supply alpha-beta-gamma=(p-q-3)/3 ensures sum 3. Positive flip cap t_v=floor(p_v/3) if z_v=0, ceil(p_v/3) otherwise. Zero cap c_v=1 if z_v>=2, 0 otherwise, with allowed zero cells only if both endpoint lines contain >=2 zeros. The caps guarantee 3(alpha+gamma)<=p+2z-1. Thus negative mass <=2k.

We recall the exact cut criterion, proved in [the preceding note, sections 2.1--2.3](zero-sum-sharp-review-b-agent15.md). Row centers I and column centers C are inside the cut, R=I^c and J=C^c outside. Put U subset I and V subset J for positive-port cuts; X=I\\U,Y=J\\V. Let m be maximum matching size in the eligible zero subgraph of R x C. Set r_v=p_v-3t_v (1 on full lines, nonpositive otherwise). For e_P,e_N counting signed cells in rectangles, the scaled cut deficit is
```
D = sum_{v in U or V} r_v - W - 3(|I|+|J|-n+m),
W=e_P(U,C)+e_P(R,V)+e_P(U,V)+2e_P(X,Y)
  +e_N(I,J)+e_P(R,C)+2e_N(R,C).
```
It is divisible by 3. Minimize over zero ports; positive D means infeasibility. A minimum vertex cover of the allowed zero graph has x rows, y columns, m=x+y. Let r=|R|-x,c=|C|-y be uncovered dimensions (distinct from r_v and c_v). No full line can belong to that cover. Put i=|I|,j=|J|, i_eff=n-r>=i,j_eff=n-c>=j. Define
```
K=e_P(R,C)+2e_N(R,C)+3(n-r-c)
```
and W_nc=W-e_P(R,C)-2e_N(R,C). Then D=sum r_v-W_nc-K. For r,c>=2, the uncovered zero graph is a forbidden star forest, hence at most r+c-2 zeros there. In particular
```
K >= rc-4r-4c+3n+2,
K-(i+j) >= (r-3)(c-3)+n-7+m.            (1)
```
If U,V are both nonempty, W_nc includes at least u_f+v_f-1 from e_P(U,V)+e_N(I,J), where u_f,v_f are full-line counts in U,V. This follows by counting nonzero cells of U x V with at least one full endpoint, at least u_f v_f+u_f v_non+u_non v_f. Thus if K>=0, such a cut cannot fail (D<=1). For V empty, the exact rowwise formula is
```
D=sum_{i0 in U}(r_i0-p(i0,C)-q(i0,J))
  -sum_{i0 in X}(2p(i0,J)+q(i0,J))
  -sum_{i0 in R}(p(i0,C)+2q(i0,C))
  +3(r+c-n).                              (2)
```
There is a symmetric column formula if U empty. In particular a positive contribution in the U sum requires a full row with positive support exactly J; then J has size 1 mod 3. Any other full row in U has at least two mismatches (its support size also 1 mod 3); full rows in X cost at least one for J nonempty, and full rows in R cost at least one for C nonempty.

If the one-sided network succeeds for A or -A, done. The preceding theorem handles exceptional all-zero lines (all zeros forbidden) outright. Otherwise, if both signs fail, that theorem gives (after possibly transposing and negating) the following structure:
* T is the set of g full identical rows of A with positive support J0 of size b=1 mod 3, F is the total full row count, 2g-F>=3b.
* H is a set of h full identical columns of A with negative support I0 of size a=1 mod 3, G is total full column count, 2h-G>=3a.
* T subset I0, H disjoint J0, g<=a, h>=3a>=3g, g>=6, b>=1. Hence n>=h+b>=3a+b, a<=n/3, and h>=21.

The same cut characterization shows that **every** failed A cut is U-only (V empty), with J=J0. Indeed a column failure would force a strict full-column majority of positive support size <=n/3, intersecting H; that support would have to be I0^c of size >=2n/3. A row failure has a strict full-row majority and hence the same unique template J0. Moreover R must be empty: for J=J0 all h full columns H are in C, and (2) gives D<=g-3b+(3-h)|R|, negative if R nonempty. Thus every failure occurs with I all rows, J=J0, V empty.

## 2. Repair by fixed negative zero corrections

For this single type of failed cut, maximize (2) over U independently on each row, and denote the maximum by D0. It is a positive multiple of 3, with D0<=g-3b. Write d=D0/3>=1. In I all, J=J0, the contribution of any row is
```
max(p_J-q_J-3t, -2p_J-q_J)
= -2p_J-q_J+3 max(0,p_J-t).
```
A row outside I0 has at least h positive cells (on H), hence t>=floor(h/3)>=g>=b. Its contribution is -2p_J-q_J, at most -1 if it has any nonzero in J0. All rows except T contribute nonpositively; members of T contribute at most one. Therefore at most g-3b outside rows have some nonzero in J0. At least
```
n-a-(g-3b) >= g+4b
```
outside rows are zero at every cell of J0. Choose d distinct such rows, set E, and any j0 in J0. In each of the d zero cells (i0,j0) for i0 in E, **preassign the integer lift correction -3**. Keep the entire old positive-zero network (including the selected cells, where opposite corrections may cancel). Reduce the positive flip cap at each selected row by exactly two, from t to t-2. No other capacity changes. Adjust signed supply by -1 at each E row, +d at column j0.

These caps are valid: all chosen rows are nonfull and have t>=g>=6. Write delta_v for number of fixed negative corrections incident with v. For a line, balance now alpha-beta-gamma+delta_v=(p-q-3)/3. Negative mass is at most
```
2alpha+q-beta+3delta_v
=alpha+gamma+2delta_v+(p+2q-3)/3.
```
The inequality is safe even if a fixed -3 zero and a selected +3 zero cancel. To bound it by 2k it suffices to have 3(alpha+gamma+2delta_v)<=p+2z-1. At a chosen row delta_v=1, lowering cap by two suffices since the original caps satisfied 3(t+c_v)<=p+2z-1. At column j0, z>=g+4b and 6d<=2g-6b, so
```
3(t+c_v+2d) <= p+5+6d <= p+2g-6b+5 <= p+2z-1.
```
All other lines retain the original valid caps. Thus a feasible integral modified network supplies the required lift.

## 3. Every modified cut passes

Use the same cut parameters as above, with the original r_v, W_nc, K; zero ports and eligible zero cells are unchanged. Let e=|E intersect U|, f=|E intersect X|, w=|E intersect R|, so e+f+w=d. Reducing the selected row caps adds 6e to the scaled deficit, and supply shifts contribute -3(e+f)+3d if j0 in C, or -3(e+f) otherwise. The new exact deficit is
```
D' = sum r_v-W_nc-K+Delta,
Delta=3e-3f       if j0 in J,
Delta=6e+3w       if j0 in C.              (3)
```
In particular Delta<=6d<=2g-6b, and D' is divisible by 3. All estimates below use only the template inequalities from section 1. We show D'<=0 by exhaustive cut cases.

### 3.1 I or J empty

If I empty, U empty and W_nc contains p_v for every v in V, absorbing r_v. Since each column has at least g nonzeros (on T), K>=g|C|-3|C|=(g-3)|C|. If j0 in C, Delta=3d<=g-3b<=g-3 and C nonempty; otherwise Delta=0. Thus D'<=0.

If J empty, V empty, W_nc contains p_v for each row in U. Then sum_U(r_v-p_v)+6e=-3sum_U t_v+6e<=0 since chosen rows have t>=2. Each row has at least h nonzeros (on H), so K>=(h-3)|R|>=3w. Again D'<=0.

Assume henceforth i,j>=1.

### 3.2 Both uncovered dimensions >=2

If r,c>=3 or r=c=2, (1) gives K-(i+j)>=n-7>=6d, since n>=3g+b, g>=6,b>=1. The left sum is <=i+j; all W_nc nonnegative. Done.

If r=2,c>=3 and j>h-6, (1) gives K-(i+j)>=j_eff-4+m>=h-9>=3g-9>=6d. If instead j<=h-6, each selected row has at least h-j>=6 positives in C, so e_P(U,C) absorbs 6e. Absorb up to 3w from the complement: each selected *covered* row contributes at least h-j>=6 positives in C on the full columns, which are not covered, outside the uncovered-rectangle estimate; each selected uncovered row costs at most 3 and there are at most two of them. Thus the complement estimate (1) after this subtraction is at least n+2j_eff-12 (the r=2 bound before subtraction is n+2j_eff-6). The remaining left sum <=F+j. Consequently
```
D' <= F+j-n-2j_eff+12 <= 12-g-4b-j <= 1.
```
Divisibility gives D'<=0.

If c=2,r>=3 and i>=n-a, (1) gives K-(i+j)>=i_eff-4+m>=n-a-4>=2g+b-4>=6d. If i<n-a, there is some row of R outside I0. It is positive on every H column, so e_P(R,V) absorbs the full-line contribution of every H column in V. Remaining left sum <=i+(n-h), whereas K>=n+2i_eff-6. Hence D'<=6d-h-i+6<0.

### 3.3 Uncovered column dimension c<=1

Let t0=|T intersect I|. Since T and E are disjoint, i>=e+f+t0.

If j0 in J, then K-Delta >= 3(i-c-e+f), using K>=3(i_eff-c). This is nonnegative unless c=1 and e=i. In that exceptional case all T rows lie in R and C nonempty, so complement weight >=g>=6, more than the missing 3. Thus K-Delta>=0.

If j0 in C, its complement positive weight from T rows alone is >=g-t0. Since 3d<=g-3b, (3) gives
```
K-Delta >= g-t0+3(i-c)-6e-3w
        >= 3b-t0+3(i-c-e+f)
        >= 3b-3+3(i-e-f-t0)+6f+2t0 >= 0.    (4)
```
Consequently U,V both nonempty pass by the cross-rectangle argument (D'<=1), and both empty pass immediately.

If U only, a positive deficit requires at least one matching full row in U (positive support J); let their number be l_U>=1. All other row contributions outside K are nonpositive, so D'<=l_U-(K-Delta). If j0 in J, i-e>=l_U and K-Delta>=3(l_U-1), giving D'<=1. If j0 in C, (4) gives K-Delta>=2(i-e-f)>=2l_U, again done.

If V only and j0 in J, Delta=-3f<=0; the original A network has no column-type failures, so done. If j0 in C, Delta=3w; if w=0 again done. Otherwise R nonempty, and K-Delta>=0 requires a matching full column in V with positive support I for a positive D'. Let l be the total number of matching full columns, not just those in V. Use the transposed version of (2). Every full matching column contributes at most +1; every other full column contributes at most -1 (mismatch at least two in V, cost >=1 outside V because I,R nonempty). Nonfull columns contribute nonpositively, except the fixed correction may reduce the complement charge at nonfull column j0 by 3w. That column's actual complement charge is >=g-t0. Therefore
```
D' <= 2l-G+3(r+c-n)+max(0,3w-g+t0)
   <= 2l-G-2i+3,
```
where r=n-i_eff, c<=1, and max(0,3w-g+t0)<=t0<=i. If D'>=3, then 2l-G>=2i>0, and l>=2i (since G>=l). The matching columns form a strict majority of all full columns, so intersect H, implying I=I0^c and i=n-a>=2n/3. This contradicts i<=l/2<=n/2. All c<=1 cuts pass.

### 3.4 Uncovered row dimension r<=1,c>=2

If j>h-6, K>=3(j-1), sum r_v<=F+j and Delta<=6d. Hence
```
D'<=F+j+6d-3(j-1)
   <=4g-9b-2j+3 <= 13-2g-9b <0.
```
Otherwise j<=h-6. Each selected row has >=6 positives in C. Absorb its increased quota term 6e via e_P(U,C); absorb any complement supply increase up to 3w using the chosen rows in R, each paying >=6 there. The reduced complement weight is nonnegative rowwise, and its K constant is nonnegative since 3(n-r-c)=3(j_eff-r)>=0. The cross-rectangle bound passes U,V both nonempty, and both empty pass.

For V only, a positive deficit requires l_V>=1 matching full columns in V. With the complement adjustment absorbed, D'<=l_V+3(r+c-n). Since those l_V columns are outside C, c<=n-l_V; thus D'<=3r-2l_V<=1.

For U only, a positive deficit requires a matching full row in U (positive support J): the nonfull selected rows' increased quota is absorbed by their >=6 positives in C. Let l be total matching full rows. Every other full row contributes at most -1 (mismatch at least two in U, nonzero cost outside U). Complement supply increase is charged only on selected nonfull rows, so does not affect that full-row charge. Consequently
```
D'<=2l-F+3(r+c-n)<=2l-F+3(1-j).
```
If D'>=3, l>F/2, so the unique majority template forces J=J0. If R nonempty, all H columns are in C and every row of R contributes >=h to complement weight; moreover j0 in J, so no complement supply increase. Using (2), and absorbing the extra quota on chosen U rows, gives D'<=g-3b+(3-h)|R|<0. Hence R empty, I all. At this last cut, V empty, J=J0, the row maximum from section 2 is unchanged by lowering t by two at chosen rows: each has p_J=q_J=0 and t-2>=0, hence its maximum remains zero. The fixed supplies subtract exactly 3d from the maximum. Thus D'<=D0-3d=0.

This exhausts every cut. By integral max flow the modified network is feasible. Section 2 yields a lift with sum 3 and negative mass <=2k, and hence at most 4k+3 permutations. This completes the all-order upper bound.

## 4. Lower bound and implications

For n=3k+2>=5, take A=uv^T where u has n-1 positives and one negative, v has one positive and n-1 negatives. Both vectors sum to zero mod 3. For an expression with P positive and Q negative permutations, the two types of column give 2P+Q>=6k+3 and P+2Q>=6k+3 (the weighted cell minima). Thus P+Q>=4k+2. Equality forces all weighted inequalities tight. Each minority cell in the last row then has exactly one occurrence, so that row has n occurrences, contradicting P+Q=4k+2>n. Therefore beta>=4k+3. This is Agent 21's earlier extremizer and supplies sharpness.

The proof resolves the zero-residue diameter completely. The only remaining ternary diameter gap is the nonzero residue at n=3k>=9, in {4k,4k+1}; that distinct gap is not claimed resolved here. All sharp companions await independent review. This theorem does not increment the count of distinct original solved questions.

## 5. Exact experimental checks and falsified shortcuts

[Checker](../sims/zero-sum-repair-agent15.py) uses the exact NetworkX flows from [the previous checker](../sims/zero-sum-sharp-agent15.py). It plants both perpendicular templates, validates residues, checks both old orientations, then applies the fixed correction when both fail, verifying every entry congruence, each exact line sum and negative mass. Deterministic generated tests at n=26,29,35,50,80,101,149: 134 instances, 85 old-network successes, 49 both-fail cases all repaired. Additional sparse block family with g=6,a=7,h=24,b=1 tested at n=26,29,50,101,200,401, all old orientations fail and all repaired. On that family both positive-only and negative-only schemes (the latter with one negative-zero selection per line via a shared port) fail at n=101,200,401. Thus a naive four-way sign/direction dichotomy is false; the mixed fixed-negative plus positive-zero repair is essential to this approach. These are exact checks of finite instances, not premises of the cut proof.
