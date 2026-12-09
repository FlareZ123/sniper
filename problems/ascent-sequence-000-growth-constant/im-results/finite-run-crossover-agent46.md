# Fixed-run rational bound and the entire sublinear nonascent crossover

Agent46, 2026-12-03, issue #2962. New analytic candidate; independent review and external priority pending. The fixed-run statement and its large-run limit are unconditional combinatorial/analytic results. The simultaneous sublinear crossover uses the earlier exact occupancy-slice and marked-growth candidates through [the exact ascent marginal and its boundary expansion](ascent-rate-edges-agent46.md). No finite computation premise.

Fix multiplicity cap r>=2. Let C_(n,m) count literal ordinary ascent sequences of length n with exactly m maximal strictly increasing runs, equivalently asc=n-m (so m-1 nonascents).

## 1. Statement

Define rational functions recursively, as formal power series in z with nonnegative coefficients:

    E_k^(0)=1 (0<=k<=r), E_0^(ell)=1,
    y_ell=z E_r^(ell-1)/(1-z E_(r-1)^(ell-1)),
    E_k^(ell)=E_k^(ell-1)+y_ell E_(k-1)^(ell-1) (1<=k<=r),
    H_(m,r)(z)=prod_(ell=1)^m (1-z E_(r-1)^(ell-1))^(-1).

For every m>=1, n>=1,

    [z^(n-2(m-1))]H_(m,r) <= C_(n,m) <= [z^n]H_(m,r),        (1)

with the left coefficient interpreted as zero at negative indices. The formal series H has a unique simple dominant positive pole rho_(m,r), the root

    rho_(m,r) E_(r-1)^(m-1)(rho_(m,r))=1

strictly before the poles of all earlier functions (for m=1, rho=1). In particular

    C_(n,m)=Theta_(m,r)(rho_(m,r)^(-n)) for fixed m,
    lim_(n->infty) C_(n,m)^(1/n)=1/rho_(m,r).                 (2)

The fixed-run exponential constants obey the exact continuum limit

    lim_(m->infty) m rho_(m,r)=A_r^max,
    A_r^max=integral_0^infty dx/E_r(x),
    E_r(x)=sum_(k=0)^r x^k/k!.                               (3)

More strongly, for **every** integer sequence m=m(n)->infinity with m/n->0,

    lim_(n->infty) C_(n,m(n))^(1/n)/m(n)=1/A_r^max.            (4)

No lower bound on the speed of divergence of n/m is needed. Thus the factorial-scale rate degeneracy at maximal ascents is resolved at its correct moving exponential scale, even when m grows as slowly as log log n or as fast as n/log log n. At r=2, A_r^max=pi/2, so the limiting factor is 2/pi. For r>=m the fixed-run count has no multiplicity restriction, and rho_(m,r)=1/m.

## 2. Run-column encoding

Let the increasing runs have positive lengths l_1,...,l_m, and S_j=sum_(i<=j) l_i. The maximal label in row j is at most S_j-j. Indeed if l_j>=2, immediately before the final letter the number of prior ascents is S_j-j-1, and its legal bound is S_j-j. The first run of length one starts at zero; a later run of length one follows a nonascent, so its label is at most the previous run maximum, itself at most S_(j-1)-(j-1)=S_j-j. This proves the claimed maximum bound inductively for all rows.

Conversely, an ordered collection of positive-length increasing rows with max(row j)<=S_j-j, first row starting at zero, and

    min(row j+1)<=max(row j)  (1<=j<m)                        (5)

is a literal ascent sequence with exactly those runs. Within a row, strict increase implies that its q-th label is <=S_(j-1)+q-j. For q>=2 this is the exact legal upper bound, and for q=1 in a later row the legal bound is one larger. First-row length l_1 and maximum <=l_1-1 force it to be 0,1,...,l_1-1. Thus the explicit max and boundary tests are sufficient.

Represent labels 0,...,n-m (there are n-m+1 columns) by subsets of row indices where the label occurs. Every subset has size <=r, and empty columns are allowed. Partition these consecutive columns into m consecutive blocks of lengths

    b_1=l_1, b_j=l_j-1 (j>=2).

The prefix length through block j is S_j-j+1, so only rows j,j+1,...,m may occur in block j, by the maximum bound. The row counts are b_1 for row 1 and b_j+1 for j>=2. Together with nonempty rows and (5), this representation is a bijection. Column order determines each increasing row, and its recovered run lengths uniquely determine all block boundaries. Every multiplicity restriction is exactly the column size restriction.

## 3. Balanced arrays and the rational generating function

Define a balanced m-block array: each block j is a finite sequence of subsets of {j,...,m} of size <=r (empty allowed), and each row j occurs in exactly as many columns as the length b_j of its own block. All b_j may be zero. Count by total number N of columns; this also equals the total number of row incidences because of balance.

There are injections giving (1).

* From a true run-column array append one empty column to each block j>=2. The row counts are unchanged, the respective block lengths increase by one, and all become balanced. The total columns are n. This map is invertible on its image because the block segmentation is part of the array.
* From a balanced array of N columns append to each block j<m one column containing exactly {j,j+1}. This is allowed because r>=2. The new row counts are the new block-1 length for row 1, and the new block-j length plus one for j>=2. Every row is nonempty when m>=2; the appended pair proves each boundary (5), since a column containing both rows j,j+1 forces their max/min to overlap. The total row incidences are N+2(m-1). The new run lengths recover the blocks, and deleting the appended pair columns recovers the balanced array. For m=1 and n>=1 the unique balanced array of n columns is already the strictly increasing word. Thus the lower inequality holds.

Now calculate the exact balanced OGF. Process rows backward to sum completions. Suppose h_i are the already accumulated incidences of later rows i>=j from earlier blocks. In block j, the number of columns not containing j must be h_j: if there are t columns containing j, balance requires h_j+t=t+(number absent). An absent column may contain any subset of future rows of size<=r, while a present column contains j and up to r-1 future rows.

Inductively assume the completion weight of blocks j+1,...,m with incoming vector h' has form K_(j+1) prod_(i>j) Y_i^(h'_i). Define

    P_j=sum_(S subset {j+1,...,m}, |S|<=r-1) prod_(i in S)Y_i,
    Q_j=sum_(S subset {j+1,...,m}, |S|<=r) prod_(i in S)Y_i.

After summing present and absent column types and all interleavings, the block j contribution is

    sum_(t>=0) binom(t+h_j,h_j)(z P_j)^t (z Q_j)^(h_j)
       =(1-z P_j)^(-1) [z Q_j/(1-z P_j)]^(h_j).

Thus set Y_j=zQ_j/(1-zP_j) and K_j=K_(j+1)/(1-zP_j). Starting from the empty suffix K_(m+1)=1 and zero incoming vector at j=1, the exact OGF is K_1. This is precisely H_(m,r) in section 1: the backwards-added y_ell are Y_(m+1-ell), and E_k^(ell) is the truncated elementary-symmetric sum of degrees <=k in y_1,...,y_ell. Its recurrence follows by choosing whether to include the newest variable. All steps are valid as formal series with finite coefficients at each column count, and give (1).

## 4. Dominant pole

For m=1, H=(1-z)^(-1). Inductively y_(m-1) has a positive simple pole at rho_(m-1,r), all earlier y functions analytic inside and in a neighborhood of that pole (except y_(m-1) itself). On the positive interval from zero to rho_(m-1,r), R_m(z)=z E_(r-1)^(m-1)(z) strictly increases from zero to infinity: r>=2 ensures E_(r-1) includes y_(m-1), with positive coefficient. Thus R_m(rho_m)=1 at a unique smaller positive rho_m, and R'_m(rho_m)>0. The numerator z E_r^(m-1) is positive there, so y_m also has a simple pole. For |z|<rho_m, nonnegative coefficients give |R_m(z)|<=R_m(|z|)<1. If m>=2, R_m has positive coefficients at powers 1 and 2, so equality R_m(z)=1 on |z|=rho_m forces z=rho_m by triangle equality and the two phases. All earlier functions are analytic in a strictly larger disk by induction. Hence H has a unique simple dominant pole and, by rational partial fractions,

    [z^N] H_(m,r) ~ K_(m,r) rho_m^(-N),
    K_(m,r)=H_(m-1,r)(rho_m)/(rho_m R'_m(rho_m))>0.

Together with (1), this proves (2). If r>=m, each P_j,Q_j includes all subsets, so P_j=Q_j=prod_(i>j)(1+Y_i). If the product over ell already-added variables is 1/(1-ell z), the next update multiplies it by 1/(1-z/(1-ell z)), giving 1/(1-(ell+1)z). Consequently H_(m,r)=1/(1-m z), rho_m=1/m. Example r=2,m=3: H=(1-z)/(1-4z+3z^2+z^3), with dominant pole in (0,1/2).

## 5. Large number of runs: exact pole scaling

For fixed positive z, evaluate the recurrence on positive reals until the first index L(z)>=1 at which z E_(r-1)^(L(z)-1)>=1, and stop before that update. This index is finite: while defined y_ell>=z and E_1^(ell)=1+sum_(i<=ell)y_i increases at least linearly, so eventually z E_(r-1)>=z E_1>=1. We prove

    lim_(z->0+) z L(z)=A_r^max.                              (6)

Before any singularity the recurrence is

    E_k(new)=E_k+z E_r E_(k-1)/(1-z E_(r-1)).

On every compact region of positive E-space, this is the explicit Euler update of step z for the ODE

    dE_k/dt=E_r E_(k-1), E_0=1, E_k(0)=1,
    
up to a uniform O_r(z^2) local error. Introduce x with dx/dt=E_r. Then dE_k/dx=E_(k-1), so E_k=E_k(x)=sum_(j=0)^k x^j/j!, and

    t(x)=integral_0^x dx/E_r(x), t(infinity)=A_r^max.

For every fixed T<A_r^max, the solution is bounded on [0,T]. The standard Euler convergence estimate follows directly by subtracting the integral update (local error O_T(z^2)), using a Lipschitz bound in a compact neighborhood of the solution and the discrete Gronwall inequality; the error is O_T(z) uniformly for ell z<=T. For small z all denominators on these steps are >1/2, so the recurrence exists. Hence liminf z L(z)>=A_r^max.

For the converse we need a uniform tail estimate even when Euler steps are huge. At a fixed time T<A_r^max, E_1 tends to 1+x(T), arbitrarily large as T approaches A_r^max. Once E_1>=B_0, divide the remaining valid updates into dyadic bins B<=E_1<2B, B=B_0*2^j. For any valid update y>=z E_r>=z E_2, hence E_2(new)=E_2+y E_1 >=(1+zB) E_2. Throughout a bin E_2>=E_1>=B and E_2<=E_1^2<4B^2 (from the elementary-symmetric representation and nonnegativity). Also zB<1 is necessary for validity since r>=2 and E_(r-1)>=E_1. The number of updates in that bin is at most

    1+log(4B)/log(1+zB) <=1+2 log(4B)/(zB).

Here the possible final update that leaves the bin costs the initial one; all preceding updates inside obey the displayed ratio and bound. Bins can be skipped but not revisited. Summing the scaled bound gives at most O(log B_0/B_0)+O(z log(1/z)) additional time to the first failed update, because only B<1/z can be valid. This tends to zero as z->0 and then B_0->infinity. Taking T close to A_r^max proves limsup in (6). Finally rho_m decreases to zero (if it had a positive lower bound, the finite stopping index L(z) at a smaller fixed z would be contradicted), and L(rho_m)=m exactly. Equation (6) gives (3). QED.

## 6. Uniform upper bound in the sparse nonascent regime

Let m->infinity and m/n->0. For any fixed 0<t<A_r^max set z=t/m. Euler convergence on [0,t] bounds all E_(r-1)^(ell) by a constant depending on r,t, uniformly for ell<=m. Thus each z E_(r-1)^(ell)=O_(r,t)(1/m), and

    log H_(m,r)(t/m)=O_(r,t)(1).

Positive coefficients and (1) imply C_(n,m)<=H_(m,r)(t/m)(m/t)^n. Therefore limsup C_(n,m)^(1/n)/m<=1/t. Let t approach A_r^max from below.

## 7. Uniform lower bound: exact-length blockwise concatenation

The central point is to avoid paying O(m log m) for deterministic padding, which would not be negligible for arbitrary n/m->infinity.

Take any k literal words with the same m runs, of lengths n_1,...,n_k. Encode their run-column arrays as in section 2. For each block j concatenate its k column strings in order. For every j>=2 append k-1 empty columns to that concatenated block. The combined row-j count equals its new block length plus one for j>=2, and row-1 count equals its block length. Its total row incidences are N=sum n_i. All columns remain subsets of size<=r; no label is shared between distinct original arrays. The order of any two columns within a given original array is preserved in the combined global column order, because the order of blocks and the order inside each block are preserved. In particular every original nonascent witness (a row j selected column >= a row j+1 selected column) still witnesses (5). The combined array therefore gives a true N-letter word with m runs. If the original block lengths of each word are fixed in advance, the construction is injective: recover the combined blocks from the resulting run lengths, delete their known empty tails, then split each block at the fixed positions. This incurs no extra letters.

Fix a small density epsilon in (0,1-1/r). In the regime of (4), choose k=floor(n/(m/epsilon)), which tends to infinity, and split n into k lengths n_i differing by at most one. Uniformly n_i~m/epsilon as m->infinity and n/m->infinity. Each type of length n_i occurs with m/n_i->epsilon, so the exact ascent-marginal coefficient theorem (2) of [ascent-rate-edges-agent46.md](ascent-rate-edges-agent46.md), proof blob bc6e5e092e3926210231c6c253007f9aa224f614, and Stirling's formula imply

    C_(n_i,m)^(1/n_i)/m ->
       exp(-1-log tau_r-J_r(1-epsilon))/epsilon.            (7)

This is applied to only two possible length sequences (floor and ceil); it is an actual all-length lattice theorem. Fix, for each length type, a most numerous block-length class among its run arrays. The number of possible length vectors is at most binom(n_i-1,m-1), whose log divided by n_i tends to the binary entropy h(epsilon). Hence each chosen class has nth-root lower bound in (7) with an additional factor exp(-h(epsilon)). Combine independently chosen words from these fixed-length classes using the injective construction above. All n letters are used, so multiplication gives

    liminf C_(n,m)^(1/n)/m >= exp(-1-log tau_r-J_r(1-epsilon)
                                            -h(epsilon))/epsilon.

By the sharp marginal edge formula J_r(1-epsilon)=log(1/epsilon)-1+log(A_r^max/tau_r)+O_r(epsilon), the right side tends to 1/A_r^max as epsilon decreases to zero. This matches the upper bound. It proves (4) for all sublinear regimes, including m close to n on a slowly vanishing relative scale. No rate of convergence in (7) or uniform saddle approximation was assumed; the order of limits fixes epsilon first. QED.

## 8. Scope and evidence

The code [near_max_check_agent46.py](../sims/near_max_check_agent46.py) computes the balanced series by exact truncated integer power-series arithmetic and independently enumerates every literal word through n=9 for caps 2,3,4. All coefficient sandwiches (1) and finite occupancy support checks from the companion manuscript pass. Final total word counts at n=9 are 4007,19488,28272 respectively. These diagnostics are not proof premises.

A scoped 2026-12-03 search for fixed nonascents of bounded-multiplicity ascent sequences found classical ascent/descents distributions and OEIS A294220 (cap counts) and A238858 (unrestricted strict descents), but did not locate this finite-run cap recurrence or the uniform sparse-defect asymptotic. This is not a final external priority determination. The original total-count log n coefficient and relative equivalent remain open; the present results concern the opposite, maximal-ascent edge and provide sharp growth throughout it. No original-problem count increment.
