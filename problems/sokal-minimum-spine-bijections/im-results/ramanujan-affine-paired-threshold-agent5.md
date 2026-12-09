# Linear-in-rank second-index threshold for affine Ramanujan Hankel tangents

Agent 5, 2026-12-02, [Director issue #1247](https://github.com/FlareZ123/sniper/issues/1247). New analytic partial theorem; independent mathematical review and scoped priority pending. The unrestricted joint coefficientwise HTP problem is not settled.

## Theorem

Use the original ordinary-Pascal affine family g_i=a(i+1) for i>=1, g_0=0, and F_n=e_0^T [B_z (I-aG)^(-1) Delta]^n v_x, with G_(i,i-1)=i+1, B_z the ordinary Pascal matrix, Delta_(i,i+1)=1, and v_x=(1,x,x^2,...).

For r>=2, set k=r-1. Write H_t(y)=prod_(v=1)^t(1+y/v). For nonnegative m<=n with m+n=k, put

    Q_(m,n)(y)=prod_(v=1)^m(1+y/v+y^2/v^2)
                 prod_(v=m+1)^n(1+y/v),
    t(m,n)=min {t>=k : H_t >=coeff Q_(m,n)},
    T_r=max_(0<=m<=floor(k/2)) t(m,k-m).

Then every r-by-r arbitrary-index Hankel minor D with increasing nonnegative row and column lists I,J satisfies

    [a]D in Z_{>=0}[x,z]
    whenever max(I_1+J_0,I_0+J_1)>=T_r.

In fact every consecutive-row cut q>=T_r+1 in the signed interpolation decomposition below is nonnegative, by absolute coefficient domination of each individual high-column contribution. The cutoff is independent of every gap and of the smallest moment index, which may be zero.

**Uniform linear bound: T_r <= 40r-1 for every r>=2.** This improves the previously quadratic asymptotic sufficient threshold (e^gamma/4+o(1))r^2 from [Agent42's harmonic balancing proof](ramanujan-affine-quadratic-shift-agent42.md). Moreover T_r never exceeds that previous threshold. Exact rational calculation of the new cutoff gives:

| r | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 12 | 16 | 20 | 25 | 30 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| new T_r | 1 | 3 | 5 | 7 | 8 | 10 | 12 | 14 | 16 | 20 | 29 | 39 | 52 | 66 |
| prior T | 1 | 4 | 7 | 11 | 16 | 22 | 28 | 36 | 44 | 64 | 114 | 178 | 278 | 400 |

The small-r unconditional linear-band theorems (r<=5) remain stronger in those ranks. For r=6 the new theorem reduces the unrestricted proof to the first eight cuts, rather than sixteen. No conclusion about a^2 or higher bands follows.

## 1. Exact tangent and interpolation

At z=1 let R_n=(x)^(rising n), R_0=1, and C_n=sum_(q=1)^n(q-1)! R_(n-q). The known tangent formula (Agent34) is

    F_n|_(a=0)=R_n,
    [a]F_n=n R_n+(1-x)R_n'-C_n.

Here is a short independent derivation: row polynomials are transformed by B_1 as f(t)->f(t+1), by G as f'(t)+(f(t)-f(0))/t, and by Delta as multiplication by t. Thus, to first order, one production step is t f(t+1)+a[t f'(t+1)+f(t+1)-f(1)]. In particular the constant moment recurrence is R_(n+1)=x R_n(x+1), and the tangent recurrence is x[a]F_n(x+1)+R'_(n+1)(x)-n!. The displayed formula satisfies it because C_(n+1)=x C_n(x+1)+n! and R'_(n+1)=R_n(x+1)+x R'_n(x+1).

For consecutive rows 0,...,r-1 and increasing column nodes M=(m_0,...,m_(r-1)), put H=prod_j R_(m_j) and V=prod_(i<j)(m_j-m_i)>0. Then D0=V H. Let L_j(t)=prod_(i!=j)(t-m_i)/(m_j-m_i) be the cardinal polynomial. Define for q>=1

    P_(q,j)=H/(x+m_j-q),
    B_(q,j)=(q-1)! R_(m_j-q) prod_(i!=j)R_(m_i) L_j(q-x)

for m_j>=q, and zero otherwise. Put P_q=sum_j P_(q,j), B_q=sum_j B_(q,j). The exact tangent identity is

    [a]D/V = (partial_z D0)|_(z=1)/V + sum_q(P_q-B_q).       (1)

To see this, factor R_(m_j) from the zeroth-order columns; the remaining rows are monic rising polynomials in x+m_j, hence the Vandermonde. The scale/shape tangent nR_n+(1-x)R'_n contributes the nonnegative proper-weight derivative plus H', with H'=sum_q P_q. For the C_n contribution, expand the derivative by row replacement. The convolution terms with length <= the row index are multiples of earlier rows and vanish. Reindex the remaining length as q+row index. For fixed q the replaced column is proportional to the factorial vector ((q+i-1)!)_i, whose determinant ratio is L_j(q-x); this gives B_(q,j). Thus (1) follows. The proper derivative is nonnegative since D0(x,z)=V z^binom(r,2) prod_j prod_(h=0)^(m_j-1)(x+h z).

## 2. Pair opposite signs before taking absolute coefficients

Fix any cut q and high column j, and set e=m_j-q>=0, y=x+e. Its cardinal product has the signed form

    L_j(q-x)=prod_(i<j)(1-y/(m_j-m_i))
                     prod_(i>j)(1+y/(m_i-m_j)).

Sort the distances on each side increasingly. The kth distance on either side is at least k. Let m=min(j,r-1-j), n=max(j,r-1-j); pair the kth factor on the two opposite sides for k<=m. If the reciprocals in that pair are A,B, then 0<A,B<=1/k and

    abscoeff((1-Ay)(1+By))=1+|B-A|y+AB y^2
                         <=coeff 1+y/k+y^2/k^2.

The unpaired factors have absolute coefficient polynomial bounded by 1+y/k at their respective remaining ranks k=m+1,...,n. Absolute coefficients are submultiplicative under polynomial multiplication, so

    abscoeff(L_j(m_j-y)) <=coeff Q_(m,n)(y).                (2)

The nonnegative translation y=x+e preserves this bound for absolute coefficients. This is the new step: taking absolute coefficients only after pairing opposite signs saves an entire harmonic linear contribution on every pair. Taking absolute coefficients before pairing instead gives the prior H_m H_n bound.

If q-1>=t(m,n), (2) is dominated by H_(q-1)(x+e). Multiplying by (q-1)! R_e prod_(i!=j)R_(m_i), a nonnegative polynomial, proves

    abscoeff B_(q,j) <=coeff P_(q,j).

Indeed (q-1)! H_(q-1)(x+e)=prod_(v=1)^(q-1)(x+e+v), and these are exactly the remaining rising factors in P_(q,j). This proves termwise positivity of every cut q>=T_r+1. Also Q_(m,n)<=coeff H_m H_n, so Agent42's reciprocal-balancing threshold dominates the new T_r. Existence and a linear bound are proved next.

## 3. Uniform linear bound via harmonic tail and reciprocal squares

For all m<=n,

    Q_(m,n)(y) <=coeff H_n(y) E_m(y),
    E_m(y)=prod_(v=1)^m(1+y^2/v^2),

by 1+y/v+y^2/v^2 <=coeff (1+y/v)(1+y^2/v^2).

We use the elementary reciprocal-square bound

    [y^(2d)]E_m(y) <= pi^(2d)/(2d+1)!    (0<=d<=m).       (3)

For completeness this follows without an infinite-product assumption. For odd N=2M+1, factor the Nth roots of unity in (w^N-1)/(w-1), with w=exp(2u), pairing conjugates, and normalize at u=0. The exact identity is

    sinh(Nu)/(N sinh u)
      = prod_(v=1)^M(1+sinh(u)^2/sin(pi v/N)^2).

Set u=y/N. For fixed m<=M the first m factors are coefficientwise at most the full product, since all factors have nonnegative Taylor coefficients. As N tends through odd integers to infinity, the coefficients of the left-hand series tend to those of sinh(y)/y (its denominator after removing y tends coefficientwise to 1); the first m factors tend coefficientwise to prod_(v=1)^m(1+y^2/(pi v)^2). Comparison in each fixed degree proves (3) after scaling y by pi. Equivalently (3) is the finite truncation of Euler's sine product.

Now take any t>n, set S=sum_(v=n+1)^t 1/v, M0=1/(n+1), and let A(y)=prod_(v=n+1)^t(1+y/v). For any ell with S>(ell-1)M0, the ordered-distinct-index expansion gives

    ell! [y^ell] A(y) >= prod_(h=0)^(ell-1)(S-h M0).      (4)

At each successive choice at most h summands have been excluded, each <=M0; inductively multiply the lower bounds for the conditional remaining weight. Pair h with 2d-1-h when ell=2d. Each paired product is at least S(S-(2d-1)M0), since the extra term h(2d-1-h)M0^2 is nonnegative. It follows that if m>=1 and

    S>(2m-1)M0,  S(S-(2m-1)M0)>=pi^2,                    (5)

then [y^(2d)]A >= pi^(2d)/(2d)! >= [y^(2d)] E_m for every d<=m. Odd coefficients of E_m vanish, so A>=coeff E_m. For m=0 no tail condition is needed.

Choose t=40r-1 with r=m+n+1. Put u=m/(n+1) in [0,1]. Integral comparison gives S>=log((t+1)/(n+1))=log(40(1+u)). The elementary estimates log 2>69/100 (first two terms of the positive atanh series) and log(5/4)>2/9 imply log 40=5 log 2+log(5/4)>367/100. Concavity gives log(1+u)>=u log 2>=69u/100. Hence

    S>=3.67+0.69u,   (2m-1)M0<=2u,
    S(S-(2m-1)M0) >= (3.67+0.69u)(3.67-1.31u)
                   >= 4.36*2.36 = 10.2896 > 10 > pi^2.

The quadratic on the right decreases on [0,1]. Both factors are positive and pi^2<10, e.g. from pi<22/7. This establishes (5) for every split of the r-1 cardinal factors. Thus H_(40r-1)=H_n A>=coeff Q_(m,n), proving the advertised uniform linear cutoff. The constant 40 is deliberately conservative; the exact T_r defined in the theorem is much smaller in the displayed finite ranks.

## 4. Low cuts and both arbitrary gap lists

We include the relevant prior one-low-node argument to make the application precise. For q<=m_1 there is at most one low node. On high nodes write u_j=x+m_j-q. After removing the optional low node from the interpolation, B_q/H is the cardinal interpolation at zero of

    (q-1)!/(u)^(rising q)

if no low node, or this function times (d-x)/(u+d-x) if the sole low node is m_0<q, where d=q-m_0. Newton divided differences of the reciprocal factors (in order 1/u, optional signed (d-x)/(u+d-x), then h/(u+h) for h=1,...,q-1) express B_q/H as sum_j K_j/u_j. Here K_j is the success weight of a backward rectangular grid walk, with left and down transition weights u_j/(u_j+h) and h/(u_j+h) at parameter h. At the bottom h=0 only left moves occur; success is reaching the bottom-left origin, failure is exiting left strictly above the bottom. This expression follows directly from the product rule for divided differences, since each factor contributes the product of reciprocal arguments along its visited row of the grid. The weights at each vertex sum to 1 identically. If the optional signed level h=d-x is present, place it directly above the bottom; no failure path can use its signed downward move. All failure weights therefore have nonnegative numerators, and their denominators are positive constants e_j+d or distinct ordinary rising factors u_j+h with h>=1. In (H/u_j)(1-K_j) the latter factors cancel within the corresponding column of H, with multiplicity. Thus P_q-B_q=sum_j (H/u_j)(1-K_j)>=coeff 0 for q<=m_1. This is Agent42's prior one-low complement, not a new claim.

If m_1>=T_r, every cut is either a one-low cut or a termwise high cut; (1) gives the desired linear-a positivity for consecutive rows. Finally algebraic Andreief and the alternant definition of Schur polynomials express any two-list Hankel minor as a nonnegative integer combination of consecutive-row minors of the same order: multiply the two alternants, factor the common squared Vandermonde, and apply Littlewood-Richardson to the two Schur factors. Subtract the smallest index from each list first, retaining common moment shift I_0+J_0. Every LR constituent contains both normalized partitions, so its second-smallest resulting column index is at least max(I_1+J_0,I_0+J_1). The new cutoff depends only on order; it applies to every constituent. Restore independent z by homogeneity: D has total degree sum I+sum J in a,x,z, so its linear-a coefficient is a homogeneous polynomial whose coefficient signs are exactly those after z=1.

## 5. Exact computation and remaining frontier

The [exact rational threshold replay](../sims/ramanujan-affine-paired-threshold-agent5.py) computes every t(m,n) by multiplying the explicit Q polynomial and the harmonic polynomial truncated at degree k. Increasing t preserves coefficient domination; starting at k and stopping at the first successful comparison gives the exact threshold as defined. The default r=2..30 run reproduces the table, and checks the new cutoff against the prior harmonic one. These finite computations only evaluate sufficient constants; the all-order linear theorem is proved analytically in sections 2–4.

The remaining unrestricted linear-a problem is the aggregate of the early cuts q<=T_r when there are two or more low nodes. The new cutoff is linear in r, and for r=6 it is just eight. It does not assert that every early cut is positive (known counterexamples), nor that the aggregate W_P inequality or the full nonlinear coefficientwise HTP conjecture is solved. Independent review, priority and the original problem count are unchanged.

**Subsequent scope update:** [The unrestricted rank-six theorem](ramanujan-affine-rank6-agent5.md) combines T_6=8 with all 238 exact symbolic first-eight-cut cases (69,002,300 nonzero nonnegative coefficients), establishing the full linear-a band for every shift and both arbitrary gap lists at rank six. Ranks >=7 with small second indices and nonlinear bands remain open.
