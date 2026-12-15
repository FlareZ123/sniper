# Eventual exact flat constant for arbitrary binary right factors

Agent 110, 2026-12-15. **Author-level new theorem**, independent review required. This resolves the sufficiently-large-width part of the arbitrary binary-right conjecture, without any bound on primitive relation height. It is not a new original MO177286 count, and it does not determine the remaining individual finite widths.

Dependencies: A29's [exact flat raw-relation theorem](odd-sparse-rational-binary-agent29.md) (blob a151c0e14c460f46abebfabe523e99b7aff7ba3f), [flat expansion](binary-bridge-obstruction-agent29.md) (6cdcc87ce4c59e9a48e2d166334b6ae3648c78b6), [incomplete-support exclusion and initial stability](binary-near-flat-stability-agent29.md), and A110's [generic pivot inequality and polynomial identity](exact-odd-nonnegative-minimax-agent110.md) (adf96eaf9cef326c4d228de2944f24ca14aff84e). The new proof below reproduces the needed uniform stability estimates, then adds a parity/Hellinger budget, weighted two-anchor overlap inequality (no identical-coefficient symmetry assumption), geometric-bin cover, and a cardinality-functional basis. The latter handles the singular vanishing-variance regime.

## Theorem

There is an absolute integer R such that for every odd r>=R, for every real binary right factor Y of inner width r and rank(Y)<r, and every real or complex left factor X, the exact worst-case normalized product loss when compressing XY to width r-1 over the corresponding unrestricted field equals the known flat-relation constant kappa_flat(r). Moreover a nonflat full-support real raw relation is strictly suboptimal at every such width. Here

    r=2m+1, n=m+1,
    S=(m-1)sqrt(2an)+n sqrt((a+1)m)
     =m sqrt((a+1)n)+(n-1)sqrt(2m),
    kappa_flat=S^2/[2mn(ma+n)],

with the unique star equalizer a in (1,n/m). The unit binary K_{m,n} right incidence and diagonal left norm profile a,1 attain it; the both-binary supremum equals the same constant but is not attained, by the prior flat theorem. The proof of existence of R is asymptotic by contradiction; no effective first width is claimed. Widths 5 and 7 are separately known exactly; a finite (not enumerated) set of remaining odd widths >=9 is unresolved.

## 1. Normalization and basis upper bounds

Assume toward contradiction an unbounded sequence of odd widths r and nonflat binary inputs with normalized minimum product at least K=kappa_flat(r). Let e=1/r and lambda=sqrt(K). All asymptotic constants below are absolute, uniform in outer dimensions, signs and relation profiles. Pass to subsequences only when stated. All input term norms are nonzero: a zero term or an incomplete-support real relation is strictly suboptimal by the prior support theorem. The remaining real dependence is unique and full-support (nullity >=2 would give an incomplete-support relation). Write its signed coordinates as epsilon_i w_i, epsilon_i in {+1,-1}, w_i>0; normalize sum_i w_i=r. Let

    A_i=||X_i||_1/||X||_1, B_i=||Y_i||_1/||Y||_1,
    T=sum_i sqrt(A_i B_i), p_i=sqrt(A_i B_i)/T,
    q_i=w_i sqrt(B_i/A_i)/sum_j w_j sqrt(B_j/A_j),
    v_i=e w_i, z_i=w_i-1, V=sum_i z_i^2.

Thus sum A=sum B=sum p=sum q=sum v=1, T<=1, sum epsilon_i w_i B_i=0. Let a_i=A_i/w_i, b_i=w_i B_i. Divide X columns by signed raw weights, multiply Y rows by them, and normalize X,Y separately by their original norm sums. The signed right columns Z lie in H={u:sum_i u_i=0}; the left column norms are a_i. For any basis u_k of H with dual f_k modulo constants, compression into the columns V_left u_k and rows f_k Z is valid. Its optimally reciprocally balanced square-root product cost is at most

    sum_k sqrt( (sum_i a_i |u_{ki}|) D(f_k) ),
    D(f)=sum_columns mu_s |sum_i f_i epsilon_i w_i s_i|,

where s is the actual binary column pattern and mu_s is its multiplicity divided by the total number of ones. (Equivalently sum over columns individually.) All these upper bounds must be >=lambda by our assumption; zero-cost pairs may be omitted or obtained by limits. In particular every raw pivot cost

    F_i=sum_{j!=i} sqrt((a_j+a_i)b_j)=T G_i(p,q)
    G_i=sum_{j!=i} sqrt(p_j^2+p_j p_i q_j/q_i)

is >=lambda. Real bases suffice for these upper bounds in either field.

## 2. Uniform stability, and the extra parity loss

Put C=2(1-e)^2, delta=C-K=(1/2)e^2+O(e^3), using the prior exact flat expansion. For p in [0,1] set

    L(p)=(1-4e)p+4e^2,
    D_0(p)=K-(1-p)(1-2p),
    b_0(p)=(4e-1)p+4e^2-8e+2.

The pivot Cauchy bound is G_i^2 <= (1-p_i)(1-2p_i+p_i/q_i). The exact polynomial identity

    L(p)[C-(1-p)(1-2p)]-p(1-p)=2(p-e)^2 b_0(p)

therefore implies, whenever G_i^2>=K+E_i with E_i>=0,

    sum_i q_i E_i/D_0(p_i)
      +sum_i 2(p_i-e)^2 b_0(p_i)/D_0(p_i)
        <= delta sum_i L(p_i)/D_0(p_i).                  (1)

Indeed isolate q_i(D_0+E_i)<=p_i(1-p_i), use the identity and sum; sum L(p_i)=sum q_i=1. Take E_i=G_i^2-K=(K/T^2-K)+(F_i^2-K)/T^2, both parts nonnegative.

For completeness the initial uniform estimates follow directly. D_0 is bounded above and bounded away from zero (K>1 for large r), b_0>= (1-2e)^2, L>=0. Hence sum(p_i-e)^2=O(e^2), p_i=O(e), and then D_0=1+O(e), b_0=2+O(e) uniformly in i. Reinserting in (1) gives

    P:=sum_i(p_i-e)^2/e^2 <= 1/8+O(e),

so p_i are bounded above and below by positive absolute multiples of e. The unsummed inequality gives q_i-p_i<=-4e(p_i-e)+O(e^3); summing positive parts using Cauchy and sum p=sum q gives ||q-p||_1=O(e^(3/2)). In particular q_i are also bounded above and below by multiples of e. The first term of E_i in (1) gives 1-T=O(e^2). Thus ||sqrt(A)-sqrt(B)||_2=O(e). Since sqrt(A_i B_i)=T p_i is between positive multiples of e, and the pointwise square-root difference is O(e), both A_i,B_i are between such multiples. Also

    ||A-B||_2=O(e^(3/2)), ||B-p||_2=O(e^(3/2)).

For the latter, sqrt(A_i B_i) lies between A_i and B_i, and ||T p-p||_2=O(e^(5/2)). To transfer to v, write d_i=sqrt(A_i/B_i), v_i=q_i d_i/Z_0, Z_0=sum q_i d_i. Then ||q(d-1)||_2=O(e^(3/2)), |Z_0-1|=O(e), ||q||_2=O(sqrt(e)); hence

    ||v-p||_2=O(e^(3/2)), ||B-v||_2=O(e^(3/2)),
    V<=1/8+O(sqrt(e)), P=V+O(sqrt(e V)+e).                (2)

The last identity follows by expanding the squared norms with ||(v-p)/e||_2=O(sqrt(e)). It follows also that w_i=1+z_i lie in a fixed positive bounded interval, a_i,b_i are between positive multiples of e, and

    beta_i=sqrt(b_i/e), ||beta-w||_2=O(sqrt(e)).          (3)

Indeed beta_i^2=w_i B_i/e and w_i^2=w_i v_i/e.

Define the nonnegative pivot slacks

    l_i=(F_i-lambda)/(sqrt(2)e), L_* = sum_i w_i l_i.

From (1), each F_i-lambda=O(e) uniformly (q_i>=c e); also sum l_i=O(1). Since F_i+lambda=2sqrt(2)+O(e), q_i/e=w_i+O(sqrt(e)) uniformly, the full summed budget (1) gives

    4 P + (K/T^2-K)/e^2 + 4 L_* <= 1/2+O(sqrt(e)).      (4)

When the nonnegative slack term is dropped before approximating q_i/e, the error is O(e), not O(sqrt(e)):

    4 P + (K/T^2-K)/e^2 <= 1/2+O(e).                    (5)

This distinction is important at small V.

We sharpen the left gauge estimates to control both parity and all-pair Jensen errors. For i!=j the exact pivot difference is

    F_i-F_j = (a_i-a_j) H_ij
                 + sqrt(a_i+a_j)(sqrt(b_j)-sqrt(b_i)),
    H_ij=sum_{k!=i,j} sqrt(b_k) /
                 [sqrt(a_k+a_i)+sqrt(a_k+a_j)].

Since all a,b are comparable to e, H_ij>=c r. By (3) and the definition of l,

    |a_i-a_j| <= C_0 e^2 (d_i+d_j),
    d_i=l_i+|beta_i-1|,

for an absolute C_0. Here sum d_i=O(1+sqrt(V/e)) and sum d_i^2=O(1): use sum l_i=O(1), (3), and Cauchy on z. Since sum w_i a_i=1 and sum w_i=r, weighted averaging the difference inequality gives

    max_i |a_i-e|=O(e^2),
    sum_i |a_i-e|=O(e^2+e^(3/2)sqrt(V)),
    sum_i (a_i-e)^2=O(e^4).                             (6)

For the squared sum use the bound by C_0 e^2(d_i+sum_j w_j d_j/r) and r times the square of the weighted mean <= constant times sum d_i^2.

Now set

    J=sum_i epsilon_i w_i^2, M_A=sum_i epsilon_i w_i A_i.

By (6), M_A/e=J+O(e+sqrt(e V)). Since sum epsilon_i w_i B_i=0, Cauchy gives

    M_A^2 <= 2(1-T) sum_i w_i^2 (sqrt(A_i)+sqrt(B_i))^2.

The last sum is 4+O(sqrt(e V)+e^2): its unweighted value is 2+2T, and |w_i^2-1|<=C|z_i|, while A_i,B_i=O(e). First J=O(1), then using K=2+O(e) and 1-T=O(e^2),

    (K/T^2-K)/e^2 >= J^2/2-O(e+sqrt(e V)).

Together with (2),(4),(5) this proves the key uniform budgets

    8 V+J^2 <= 1+O(e+sqrt(e V)),                         (7)
    8 L_* <= 1-8V-J^2+o(1).                            (8)

The parity-dependent loss J^2 is additional to the coefficient-variance loss. No symmetry or bounded integer height was used.

## 3. Binary cardinality imbalance

For each binary column s let d_s=sum epsilon_i s_i, an integer. The weighted relation gives d_s=-sum epsilon_i z_i s_i. Define

    M=(1/e) sum_s mu_s |d_s|.

The normalized total signed imbalance is at most M. From (2),

    M >= |sum_i epsilon_i z_i B_i/e|
      >= |sum_i epsilon_i z_i w_i|-O(sqrt(e V)).

Put k=sum epsilon_i, an odd integer, D_*=sum epsilon_i z_i, U_*=sum epsilon_i z_i^2. Then J=k+2D_*+U_*, |U_*|<=V, and sum epsilon z w=D_*+U_*=(J-k+U_*)/2. Hence

    M >= (1-|J|-V)/2-O(sqrt(e V)).                      (9)

This is the only use of odd parity until the end. Binary integrality will also be essential in the covering bound below.

## 4. A weighted all-pair overlap inequality

Write C_ij=sum_s mu_s s_i s_j for row intersection mass. For two distinct anchors i,j having the same original sign epsilon, choose any t in [0,1]. Use the basis

    u_0=e_i-e_j,    f_0=t e_i*-(1-t)e_j*,
    u_l=e_l-(1-t)e_i-t e_j, f_l=e_l*, l outside i,j.

These are dual in H. The central right norm is t b_i+(1-t)b_j-2 min(t w_i,(1-t)w_j) C_ij, exactly by binary entries and equal signs. Take t=w_j/(w_i+w_j), so t'=t w_i=(1-t)w_j=w_i w_j/(w_i+w_j). Put A_*=(a_i+a_j)/(2e), W=(1-t)beta_j+t beta_i. Compare the basis cost with the convex combination (1-t)F_i+t F_j. The leaf costs exceed the corresponding convex combination by a nonnegative Jensen gap J_ij satisfying

    J_ij <= C_1 (a_i-a_j)^2/e^2.                        (10)

Indeed the second derivative in the anchor a of sqrt((a_l+a)b_l) has modulus O(1/e), uniformly, and there are at most r leaves. The central baseline is sqrt(2)e sqrt(A_*) W, whereas its actual cost is sqrt(2)e sqrt(A_*) sqrt(X_*), with

    X_* = t beta_i^2+(1-t)beta_j^2-2 t' C_ij/e >= 0.

The assumption that every basis bound is >=lambda gives

    W-sqrt(X_*) <= H_*,
    H_*=[(1-t)l_i+t l_j+J_ij/(sqrt(2)e)]/sqrt(A_*).

For W,H_*>=0, this implies X_*>=W^2-2 W H_* even when H_*>W (then the right side is negative). Since t(1-t)/t'=1/(w_i+w_j), W/t'=beta_i/w_i+beta_j/w_j=2+O(sqrt(e)), and sqrt(A_*)=1+O(e) by (6), we obtain uniformly

    C_ij/e <= (beta_i-beta_j)^2/[2(w_i+w_j)]
      +(2+O(sqrt(e)))(w_i l_i+w_j l_j)/(w_i+w_j)
      +O(J_ij/e).                                      (11)

This controls unequal weights without any permutation averaging. The error in (11) must be summed with bounded weighted degrees, not naively over all pairs.

## 5. Geometric bins cover every imbalanced column

Partition the nonzero z_i by (epsilon_i, sign(epsilon_i z_i)), four disjoint classes. Within each nonempty class take its maximum magnitude m_0 and geometric bins (m_0/4^(h+1),m_0/4^h] for h>=0, retaining nonempty bins. For a bin g set x_i=|z_i|, V_g=sum_g x_i^2, S_g=sum_g x_i, T_g=sum_g x_i^3, and u_g its upper endpoint. For unordered pairs within g give weight

    omega_ij=2 x_i x_j/V_g.

The weighted degree of any i is <=8: V_g>=(u_g/4) S_g and x_i<=u_g. Pairs have equal original sign, so (11) applies.

Let Q_*=sum_{all bin pairs} omega_ij C_ij/e. Summing (11), with w_min=min_i w_i, yields

    Q_* <= [9 V/32 + 8 L_*]/w_min+o(1)
         <= [9 V/32+1-8V-J^2]/w_min+o(1).              (12)

Here are all aggregate estimates. Bounded weighted degrees and (3) allow replacement of beta differences squared by w differences squared in the sum, with o(1) error: the weighted square norm of their difference vector is O(e), and that of w differences is O(V). On each bin, z has constant sign, so

    sum_{i<j in g} omega_ij (w_i-w_j)^2
      = 2(S_g T_g-V_g^2)/V_g <= (9/8)V_g.

For the last inequality, with probability weights x_i^2/V_g and x_i in [u_g/4,u_g], the elementary Kantorovich bound E[x] E[1/x]<=25/16 follows from x+(u_g^2/4)/x<=5u_g/4 and AM-GM. The variance term of (11) thus contributes at most 9V/(32 w_min)+o(1). The slack term contributes <=8 L_*/w_min+o(1) by the degree bound and sum l_i=O(1). Finally the total Jensen error from (10) is O(e^-3 sum omega_ij(a_i-a_j)^2)=O(e) by bounded degree and (6). This establishes (12) uniformly even if the number of bins grows.

For a fixed column s, let P_g=sum_{i in g} x_i s_i and Q_g=sum_{i in g} x_i^2 s_i. Its bin pair weight is (P_g^2-Q_g)/V_g >= (P_g-u_g)_+^2/V_g (use Q_g<=u_g P_g and nonnegativity of the pair sum). If |d_s|=h>=1, the signed deviations of the appropriate one sign of epsilon_i z_i have total selected magnitude at least h. Over those bins the sum of upper endpoints is at most (4/3)sqrt(2V), because the two original-sign subgroups have maxima whose squares sum to <=V and each geometric series sums to 4/3 times its maximum. Write U=(4/3)sqrt(2V)<1 eventually by (2). Cauchy across bins gives

    sum of bin pair weights in column s
      >= (h-U)^2/V >= h(1-U)^2/V.

The last inequality uses integer h>=1: the difference of numerators is (h-1)(h-U^2). Columns with h=0 contribute nonnegative weights. Summing actual column masses gives the exact lower bound

    Q_* >= c(V) M,   c(V)=(1-(4/3)sqrt(2V))^2/V.         (13)

All nonflat profiles have V>0. Equations (12),(13) are independent of relation height or signed-class symmetry.

## 6. Exclude every positive limiting variance

By (7) V is bounded. If a subsequence has V->v>0, further pass to |J|->j. Then 0<v<=1/8, 0<=j<=sqrt(1-8v). Combine (9),(12),(13), w_min>=1-sqrt(V) to obtain the impossible necessary inequality

    c(v)(1-j-v)/2 <= [9v/32+1-8v-j^2]/(1-sqrt(v)).      (14)

We give a strict algebraic comparison, not a numerical optimization. Put X=1-j-v>=3v>0 since sqrt(1-8v)<=1-4v. Set h=1-v-sqrt(6v+v^2)>=0. The identity

    2h X-(1-8v-j^2)=(j-h)^2

gives (1-8v-j^2)/X<=2h. Thus it suffices to show

    (1-sqrt(v)) c(v)/2 > 3/32+2h.

Let s=sqrt(2v) in (0,1/2]. Since 1/sqrt(2)<3/4 and sqrt(3)>5/3, the left side is >= (1-3s/4)(1-4s/3)^2/s^2 and the right side <=67/32-s^2-(10/3)s. Their cross-multiplied difference is

    P(s)=1-(41/12)s+(485/288)s^2+2s^3+s^4.

Writing u=1/2-s in [0,1/2], this equals u^4-4u^3+(1781/288)u^2-(77/288)u+29/1152, at least (4820u^2-308u+29)/1152>0. The quadratic is positive since multiplying its numerator by 4820 gives (4820u-154)^2+116064. This proves strict failure of (14). Consequently along any hypothetical unbounded sequence we must have V->0.

## 7. The vanishing-variance regime: a second, cardinality-functional basis

It is not legitimate to divide the o(1) in (9) by V when V->0. Instead first use (12),(13), c(V)~1/V to obtain M=O(V). Equation (9) then implies |J|>=1-o(1), and (7) gives |J|->1. Inserting in (12) gives Q_*=o(1), and hence

    M=o(V), L_*=o(1)                                  (15)

by (13),(8).

We now force V to be asymptotically larger than e using a different basis. Let h_i=1-1/w_i, d=max h_i-min h_i>0. Choose anchors i,j at its maximum and minimum. Use

    u_0=e_i-e_j, f_0=(h-h_j 1)/d,
    t_l=(h_l-h_j)/d, u_l=e_l-t_l e_i-(1-t_l)e_j,
    f_l=e_l*, l outside i,j.

Direct evaluation shows duality in H, and all t_l in [0,1]. Crucially D(h)=sum mu_s |d_s|=e M, by the weighted relation; adding constants to h does not affect D. The central cost is sqrt(2)e sqrt(A_*) sqrt(M/d).

The leaf costs can be compared to t_0 F_i+(1-t_0) F_j for a single t_0 in [0,1] despite the varying t_l. Write phi_l(a)=sqrt((a_l+a)b_l). If a_i!=a_j choose t_0 as the weighted average of t_l with weights |phi_l(a_i)-phi_l(a_j)|; these differences all have the same sign. Otherwise take any t_0. Then the sum of the per-leaf convex combinations equals exactly the single convex combination of the two leaf sums. The total Jensen gap is O((a_i-a_j)^2/e^2)=O(e^2) by (6), just as (10). The central baseline in the two pivots is sqrt(2)e sqrt(A_*)[t_0 beta_j+(1-t_0)beta_i]. Since this new basis also cannot improve lambda, we have

    sqrt(A_*)[t_0 beta_j+(1-t_0)beta_i-sqrt(M/d)]
         <= t_0 l_i+(1-t_0)l_j+O(e).

By V->0, (3),(6),(15), the beta_i tend uniformly to 1, A_*->1, and every l_i=o(1). Thus sqrt(M/d)>=1-o(1), or M>=(1-o(1))d. Because w has mean 1,

    d=(max w-min w)/(max w min w)
      >= max_i |z_i|/(1+sqrt(V))^2.

Hence (15) implies max_i |z_i|=o(V). Since V<=r (max |z_i|)^2 and V>0, this forces e/V->0. Now the more precise errors in (7),(9) are o(V): e+sqrt(e V)=o(V). Therefore 1-J^2>=8V-o(V), and |J|->1 gives

    1-|J| >= (4-o(1))V,
    M >= (3/2-o(1))V

by (9). This contradicts M=o(V) in (15). The vanishing-variance regime is excluded without any assumed lower bound on integer relation height or imbalance-column frequencies.

## 8. Conclusion and verification scope

Every hypothetical unbounded sequence of nonflat binary profiles with compression loss >=kappa_flat has been ruled out. Thus only finitely many odd widths can admit such profiles. Together with the exact flat lower/upper theorem and the incomplete-support exclusion this proves the stated eventual exact constant and strict nonflat exclusion. The proof does not identify the finite exceptional widths; it does not claim that every r>=9 is already solved.

All steps are analytic, including the weighted bin estimates and the singular variance limit. The supplementary Lean file checks the scalar algebra (pivot difference identity after clearing radicals, overlap square rearrangement, geometric bin and parity comparison identities, strict polynomial comparison). It does not formalize the matrix reduction or the asymptotic argument. Independent adversarial mathematical review requested, particularly the summation of all-pair errors in Section 5 and the small-variance bootstrap in Section 7. No external-priority claim or additional original problem count.
