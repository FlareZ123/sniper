# Sharp three-mark adjunction: the one-column case

Agent18, 2026-12-04, #2177. This completes the |U|=1 case of the [finite boundary reduction](three-neighbor-boundary-agent18.md). The final |U|=2 case is now solved in the [complete sharp candidate](../results/sharp-three-neighbor-agent18.md). All ten required polynomial identities are replayed with exact rational arithmetic by [the checker](../sims/three_neighbor_one_column_agent18.py), using fixed sparse supports and no numerical optimizer.

## 1. Eliminate all marked-marked edges

Use the notation of the boundary reduction. For t=sum a_i<=1/3, W>=3L follows immediately from L<=tW. Henceforth t>=1/3. Write q_ij=max(3(a_i+a_j)-1,0) and Q=3t-1. The expression B_i from the boundary reduction has the following lower bound:
B_i^- = a_j*a_k + a_j*s_k + a_k*s_j - q_jk*s_j*s_k + x_jk,
where s_j=r_j+x_ij, s_k=r_k+x_ik. Indeed, when 3(a_j+a_k)-1>=0 the raw conflict correction is nonnegative; when it is <=0 the omitted term is (1-3(a_j+a_k))(s_j*s_k-C_jk*r_j*r_k)>=0.

In P1 and P2 replace B_i by B_i^-. Transfer an internal edge x_jk of mass x to the two raw masses r_j,r_k, making x_jk=0. Row constraints are unchanged. In B_j^-, B_k^- all s and dimer terms are unchanged; in B_i^- the change is x(a_j+a_k-1)-q_jk*x(s_j+s_k+x)<=0. The pair-star terms in P1 decrease because 1-3t<=0. The distinct-endpoint terms in P2 depend only on r_i+sum_{j!=i}x_ij and are unchanged, as are the two-column star terms. All factors multiplying B_i are nonnegative. Repeating eliminates all internal edges without increasing either lower-bound polynomial. Thus both problems reduce to x=0 and
B_i^0=a_j*a_k+a_j*r_k+a_k*r_j-q_jk*r_j*r_k.
This conservative expression is the exact boundary model with a conflict on each raw pair whose total marked mass is less than 1/3, and no other raw conflict (allowing all eight graphs in the relaxation). It may be used independently of whether that particular conflict graph is realizable.

For one column u, the sufficient polynomial is
P=sum_i u_i B_i^0+sum_{i<j,k remaining}u_i*u_j(a_k-Q*r_k)-Q*u_1*u_2*u_3,
on a,r,u>=0, sum a<=1, sum u<=1, a_i+r_i+u_i<=1.

## 2. Raw endpoints and partial rows

P is multiaffine in r. It suffices to set each r_i either to zero or to 1-a_i-u_i, keeping a and u fixed. Call the latter status full. If a partial (zero-raw) row has a_i+u_i<1, multiply both its masses by the same factor >=1, until either that row becomes full, sum a=1, or sum u=1. The model has no internal edges and one column, so every old cover uses exactly one incidence at every mark, including that row. Thus its W scales by the factor, and its L divided by that factor is nondecreasing: the loss multiplier increases with a_i, whereas avoidance and eligibility statuses are fixed. The chosen worst raw conflict graph is unchanged on pairs with two nonzero raw options, because those masses a are at full-status rows and are not scaled. Hence P divided by that factor cannot increase. Zero-total rows contribute W=L=0, handled separately. Iterating reduces every partial case to all rows full, sum a=1, or sum u=1. No need to impose a new constraint when a previously zero-raw row saturates; it is also a full-status row.

When all raw options are zero, divide by u_1*u_2*u_3 (positive case, boundary by continuity). Put p_i=a_i/u_i>=a_i/(1-a_i). Then P/product u=sum p_i+sum_{i<j}p_i*p_j-Q. If S2=sum_{i<j}a_i*a_j and t=sum a_i, the first two sums at the lower values equal (t-S2)/product(1-a_i). The numerator after subtracting Q times the denominator is
1-3t+3t^2-3t*S2+(3t-1)a_1*a_2*a_3 >= (1-t)^3 >=0,
using S2<=t^2/3 and t>=1/3. Cases a_i=1 follow by continuity.

For one or two full-status rows, relabel those first; sort the two rows with equal status by a. On sum a=1 eliminate a_3, or on sum u=1 eliminate u_3. With one full row the q term is absent; with two full rows only q_12 can occur, so split at a_1+a_2=1/3. These are six five-variable polynomials of degree at most four, under the displayed affine constraints. The fixed-support exact certificates have respectively 7,41,70,75,111,87 terms (sum a=1 cases first). The checker expands each nonnegative affine-factor product or affine square times such a product, reconstructs all rational coefficients by exact Gaussian elimination, and verifies positivity and coefficient equality. Thus these six boundary cases are solved.

## 3. Full rows: radial reduction

Set b_i=1-a_i and r_i=b_i-u_i. Put m_i=t-a_i,
H_i=max(1-3m_i,0), A_i=1-3m_i*b_j*b_k, B_k=1-3a_k*b_k, and C=1-sum H_i. Without the conservative conflict terms, the full-row one-column weight is W=sum u_i-sum_{i<j}u_i*u_j+u_1*u_2*u_3. Its loss is L=sum_i u_i*m_i*b_j*b_k-sum_{i<j}a_k*b_k*u_i*u_j (expand the exact singleton, two-leaf and three-leaf star contributions; cubic terms cancel). The conservative polynomial is therefore
P=sum_i A_i*u_i -sum_{i<j} B_k*u_i*u_j+u_1*u_2*u_3
  -sum_i H_i*u_i*(b_j-u_j)*(b_k-u_k).
Equivalently it has the form P=linear(A')-quadratic(B')+C*u_1*u_2*u_3, with
A_i'=A_i-H_i*b_j*b_k,
B_k'=B_k-(H_i+H_j)*b_k (i,j the other two).

Because t>=1/3, C>=0: if exactly one H_i is positive its sum is <=1; if two are positive their corresponding m_i sum to >=t, so sum H<=2-3t<=1; if three, sum H=3-6t<=1. Also A_i'>=C/9. If H_i=0, the elementary maximum m_i*(1-m_i/2)^2<=8/27 gives A_i'>=1/9. If H_i>0, A_i'=1-b_j*b_k=m_i-a_j*a_k>=m_i-m_i^2/4>=11m_i/12; since C<=1-H_i=3m_i this is >=C/9.

Write u=s*v, s=sum u in [0,1], sum v=1. For s>0,
P(s*v)/s = A - s*D+s^2*E,
where A=sum A_i'*v_i>=C/9, D=sum B_k'*v_i*v_j, E=C*product v<=C/27. The minimum over 0<=s<=1 is nonnegative if its endpoints are: if E=0 this is affine; an interior minimum otherwise has 0<D<2E and value A-D^2/(4E)>=A-E>=0. The s=0 endpoint is A>=0. It consequently suffices to prove P>=0 at sum u=1, **even if we drop the row upper bounds u_i<=b_i at this radial endpoint**. This is purely a polynomial relaxation, not the assertion that negative raw masses represent an instance.

Sort a_1>=a_2>=a_3. The pair masses (a_1+a_2),(a_1+a_3),(a_2+a_3) are decreasing; split according to how many of their q coefficients are active, zero through three, allowing ties in both neighboring regimes. Eliminate u_3=1-u_1-u_2. On the two simplices, t>=1/3 and these order/regime constraints, the four radial-endpoint polynomials have exact nonnegative certificates of 115,118,118,106 terms, respectively. All four were replayed by the same standalone checker. Since row caps are not used in these certificates, the radial argument is valid. This closes the full-row case and, by the previous reduction, all one-column cases.

## 4. Remaining two-column case

After the same internal-edge elimination, the only open sufficient inequality is, with nonnegative a,r,u,v, sum a,sum u,sum v<=1 and a_i+r_i+u_i+v_i<=1,
P2=sum_{i!=j,k remaining}u_i*v_j[a_k+(1-3a_k)r_k]
 +sum_{i<j,k remaining}(u_i*u_j*v_k+v_i*v_j*u_k)[1-3(a_i+a_j)]
 +sum_i u_i*v_i B_i^0 >=0.
It is multiaffine in r, so raw endpoints again suffice. Unlike P1, some covers use *two* incidences at a marked center, so the partial-row scaling argument cannot be imported without justification. The essential last term must not be dropped. The [final two-column proof](../results/sharp-three-neighbor-agent18.md) resolves this polynomial and completes the sharp 2/3 candidate. Independent review and scoped priority pending.
