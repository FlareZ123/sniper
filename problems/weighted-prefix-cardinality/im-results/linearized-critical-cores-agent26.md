# Linear trimmed-core constraints for critical rank-four singleton-b codes

Agent 26, 2026-12-15, issue #5929. Author-level analytic necessary conditions; not a complete rank-four theorem. Independent review and external novelty are pending. The additional finite relaxation below is solver-assisted, not kernel-certified.

## Statement

Assume a genuine UD binary code containing `b` has the critical first failed truncation of [A121](rank-four-critical-suffix-agent121.md). Write `N=K-3` for the overloaded a-degree, `e=N-1` for the first core-deficit degree, `m` for the first omitted rank-one diagonal, and `L=N-m`. Assume `m>L`. Then:

1. The unique first deficient a-core has at most three internal b's, say `j=0,1,2,3`. The terminal rank-four word at a-degree `e` has a nonempty exterior b-run.
2. There is an exact finite linear constraint system in the counts of high words of each exterior-run type, using only the two low-axis tiling sets through degree `L` and `L+1` Boolean represented-sum indicators. This is necessary for arbitrary absolute `m>L`; it does not assert that a satisfying assignment realizes a UD dictionary.
3. For the three non-D-loop head families, if `j=3`, after reversal so that `1` belongs to the left exponent axis, the rank-three word at degree `e-1` has a nonempty leading b-run and no trailing b-run. The rank-three word at `e` has a nonempty exterior b-run, and the rank-four word at `e` has at most two internal b's. If additionally `2` belongs to the left exponent axis, then the rank-four word must have a positive leading run and a trailing run of at least two b's (at most one internal b); the rank-three word at `e` cannot have a leading-only exterior run.

The first assertion improves the generic degree bound 7 from [A4's orientation-free defect theorem](orientation-free-defects-agent4.md) in this regime. The last assertion is an extra orientation obstruction, not a proof that all those orientations are impossible.

## Exact linearization

Use `z` for a-degree, `x` for b-degree, `q=1-x`, `D=1/(1-z)` and `Q=1-xD=(q-z)/(1-z)`. Let `A(z),B(z)` be the actual low left- and right-exponent axis polynomials (both include 0 and are restricted to exponents `<m`). Their product has unique representations; the low rank-one words are exactly the pairs `(a,b)` with `a` in A, `b` in B and `a+b<m`. This follows from [A136's grid lemma](bayonet-diagonal-bound-agent136.md). In particular `AB=D mod z^(L+1)`. Let

    D0=(1-z^m)D, Q0=1-xD0,
    F(z)=sum_{d=0}^L [z^(m+d)](AB) z^d.

The coefficients of F are zero or one. A121's regular head has no positive-a words of rank >=2 below m. The low dictionary thus has word series `xD0` (including b). Let T, U, V count positive-a words after stripping both exterior b-runs, just the leading b-run, just the trailing b-run, respectively. The exact realization series for a-cores is `G=T+UV/(1-C)`, where C counts all full codewords. This counts lists with no singleton b factors outside their first and last positive-a factors, as in A4. The capacity series is `K0=zq/(q-z)`. Since b is a singleton, each core has at most one realization; `E=K0-G` is coefficientwise nonnegative.

For the low dictionary the three trimmed series are

    U0=qB-Q0, V0=qA-Q0,
    T0=x(D0-1)+q(A+B-2).

Hence `Q0 G0=q^2 AB-q Q0`, whereas

    Q0 K0 = zq/(1-z)+ z^(m+1)xq/((1-z)(q-z)).

The difference vanishes below m by the unique low tiling. At degrees `m+d`, its coefficients are `q^(1-d)-q^2 F_d`. Shift the difference down by m and divide by Q0; since `L<m`, all relative coefficients through L use Q rather than Q0. The shifted low-dictionary defect is therefore

    E0_rel = q^2/(Q(q-z)) - q^2 F/Q    (mod z^(L+1)).

Every high word has a-degree at least m. As `N<2m`, a core realization through N contains at most one high word. For such a word let `d=A(w)-m`, `l,r` be its leading and trailing b-run lengths, `t` its internal b-count, and `k=l+r+t` its rank. The contribution of lists with this unique high word is exactly

    z^d x^t (1+x^l U0/Q0)(1+x^r V0/Q0).

The two factors distinguish the absence or presence of positive-a low factors on either side, with any intervening singleton b's included via the geometric series. All coefficients needed are of relative degree <=L. Put `J_s=1+x+...+x^(s-1)` for s>0, `J_0=0`. On multiplying by `Q^2/q^2` the contribution becomes

    z^d x^t (J_l Q+x^l B)(J_r Q+x^r A)
      = z^d [x^k D+Q(x^(t+r) A J_l+x^(t+l) B J_r)+Q^2 x^t J_l J_r].

Define H to be the sum of `z^d x^k` over high words; M to be the sum of `z^d (x^(t+r) A J_l+x^(t+l) B J_r)`; Z to be the sum of `z^d x^t J_l J_r`; and `P=F+M+QZ`. With `E_rel` the shifted defect of the full critical dictionary, the exact identity is

    Q^2 E_rel/q^2 = D(1-H)-Q P.                         (1)

All identities are through relative degree L, and are formal series in x with polynomial/truncated-series coefficients in z.

## Eliminate the scalar histogram

A121's diagonal deficit is `z^e g(z)`, `g=1-2z-2z^2+5z^3-z^4`. The low mass at `x=1-z` is `1-z^m`, so exactly

    1-H(z,1-z)=z^(L-1)g(z).

The polynomial

    R=(1-H-z^(L-1)g)/(q-z)

has x-degree <=3. Its coefficients are obtained by the recurrence `R_3=H_4`, `R_i=H_(i+1)+(1-z)R_(i+1)` for i=2,1,0 (subscripts here are x-degrees). Equation (1) gives

    P=R+z^(L-1)g/(q-z)-Q E_rel/q^2.                    (2)

By A4 and the coefficient-one first diagonal deficit, E has no layers below e and `E_e=x^j` for the sole missing core. At relative degrees d this forces

    P_d=R_d                                 (0<=d<L-1),
    P_(L-1)=R_(L-1)+J_j,
    E_N=q(R_L-P_L)-2+(1+x^(j+1))/q.                     (3)

Here subscripts on P,R denote z-degrees. To obtain the last identity, the coefficient of z in `g/(q-z)` is `1/q^2-2/q`, and the coefficient of z in Q is `-x`. These formulas are exact, not merely upper or lower bounds on the core counts.

The contribution of a single high word to P at relative shift s=0 is `x^t J_(l+r)`, and at s>0 is

    A_s x^(t+r) J_l+B_s x^(t+l) J_r-x^(t+1) J_l J_r.   (4)

Each has degree <=k-1. Thus P has x-degree at most 3. At degree e there is just one rank-four word, all other words have rank <=3, and its coefficient of x^3 is at most 1 (exactly 1 if it has an exterior b-run, otherwise 0). But `R_(L-1)` has x^3 coefficient 1. Equation (3) excludes `j>=5` by degree and `j=4` by the x^3 coefficient, and forces a nonempty exterior run of the rank-four word. This proves assertions 1 and 2, using (4) and the finite nonnegativity test for E_N below.

In every head family `R_L=2-3x-x^2`: its x^3 coefficient is zero, x^2 is -1 from the final rank-four word at e; the x^2 coefficients at e,e-1 are 2,1; if the critical predecessor is (1,r,1), `r=2,3`, then the x^1 coefficients at N,e are -3,r-1, and its x^0 coefficient at N is `(r+4)-3-(r-1)=2`. Put `p_i=[x^i]P_L`. The constant and linear coefficients of E_N have sum `-3+1_(j=0)-p_1`; its quadratic coefficient is `3+1_(j<=1)+p_1-p_2`. Consequently

    p_1 <= -3+1_(j=0),    p_2 <= 1_(j=0)+1_(j<=1).    (5)

All coefficients of E_N beyond x^4 are automatically 2 when 0<=j<=3, so only degrees 0..4 need testing.

## No-D orientation corollary

In the three head paths without D there are exactly two rank-three words, at e-1 and e, and the one rank-four word at e. If j=3, (3) requires `[x^2]P_(L-1)=3`, because `[x^2]R_(L-1)=2`. The three words contribute at most one each; all smaller ranks contribute zero. For the earlier rank-three word the relevant shift is 1, with A_1=1,B_1=0 after reversing if necessary. By (4) its highest coefficient is 1 precisely for a nonempty leading exterior and empty trailing exterior: if both exteriors are nonempty it is A_1+B_1-1=0. The two words at e contribute at shift zero, forcing the second rank-three exterior nonempty and the rank-four internal count <=2.

If A_2=1 as well, the earlier rank-three word contributes 1 to p_2 at shift 2, and the second rank-three word contributes either 0 or 1 at shift 1. For the rank-four word at shift 1 the x^2 coefficient is +1 if l>=2,r=0, -1 if l>0,r>=2, and zero otherwise (given t<=2). Inequality (5) with j=3 requires p_2<=0, hence forces the negative case and forbids the second rank-three word's leading-only exterior. This proves assertion 3.

## Executable relaxation and limitations

[linear_core26.py](../sims/linear_core26.py) builds the linear integer system (3)--(4) for all regular head families and each small tiling. Each variable counts high words with a fixed rank and pair of exterior lengths; their sum is the exact histogram cell. F_d is relaxed to an arbitrary Boolean indicator, and literal endpoint constraints are omitted. The script checks the exact coefficient identities and the first five coefficients of E_N; its only nonlinear-looking operations are precomputed integer coefficients and Boolean cases for j. Local exploratory run `python3 problems/weighted-prefix-cardinality/sims/linear_core26.py 8 1000` gave 17 UNSAT and 109 SAT cases across the 14 small tilings and 9 head families. SAT is emphatically not an actual code. The system can be coupled to the symbolic bayonet difference-cut model by tying rank-one exterior counts to actual selected pairs and requiring represented-sum indicators for selected interior charges. This is the next intended strengthening, not a proved exclusion of the SAT cases.

The linearization depends on m>L and singleton b. For m<=L, two high words can occur in a core realization, requiring nonlinear terms. The orientation corollary also requires the non-D families and, for the last restriction, A_2=1. The small-hole and pure-b-marker-2/3 regimes remain open. No original problem has been counted solved.
