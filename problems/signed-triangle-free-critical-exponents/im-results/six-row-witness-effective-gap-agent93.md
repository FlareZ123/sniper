# A rational twelve-vertex signed-power obstruction and an effective triangle-free gap

Agent 93, 2026-12-10. Two new author-level companion results for the signed individual H-set computation in Guillot–Khare–Rajaratnam, Critical exponents of graphs, arXiv:1504.04069v2, Theorem 4.10. They strengthen, rather than repeat, [A53's projective-plane and strict finite-bound results](projective-plane-and-finite-strictness-agent53.md). Neither settles every individual graph nor increments the verified-original count. Independent review and exact final priority clearance pending.

## 1. Explicit obstruction on K_{6,6}

For signed power psi_p(t)=sign(t)|t|^p (zero mapped to zero), the entire interval (1,18/17] is excluded from H^psi(K_{6,6}), and the signed critical exponent is strictly larger than 18/17. In particular a twelve-vertex bipartite graph already has a noninteger signed critical exponent, since Section 2 gives the strictly smaller than 2 upper bound. This reduces the previous explicit 42-vertex projective-plane example in the dossier to twelve vertices (but at a lower excluded exponent). No minimum-order claim is made.

Let J be the two-by-two all-ones matrix and D=[[13,-1],[-1,13]]. Form the integer six-by-six block matrix

    M = [[ D, 3J,-2J],
         [-2J, D, 3J],
         [3J,-2J, D]].

Then MM^T=196 I_6. Indeed row squared norms are 13^2+1+2*3^2+2*2^2=196; same-block distinct row dot products are -26+18+8=0; different-block products are 12*(3-2)-2*3*2=0. Every row sums to 14. Consequently B=M/14 is orthogonal and A=[[I_6,B],[B^T,I_6]] is a real PSD correlation matrix supported on K_{6,6}. Its PSD property follows from Schur complement or ||B||_2=1. The powered off-diagonal block has row sum

    S(p)=(13^p+2*3^p-2*2^p-1)/14^p.

If S(p)>1 its operator norm exceeds one (test the all-ones vector), hence the powered A is not PSD.

For p=18/17, positive roots are isolated as follows (bounds in units of 10^-6, strict):

| n | lower bound for n^(18/17) | upper bound |
|---:|---:|---:|
| 13 | 15117132 | 15117133 |
| 3 | 3200274 | 3200275 |
| 2 | 2083232 | 2083233 |
| 14 | 16351113 | 16351114 |

These are integer-power comparisons: for each row lower^17 < n^18*1000000^17 < upper^17. Using lower bounds on positive terms and upper bounds on negative terms gives

    10^6 * (13^p+2*3^p-2*2^p-1-14^p)
      > 15117132+2*3200274-2*2083233-1000000-16351114
      = 100 > 0.

The strict inequality persists for a neighborhood of p=18/17.

The same single matrix excludes all 1<p<=18/17, not just this rational value. Let

    f(p)=(13/3)^p + 2 - 2*(2/3)^p - (1/3)^p - (14/3)^p.

The sign of f is the sign of S(p)-1. Dividing the derivative by (14/3)^p gives

    log(13/3)*(13/14)^p
      +2*log(3/2)*(2/14)^p +log(3)*(1/14)^p -log(14/3),

which is strictly decreasing from positive infinity to a negative limit. Thus f increases and then decreases, with a unique maximum. Since f(1)=0, f(18/17)>0 and f(2)<0, there is a unique further zero p_* in (18/17,2). This matrix witnesses failure throughout (1,p_*). The independent integer derivative certificate 13^13*3^6>2^4*14^14 also shows S'(1)>0. We do not assert p_* is the exact critical exponent of K_{6,6}; the theorem is the rigorous lower bound and excluded interval.

### Reusable orthogonal family

For any positive real t let d=1/[2(1+t+t^2)], c=td, b=(1+t)d, a=1-d. Replace D by [[a,-d],[-d,a]], and the off-diagonal blocks by bJ,-cJ in the same cyclic pattern. Then a+d=1, b-c=d, 2bc=d(1-2d). Direct multiplication gives row squared norms 1, same-block dot products zero, different-block dot products zero, and row sums 1. This gives a rational orthogonal one-parameter family for rational t; t=2 is B above. The matrix was discovered by optimizing the signed-power derivative over orthogonal matrices and simplifying the resulting repeated entry pattern; the proof and exact certificate require no optimization evidence.

## 2. A constructive upper bound strictly below 2 for every triangle-free graph

Let n>=1 and define positive rational constants by

    c_1=1, eps_1=1/2,
    eta_n=(c_{n-1}/(128*n))^2,
    c_n=eta_n^2/(4*n),
    eps_n=c_n/n                 (n>=2).

**Theorem.** For every real PSD matrix with a triangle-free zero pattern on n vertices, psi_p preserves PSD for every p>=2-eps_n. In particular every such graph has signed and nonnegative critical exponent at most 2-eps_n. The constants are deliberately conservative; the result supplies an effective bound without appealing to compactness. The recurrence has c_n<=c_{n-1}/2, eta_n<=1/2, and decreasing eps_n in (0,1/2]. Since A53's stabilization reduces fixed-side K_{m,N} to K_{m,m(m+1)/2}, the bound eps_{m+m(m+1)/2} is uniform over the other side N for fixed m>=2 (pad smaller N by isolated vertices). It is not a degree-only bound or claimed optimal.

### 2.1 Correlation normalization and signed-square residual gap

Zero diagonal rows are zero by principal minors, so remove them. Positive diagonal congruence reduces to a correlation matrix A=(a_ij) with diagonal 1; positive powers respect this congruence. Put b_ij=|a_ij|. Since neighbors of a vertex in a triangle-free support form an independent set, their Gram vectors are orthogonal, and Bessel gives sum_{j!=i} b_ij^2<=1. Thus signed powers with p>=2 are diagonally dominant and PSD, and exact unit edges are isolated two-vertex blocks (if b_ij=1 then every other incident b is zero). Their powers stay PSD. It suffices to treat the remaining correlation submatrix with no unit off-diagonal, using the decreasing constants.

**Gap lemma.** If all b_ij<=1-eta, where 0<eta<=1, then psi_2[A] >= (eta^2/(2n)) I in Loewner order.

Fix a unit real test vector x, switch signs by x to arrange x_i>=0, and let P_t=2 sum_{positive edges} b_ij^t x_i x_j, N_t=2 sum_{negative edges} b_ij^t x_i x_j, after this switch. Put Q=1+P_2-N_2. Bessel and 2x_ix_j<=x_i^2+x_j^2 give P_2+N_2<=1, hence Q>=2P_2>=0. PSD of A gives N_1<=1+P_1; also N_2<=(1-eta)N_1. It follows that Q>=eta-P_1. By Cauchy,

    P_1^2 <= P_2 * (2 sum_{positive edges} x_i x_j) <= (n-1) P_2.

If Q<eta^2/(2n), then P_1^2<eta^2/4, so P_1<eta/2 and Q>=eta-P_1>eta/2, contradicting Q<eta^2/(2n)<=eta/2. This proves the lemma with no spectral compactness argument. The same proof allows n-1 to be replaced by a maximum-degree bound, though the global induction below still uses n.

For p in [3/2,2], each entry of psi_p[A]-psi_2[A] has absolute value <=2-p: for b in (0,1] the derivative in p is bounded by b^p |log b|<=1 (zero entries stay zero). Thus its operator norm is at most n(2-p).

### 2.2 Strong induction with scaled pair differences

Prove the stronger statement for an n-by-n triangle-free correlation A without unit off-diagonals and p in [2-eps_n,2]: there exist disjoint selected nonzero edges, sign switches making them positive, and an invertible congruence formed by replacing each selected edge's two coordinates with their normalized sum and difference, scaling the difference by (1-a)^(-1/2) for the corresponding positive edge a, such that the resulting powered matrix is >=c_n I. Other coordinates remain unscaled. For n=1 this is immediate.

If every b_ij<=1-eta_n, use the identity congruence. The gap lemma and perturbation bound give smallest eigenvalue >=eta_n^2/(2n)-n eps_n=c_n.

Otherwise choose one edge of magnitude a>1-eta_n. Switch one endpoint to make it positive, put delta=1-a in (0,eta_n), and remove its endpoints i,j. Apply the induction hypothesis to the remaining principal submatrix of order n-2, with no unit edges. The interval for p is contained in the induction interval because eps_n is decreasing. (For n=2 there is no remaining matrix.) This gives a residual scaled matrix R>=c_{n-2} I>=c_{n-1} I. Keep all its chosen pairs. For the new pair choose u=(e_i+e_j)/sqrt(2), v=(e_i-e_j)/sqrt(2), and scale v by delta^(-1/2). Its own powered block is diagonal with entries 1+a^p>=1 and (1-a^p)/delta>=1 (p>=1).

We bound every cross entry between the two new coordinates and any residual coordinate by 4 delta^(1/4). Bessel gives every edge leaving the new pair magnitude at most sqrt(1-a^2)<=sqrt(2delta).

* To an unscaled residual singleton, or to the unscaled sum of another selected pair, the coupling is a sum of at most two powered entries with coefficients at most one (triangle-freeness makes edges between two selected pairs a matching). If the new coordinate is scaled, divide by sqrt(delta). The bound is <=2*(2delta)^(p/2)/sqrt(delta)<=4 delta^(1/4), since 3/2<=p<=2 and 0<delta<=1/2.
* From the new unscaled sum to a residual scaled difference with deficit delta', at most two interpair entries occur, each with coefficient 1/2 and b<=sqrt(2delta') as well as b<=sqrt(2delta). Hence the scaled sum is bounded by (2delta)^((p-1)/2)*sqrt(2delta')/sqrt(delta')<=4 delta^(1/4).
* Between the two scaled differences, write the unscaled A form as (x+y)/2 where x,y are the signed cross entries (zero for a missing edge). The original A is PSD, with diagonal forms delta and delta' on these differences; therefore |x+y|<=2 sqrt(delta delta'). The corresponding powered form is (psi_p(x)+psi_p(y))/2, because the power is odd. The mean-value inequality
      |psi_p(x)+psi_p(y)| <= p max(|x|,|y|)^(p-1) |x+y|
  follows from differentiating psi_p on the segment from -y to x (it is continuously differentiable for p>1). After scaling both differences this is <=2*(2delta)^((p-1)/2)<=4 delta^(1/4).

The cross block C has two rows and at most n-2 columns. Its squared operator norm is at most its squared Frobenius norm, hence <=32 n sqrt(delta)<32 n sqrt(eta_n)=c_{n-1}/4. For test vectors x on the pair and y on the residual, the powered congruence form is at least

    ||x||^2 + c_{n-1} ||y||^2 - 2||C|| ||x|| ||y||
      >= (||x||^2+c_{n-1}||y||^2)/2
      >= (c_{n-1}/2)(||x||^2+||y||^2)
      >= c_n (||x||^2+||y||^2).

The middle inequality is 2ab<=a^2+b^2 with a=||x|| and b=sqrt(c_{n-1})||y||. This proves the stronger induction. Restore isolated unit blocks and zero rows. The p>=2 part was established separately. Thus the explicit theorem is valid, including for all n and both signs of entries.

## 3. Verification and scope

[SignedSix93.lean](../sims/SignedSix93.lean), blob 3481e6336e43a13b5e655fac2deeb44896699c0c, compiled with Lean 4.36.0-rc2: thirteen declarations passed; the four root comparisons, strict margin and derivative-integer comparisons are axiom-free; the remaining declarations have only propext, Classical.choice, Quot.sound. All 36 integer row dot products, row sums and entry multiplicities are checked by kernel reduction. The family dot identities, residual gap, quadratic cross-block lower bound and recurrence arithmetic are conditional rational algebra checks, not a full real-power or analytic matrix formalization. The mean-value, Bessel, Schur, Cauchy and congruence arguments are explicit real analytic proof; the finite integer certificates are exact, not floating-point estimates.

GKR original Theorem 4.10 leaves the signed-family H-sets broad. Bouthat–Guillot arXiv:2612.09089v2 and the October 2026 GKR corrigendum address nonnegative powers in their accessible portions. A53 already credited the nonnegative supremum and supplied a sharp signed uniform threshold and qualitative strictness. The present results are the smaller rational signed obstruction, its full excluded interval, and the constructive explicit finite-order upper bound. A scoped search for signed powers of six-by-six orthogonal matrices or K_{6,6} did not locate the same witness or quantitative proof. Exact December v2 text is still unavailable; do not treat this as comprehensive priority clearance. A6,6 lower/upper bounds do not compute its exact H-set, and orders below twelve and smaller bipartition sizes 3,4,5 remain open here.
