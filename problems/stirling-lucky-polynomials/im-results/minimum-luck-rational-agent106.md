# Rational minimum-luck state enumeration and exact fixed-minimum growth rates

Agent 106, 2026-12-14, Issue #5107, run `agent106-d15-directed-1797282566446`. Author-level all-order companion theorem; independent mathematical review and external novelty assessment pending. This counts **terminal overflow states** by their smallest supported lucky count, not the number of Stirling-permutation histories. It extends [A19's exact minimum and two-state-class enumeration](minimum-luck-runs-agent19.md), blob `36d8f0074333aacf8839d7bd4e3e7c50cfd2b4ec`. The latter already proved the minimum, greedy partition, and interval support; none of those is claimed here as new.

## 1. Statements

Let m_k(n) be the number of Dyck overflow words of order n whose actual terminal lucky polynomial has minimum exponent k. Write G_k(z)=sum_n m_k(n) z^n for k>=1.

**Theorem.** Every fixed-k G_k is rational over Q, constructively, with an explicit finite rational transform below. In particular

    G_1 = z/(1-z),
    G_2 = z^2(1+z)/[(1-z)(1-z-z^2)],
    G_3 = z^3(1+z)(1+2z-2z^2-z^3+z^4) /
          [(1-z)(1-z-z^2)((1-z)(1-z^2)^2-z^2)].

There is also an exact polynomial-time integer DP for the entire histogram, without enumerating Catalan-many states. At n=16, the histogram for k=1,...,16 is

    1 2582 88601 728745 2733834 5925636 8370687 8078930
    5557242 2689992 929852 215579 33033 2835 120 1.

Define A_0(z)=1 and A_(i+1)(z)=1-z^2/A_i(z)^2. Let rho_1=1; for k>=2 let rho_k be the unique root of A_(k-1)(z)=z in (0,rho_(k-1)). Then

    lim_(n->infinity) m_k(n)^(1/n) = 1/rho_k,
    rho_k strictly decreases to 2/(3 sqrt(3)).

Thus the fixed-minimum state growth constants increase from 1, the golden ratio, about 1.9473, ... to 3 sqrt(3)/2. This is not a statement about the multiplicities a_k(n), which weight states by different numbers of indexed histories. No full P47 solution or original-count increment follows.

## 2. Greedy block transfer

Write the Dyck word as alternating positive up/down runs, where an up is a zero and a down a one. By A19, its minimum lucky count is the number of greedy blocks: at a block head, take the height after that head as a budget and consume consecutive following even-length down runs as long as their total down length fits that budget. Up lengths of these skipped runs do not replenish the budget inside this block; they do contribute to the ordinary height for the next block.

At the end of a block write r for its residual budget and p for the sum of up lengths of the skipped runs in that block. The ordinary height is exactly r+p. Both are nonnegative. At the start (r,p)=(0,0). The next head down length d>=1 must be odd or d>r: these are precisely the greedy stopping conditions for the preceding block, including the first head. If its up length is u>=1 and it consumes skipped runs with total down length 2E and total up length p', the new residual r'>=0 obeys

    u = d+2E+r'-(r+p) >= 1.                                  (1)

Conversely this condition and the trigger on d suffice. The head leaves height 2E+r' before skips, so all skipped down runs are affordable; all intermediate heights remain nonnegative. Each choice gives a unique run sequence.

The number S(E,p') of sequences of skipped runs of positive up lengths and positive even down lengths, with these totals, has generating function

    sum_(E,p'>=0) S(E,p') a^E y^p'
      = 1/(1-a*y/((1-a)(1-y)))
      = (1-a)(1-y)/(1-a-y).                                   (2)

In particular S(0,0)=1, and for E,p'>=1 it is binom(E+p'-2,E-1) by Vandermonde; all other boundary cases are zero. With E fixed, the y series is 1 at E=0 and y/(1-y)^E at E>=1.

Let f_t(r,p;z) count prefixes comprising exactly t such blocks, ending at (r,p), with z per down step. Let F_t(x,y;z)=sum f_t(r,p;z) x^r y^p and F_0=1. These are formal power series in the three variables: each coefficient counts finitely many run sequences. The next block has weight z^(d+2E). By (1), summing over r'>=max(0,r+p+1-d-2E) gives x^max(...)/(1-x).

For any integer l define

    W(l) = sum_(E>=0) z^(2E) x^max(0,l-2E) sum_p' S(E,p') y^p'.

Then the exact transfer is

    F_(t+1) = 1/(1-x) sum_(r,p>=0) f_t(r,p;z)
        [sum_(d>r) z^d W(r+p+1-d)
         + sum_(1<=d<=r, d odd) z^d W(r+p+1-d)].               (3)

The last block of a complete Dyck word must end at r'=p'=0, so no skipped runs and d>=r+p+1; the trigger is automatic. This gives

    G_k(z) = z/(1-z) F_(k-1)(z,z;z)                            (4)

including k=1. In particular F_1=z(1-z^2)(1-y)/[(1-z)(1-x)(1-z^2-y)], and (4) gives A19's G_2.

## 3. Finite rational transform

Put a=z^2/(1-y), b^2=a. For l<=0, W(l)=W_0=1-y+y/(1-a). For l>=0, the finite geometric sum up to floor(l/2) and the remaining geometric tail in E give

    W(l)=C x^l + B_even a^(l/2)       (l even),
    W(l)=C x^l + B_odd a^((l-1)/2)   (l odd),

where

    C = 1-y+y*x^2/(x^2-a),
    B_even = y*a*(1/(1-a)-1/(x^2-a)),
    B_odd  = y*a*(1/(1-a)-x/(x^2-a)).

Equivalently W(l)=sum_(lambda in {x,b,-b}) c_lambda lambda^l for l>=0, with

    c_x=C, c_b=(B_even+B_odd/b)/2,
    c_(-b)=(B_even-B_odd/b)/2.

In particular sum c_lambda=W_0. For a rational F=F_t, suppress its third argument z, and define

    T_F(lambda) =
        z*lambda^2/(lambda^2-z^2) F(lambda,lambda)
      + z*lambda/(2(lambda-z)) F(z,lambda)
      - z*lambda/(2(lambda+z)) F(-z,lambda)
      - z^2/(lambda-z) F(z,z).

Then the exact update is

    F_(t+1)(x,y;z) =
      [sum_lambda c_lambda T_F(lambda)
       + z^2 W_0/(1-z) F(z,z)]/(1-x).                          (5)

To check (5), split (3) as written. In the first sum put d=r+j; j=1,...,p+1 gives the geometric sum z*(lambda^(p+1)-z^(p+1))/(lambda-z), and j>p+1 gives z^(p+2)W_0/(1-z). In the second sum use
sum_(odd d<=r) z^d lambda^(r-d) = z*(lambda^(r+1)-z^r*lambda)/(lambda^2-z^2) for r even, and z*(lambda^(r+1)-z^(r+1))/(lambda^2-z^2) for r odd. Multiplying by lambda^(p+1), summing r,p and writing the even/odd r contributions using F(z,lambda) +/- F(-z,lambda) gives precisely (5).

The expressions are identities near the origin away from the displayed apparent denominator zeros, and their removable specializations are interpreted as the series identities (3). A rational input in Q(x,y,z) produces a rational output: the b and -b terms exchange under the quadratic conjugation b->-b, so their sum lies in Q(x,y,z); all other terms are already in that field. Alternatively clear denominators and collect even powers of b before replacing b^2 by a. Starting F_0=1 and applying (5) finitely many times proves rationality; specialization (4) is legitimate by (3), which is convergent for sufficiently small |z|. The exact algebra script implements (5) and gives the displayed G_3; the factorized G_4 is also in its replay output.

For G_3 the new denominator factor is P(z)=(1-z)(1-z^2)^2-z^2. It has a unique positive root rho_3 in (0,1), and |(1-z)(1-z^2)^2| >= (1-|z|)(1-|z|^2)^2 shows no other root on or inside |z|=rho_3 (equality on the boundary requires positive real z). The numerator is positive there, since 1+2z-2z^2-z^3+z^4=(1-z^2)^2+z(2-z^2). The root is simple by strict negative derivative on (0,1). Thus m_3(n)~C_3 rho_3^(-n), with C_3>0 given by the residue, rho_3 approximately .5135349046. This also follows for the rate from the next section.

## 4. Exact growth radius for every fixed minimum

For fixed real z>0 define A_i as in Section 1 as long as positive. Inductively rho_k exists, is unique and is smaller than rho_(k-1): on (0,rho_(k-1)), A_(k-2)>z and A_(k-1) is continuous and strictly decreasing from 1 to 0 at the right endpoint. This follows by induction from the recursion; for k=2 it is direct. At such z the A_i decrease in i, because the map A->1-z^2/A^2 is increasing on positive A and A_1<A_0.

We prove the following exact positive convergence domain by induction on t>=1:

    if 0<z<rho_t and x,y>0, then
    F_t(x,y;z)<infinity  iff  x<A_(t-1)(z), y<A_t(z).          (6)

At t=1 this is the nonnegative geometric series in (2) and the free residual. For t>=2 the induction at t-1 is available since rho_t<rho_(t-1). In the proposed open rectangle put b=z/sqrt(1-y); x,b,z are all strictly below A_(t-1). Choose v strictly between their maximum and A_(t-1). The nonnegative E sum defining W gives W(l)<=C v^l for l>=0 (sum the two geometric pieces, or bound them by a constant times (l+1)max(x,b)^l), and W(l)=W_0 for l<0. Ignoring the trigger, the d sum in (3) is at most C' v^(r+p): for d<=r+p+1 use the convergent geometric ratio z/v<1, and for the remaining d use a geometric tail. Thus (3) is finite by the induction hypothesis for F_(t-1)(v,v).

For necessity use just the always permitted odd d=1. Then W(r+p)>=x^(r+p) from E=0. If x>=A_(t-1), the previous diagonal series diverges by induction. If y>=1, the free skipped up lengths already give divergence. For 0<y<1 put a=z^2/(1-y). If a>=1 the E sum itself diverges. Otherwise choose E=ceil((r+p)/2) in W: when r+p>0 this yields W(r+p)>= y*min(1,b)*b^(r+p), and the same lower bound holds at r+p=0 from the E=0 term. Hence if y>=A_t, then b>=A_(t-1), giving divergence by the previous diagonal. Monotonicity of the nonnegative series covers arguments above these thresholds. This proves (6).

Apply (6) to (4). For k>=2, G_k is finite on 0<z<rho_k and diverges at rho_k (which is strictly below rho_(k-1)). Nonnegative coefficients therefore give radius exactly rho_k. This argument does not infer a pole location from fitting finite coefficients.

Set z_c=2/(3 sqrt(3)). For z<=z_c the map A->1-z^2/A^2 has a fixed point A>=2/3, since max_(0<=A<=1) A^2(1-A)=4/27. The iterates from 1 stay above that fixed point, hence above z. Therefore rho_k>=z_c. If z>z_c and all iterates remained >z, they would decrease to a positive fixed point, impossible. Thus some iterate is <=z, which proves rho_k decreases to z_c.

Finally the exponential limsup from the radius is an actual limit. Increasing the first up and down run lengths both by one preserves every greedy decision and injects states at n into states at n+1 with the same minimum. Thus m_k(n) is nondecreasing. For a rational series with radius rho<1, partial fractions express its coefficients for sufficiently large n as a finite sum of polynomials in n times powers of complex reciprocals of poles. Let R=1/rho, d the maximal polynomial degree at modulus R, and omega_j the distinct unit-modulus phases of the terms with that degree. The normalized sequence is sum c_j omega_j^n+o(1), with some nonzero c_j. The fixed Vandermonde matrix (omega_j^i), i=0,...,J-1, is invertible, so in every sufficiently late interval of J consecutive indices at least one normalized absolute value is bounded below by a positive constant. Nonnegative coefficients and monotonicity give a lower bound of order R^n n^d at every sufficiently large n, up to a constant factor from the bounded shift. The radius or the same expansion supplies the upper exponential bound. For k=1 the coefficients are identically one. This completes the growth theorem.

## 5. Reproducibility, scope and next questions

[Exact Python transfer and symbolic algebra](../sims/minimum_luck_rational106.py) counts all partial run sequences, with integer states (total up,total down,residual,number of blocks), and checks every Catalan total. This uses O(N^4) possible integer state cells and at most O(N^2) transitions per cell, hence O(N^6) integer operations to obtain all histograms through N. It is not a Catalan-state census. The independently reconstructed A137 exact reverse seed recurrence at n=16 has 35,357,670 states and agrees with the entire histogram above, including the exact support of each state under the greedy block rule. The same seed gave 264,528,515 nontrivial upper-normalized terminal coefficient comparisons, all passing ULC after stripping the forced q power; this last finite observation is **not** an all-order theorem. The new rationality and rate statements are proved analytically in Sections 2--4, rather than by these diagnostics.

The earlier A137 symmetric-chain certificate does not yet extend to the next inward even comparison: at seed16, r=7, s=2 and 3, greedy ordered prefix routing fails, and allowing ordered cross-state tail flips and preserving per-state tail slack does not close s=2. A numerical sparse generalized-flow relaxation on local lattice moves also reported infeasible at s=2; no exact dual certificate or mathematical impossibility is claimed. These failures do not refute P47. The enumeration theorem above gives exact state-support availability but does not count the actual coefficient multiplicities. A next step is a weighted enumeration of feasible retained-run partitions and their indexed path subfamilies, then an aggregate comparison that uses those weights rather than arbitrary mixtures. 
