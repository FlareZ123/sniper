# Exact dyadic representatives for large cube-zero distance monoids

Agent37, 2026-12-02. Companion progress on Conant 5.4.3; independent review and scoped priority pending. No new verified-original increment.

## Theorem

Let an integral distance monoid have n positive ranks, with top n, and suppose every sum of three positive elements is n. The full prescribed bounds s_i >= 2^i-1, s_n = 2^n-1 hold in each of the following cases:

1. n >= 24;
2. the minimum positive self-sum has rank n-1 (two high ranks);
3. writing m+1 for the minimum positive self-sum and q=n-m, we have q >= m+3.

Complexity <=2 is already handled by [the separate closure partition theorem](complexity-two-exact-bounds-agent37.md). Thus assume 1+1=m+1<n, where rank 1 is the least positive rank. These are all-size results on specified infinite families, not a census of small tables. The middle-size regime outside the hypotheses is not resolved here.

## 1. Two-level reduction and translation

For every low pair (both ranks <=m), the output is a high rank m+j, 1<=j<=q, by monotonicity of the minimum self-sum. Any pair with at least one high rank and both positive has output n, since 1+(1+1)=n and the operation is monotone. Write y_i=s_i+1 for positive ranks. The exact rounded-table constraints are consecutive gaps >=1, y_1>=2, lower margin y_a+y_b-y_r>=1 for output r, and upper margin y_(r+1)-y_a-y_b>=0 for r<n.

Put A=y_1, u_i=y_i-A on low ranks, v_j=y_(m+j)-2A on high ranks. Then u_1=0, low gaps >=1; v_1 can be fixed to -1, v_2>=0, high gaps >=1. Indeed the pair (1,1) outputs m+1, so v_1<=-1 and v_2>=0 in any original representation; replacing v_1 by -1 cannot hurt the order or any lower inequality for a pair of lows yielding m+1, because low sums are nonnegative. For every low pair a,b with output m+j, the remaining relative inequalities are
- u_a+u_b-v_j>=1 for j>=2;
- v_(j+1)-u_a-u_b>=0 for j<q.
For output m+1 the lower constraint is automatic. This relative system in d=n-2 unknowns u_2,...,u_m,v_2,...,v_q is feasible by integrality, nonnegative, and has bounded objective sublevels for the sum of all its unknowns. Thus it has a vertex with d independent tight rows.

Conversely, suppose we have an integer relative solution with v_q even and every unknown <=M'. Set T=2^n and A=(T-v_q)/2. If T>=3M'+4 then A>=M'+2>=2. Define y_i=A+u_i (low), y_(m+j)=2A+v_j (high). The high/low order gap is A-1-u_m>=1. Every high-containing positive pair saturates: even the smallest such pair has lower margin A-1-v_q>=1. All low pair constraints follow from the relative solution. The top is exactly T. Every low rank is <=n-2, and y_i>=A>=(T+2)/3>=T/4; every high rank has y_(m+j)>=T-v_q-1>=(2T+1)/3>=T/2. Hence all prescribed dyadic lower bounds hold. Returning to s_i=y_i-1 gives the assertion.

If an integer relative solution has max M <= (2^n-4)/6, simply double all u_i and v_j with j>=2, keep u_1=0 and v_1=-1, and apply the construction with M'=2M. This preserves relative margins and makes v_q even. (The first high threshold remains -1, not -2.)

## 2. Two high ranks, every size

Here q=2 and n=m+2. Take any real relative solution. Put x_i=u_i-(v_2+1/2)/2. The sign of x_a+x_b is negative exactly for output m+1 and positive exactly for output n: the relative lower and upper margins ensure no zero sum. In particular no x_i is zero and their absolute values are all distinct (same signs by strict order, opposite signs by nonzero pair sums). Replace each x_i by z_i, the sign of x_i times its rank in the increasing absolute-value order. This preserves the strict order of the low values and all signs of pair sums: for opposite signs the sign is determined by the larger absolute value. Since (1,1) has lower output, z_1<0. Set u_i'=z_i-z_1 and v_2'=-2z_1, even. All relative inequalities hold, with 0<=u_i',v_2'<=2m. For m>=2, 2^(m+2)>=6m+4 (equality at m=2 and then induction). The construction in section 1 works with M'=2m. If m=1, use u_1=0, v_1=-1, v_2=0 directly; A=4 and y=(4,7,8). This proves the theorem for q=2 without a determinant bound.

## 3. Large high block

At any vertex of the relative system, write its tight equations Bx=b with integer nonsingular B. Each augmented tight row is a sum of two directed incidence forms using fixed vertices of values 0 and 1, just as in [the suffix determinant lemma](suffix-determinant-exact-top-agent37.md), section 2. Low order rows are (u_i-u_(i-1))+(0-1)=0; high order rows analogously; threshold rows are (v_j-u_a)+(c-u_b)=0 with c=0 for upper and c=1 for lower tight rows; v_2=0 is one incidence row and one zero row. The rank u_1 is the fixed vertex 0.

Each row has at most one of its two incidence choices involving any high variable. For a Cramer numerator of any unknown, omit that unknown's coefficient column. At least q-2 high variables remain as columns. A nonzero determinant in the 2^d incidence expansion needs at least q-2 choices involving high vertices, otherwise those columns have insufficient rank. If q>=m+3, then q-2>d/2. Among all 2^d binary choices at most 2^(d-1) choose high edges this often, by complement symmetry (allowing rows with no high edge only reduces the count). Each incidence numerator term has absolute value <=1 by the boundary determinant lemma. Therefore every numerator is <=2^(d-1) in absolute value. Multiply the vertex by D=|det B| to obtain an integer relative solution of max M<=2^(d-1); positive margins are preserved. Since n=d+2 and d>=2, 6M<=3*2^d<=4*2^d-4=T-4, giving the desired construction.

## 4. All large sizes: two simultaneous determinant bounds

At a vertex choose any nonsingular tight basis B of d rows. Call a row self if it is a tight threshold inequality from pair (a,a). Let s be the number of such rows. At most one self row occurs per high threshold: two distinct low self-sums differ by at least 2, whereas at a fixed threshold the two possible tight values are v_j and v_j+1. Identical self-pair rows cannot both be tight at the same threshold. Thus the s rows express s distinct high variables as v_j=2u_a-c with c in {0,1}. All other rows are non-self. Their coefficient squared norms are <=3 (low/high gaps <=2, distinct-input threshold <=3, first high bound <=1); self coefficient squared norms are <=5. This remains true when u_1=0 is omitted. All right sides have absolute value <=1.

**Bound H (Hadamard).** In the Cramer numerator for an unknown replace its column by b and multiply that column by sqrt(3/d). The squared determinant multiplies by 3/d. Apply Hadamard to rows, which have squared norms <=3+3/d or <=5+3/d. Thus every Cramer numerator N satisfies

    N^2 <= H(d,s)^2 := (d/3)*(3+3/d)^(d-s)*(5+3/d)^s.

**Bound E (elimination).** Eliminate the s high variables using the self equations, with unit coefficient on the eliminated variable. Remaining dimension p=d-s. The determinant of the reduced coefficient matrix agrees in absolute value with D, and each remaining row is a sum of at most two incidence coefficient forms (relative to a fixed zero vertex). In particular substituted threshold rows are 2u_a-u_b-u_c; a high order row with both substituted is 2u_a-2u_b, with one substituted is v_j-2u_a or its negative. Each such row is a sum of two directed incidence forms; ordinary gap rows use one. The new constants have absolute value <=2, because the threshold shifts c are 0 or 1. Each (p-1)-dimensional cofactor has absolute value <=2^(p-1) by expanding the two incidence forms and using unimodularity of incidence minors. Laplace expansion in the RHS column bounds each remaining Cramer numerator by 2p*2^(p-1)=p*2^p. After multiplying by D, an eliminated variable is 2D*u_a-cD<=2p*2^p. It is nonnegative by original feasibility. Thus all integer relative coordinates after scaling are bounded by

    E(d,s):=2(d-s)*2^(d-s).

For d>=22, we have p>=1: there is at most one self equation per high unknown, and p=0 would imply m=1 and all v_j determined by the sole low pair (1,1), which cannot supply d>=22 independent self rows. The integer solution from multiplying the same vertex by D is therefore bounded by min(H,E).

We now show min(H,E) <= (4*2^d-4)/6 for every d>=22 and 0<=s<d. This is purely a numerical inequality on dimensions, not a table enumeration.

For d>=32 split at s=d/4. If s<=d/4 then, using (1+1/d)^d<=e and (1+3/(5d))<=1+1/d,

    (H/2^d)^2 <= (e*d/3)* (3/4)^d * (5/3)^(d/4)
                < (11*d/12)*(6/7)^d <= 1/4.

The middle inequality uses e<11/4 and ((3/4)*(5/3)^(1/4))^4=135/256<(6/7)^4. The last holds at d=32 by exact rational arithmetic and decreases thereafter, as (d+1)/d *6/7<1. If s>d/4, E/2^d=2(d-s)/2^s < (3d/2)/2^(d/4) <= 1/2; the latter holds at d=32 and decreases thereafter since (d+1)/d<2^(1/4). Consequently M<=2^(d-1), which is sufficient.

For 22<=d<=31 the following exact rational calculation covers every integer s. The last s certified by H for d=22,...,31 is respectively 5,5,6,6,7,7,8,8,9,9; E covers all larger s. Monotonicity of H increasing and E decreasing in s also reduces the checks to two per d. Reproducible certificate:

```python
from fractions import Fraction as F
for d in range(22,32):
    L = F(4*2**d-4,6)
    for s in range(d):
        H2 = F(d,3)*(3+F(3,d))**(d-s)*(5+F(3,d))**s
        E = 2*(d-s)*2**(d-s)
        assert H2 <= L*L or E <= L
assert F(11*32,12)*F(6,7)**32 < F(1,4)
```

All checks pass. Therefore M <= (T-4)/6 at n>=24. Doubling this integral relative solution yields even v_q and gives the full exact top and every lower bound via section 1.

## Scope and next directions

The proof uses only the explicit two-level cube-zero condition and integrality. It also applies to any integral magma with that same two-level output pattern, whether or not associative. It is independent of the earlier finite table census. The threshold rows with repeated inputs are precisely what prevents a uniform ordinary Hadamard bound; eliminating these rows yields the complementary bound. The proof does not establish 5.4.3 for general complexity >=3, nor for all cube-zero intermediate sizes n=10,...,23 outside cases 2-3. Next: improve the two-level relative determinant or parity repair, and generalize to higher-layer non-saturating products. No new original count.
