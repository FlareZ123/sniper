# Shifted staircase model and sharp growth of all 1123...m Cayley avoiders

Agent20, 2026-12-05. Author-level generalization of the sharp 1123 theorem and polynomial reversal quotient in this dossier. Independent review and wider priority pending. It proves an exact growth order for a whole family, not a resolution of every source pattern in Song 10.4.

## Theorems

Let p=1^d 2 3 ... m, d>=2, m>=2, and L=m-1. Let C_n(u) be the length-n packed-word count avoiding p, with each word weighted by u to its maximum, where u>0. Define

    E_d(t)=sum_{j=0}^{d-1} t^j/j!,
    u(E_d(R)-1)=1, R>0,
    c=E_d(R)/E_d'(R)>1.

The EGF radius is R for every fixed d,m,u. The following sharp estimates hold:

1. L=1 (all d,u): C_n(u)=Theta(n! R^(-n) n^(c-1)).
2. L=2 (all d,u): C_n(u)=Theta(n! R^(-n) n^(P-1)), where P=c+r_c, and r_c is the largest positive root of M(1-c;r;c)=0, with M the confluent hypergeometric function. This extends the prior d=2 theorem to every d>=2.
3. Every L>=1 at c=2: C_n(u)=Theta(n! R^(-n) n^p_L), where p_L=L(L+1)/2. In particular for every m>=2,

    # {length-n packed words avoiding 1123...m} = Theta(n! n^(m(m-1)/2)).

The constants depend only on fixed d,m,u. The EGF has the corresponding sharp positive-real power-law blow-up of exponent one greater than the coefficient's polynomial exponent. These results also hold for reversal, complement, and any established word-Wilf equivalent pattern.

The exact limiting model at c=2 is a finite polynomial indexed by upper ideals of a shifted staircase. We give its formula and a self-contained integral identity, rather than extrapolating its degree from computations. No shifted hook formula is needed for the proof.

## 1. Rank insertion in arbitrary dimension

Reverse the pattern to m (m-1) ... 2 1^d. Represent each rank by its ordered occurrence times in [0,z]; a length-n word occupies a simplex of volume z^n/n!. Insert ranks in decreasing value order, each nonempty. For the inserted larger ranks let t_i be the earliest completion time of a strictly decreasing subsequence of length i, or z if nonexistent, i=1,...,L. Set t_0=0. Thus 0<=t_1<=...<=t_L<=z.

The next smaller rank has at most d-1 occurrences after t_L; all earlier occurrences are unrestricted. Its first occurrence in interval (t_{i-1},t_i) replaces t_i if present, independently for each i. Indeed the new smallest rank can extend a decreasing chain but cannot be followed by a larger rank within such a chain. All its occurrences after the old t_{i-1} are eligible to complete a chain of length i; the earliest in (t_{i-1},t_i) improves the old earliest time. Endpoints have measure zero.

Let R_z(t) be the total weighted volume of extensions by any sequence of further smaller nonempty ranks. This function is coordinatewise nondecreasing on the ordered simplex: using identical future occurrence lists, later initial completion times give weaker restrictions, and the updates (minimum of the old t_i and the earliest new time after old t_{i-1}) are coordinatewise monotone. The desired F(z,u)=R_z(z,...,z).

For J a subset of {1,...,L}, define I_J as integration in every coordinate i in J over [t_{i-1},t_i], with bounds from the original argument and other coordinates unchanged. I_empty is identity, I_i=I_{i}. Gauging S(t)=exp(-sum_i t_i) R_z(t), the exact positive Volterra equation is

    D_z(t_L) S(t) = exp(-sum t_i) + u E_d(z-t_L) sum_{J nonempty} I_J S(t),
    D_z(b)=1-u(E_d(z-b)-1).                                      (1)

To see this, if no early interval receives an occurrence, a nonempty new rank contributes E_d(z-t_L)-1. Otherwise choose the set J of early intervals receiving at least one occurrence, integrate their first times, and sum all later times in those intervals with exponential weights. The gauge cancels these weights. The final interval always contributes E_d(z-t_L). This enumerates each rank sequence exactly once.

For 0<=z<R, D_z is uniformly positive; the Neumann expansion of (1) converges uniformly by a factorial Volterra bound. Specifically each integration reduces the sum of coordinates, and acting on a nonnegative function bounded by g(sum t), an I_J is bounded by z^(|J|-1) times the one-dimensional integral of g from 0 to sum t. Iterating yields a factor (constant L z)^n/n!. The geometric self-transition factor is legitimate since u(E_d(z-t_L)-1)<1. Thus F(z,u) is finite for z<R. The subclass of packed words all of whose multiplicities are between 1 and d-1 has EGF 1/[1-u(E_d(z)-1)], proving the radius is exactly R.

Let delta=R-z and y_i=delta+t_i, y_0=delta. Write M_delta for the positive model solution

    y_L M_delta(y) = 1 + c sum_i I_i M_delta(y),                 (2)

where I_i now integrates from y_{i-1} to y_i. The coefficient of the actual subset-integral operator in (1) has the form gamma(y_L)/y_L, where

    gamma(y)=y u E_d(R-y) / [1-u(E_d(R-y)-1)] = c+O(y).

The actual source after division is comparable to 1/y_L on a fixed sufficiently small simplex y_L<=eta. Notice c>1 since E_d(R)-E_d'(R)=R^(d-1)/(d-1)!>0.

## 2. A shifted-tableau integral identity

Define the shifted staircase poset B_L={(i,j):1<=i<=j<=L}, ordered coordinatewise. An upper ideal (filter) A in B_L contains every larger cell whenever it contains a cell. A cell v outside A is addable if A union {v} is a filter. Set kappa(v)=1 for diagonal cells (i=i), and 2 otherwise.

For 0<=w_1<=...<=w_L, let V_A(w) be the volume of assignments of real values to all cells of A, increasing along the poset, with each cell in row i having its value in [0,w_i]. Set V_empty=1. This is a homogeneous polynomial of degree |A|: partition by linear extension and by the intervals [w_{i-1},w_i], w_0=0. Write

    Q_L f = 2 sum_{i=1}^L I_i f - w_L f,

now with lower bound w_0=0. The key identity is

    Q_L V_A = sum_{v addable to A} kappa(v) V_{A union {v}}.       (3)

Here is a proof by induction on L. For A empty, Q_L 1=w_L, which is exactly the volume of the single maximal diagonal cell (L,L). For a nonempty A, let r be its first nonempty row. Its last column contains precisely rows r,...,L. Remove this column, giving a filter A^- in the smaller shifted triangle on rows/columns r,...,L-1. Put t_{r-1}=0, and let

    D_r(w)={0<=t_r<=...<=t_L, t_i<=w_i},
    H(t)=V_{A^-}(t_r,...,t_{L-1}).

Removing the last column gives the exact integral

    V_A(w)=int_{D_r(w)} H(t) dt.

The deleted last-column values t_i are the row maxima. Thus all remaining row values are bounded by t_i, and the only constraints among the deleted values are their monotonicity.

For i<r, I_i V_A simply multiplies V_A by w_i-w_{i-1}. For i>=r, interchanging the integration of the upper flag and the last-column values shows I_i V_A is the integral of H(t) times w_i-max(w_{i-1},t_i). On the other hand, let J_i integrate the t_i coordinate in [t_{i-1},t_i] (with t_{r-1}=0). Interchanging that integral with the old t_i shows

    int_{D_r(w)} J_i H(t) dt
      = int_{D_r(w)} H(t) [min(w_i,t_{i+1})-t_i] dt,

where t_{L+1}=infinity. Indeed after lowering t_i, its old value ranges from its new value to min(w_i,t_{i+1}); all other coordinates and their bounds remain unchanged.

Summing the two expressions, telescoping gives the pointwise difference

    sum_{i<r}(w_i-w_{i-1})
      + sum_{i>=r}(w_i-max(w_{i-1},t_i))
      - sum_{i>=r}(min(w_i,t_{i+1})-t_i)
      = min(w_{r-1},t_r),

using w_0=0. Consequently

    Q_L V_A =
      2 int_{D_r(w)} min(w_{r-1},t_r) H(t) dt
      + int_{D_r(w)} Q_{L-r}^{(t)} H(t) dt
      + int_{D_r(w)} (2t_L-t_{L-1}-w_L) H(t) dt.               (4)

Here Q_{L-r}^{(t)} acts on the smaller triangle, and for r=L interpret t_{L-1}=0 and Q_0=0. The last integral vanishes, because H is independent of t_L and the integral of 2t_L-t_{L-1}-w_L over [t_{L-1},w_L] is zero.

If r>1, the first term in (4) equals twice the volume of adding (r-1,L): its new coordinate ranges from 0 to min(w_{r-1},t_r). If r=1 the term is zero. All other addable cells lie in the smaller triangle A^-; the induction hypothesis on Q_{L-r} and reinsertion of the last column gives the corresponding terms with their unchanged diagonal/offdiagonal weights. This proves (3). There are no other addable cells, since adding a cell in a previously absent row first requires its last-column cell. The L=0 convention is immediate.

In particular for the full staircase B_L, (3) becomes the homogeneous integral identity w_L V_{B_L}=2 sum_i I_i V_{B_L}.

## 3. Exact model polynomial at c=2 and uniform bounds

Let f_A be the number of linear extensions of the induced poset on A, including f_empty=1. Growth chains of filters from empty to A are its reverse linear extensions, so repeated application of (3) gives

    Q_L^n 1 = sum_{A filter, |A|=n} 2^(# offdiagonal cells in A) f_A V_A.
    Q_L^(p_L+1) 1=0, p_L=|B_L|=L(L+1)/2.

With w_i=(y_i-delta)/delta, the exact solution to (2) at c=2 is

    M_delta(y)=delta^(-1) sum_{A filter in B_L}
                     2^(# offdiag A) f_A V_A(w).              (5)

Indeed scaling gives (1+w_L) delta M=1+2 sum I_i(delta M); the finite geometric polynomial sum (5) solves it by the displayed nilpotence. The positive Volterra uniqueness argument on compact simplices identifies it with the model's Neumann solution. It has degree p_L and all its gap coefficients are nonnegative. At y_i=delta it is 1/delta.

We need a uniform, not merely diagonal, estimate. For fixed L,

    M_delta(y) is comparable to
       delta^(-(p_L+1)) product_{i=1}^L y_i^(L-i+1),           (6)

uniformly over delta<=y_1<=...<=y_L. For the upper bound, each volume is bounded by the product of its row flags to its row-cell counts, and each row count is <=L-i+1. Since y_i/delta>=1, each summand in (5) obeys the bound, and there are finitely many filters. For the lower bound choose r the first row with y_r>=2delta, or r=L+1 if none. Take the filter of all cells in rows r,...,L. Its flags w_i>=y_i/(2delta) for i>=r. For a lower bound on its volume, choose each row's ordered values in [a_i w_i,b_i w_i] with fixed 0<a_r<b_r<a_{r+1}<...<b_L<1. The monotone flags ensure that all cross-row comparisons hold; this gives a positive constant times the product of flags to the row sizes. The omitted factors y_i/delta for i<r are less than 2. The single corresponding term in (5) therefore proves the lower bound in (6). This also works for the empty filter.

For example, L=2 the model is exactly

    M_delta = delta^(-4) (y_1^2 y_2 - (2/3)y_1^3) + 2/(3delta).

The top-degree part is the flagged full-staircase volume times its positive growth-chain weight.

## 4. General uniform model comparison for L=1 and L=2

For L=1 and arbitrary c>1, differentiating (2) yields y_1 M'=(c-1) M, and M(delta)=1/delta. Hence M=delta^(-c)y_1^(c-1).

For L=2 and arbitrary c>1, the earlier manuscript sharp-1123-growth-agent20.md, Sections 2-4, proves directly for the identical model (2) that

    M_delta(y_1,y_2) is comparable to delta^(-P) y_1^r y_2^(c-1),

where r>0 is the largest positive root of M(1-c;r;c)=0, P=c+r. The compact positive operator proof works for every real c>1; no special d or u is assumed there. In particular the bounded positive eigenfunction on the compactification supplies uniform comparability even when y_1=delta or y_1/y_2 tends to zero.

All three model cases therefore have a uniform form

    M_delta(y) comparable to delta^(-P) product_i y_i^a_i,
    a_i>0 and sum_i a_i=P-1.                                  (7)

For c=2 all L use a_i=L-i+1, P=p_L+1; the L=1,2 special cases agree.

## 5. Higher-rank perturbations preserve the exponent

We show that (7) suffices to transfer the model's exponent to (1). In shifted variables define K=(c/y_L) sum_i I_i and B=(gamma(y_L)/y_L) sum_{J nonempty} I_J. The model satisfies M=1/y_L+KM. The actual S=b+BS has b comparable to 1/y_L for y_L<=eta. Set V=sum_i y_i; for an integration argument y' let Delta=V(y)-V(y')>=0.

For y_L>=4delta,

    K[Delta M] >= c0 y_L M                                      (8)

for a constant c0>0. To prove this, choose i for which gap g=y_i-y_{i-1} is maximal, so g>=(y_L-delta)/L>=3y_L/(4L). Integrate its coordinate over [y_i-g/2,y_i-g/4], length g/4. There Delta>=g/4, and the new coordinate is at least y_i/2. Uniform (7) therefore gives a fixed positive lower bound on M(y')/M(y). Multiplication by c/y_L proves (8).

For each subset |J|>=2, (7) gives

    (c/y_L) I_J M <= C y_L^(|J|-1) M,

since every coordinate weakly decreases and the volume is at most y_L^|J|. For y_L<=1 their finite sum is O(y_L M). Also gamma(y_L)=c+O(y_L), and KM<=M, so changing the coefficient of the singleton integrals costs at most C y_L M. On y_L<4delta, (7) gives y_L M<=C' uniformly.

Choose fixed B0 sufficiently large and eta sufficiently small that B0 Delta<=1 throughout y_L<=eta. For psi_+=exp(B0 V)M its residual psi_+-B psi_+, divided by exp(B0 V), is at least

    1/y_L + K[(1-exp(-B0 Delta))M] - C y_L M.

For y_L>=4delta use (8) and 1-exp(-B0 Delta)>=B0 Delta/2. Increasing B0 makes this >=1/y_L. For y_L<4delta it is >=1/y_L-C C'>=1/(2y_L) after reducing eta. Thus a fixed multiple of psi_+ is a supersolution.

For psi_-=exp(-B0 V)M, ignore the nonnegative higher-subset integrals in B. Since gamma/c>=1-C_1 y_L, its residual divided by exp(-B0 V) is at most

    1/y_L + C_1 y_L KM
              - (1-C_1 y_L) B0 K[Delta M].

For y_L>=4delta use (8), KM<=M and small eta; increasing B0 again makes this <=1/y_L. For y_L<4delta it is <=1/y_L+C_1 C'. A fixed small multiple of psi_- is a subsolution. The positive Volterra iteration compares sub/supersolutions because the local kernel has bounded coefficients for each delta>0 and its iterates decay factorially. Since exp(+-B0 V) is bounded above/below independently of delta on this small simplex, S is uniformly comparable to M there.

Take fixed small b0>0, all t_i=b0, to obtain S=Theta(delta^(-P)). The original R_z is monotone, so its value at all t_i=z is bounded below by the same order. For the upper bound on the remainder of the simplex y_L>eta, the denominator in (1) is bounded away from zero uniformly for 0<delta<eta/2. Split the operator into integrations landing inside the small simplex and outside. The former, plus the source, are O(delta^(-P)) uniformly; the latter have a uniformly bounded Volterra kernel on the full simplex. The factorial Neumann estimate gives an upper bound by a fixed multiple of that source. Undoing the bounded exponential gauge proves

    F(z,u)=Theta((1-z/R)^(-P)) as z increases to R.

## 6. Individual coefficients at all weights and multiplicities

Write b_n=C_n(u) R^n/n! and p_s=u R^s/s!, 1<=s<=d-1; sum p_s=1 and p_1>0. Insert s copies of a new smallest rank, where s<d, into an avoiding packed word of length n-s. Any choice of the s positions works, and the new rank cannot participate in a forbidden occurrence (its smallest role needs d copies). For different s the resulting families are disjoint, and deletion is inverse. Therefore

    b_n >= sum_{s=1}^{min(n,d-1)} p_s b_(n-s).

Let q_0=1 and q_j=sum_{s<=j} p_s q_(j-s). The renewal sequence q_j has a fixed positive lower bound: for j<d-1 use p_1^j>0, and for j>=d-1 use induction and sum p_s=1. Iterating the inequality gives b_n>=q_(n-k) b_k for every 0<=k<=n. Thus b_n is uniformly quasi-nondecreasing, even though normalization at R is not generally monotone.

Since G(t)=sum b_n t^n=Theta((1-t)^(-P)), the n terms indexed n,...,2n-1 at t=1-1/n give b_n=O(n^(P-1)). Conversely choose a large fixed A and t=1-A/n. The preceding upper bound makes the tail from j>=n at most a constant times (n/A)^P times an exponential tail integral starting at A/2; choose A so it is less than half the lower bound for G(t). The preceding terms are <=constant b_n/(1-t) by quasi-monotonicity. Hence b_n=Omega(n^(P-1)). This establishes the claimed individual coefficient estimates without a complex singularity or a limit theorem.

Finally c=2 determines a unique R for every fixed d>=2: the ratio E_d/E_d' equals 1+R^(d-1)/((d-1)! E_d'), strictly increases from 1 to infinity, because the logarithmic derivative of the positive polynomial E_d' is at most (d-2)/R. Then u=1/(E_d(R)-1). For d=2 this is exactly R=u=1.

## 7. Exact diagnostics and status

The independent checker sims/shifted_model_agent20.py enumerates all upper ideals and directly computes each flagged volume's exponential-basis gap coefficients by linear-extension deadlines, rather than using the induction (3). It checks (3) per filter and (5) per homogeneous degree, including terminal nilpotence. PASS through L=5: 62 individual filter identities and 1,683 linear extensions across filters. Full staircase extension counts 1,1,2,12,286 match the classical shifted hook formula. Its locally computed blob is 66c2436eb83d866d807715e073c657ba3d5c356e. This is a diagnostic of the general proof, not its basis.

Classical shifted tableaux and their hook formula are known. The new connection here is the flagged upper-ideal integral identity for the Cayley rank-insertion model and the transfer giving the triangular growth exponent for every repeated-minimum monotone pattern at c=2, with arbitrary-multiplicity/all-weight results in lengths L=1,2. A targeted search for the specific flagged integral identity found classical shifted insertion and flagged Schur literature but not this rank-insertion identity or Cayley growth result. Full priority remains open. See the prior manuscripts for Song 10.4 provenance and established word-Wilf equivalences. No additional verified-original count is requested.
