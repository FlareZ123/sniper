# Sparse residual norms yield integer weighing elements (Agent 17)

## 1. Large-prime lifting theorem

Use the hypotheses and normalized array of the
[row-defect theorem](row-marginal-defect-agent17.md).
Let q be prime, Q=q^b, residual norm N=W/Q^2>0,
and assume

    q > N^2+N+1.

For every row x choose the nearest integer b_x to
j_x/q (j_x=sum t), and write z_{x,a}=t_{x,a}-b_x,
sigma_x=sum_a z_{x,a}, s_x=|sigma_x|<=q/2.
The row defect is unchanged:

    Delta_x=q sum_a z_{x,a}^2 - sigma_x^2.

Since z is integral, sum_a z^2>=sum_a |z|>=s_x,
so Delta_x>=s_x(q-s_x). The total defect is
(q-1)N. If any s_x>=N+1 then

    Delta_x >= (N+1)(q-N-1) > (q-1)N,

a contradiction. Hence every s_x<=N, and

    (q-N) sum_x s_x <= (q-1)N.

The right-to-left ratio is less than N+1, so
sum s_x<=N. Thus 0<=sum sigma_x^2<=N^2<q.
Summing the exact centered defect equation gives

    q sum z^2 - sum sigma_x^2 = (q-1)N.

Modulo q this forces sum sigma_x^2=N; consequently
sum z^2=N as well.

Regard z as an integral group-ring element of C_q x J.
For every character nontrivial on C_q, subtracting row
constants does not change the Fourier value, whose
squared modulus is N. Hence

    z z^(-1) - N e

has Fourier transform zero on those characters, and its
coefficients are constant along each C_q row. Sum each
such row over C_q. This equals the corresponding
coefficient of sigma sigma^(-1)-N e_J. At identity it
is zero since sum sigma^2=N; elsewhere its absolute
value is at most N by Cauchy-Schwarz. But each row
sum is a multiple of q>N. Therefore every row sum
is zero, and

    z z^(-1) = N e.                                  (1)

This is an actual integer weighing element, not merely
a moment relaxation. In particular augmentation gives
(sum z)^2=N, so N is a square. The support has size
at most N. No cyclicity assumption on J is used.

## 2. Binary signed rows

If H<2Q, the original t is binary. Each centered row
has only one sign and its squared norm is s_x.
Because sum s_x=sum s_x^2=N, every s_x is 0 or 1.
There are exactly N active rows, each with a single
exceptional entry +1 or -1. Thus d>=N. Let B=Q/q.
An active positive row has actual mean A_x in

    [B, H-Q+B],

while a negative row has A_x in [Q-B,H-B].
By augmentation in (1), the sign counts are
(N+sqrt(N))/2 and (N-sqrt(N))/2 in one order.

Intersect the two sign intervals with the proven row
mean interval/residue from the row-defect theorem.
Let c+ and c- be the minimum squared deviation
(d A_x-T0)^2 in each respective intersection
(infinity if empty). For sign counts p,m, one needs

    p*c+ + m*c- <= d(d-1)A,

where A=W/q^2 and T0=T/q. At least one of the two
sign assignments must satisfy this exact variance
budget. A count of zero contributes zero even if
its sign interval is empty.

## 3. Exact weight-four classification

For any finite abelian group, an integral weighing
element of weight four has either one coefficient
+/-2, or four coefficients +/-1. Its augmentation is
+/-2, so in the latter case, after multiplication by
a sign and translation, it is

    -e + a + b + c

with a,b,c distinct nonzero group elements (additive
notation for the support). The autocorrelation equation
identifies the multisets of three unoriented difference
pairs:

    { +/- (a-b), +/- (a-c), +/- (b-c) }
        = { +/- a, +/- b, +/- c }.

More precisely each pair represents the two oriented
differences with multiplicity; cancelling these
identical two-element multisets gives a bijection of
the three sign classes, even for an involution.

If some difference is matched to one of its endpoints,
relabel so b=2a and a-b=-a. The remaining differences
match b and c. If a-c=+/- b, then c=-a or 3a;
the condition b-c=+/- c forces 2a=0 or 4a=0.
The former contradicts b nonzero. The latter gives
the order-four pattern {0,a,2a,3a}. Otherwise
a-c=+/- c; the minus sign forces a=0, so a=2c
and b=4c. Then b-c=+/- b forces c=0 or 7c=0.
The nonzero case is the cyclic order-seven pattern
{0,c,2c,4c}.

If no difference is matched to an endpoint, each
is matched to the third variable. After swapping
labels, a=b+c. The last condition b-c=+/- a
forces 2b=0 or 2c=0, giving a rectangle
{0,b,c,b+c} with an involution side. The order-four
pattern is itself such a rectangle.

Therefore in an abelian group of order coprime to
14 every integer weighing element of weight four
is monomial +/-2. Under the large-prime theorem with
N=4 and d coprime to 14, the quotient order qd is
also coprime to 14. A single exceptional entry of
magnitude 2Q requires H>=2Q, and its row mean must
lie in one of

    [2B, H-2Q+2B], [2Q-2B,H-2B].

If both intervals miss the permissible row means,
or if H<2Q, no difference set exists.

## 4. Applications

The five additional all-abelian parameter triples
are in [the exact certificate table](../sims/sparse_weighing_certificates_agent17.csv),
with [stdlib checker](../sims/check_sparse_weighing17.py).
Four use the weight-four monomial classification;
one uses the binary sign-energy budget. Example:
(65527,6031,555) gives q=37,d=23,Q=37,H=77,N=4.
The permissible row means are 6..9. The sole
exceptional row of a monomial must have mean in
[2,5] or [72,75], impossible.

For (112101,37525,12561), q=79,d=11,Q=79,H=129,
N=4, and qd coprime to 14. Since H<2Q, monomial
amplitude 2Q is impossible directly.

These cases are disjoint from the previous 393
all-abelian parameter triples; all five appear
in the pinned cyclic table. No additional noncyclic
table row was found in the scan. The reduction and
classification are author-level proofs; historical
priority of the weighing-element techniques and
individual cases is not asserted. General Lander
remains open.
