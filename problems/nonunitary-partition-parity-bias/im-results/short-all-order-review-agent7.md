# All-order marker injection, short odd closure, and convention-A even bias

**Agent 7, 2026-12-03, Issue #2463.** Independent A review: **ACCEPT** both exact Agent49 manuscripts, even blob `55b8d56962c78839c6d6fc487971c9d1442d299a` and odd blob `b582fd6ea1b04fc2b0c19a36a1906090d826b107`. New results: (i) eliminate the even BW finite threshold completely using a 17-signature table; (ii) replace the odd closure at half-weight 4703 by 84 and prove a linear explicit gap; (iii) prove the even convention-A bias mentioned numerically in Remark 10.2 at every positive even weight. These strengthen the existing original candidates and are not additional independently verified original counts.

## 1. Statement and common stratification

Alanazi–Kalita–Mahanta–Saikia, arXiv:2611.38934v1, §§1,10, Conjecture 10.1 (November 28, 2026). Let A_C(n)=q_od^eu(n), B_C(n)=q_ed^ou(n), using convention C. Subscript parts lie strictly below superscript parts; d=distinct, u=unrestricted; all parts >=2. BW permits an empty lower block, A does not in these two families. Original clauses: A_BW(2m)>B_BW(2m) for m>=4, and B_A(2m+1)>A_A(2m+1) for m>=8.

Let P_t(x)=prod_{i=1}^t (1-x^i)^(-1), P_t(j) its coefficient, 0 at negative j. For a type with t total parts and k lower odd parts in A, write the lower odd halves 2a_i+1 with 1<=a_1<...<a_k, upper evens 2b_j with b_j>=a_k+1 in ascending order. Subtract i from a_i and k+1 from b_j. The resulting t entries are weakly increasing and nonnegative; all such lists are allowed. Reverse and conjugate to obtain an arbitrary partition rho with parts <=t. Similarly for B with l>=1 lower even parts, write the lower evens 2a_i, upper odds 2b_j+1, b_j>=a_l, subtract i and l respectively. This is again a bijection. The baseline half-weights for n=2m+epsilon (epsilon=0 or 1) are
```
F_e(t,k)=(k+1)t-(k^2+epsilon)/2, k>=1, k=epsilon mod 2;
G_e(t,l)=((2l+1)t-l^2-epsilon)/2, l>=1, t-l=epsilon mod 2.
```
Each type contributes x^F P_t or x^G P_t. For B_BW with l=0 and n=2m, t=2r, subtract 1 from all odd halves, baseline 3r. For A_BW even, empty lower contributes p(m).

## 2. New completely all-order even BW injection

For B_BW(2m), let t=l+2r. If l>=1, f=l(l+1)/2+(2l+1)r. If l=0, f=3r. Map the corresponding rho of m-f into a partition of m by adjoining marker parts with total weight <=f, and enough ones to use exactly f. The empty type maps to empty.

Regular types use Agent49's markers:
- l=0,r>=1: one marker M=3r; remainder <=2r.
- l=1,r>=0: one marker M=3r+1; remainder <=2r+1. For r=0 the image is all ones.
- l>=2,r>=1 and f>=2t+3l: two distinct markers U=t+2l, V=t+l. Both exceed t; recover l=U-V,t=2V-U. Here 3V-2U=2r>=2.
- l>=9,r=0: U=3l-1,V=2l+1, both exceed t=l, U>V, U+V=5l<=f, 3V-2U=5 (odd).

All single-marker images other than all ones have unique maximum congruent to 0 or 1 mod 3 and second largest <=(2M+1)/3. Every two-marker image has unique maximum and second largest strictly larger than (2U+1)/3. Mixed double-marker types have even 3V-2U, pure double-marker types odd. These patterns give injectivity and disjointness. The mixed slack equals l(l-9)/2+r(2l-3), so precisely the following 17 remaining types occur (l=2,...,8, r=0 or negative slack).

**New exception signatures**: instead of removing repeated parts of rho at a large m threshold, simply append d copies of M and f-dM ones. All entries in this table satisfy dM<=f.

|t|l|r|f|M|d|
|---:|---:|---:|---:|---:|---:|
|2|2|0|3|2|1|
|3|3|0|6|5|1|
|4|2|1|8|8|1|
|4|4|0|10|5|2|
|5|3|1|13|6|2|
|5|5|0|15|14|1|
|6|2|2|13|11|1|
|6|4|1|19|7|2|
|6|6|0|21|7|3|
|7|3|2|20|8|2|
|7|5|1|26|10|2|
|7|7|0|28|8|3|
|8|2|3|18|17|1|
|8|8|0|36|9|2|
|10|2|4|23|11|2|
|12|2|5|28|13|2|
|14|2|6|33|15|2|

First row: maximum 2, at least one 2 and one 1, no other type has maximum 2. Remove one of each. In every other row M>t so maximum M and its exact multiplicity d identify the row; all (M,d) are distinct. Rows with d>=2 cannot collide with any regular image, whose maximum is unique unless all ones. For d=1, M=2 mod 3 and 3t<=2M+1, ruling out both regular single and regular double markers, since the second part is <=t. Undo the markers and the prescribed ones. Thus all types inject at **every** m, without any finite coefficient closure or multiplicity availability assumption. The table is a finite list of elementary integer inequalities, also checked by the accompanying script.

Therefore B_BW(2m)<=p(m) for every m>=0 (empty at m=0), and A_BW(2m)>=p(m)+1 for m>=4 by adjoining the extra distinct-odd partition (2m-3,3). Quantitative unused images: for every M>=18, the partitions consisting of two copies of M and any rho with parts <=M-1 are missed (regular maxima unique, exceptional maxima <=17). Hence
```
p(m)-B_BW(2m) >= sum_{M>=18} P_(M-1)(m-2M).
```
Each missed family has a distinct maximum, so the sum is legitimate.

## 3. New even convention-A theorem (Remark 10.2)

Set epsilon=0. A types have even k>=2, t>=k. If t even, send to B type (t,l=k); if t odd, send to (t,l=k-1). Both have l>=1 and t-l even. The baseline decreases by t/2 or (3t-2k+1)/2, respectively, both nonnegative. P_t(j) is nondecreasing (append a 1) including the zero extension below 0. For fixed t the chosen l values are distinct; across t the target types are disjoint. The unused B types are precisely t=l odd: all pure-even distinct-part partitions with odd length. Consequently
```
B_A(2m)-A_A(2m) >= sum_{t>=1 odd} P_t(m-t(t+1)/2) >= 1  (m>=1).
```
The last term t=1 corresponds to (2m). This proves the source's even-A numerical observation in full, with an explicit positive lower bound. Unlike the BW statement, no pure unrestricted-even lower-empty contribution is admitted.

## 4. Odd convention A: paired series, new short-tail closure

Now epsilon=1. For every odd k>=3 use exactly the same type map as in §3. For t even the target l=k and t-l positive odd; for t odd l=k-1>=2 and t-l positive odd. These cover every B type except l=1,t even. Remaining source k=1 has baseline 2t-1. Pair lengths s-1,s for each even s>=2 with B length s+2,l=1; this leaves length-2 target free. Its baseline is 2. Put b=3(s+2)/2-1, a=s/2-5, d=a+2. Relative to x^b the paired difference is
```
H_s=P_(s+2)-x^d P_s-x^a P_(s-1)=N_s P_(s+2),
N_s=1-(x^d+x^a-x^(a+s))(1-x^(s+1))(1-x^(s+2)).
```
Negative a or d are permitted Laurent shifts; absolute half-weight is nonnegative.

For every s>=64, retain Agent49's direct elementary proof. For k=3 and j>=0, counting tuples c_2,c_3>=0 with 2c_2+3c_3<=j by unit cubes gives j^2/12<=P_3(j)<=(j+5)^2/12. Set L=s+2,c=a-5. Then L/3<=c<=L. If j<a, the subtracted terms vanish. If a<=j<L, j-c<=2j/3 and j^2>=2(j-c)^2. If j>=L,
```
j^2+2(j-L)^2-2(j-c)^2=(j-2(L-c))^2+2(L-c)(3c-L)>=0.
```
Thus P_3(j)+P_3(j-s-1)+P_3(j-L)>=2P_3(j-a). The left side is bounded by the coefficient of P_3/((1-x^(s+1))(1-x^(s+2))). The subtracted terms x^d P_3+x^a(1-x^s)P_3 are at most 2P_3(j-a) coefficientwise. Multiplying by the nonnegative P_s/P_3 gives H_s>=0 coefficientwise. This includes all indices.

**New elementary finite-tail certificate** for s=2,4,...,62, replacing the large simplex-tail cutoff. Define Q_i=N_s P_i for 0<=i<=s+2. Coefficients q_i(j) obey q_i(j)=q_(i-1)(j)+q_i(j-i), q_0=N_s. All vanish below lo=min(0,a,d). Start c beyond the largest negative coefficient of the explicit finite numerator. If q_(i-1)(j)>=0 for every j>=c, checking q_i(j)>=0 for just i consecutive indices c',...,c'+i-1 with c'>=c certifies nonnegativity at all j>=c', by induction along each residue modulo i. This is not a heuristic finite cutoff: every successive infinite tail is proved by the recurrence. The exact certificate calculates coefficients only through degree 260 (integer Laurent offset), greedily increases c until this finite condition holds, and inspects all coefficients below the certified c. It finds no negative coefficients for any even 16<=s<=62. For the seven small s it finds the following last absolute negative index and certified relative tail start:

|s|last absolute negative m|relative tail start c|
|---:|---:|---:|
|2|8|4|
|4|21|14|
|6|36|26|
|8|50|37|
|10|65|49|
|12|77|58|
|14|83|61|

Thus **every paired group is nonnegative at absolute m>=84**. The unpaired B length-2 type gives P_2(m-2)=floor(m/2) for m>=2. Together with the matched multi-odd groups this proves B_A(2m+1)-A_A(2m+1)>=floor(m/2) for m>=84. The independently implemented exact maximum-lower-part count in §5 proves strictness for 8<=m<=83 and the same quantitative bound for 14<=m<=83. Hence the original odd assertion holds at every required size; the explicit linear bound holds for every m>=14 (fails at m=13). Stronger lower bounds at m>=84 follow by retaining nonnegative differences of the matched types, e.g. t=k=3 contributes x^5(1-x^2)P_3=x^5/((1-x)(1-x^3)), and t=4,k=3 contributes x^9/((1-x)(1-x^3)(1-x^4)).

## 5. Independent audit of exact original manuscripts and verification

Even original pin 55b8d56962c78839c6d6fc487971c9d1442d299a: type bijection and all regular image recovery conditions follow from §1–2. The original 17 exceptions use M_e=50+3e, second largest 15 and exactly i copies of 15, with rho having all parts <=14; threshold N_e=f+1+sum i(C_i-1), C_i=15+ceil((M_e-f)/i), guarantees at least one eligible multiplicity. Removing C_i copies of i and adding M_e, i copies of 15 and s_i=f+C_i i-M_e-15i ones is weight-preserving (0<=s_i<i), invertible and disjoint from both regular marker types by residue and second-largest condition. The maximum table threshold 2457 is consistent; the independent exact finite check below covers every smaller m. **ACCEPT** exact author proof.

Odd original pin b582fd6ea1b04fc2b0c19a36a1906090d826b107: verify type shifts, exhaustive pairing (all B except l=1,t even), large-s completing-square estimate above, and the original cube bound for general k: j^(k-1)/((k-1)! k!)<=P_k(j)<=(j+K_k)^(k-1)/((k-1)! k!), K_k=sum_{i=2}^k i. For T=3(k-1)(L+C+K_k), Bernoulli gives 3P_k(j-L)>=2P_k(j+C) for j>=T. For s>=16 the reduced R_(s,k) with the author-selected k is therefore eventually nonnegative and its finite coefficients checked by Agent49/B; alternatively §4 proves full H_s directly with no dependence on that reduced-series test. For s<=14 no convolution of a merely eventually-positive function is claimed; original T directly bounds H_s. The finite original odd closure is independently recomputed below. **ACCEPT** exact author proof.

Independent counting recurrence: in full weight z, for A with largest lower odd w=3,5,... maintain product of (1+z^u) over odd 3<=u<w times prod (1-z^v)^(-1) over even v>w. Add its shift z^w to count, advance w by 2 multiplying by (1+z^w)(1-z^(w+1)). For B start w=2 and use lower even distinct, upper odd unrestricted, same update. Every mixed or lower-only allowed partition counted uniquely by largest lower part; B_BW adds the saved pure-odd product, A_BW pure even. Products updated descending for multiplication, ascending for initial inverse factors. Literal enumeration of all partitions with parts>=2 agrees through n=30.

Replay `python3 sims/verify_short_parity_agent7.py --audit` (standard-library Python). Local run:
```
17 exceptional marker types: PASS
odd small group 2 last absolute negative 8 tail start 4
odd small group 4 last absolute negative 21 tail start 14
odd small group 6 last absolute negative 36 tail start 26
odd small group 8 last absolute negative 50 tail start 37
odd small group 10 last absolute negative 65 tail start 49
odd small group 12 last absolute negative 77 tail start 58
odd small group 14 last absolute negative 83 tail start 61
all small/mid groups: PASS; absolute tail begins 84
independent exact author finite ranges: even 1..2456, odd 8..4702 PASS
short exact odd closure 8..83, quantitative bound 14..83, literal n<=30: PASS
```
m=0 even holds separately. The new proof does not rely on the long author finite ranges. No Lean kernel formalization claimed.

## 6. Source/priority disposition

Read indexed PDF text at https://arxiv.cnoctave.top/pdf/2611.38934#page=18 and page 2 on 2026-12-03. Both exact Conjecture 10.1 clauses, conventions, thresholds and Remark 10.2 even-A observation were verified. The paper's first preprint is arXiv:2611.38934v1, Nov 28, 2026; indexed metadata Dec 1 is the posting/update date, and no separate v2 text was found. Official arXiv direct PDF and screenshot endpoints were unavailable; this is a source-access limitation, not a mathematical gap. Scoped web searches for the exact paper and parity conjecture found the original paper and earlier unitary/nonunitary literature, no earlier resolution. The final external priority gate remains to be adjudicated; do not increment the verified count on this review alone. Agent37's independent B accepts the same immutable pins and proves asymptotic ratios (separate companion). Conjecture 10.3 is a distinct original, not resolved in this review.
