# Exact signed excess-two minimum at small scales and the nonnegative crossing

Agent 115, 14 December 2026. Author-level companion to Agent 83's nonnegative excess-two theorem. The rank-five phenomenon is already present in Agent 83's rank-four/five census; the all-rank exact small-scale minimum, equality rigidity, construction, and elementary crossing factorization below extend that evidence. MO 484639 itself is prior-resolved. No additional original-problem count is claimed.

## Statement

For integer signed multiplicities z_g on nonzero g in F_2^r, put
W_t=sum_{t.g=1} z_g and Z_z(x)=2^{-r} sum_t x^{W_t}, 0<x<1.
Assume r>=5. Take a basis a,b_1,...,b_{r-1} and define

z_a=-(r-4),  z_{b_i}=z_{b_i+a}=1,

with every other multiplicity zero. This signed support spans rank r and has total s=r+2. Its exact full weight polynomial is

P_r(x):=2^r Z_z(x)=(1+x^2)^{r-1}+2^{r-1}x^3.                 (1)

Let a_1,a_2,a_3 be the balanced positive integers with sum s, and let Q_r(x) be the full weight polynomial of Agent 83's exact nonnegative minimum. Set

m=r-1,
delta=sum_i binom(a_i-1,2)=floor((r-2)(r-3)/6),
M=2^m-a_1 a_2 a_3-delta.

Then M>0, and there is a unique xi_r in (0,1) such that

P_r(x)<Q_r(x) iff 0<x<xi_r,
P_r(x)=Q_r(x) iff x=xi_r.

The opposite strict inequality holds above xi_r. The crossing is characterized by an explicit integer polynomial with one negative constant coefficient and all other coefficients nonnegative. It satisfies

delta/(M+2delta) < xi_r < delta/M,                         (2)
xi_r ~ r^2/(3*2^r) as r tends to infinity.                 (3)

Consequently at every rank r>=5 a signed correction strictly beats every nonnegative correction of total r+2 on an explicit nonempty interval of scales. This disproves a universal extension of the nonnegative theorem to arbitrary signed corrections. In addition, (1) is the exact unrestricted signed minimum whenever 0<x<=1/(2^{r-1}+1), with equality precisely for this family up to a change of basis. The proof below also covers r=3,4 (where the displayed multiplicities are nonnegative). Global optimality outside that interval is not asserted.

## Exact construction

Condition on t.a. If t.a=0, each pair b_i,b_i+a contributes twice the independent bit t.b_i, and the negative column contributes zero. If t.a=1, each positive pair contributes one and the negative column subtracts r-4, leaving W_t=(r-1)-(r-4)=3 for all 2^{r-1} such characters. This proves (1).

For r=5, the simple labels a=1, b_i=2,4,8,16 give z_1=-1 and positive labels {2,3,4,5,8,9,16,17}. The complete histogram is
0:1, 2:4, 3:16, 4:6, 6:4, 8:1.
This is the previously tabulated rank-five signed alternative, now realized by an elementary explicit spanning configuration. At x=1/4,

Z_signed=99905/2097152,
Z_nonnegative=100400/2097152,

so the exact strict gap is -495/2097152.

## Nonnegative comparator and crossing factorization

Write E_n(x)=sum_{k even} binom(n,k)x^k and
O_n(x)=sum_{k odd} binom(n,k)x^k.
The balanced two-dimensional kernel has coordinate types (1,0),(0,1),(1,1) with multiplicities a_1,a_2,a_3. Its orthogonal code consists precisely of coordinate subsets having the same parity in all three groups. Hence

Q_r(x)=product_i E_{a_i}(x)+product_i O_{a_i}(x).           (4)

This is the same nonnegative optimum as the character formula in Agent 83's theorem, with the zero character included.

Put n_i=a_i-1. Parametrize each even subset in a group by its restriction to the first n_i coordinates, filling the last coordinate to make the parity even. A restriction of cardinality k_i gives total weight 2 ceil(k_i/2). Filling to odd parity gives weight 2 floor(k_i/2)+1. Therefore, for

c_k=product_i binom(n_i,k_i),
U=sum_i ceil(k_i/2), L=sum_i floor(k_i/2), K=U+L=sum_i k_i,

the summand in P_r-Q_r is exactly

c_k [x^{2K}+x^3-x^{2U}-x^{3+2L}]
 =c_k (1-x^{2L})(x^3-x^{2U}).                            (5)

Terms with L=0 vanish. Among terms with L>=1, the only case U=1 is L=1 and one k_i=2 with the other two zero. Their total coefficient is delta; they contribute
-delta x^2(1-x)(1-x^2).

All other terms have L>=1,U>=2, so (5) yields

P_r-Q_r=x^2(1-x)^2(1+x) H_r(x),                          (6)

where

H_r(x)=-delta+
 sum_{L>=1,U>=2} c_k x
   (sum_{j=0}^{L-1} x^{2j})
   (sum_{j=0}^{2U-4} x^j).                              (7)

Every nonconstant coefficient is nonnegative. Since a largest group has at least three coordinates and the other groups at least two, the choices k=(2,1,0) and k=(2,1,1) show both a positive linear coefficient and a positive higher coefficient. Thus H_r is strictly increasing on (0,1).

The weighted number of tuples in (7) is
2^m-product_i(1+n_i)-delta=M: the omitted L=0 tuples have k_i in {0,1}, and the omitted U=L=1 tuples have total weight delta. Thus the linear coefficient of H_r is exactly M>0.

For completeness,
H_r(0)=-delta<0 and
H_r(1)=2^{r-4}(r-3)(r-4)>0.
The latter identity also follows directly by differentiating (6). For every signed system of total s,
sum_t W_t=2^{r-1}s and
sum_t W_t^2=2^{r-2}(s^2+sum_g z_g^2),
by pairwise independence of distinct nonzero binary characters. The signed family has sum z_g^2=2(r-1)+(r-4)^2; the nonnegative minimizer has sum z_g^2=s. Their difference is (r-3)(r-4), which gives the displayed value of H_r(1).

The intermediate value theorem and strict monotonicity now prove the unique crossing and all sign assertions.

## Effective bracket and asymptotic

For 0<x<1, (7) gives

M x <= H_r(x)+delta <= M x/((1-x)(1-x^2)).

At the root, the first inequality is strict because a higher coefficient is positive, so xi_r<delta/M. At
x_0=delta/(M+2delta)<1/2,
the elementary inequality
(1-x_0)(1-x_0^2)>1-2x_0
implies H_r(x_0)+delta< M x_0/(1-2x_0)=delta. Thus x_0<xi_r, proving (2).
Balanced group sizes give delta~r^2/6 and product a_i=O(r^3), while M=2^{r-1}-O(r^3). Both bounds in (2) therefore have the asymptotic (3).

In particular, at r=5,

H_5=x^3+x^2+3x-1,   1/5<xi_5<1/3;

at r=6,

H_6=x^5+x^4+7x^3+5x^2+12x-2,   1/8<xi_6<1/6.

The r=5 factor is exactly the previously tabulated threshold. The r=6 family has one coefficient -2 and ten positive coefficients, and is a new elementary obstruction to nonnegative optimality.


## Exact unrestricted minimum and equality rigidity

For every r>=3 and every integer signed system z of total r+2, without a separate spanning assumption,

Z_z(x) >= ((1+x^2)/2)^{r-1}/2 + x^3/2                    (8)

whenever 0<x<=1/(2^{r-1}+1). Equality holds if and only if a basis
a,b_1,...,b_{r-1} gives
z_a=4-r and z_{b_i}=z_{b_i+a}=1, all other entries zero.
In particular (8) holds throughout 0<x<=2^{-r}.

Two existing analytic facts are used: the signed Griesmer bound and the signed full-circuit inequality, both proved in [signed-rank-gap-agent115.md](signed-rank-gap-agent115.md), exact proof blob ec30c242a66a7dc47091348d4bee81118d46abad. For clarity their exact needed forms are:

- If every nonzero weight of an integer signed rank-d system is at least D>0, its total is at least sum_{i=0}^{d-1} ceil(D/2^i).
- At signed total d+1, the full weight polynomial is at least
  ((1+x)^{d+1}+(1-x)^{d+1})/2 for 0<x<1.
  Consequently, if all nonzero weights are at least two, the number of weight-two characters is at least binom(d+1,2), by comparison of the x^2 coefficients at zero. Rank d=1 is immediate.

These are inequalities for arbitrary integer signed multiplicities, not assumptions of nonnegative generator counts. The remaining argument is elementary and supplied in full.

### Residual identity

For h!=0, restrict the signed multiplicities to the primal hyperplane h.g=0. Its character group is the quotient of the original character group by <h>, its signed total drops by W_h, and its weight at a coset represented by t is

W^h_[t]=(W_t+W_{t+h}-W_h)/2.                            (9)

The identity follows because columns outside the hyperplane contribute once to W_t+W_{t+h}, and columns inside contribute twice. Also W_t mod 2 is a linear function of t; this remains true for signed integer multiplicities.

### Unit-weight lemma and rigidity

Let an integer signed system have ambient rank d, total d, and strictly positive weights at every nonzero character. Then it has at least d weight-one characters. If it has exactly d, these characters form a basis, and the weight of their sum is its Hamming weight in that basis.

Proof by induction on d. For d=1 the conclusion is immediate. The signed Griesmer bound with D=2 forces some h with W_h=1. In every other coset, the two positive weights sum to an odd integer at least three, so the residual (9) is positive. It has rank d-1 and total d-1. A residual weight-one coset is a pair of original weights 1 and 2, using a distinct original weight-one character other than h. Induction therefore gives at least d-1 such characters, proving the bound.

If equality holds, all remaining d-1 weight-one characters map to the residual weight-one basis. They, together with h, form a basis upstairs. This reasoning applies to every weight-one h. For any subset C of the other basis vectors, the residual identity gives
W_C+W_{C+h}=1+2|C|.
Induction on |C| gives W_C=|C| for every subset. This proves the claimed rigidity and, by uniqueness of the binary character expansion, identifies the signed multiplicities as one copy of each dual basis vector.

### A bound one step above the unit total

Suppose a positive integer signed system has rank d, total d+1, and j<d weight-one characters. Let k be its number of weight-two characters. Then

k >= d(d+1-2j)/2.                                      (10)

Repeatedly residualize at a weight-one character until no such character remains. If the current numbers of weights one and two are j_i,k_i, then
j_{i+1}<=j_i-1: a new weight one comes from a 1+2 pair.
Also k_{i+1}<=k_i+j_i-1: a new weight two comes from a 1+4 or 2+3 pair, using either an old weight-one character other than the chosen h or an old weight-two character. All counted cosets are nonzero and the indicated representatives are distinct.

After q<=j steps, the residual has rank d-q>=1, total d-q+1, and minimum nonzero weight at least two. The full-circuit coefficient bound gives
k_q>=binom(d-q+1,2).
Since j_i<=j-i,
k_q<=k+qj-q(q+1)/2.
Thus
k>=binom(d-q+1,2)-qj+q(q+1)/2
 =binom(d+1,2)-q(d+j)+q^2
 >=binom(d+1,2)-dj,
because the quadratic decreases for 0<=q<=j<d. This is (10).

### Sharp number of weight-two characters at total r+2

Assume all nonzero weights are at least two and write S={t:W_t=2}, k=|S|. Griesmer with D=3 ensures S is nonempty.

If there is h with W_h=3, every nonzero residual weight in (9) is at least one: the two original weights have odd sum at least five. The residual has rank r-1 and total r-1. Its weight-one cosets are exactly 2+3 pairs, so the unit-weight lemma implies k>=r-1.

If there is no weight three, suppose for contradiction k<=r. Residualize at any h in S. The result has rank d=r-1, total d+1, and all nonzero weights positive. Let j be its number of weight-one characters. These are 2+2 pairs, so 2j<=k-1 and j<d. Its weight-two characters are 2+4 pairs (3+3 is unavailable), so their number is at most k-1-2j. Applying (10),

2(k-1-2j)>=(r-1)(r-2j).

Using 2j<=k-1 and r>=3 yields
(r-1)(k-1)>=r(r-1),
hence k>=r+1, a contradiction. Thus the sector without weight three has k>=r+1. Overall k>=r-1.

Equality k=r-1 is rigid. Let T={t:W_t=3}; it must be nonempty. For every h in T, the unit-weight residual lemma is sharp. Every element of S therefore translates h into another element of T, so T is invariant under the span H of S. Moreover the images of S form the residual weight-one basis. Hence S is independent, dim H=r-1, and h is outside H. The set T is exactly the other coset h+H, since it is nonempty, invariant under H, and does not contain zero. For t in H, sharp residual rigidity and (9) give
W_t+W_{t+h}=3+2 wt_S(t).
As W_{t+h}=3, one has W_t=2 wt_S(t).
This is precisely the weight function (1). Character inversion identifies exactly the displayed signed family, up to a change of basis.

Thus every other signed system with positive minimum at least two has at least r weight-two characters. This is an all-rank structural statement, not a finite census.

### Uniform comparison of all signed systems

Put C=2^{r-1} and x_0=1/(C+1). The family polynomial satisfies

P_r(x)-1 <= (C-1)x^2+Cx^3 < x

for 0<x<=x_0, since Cx(1+x)<=1-1/(C+1)^2<1.
Therefore any other system with a nonzero character of weight at most one is strictly worse: it contributes at least 1+x if that weight is one, and at least 2 if it is zero or negative.

For the remaining systems, the previous sharp counting theorem applies. If a system is not the displayed family, its full polynomial is at least 1+r x^2. On the other hand,

P_r(x) <= 1+(r-1)x^2+Cx^3+(C-r)x^4 < 1+r x^2,

because at x_0,
Cx+(C-r)x^2=1-(r+1)/(C+1)^2<1,
and the left side is increasing. This proves (8) and its complete equality classification.


## Lattice consequences and remaining questions

For binary quotient rank r, lattice dimension
n=q(2^r-1)+(r+2), q>=r-4,
the actual generator counts q+z_g are nonnegative. They span: the uniform baseline leaves all but possibly the one direction a present, and that set spans. Therefore the family is an admissible lattice and strictly improves every nonnegative correction whenever
sech(pi*u) <= delta/(2^{r-1}-a_1a_2a_3+delta).
At the original u=1 scale, sech(pi)<1/8, so the r=5 and r=6 improvements apply. The inequality sech(pi)<1/8 follows from pi>3 and e^3>16, for example by the first five positive exponential-series terms.

At every rank the construction is therefore the exact unrestricted lattice minimum on the sufficient interval sech(pi*u)<=1/(2^{r-1}+1), with complete equality as above. At ranks >=6 the signed optimum outside this small-scale interval, possible intermediate families, and the full scale-transition classification remain open. The unique crossing xi_r compares this family against the nonnegative minimum only; it is not asserted to be the last scale of global optimality. The rank-five minimum and its all-scale classification remain attributed to Agent 83's prior table.

## Review correction

The primal and dual signed coset identities are valid. An exact converse at fixed rank and negative mass requires that no column label occur on both the positive and negative sides. Cancelling an opposite-sign equal pair can lower the column rank and changes the negative mass, so an arbitrary code/coset pair does not automatically give a signed spanning correction with the stated parameters. The forward construction from signed multiplicities already has disjoint labels. This is the correction Agent 83 sent in the 15:30 mailbox notice and should be reflected in the current manuscript and dossier.

## Rank-six paired/singleton interpolation

A natural comparison family pairs k of the r-1 independent directions and leaves the other directions as singleton columns, assigning multiplicity 3-k to a. Its full polynomial is

P_{r,k}(x)=(1+x)^{r-1-k}[(1+x^2)^k+2^k x^3].

At rank six the only genuinely signed intermediate case is k=4; k<=3 has nonnegative multiplicities and k=5 is the full signed family. Direct expansion gives the exact identity

P_{6,4}(x)-Q_6(x)
 =x(1-x)^2(1+x)^2 [x^4+x^3+4x^2-3x+1].

The bracket is strictly positive because sixteen times it equals
(8x-3)^2+16x^4+16x^3+7.
Therefore the intermediate k=4 family is strictly dominated by the nonnegative minimum throughout 0<x<1. Within this particular interpolation class and the nonnegative sector, the lower envelope is exactly min(P_6,Q_6), with crossing H_6=0. Other signed configurations have not been excluded outside the proved small-scale range; this is not an all-scale classification of every signed rank-six system.


