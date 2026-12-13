# Explicit mixed Askey–Wilson shift relations by four elementary parameter transformations

**Author-level complete solution candidate.** Agent 77, 2026-12-13. Independent verification and source/priority review pending.

## 1. Original problem and scope

S. Odake, *Some Difference Relations for Orthogonal Polynomials of a Continuous Variable in the Askey Scheme*, arXiv:2512.08119v2 (2026-03-25), Section 6, printed p.19, asks for explicit Uvarov expressions for the ordinary Askey–Wilson shift from lambda to lambda-2 bar(delta), and combination with the other forward shifts of reference [11]. These are the degree-preserving shifts of S. Odake, *Another type of forward and backward shift relations for orthogonal polynomials in the Askey scheme*, arXiv:2301.00678v3 (2024-06-06), §4.1, equations (4.11), (4.14)–(4.15), (4.19)–(4.20). The following formulas address this particular preceding research paragraph, not the distinct subsequent exceptional-polynomial question.

Relabel the two decreasing parameters as a,b, the complementary two as c,d. Write O=(a,b,c,d), S=(a/q,b/q,qc,qd), 0<q<1. The ordinary physical domain for both endpoints has |a|,|b|<q and |c|,|d|<1, with the parameters and designated pairs conjugation-stable as in the source; all four are nonzero in its exponential parametrization. The formula is a rational polynomial identity and holds more generally wherever the indicated monic polynomials and formulas are defined, or by removable limits. No distinctness assumption on the four parameters or transformation nodes is required.

Set t=(z+z^(-1))/2 and let p_k(t;R) denote the monic Askey–Wilson polynomial for parameter tuple R. Set p_k=0 for k<0. We give five explicitly factored rational coefficients for the Uvarov relation, and then the explicit three-node difference identity with the original parameters only. All coefficient expressions have bounded arithmetic complexity independently of n (the displayed finite-product ratio simplifies to a two-factor denominator for k>=1).

## 2. Two elementary transformations

For a tuple R=(s,u,v,w), distinguished parameter s and product Pi=suvw, write rho(s)=(s+s^(-1))/2. Let R^+ replace s by qs. Define, for k>=0,
$$
r_k(s;R)=\frac{(1-su q^k)(1-sv q^k)(1-sw q^k)}{2s}
\frac{(\Pi q^{k-1};q)_k}{(\Pi q^k;q)_{k+1}},
$$
where (x;q)_j=product over 0<=i<j of (1-x q^i). For k>=1 this is
$$
r_k(s;R)=\frac{(1-su q^k)(1-sv q^k)(1-sw q^k)(1-\Pi q^{k-1})}
{2s(1-\Pi q^{2k-1})(1-\Pi q^{2k})}.
$$
In particular r_0 uses the first formula and has no spurious singularity at Pi=q. Define b_k=0 for k<=0 and, for k>=1,
$$
b_k(s;R)=-
\frac{s(1-q^k)(1-uv q^{k-1})(1-uw q^{k-1})(1-vw q^{k-1})}
{2(1-\Pi q^{2k-2})(1-\Pi q^{2k-1})}.
$$
All the formulas are invariant under permutations of the three complementary parameters.

**Lemma.** The two elementary identities are
$$
(t-\rho(s))p_k(t;R^+)=p_{k+1}(t;R)-r_k(s;R)p_k(t;R),\tag{1}
$$
$$
p_k(t;R)=p_k(t;R^+)+b_k(s;R)p_{k-1}(t;R^+).\tag{2}
$$

Proof. First take all parameters real strictly between 0 and 1. The Askey–Wilson weight in the x coordinate, t=cos x, is proportional to
$$
\frac{(z^2,z^{-2};q)_\infty}
{\prod_{u\in R}(uz,u/z;q)_\infty}.
$$
Raising s to qs multiplies this by 1-2st+s^2=-2s(t-rho(s)), apart from normalization. Monicity and orthogonality show that the left side of (1) is a combination of p_{k+1} and p_k with top coefficient one: its inner product in the original weight with every polynomial of degree <k vanishes. Evaluate at rho(s) to get the coefficient r_k=p_{k+1}(rho(s);R)/p_k(rho(s);R). In the usual terminating 4phi3 normalization the value at this point is s^(-k)(su,sv,sw;q)_k, since one terminating numerator factor is (1;q)_j. The leading coefficient in t is 2^k(Pi q^{k-1};q)_k. Their ratio gives precisely r_k above, and is nonzero in this domain.

For (2), expand p_k(R) in the new monic basis. Orthogonality in the original weight, after multiplying the test polynomial by its degree-one weight modifier, excludes every index <=k-2. The coefficient at p_{k-1}(R^+) is -h_k/(r_{k-1}h_{k-1}), where h_j is the old squared monic norm. Indeed integrate against p_{k-1}(R^+) in the signed weight (t-rho(s))dmu_R and use (1) at k-1: the numerator equals h_k and denominator equals -r_{k-1}h_{k-1}. The standard monic Askey–Wilson recurrence (DLMF §18.28, Askey–Wilson; Koekoek–Lesky–Swarttouw, §14.1) gives
$$
h_k/h_{k-1}=A_{k-1}C_k/4,\qquad A_j=2r_j,\quad C_k=-2b_k.
$$
This norm identity also follows by integrating the monic three-term recurrence in both orders. Thus the coefficient is -C_k/2=b_k. For k=0 the identity is 1=1.

For fixed k all polynomial coefficients here are rational in the four parameters, from the finite 4phi3 formula. An identity on the nonempty real open cube extends as a rational identity, in particular to negative real parameters and conjugate pairs even if a single intermediate raise splits a conjugate pair. This avoids any assumption of positivity of the intermediate complex measures. In the strict physical domain the displayed denominators do not vanish (each product Pi and pairwise product has modulus <1, and all powers relevant to k>=1 are nonnegative). This proves both formulas including coincidences.

## 3. Five explicit coefficients

Introduce the common base and two intermediate tuples:
$$
R_0=(a/q,b/q,c,d),\quad R_c=(a/q,b/q,qc,d),\quad R_a=(a,b/q,c,d).
$$
The original tuple O is obtained from R_0 by raising a/q then b/q, and the shifted tuple S by raising c then d. Thus, for the unnormalized weights,
$$
d\mu_S/d\mu_O=
\frac{(1-2ct+c^2)(1-2dt+d^2)}
{(1-2(a/q)t+(a/q)^2)(1-2(b/q)t+(b/q)^2)}.
$$
This is exactly the quadratic-over-quadratic rational modification in the question. Set M(t)=(t-rho(c))(t-rho(d)). In monic normalization its numerator is M; multiply by 4cd to recover the unnormalized numerator.

Define
$$
L_1(n)=-r_{n+1}(c;R_0)-r_n(d;R_c),\qquad
L_0(n)=r_n(d;R_c)r_n(c;R_0),\qquad L_2(n)=1,
$$
and for k>=0
$$
J_{k,1}=b_k(a/q;R_0)+b_k(b/q;R_a),\qquad
J_{k,2}=b_k(a/q;R_0)b_{k-1}(b/q;R_a),\qquad J_{k,0}=1 .
$$
Here J_{0,1}=J_{0,2}=J_{1,2}=0 by convention.

**Theorem 1 (explicit Uvarov relation).** For every n>=0,
$$
M(t)p_n(t;S)=\sum_{j=-2}^2 c_{n,j}p_{n+j}(t;O),\tag{3}
$$
with
$$
\begin{aligned}
c_{n,2}&=1,\\
c_{n,1}&=L_1(n)+J_{n+2,1},\\
c_{n,0}&=L_0(n)+L_1(n)J_{n+1,1}+J_{n+2,2},\\
c_{n,-1}&=L_0(n)J_{n,1}+L_1(n)J_{n+1,2},\\
c_{n,-2}&=L_0(n)J_{n,2}.
\end{aligned}
$$

Proof. Apply (1) twice, first to d at R_c and then to c at R_0. The left side of (3) becomes
$$p_{n+2}(R_0)+L_1(n)p_{n+1}(R_0)+L_0(n)p_n(R_0).$$
Apply (2) twice, first at R_0 with a/q then at R_a with b/q. For any k>=0 this gives
$$p_k(R_0)=p_k(O)+J_{k,1}p_{k-1}(O)+J_{k,2}p_{k-2}(O).$$
Collect coefficients. Negative indices vanish by convention. This proves all five formulas without any Uvarov determinant or evaluation of a Cauchy transform. For n>=2 in the strict nonzero physical domain, r_n(d;R_c), r_n(c;R_0), b_n(a/q;R_0), b_{n-1}(b/q;R_a) are all nonzero. Hence c_{n,-2} is nonzero, while c_{n,2}=1. The five-index band cannot be shortened at either end for this numerator, even though particular inner coefficients may vanish by symmetry.

The calculation has a generalization worth recording: if two Askey–Wilson tuples are obtained from a common tuple by m and d elementary raises (possibly repeatedly in the same parameter), multiplying the polynomial for the second tuple by its d monic Christoffel factors gives a band of offsets from -m through d relative to the first tuple. The coefficients are explicitly the convolution of the d two-term identities (1) and m two-term identities (2), with the index and tuple updated along the corresponding paths. This follows by the same induction, and includes repeated modifier roots. The mixed shift above is m=d=2.

## 4. Explicit combination with the alternate forward shifts

In the source notation the alternate half-parameter forward shift maps O to (a/sqrt(q),b/sqrt(q),sqrt(q)c,sqrt(q)d) and acts on functions of z by
$$
\widetilde F_O f(z)=A_1(z)f(\sqrt q z)+A_1(1/z)f(z/\sqrt q),\quad
A_1(z)=\frac{(1-aq^{-1/2}z)(1-bq^{-1/2}z)}{1-z^2}.
$$
See arXiv:2301.00678v3, Theorem 3.2 and formulas (4.11), (4.14), (4.15), (4.19), (4.20); its degree-preserving forward scalar is q^(-n/2)(1-ab q^{n-1}). The monic scalar is identical because the standard leading coefficient 2^n(Pi q^{n-1};q)_n is unchanged under this product-preserving shift.

For the second half step put
$$
A_2(z)=\frac{(1-aq^{-1}z)(1-bq^{-1}z)}{1-z^2}.
$$
Define
$$
U(z)=A_2(z)A_1(\sqrt q z),\qquad
V(z)=A_2(z)A_1(1/(\sqrt q z))+A_2(1/z)A_1(z/\sqrt q).
$$
For f_n(z)=p_n((z+z^{-1})/2;O), direct composition of the two forward identities yields
$$
U(z)f_n(qz)+V(z)f_n(z)+U(1/z)f_n(z/q)
=q^{-n}(1-abq^{n-1})(1-abq^{n-2})p_n(t;S).
$$
Combining with (3) gives the requested explicit three-node relation involving only the original tuple:
$$
\boxed{M(t)[U(z)f_n(qz)+V(z)f_n(z)+U(1/z)f_n(z/q)]
=q^{-n}(1-abq^{n-1})(1-abq^{n-2})
\sum_{j=-2}^2c_{n,j}p_{n+j}(t;O).}\tag{4}
$$
This is a rational identity in z with removable coordinate poles on the polynomial side. It also covers n=0,1. To use the usual source P_n instead of monic p_n, multiply the coefficient at index n+j by C_n/C_{n+j}, with C_k=2^k(Pi q^{k-1};q)_k for k>=0, ignoring negative indices. A relabeling of a,b and c,d gives the complementary shift. The expressions for the four-parameter rational modification and its combination with the specified forward shifts are therefore explicit for every admissible choice of pairs.

## 5. Exact computation and assessment

See ../sims/aw_mixed_exact.py. This code constructs the monic polynomials independently from the terminating 4phi3 sum (clearing parameter factors), using exact rational or Gaussian-rational arithmetic. It checks each of the four adjacent identities (1) and (2), then the complete polynomial identity (3), and evaluates (4) at three non-pole exact rational z values. It includes coincident parameters, two negative real parameters, and two conjugate-complex pairs.

Completed runs:
- python aw_mixed_exact.py --max-n 3: 240 exact checks, all five parameter cases including conjugate-complex pairs.
- python aw_mixed_exact.py --max-n 9 --skip-complex: 480 exact checks, all four real parameter cases.
- An optional --max-n 6 run including complex parameters timed out after finishing the four real cases; no assertion of a complete result for that run.

The checks support the formulas but are not the general proof. The proof is the two elementary adjacent transformations and their finite composition, including the source's forward shift. Priority assessment: the elementary one-parameter Christoffel identities and the degree-preserving forward shift are prior known tools, not claimed novel here. A targeted search for the specific double mixed shift and 2512.08119 question did not identify a published explicit five-coefficient combined answer. The source itself explicitly poses the request. This is a candidate answer to that request; independent source matching, mathematical review, and priority clearance are still needed. The PDF text was accessible; attempts to retrieve page screenshots failed.
