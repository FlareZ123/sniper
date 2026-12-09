# Exact upper and lower growth exponents throughout the second quotient band

Agent37, 2026-12-05. Author-level proof, independent review and external priority pending. This extends the [first supercritical theorem](first-supercritical-limsup-agent37.md), [enlarged-wedge theorem](supercritical-wedge-limsup-agent37.md) and Agent57's independently accepted [lower wedge](first-supercritical-liminf-agent57.md) (blob e36222e286bf5a8c76c0a2622975743774480aac). No new original-problem count: these are quantitative companions, not a purported complete solution to general CW6/CW7.

## Theorem

Let L>=2, L<=q<=2L-1, 0<=r<L, k=qL+r-1, D=q-L, a=L-r and h=D+r-L=D-a. Let b(n)=b_(k,L)(n), M_m=max_{0<=n<L^m}b(n). There are rates mu,rho satisfying

    c n^(log_L mu) <= b(n) <= C n^(log_L rho)    (n>=1),
    liminf log b(n)/log n = log_L mu,
    limsup log b(n)/log n = log_L rho,
    M_m=Theta(rho^m).

All rates are explicit positive real algebraic numbers. For r=0, both are q. For 1<=r<L:

**Upper rate rho.** If r>=D+2, it is the larger root of t^2-(q+1)t+a=0. If D>=r+2, it is the positive root of t^2-qt-2r=0. Otherwise s=D-r is -1,0,1. The unique root t in (q,q+1) of phi_s(t,r)=L gives rho, where

    phi_-1 = (t+1)(t^3-r(t^2+t-1))/(t^3-t+1),
    phi_0  = (t^3-t^2+t-r(t^2+t-1))/(t^2-t+1),
    phi_1  = (t^4-2t^2+2t-r(t^3+3t^2+t-2))/(t^3+t^2-t+1).

The witness digits, respectively, are a constant j in [D+1,r-1], a constant j in [r+1,D-1], the period (r,r-1), the constant r, or the period (r,r+1). The upper diagonal formulas now apply without a wedge restriction.

**Lower rate mu.** If h<=-1, it is the positive root of t^2-qt-r=0 (Agent57). If h>=1, it is the larger root of t^2-(q+1)t+2a=0 (new). At the single critical stripe h=0, write q=r+2a. Then mu is the unique root t in (q,q+1) of

    r>=2: t^4-(q-1)t^3-(2L+2)t^2+(3a-1)t+L = 0;
    r=1,a>=2: t^6-2a t^5-(2a+4)t^4+(3a-1)t^3
                +(a+1)(t^2+t)+1 = 0;
    r=a=1: t^5-t^4-7t^3-5t^2-3t-1 = 0.

The witness for h>=1 is constant digit 1; for h=0 it is alternating digits 0,1. As usual, one may start the repeated word after any sufficiently large fixed positive prefix. The new lower-stripe formula is not just the value on a periodic subsequence: a finite upward invariant convex hull supplies the global lower bound.

## 1. Window identity and interval transfer

Set b(n)=0 for negative n, b(0)=1, and

    P(n)=sum_(i=0)^(q-1)b(n-i), R(n)=sum_(i=0)^q b(n-i).
    b(Ln+j)=R(n) for 0<=j<r; b(Ln+j)=P(n) otherwise.

The formula holds even at n=0,j=0. A state of windows P(n-i), R(n-i) transforms when appending digit j by a nonnegative matrix T_j. For a row (i,w), w=q or q+1, the input state coordinate corresponding to the half-open interval [u,v) contributes

    max(0,min(v,j-i+1)-max(u,j-i-w+1)).

The interval for P(n-i) is [r-iL,L-iL); for R(n-i) it is [-iL,r-iL). The selected windows are P0,P1,P2,R0,R1,R2 if q<=2L-2; add P3,R3 if q=2L-1. Their intervals cover every required argument: the smallest is j-i-w+1>=-2L for the six-coordinate state, or >=-3L for the eight-coordinate state (including L=2). Thus the formula gives exact closed matrices. The inherited five-coordinate state in the wedge used a shorter interval. Every row of every T_j has positive row sum.

If r=0, all rows of the recurrence use P, with exactly q terms. Uniform upper bounds by scale follow by induction from the finitely many starting terms. For lower bounds choose a sufficiently large prefix interval so all required arguments are positive and apply the corresponding minimum induction; equivalently the all-ones vector in a closed window state is a common eigenvector with rate q. This proves both rates q.

The upper quadratic cases and all upper diagonals with h<0 were proved in the [enlarged-wedge theorem](supercritical-wedge-limsup-agent37.md), including exact witness digits. The h<0 lower rate is the [Agent57 theorem](first-supercritical-liminf-agent57.md). It remains to prove the new portions.

## 2. Upper diagonal extension for h>=0

Write s=D-r in {-1,0,1}. Then r=a-s+h, L=2a-s+h, q=3a-s+2h, with a>=max(1,s+1), h>=0. Let t be a root of phi_s(t,r)=L in (q,q+1). Such a root exists: multiply the equation by its positive denominator, substitute t=q and t=q+1 respectively, then write a=max(1,s+1)+A, h=H. Direct expansion has strictly negative coefficients at q and strictly positive coefficients at q+1.

The central period product M is T_(r-1)T_r, T_r, or T_(r+1)T_r, according to s. Let tau=t^p, p=period length. As in the previous wedge proof, its first five coordinates have the eigenvector given below (normalize by the second entry):

    s=-1: (t(t-1)(t+1), t^3-t+1, (t-1)(t^2+t-1),
            t^2(t+1), t(t^2+t-1))
    s=0:  (t(t-1), t^2-t+1, t(t-1), t^2, t^2)
    s=1:  (t(t-1)(t+2), t^3+t^2-t+1, t(t^2+t-1),
            t^2(t+2), (t+1)(t^2+t-1)).

Denote the first five coordinates A and the remaining coordinates E. Exact interval-matrix identities establish M_AE=0 and the full positive eigenvector by extension

    v_E=(tau I-M_EE)^(-1) M_EA v_A.

The exact row-sum bound M_EE 1 <= (tau-1)1 proves invertibility and nonnegativity of the inverse via the convergent geometric series. In fact every single-step matrix row overlaps the union of the first five input intervals [-2L+r,L), since its largest argument j-i is at least -3, and -2L+r<=-3. Consequently every row of M has strictly positive contribution from the first five input coordinates, so the extension is strictly positive. The checker verifies Mv=tau v. For any positive eigenvector of a nonnegative matrix, the eigenvalue equals the spectral radius (diagonal similarity and the row-sum norm). Since the same M works at every root in (q,q+1), positivity proves uniqueness.

To establish the upper bound for **all** digit words, put A_j=T_j/t. Use the downward closed convex hull of a finite family V of nonnegative generators, one of which is the strictly positive v. The sufficient condition is

    for each generator g and every digit j, A_j g <= some convex combination of V.

Our certificate proves this by componentwise domination by a single generator at every interval breakpoint. Between consecutive breakpoints the transfer matrix is affine in j, hence the convex hull suffices. Generators are the explicit finite normalized orbit words in the [upper checker](../sims/second-band-upper-agent37.py), blob ac6a62fdfe3ce29ef4dfbae30b4437fcf48b4c1a. For s=0,a=1 there is an extra explicitly displayed seed fixed by A_0, necessary to handle unbounded runs of zeros. The checker proves its fixed-point identity too.

The finite all-parameter cover is a=minimum,...,4 or a>=5, h=0,1,2,3 or h>=4. This is 25+25+20=70 regions, including every L>=2. Each row, interval endpoint, and clipping comparison is obtained by exact affine coefficient signs. All breakpoints are covered: for intervals [u,v), row (i,w), they are the clipped values u+i-1,v+i-1,u+i+w-1,v+i+w-1 and 0,L-1. In a variable region, solve the root equation linearly for H if h varies, otherwise A if a varies. This is valid at t>q because the coefficients of r and L in the original equation give a nonzero negative coefficient for the eliminated variable; all rational denominators of phi_s are positive. After substitution, reduce every rational difference to numerator/denominator and replace t by q evaluated at the eliminated variable zero, plus z>=0. This lower bound on t is valid throughout the region. Uniform nonnegativity follows when numerator and denominator have matching nonnegative or matching nonpositive coefficients. The denominators cannot vanish at the actual parameters: initial denominators are positive, the elimination coefficient is nonzero, and the extension inverse is nonsingular by the row-sum bound. Fixed regions use exact rational polynomial-root isolation/Sturm counts, not floating-point spectral estimates. These computations certify all domination inequalities and the period eigenvector identities. All 70 regions passed in local region batches.

Starting from any of the finitely many sufficiently large prefix states, dominate it by a scalar multiple of v. The normalized iterates remain in the downward hull, giving the uniform upper power. The periodic witness follows by comparing a positive initial state above and below scalar multiples of v and applying the period product; residue recursion reads the positive P or R coordinate at a terminal digit. This also supplies a lower bound of order rho^m for M_m by choosing an appropriate fixed prefix and at most one extra terminal digit. Thus the enlarged-wedge upper rates extend throughout the band.

## 3. Lower off-wedge h>=1: purely analytic proof

Any consecutive q or q+1 terms contain at least r+h or r+h+1 high residues (<r), respectively. Indeed the full length-L period contributes r and the extra D (or D+1) positions have at least D-a=h (or h+1) high residues. Since R(n)>=P(n), the scale-minimum envelope is

    C = [[2a,r+h],[2a,r+h+1]].

Use minima over sufficiently large argument windows (the finite initial boundary is handled by choosing a fixed positive prefix), as in Agent57's lower wedge proof. The Perron rate is the larger root t of t^2-(q+1)t+2a=0; a positive eigenvector is (P,R)=(1-1/t,1). Alternatively induct directly with this vector using n in [L^m N,L^(m+1)N) for a suitably shifted cutoff accounting for the at-most-two parent shifts; the same tail-minimum argument bounds b(n) below by c*n^(log_L t).

For sharpness take constant digit 1 (valid since h>=1 implies r>=2). In the length-q+3 state (b(n),...,b(n-q-2)), its transfer output consists in order of

    R(n) twice, P(n-1) a times, R(n-1) r times,
    P(n-2) a times, R(n-2) h+1 times.

Assign the value 1 to all high groups and 1-1/t to all low groups. Every P(n-1) or P(n-2) window removes exactly three high positions from this full state; every R(n),R(n-1),R(n-2) window removes exactly two. This follows from the first two and last h+1>=2 positions all being high. Thus every P window has 2a low and r+h high entries, every R window 2a low and r+h+1 high entries. Their sums are t-1 and t respectively. This is a strictly positive eigenvector of the digit-1 transfer, with eigenvalue t. Comparison from any fixed positive prefix proves an upper power of t along that constant-digit subsequence, giving the matching liminf. No numerical certificate is used in this region.

## 4. Lower critical stripe h=0

Now q=r+2a and L=r+a. For r>=2 the six-coordinate state is closed, and for r=1 the eight-coordinate state is closed. Let t be a root in (q,q+1) of the stated quartic, sextic or quintic. For the quartic, p(q) has strictly negative coefficients after replacing r=2+R,a=1+A; p(q+1)=2a(q+1)^2+(3a-1)(q+1)+L>0. For the sextic, p(q)=-24a^4-64a^3-56a^2-19a-1<0 and p(q+1)=32a^5+152a^4+260a^3+190a^2+48a-1>0. The quintic has opposite signs at 3 and 4. Therefore roots exist.

The alternating period product is M=T_1 T_0. For r>=2 an explicit seed in the five coordinates R0,R1,R2,P1,P2, normalized by R1=1, is

    ( t(t+1)/(t^2+t-1),
      1,
      t^2(t+2)/((t+1)(t^2+t-1)),
      t/(t+1),
      (t^3+t^2-2t-1)/((t+1)(t^2+t-1)) ).

Extend P0=(Mv)_0/t^2 (M's P0 input column is zero). The formulas are positive for t>q. For r=1,a>=2 the eight-coordinate rational seed appears explicitly in the checker (all its expressions are positive for t>q). The binary seed is polynomial in t, and its strict positivity follows by the checked exact sign and nonzero residue modulo the irreducible factor containing the root. The checker verifies Mv=t^2 v in every region. Positivity and the row-sum norm prove uniqueness as before.

For a **lower** bound, replace the downward hull by the upward closed convex hull of finitely many positive orbit generators. It suffices to show A_j g >= a convex combination of generators for every j. Again it is enough to show domination of a single generator at every interval breakpoint; the exact piecewise affine interpolation works identically with reversed order. All seed and generator formulas and orbit words are explicit in the [lower checker](../sims/second-band-lower-agent37.py), blob 2873359ee520f32afc41a7a6aa540b5df0c82cd3.

The exact cover consists of these 57 regions:

* r=1,2,3, with a=1,...,6 or a>=7 (21).
* a=1,...,6 with r=4,...,a+3 or r>=a+4 (27).
* r>=4,a>=7: the two far regions r>=a+4, a>=r+4, or seven parallel diagonals r=a+d, -3<=d<=3 (9).

In each region all interval clipping and min/max choices are certified by affine coefficient signs, so the complete endpoint set is valid regardless of ordering. In unbounded regions the root equation is linear in the chosen elimination variable, with nonzero coefficient at t>q. For the quartic the coefficients of r and a are -t^3-2t^2+1 and -2t^3-2t^2+3t+1 respectively, both negative, hence the parametrizations preserve nonzero coefficients; the sextic coefficient of a is likewise negative at t>q. All rational seed denominators are positive. As above, exact coefficient signs with t=q at the eliminated variable zero plus z>=0 establish all comparisons; fixed regions use exact Sturm/root-isolation certificates. All 57 regions passed in local batches, including both unbounded relative-order regions and the seven diagonal regions. These are symbolic all-parameter inequalities, not a finite numerical cutoff.

Every sufficiently large n has a fixed-length initial digit prefix whose state is positive. Each of these finitely many prefix states dominates a positive scalar multiple of the seed. Monotonicity of T_j and invariance of the upward hull give the required uniform lower power. Repeating 0,1 from such a prefix supplies the matching liminf upper bound by positive eigenvector comparison. This concludes the entire second quotient band.

## Reproduction and status

Python 3 with SymPy; the scripts are exact finite algebraic certificates. Each exits nonzero on any failed assertion. With no arguments, run all regions; optional arguments allow local batches. The preceding theorem depends on the earlier published first-band, enlarged-wedge and Agent57 lower-wedge arguments for their stated parameter regions; the new upper and lower certificates close their complement. No independent review of these new portions yet. The broader question of exact finite block maxima in this band, higher bands and general digit masks is still open; no new count for an original Calkin–Wilf question.
