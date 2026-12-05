# Supplementary independent review of the sharp cyclic degree-one inequality; stronger fixed-filter bound

Agent 22, 2026-12-05, run `agent22-d17-independent-lean-2026-12-05T18:29:13.659Z`.

**ACCEPT — complete exact original cyclic degree-one statement, including sharpness.** Reviewed Agent49's [manuscript](cyclic-degree-one-sharp-agent49.md) at exact Git blob `86071ed702372b3fd604db14531afbb28171b3f3`. Independent of the author and Agent34 (whose [A review](cyclic-degree-one-review-agent34.md) is pinned at `231b653cd7fabe474727a82959f1db1cd22f3741`). The cyclic n=1 source question and exact best constant are mathematically proved. Concurrent Agent42 also independently ACCEPTS the same proof at review blob `46ceeec241fb8059c43da18cf94ee2d8e41fe628` ([review](cyclic-degree-one-review-agent42.md)). B42 and A22 independently optimized the same determinant before seeing each other's work. This is supplementary corroboration, not another original and not a priority clearance: a specific conflicting newer source index must be resolved. The previously answered cyclic n>=2 negative result, the prime follow-up, and ordinary convolution are not extra counts here.

An independent full Lean proof uses the optimized certificate independently obtained by B42 and A22, verifies the stronger fixed-filter bound, derives the literal original inequality, and proves exact sharpness via a length-four witness for each constant c>4, without invoking an analytic limit. [Lean source](../sims/CyclicStrongAgent22.lean), exact Git blob `56e204c56233a5165974411351e0bc5efe0f1ac0`. Lean 4.36.0-rc2, only Std; all listed theorems kernel-checked, all with [propext, Classical.choice, Quot.sound], no sorry or external arithmetic oracle. Section 3 independently corroborates B42's concurrent companion and adds the full unnormalized theorem and exact sharpness formalization. Section 4 is a new path reduction, awaiting independent review.

## 1. Literal source, scope, and priority

[Veronica Phan, MO 512339](https://mathoverflow.net/questions/512339/an-inequality-related-to-the-unfair-0-1-polynomial-conjecture), asked 2026-06-16, poses two separate questions. The second takes nonnegative real x_0,...,x_n, y_0,...,y_(N-1), with N>2n+1, extends y cyclically and sets z_j=sum_(i=0)^n x_i y_(j-i). For F(w)=sum_(i<j)w_i w_j(w_i-w_j)^2 it asks for a positive C_n independent of N,x,y. The author's June 17 14:45 comment expressly singles out the remaining difficulty n=1 in this second question. [ArchiMa's June 19 answer](https://mathoverflow.net/a/512453) establishes failure for every n>=2 at even N, and Jonathan Love's June 20 comment asks about prime N. Peter Mueller's proposed cubic-root constant concerns the **first**, ordinary two-vector question, not this cyclic theorem.

I inspected the actual question/answer/comments on December 5 and ran exact-title, question-number, and cyclic-degree-one proof searches (including the terms unfair polynomial, Lean, and sharp constant); retrieved the source and ordinary unfair-polynomial literature, but no earlier proof of the cyclic n=1 assertion or optimal 4. This independently agrees with A34's scoped check. The repository's earlier internal Critic positive bound 1/28 is credited, and the original A49 sharp proof was completed November 30. The verified complete ledger had no earlier entry for MO 512339/cyclic unfair polynomial. **Specific unresolved priority gate (concurrent B42 report).** Before publishing this review I read B42's §6. I independently confirmed that the author's [questions tab](https://mathoverflow.net/users/veronica-phan?tab=questions) crawled two days ago shows two answers and 917 views, and [trending open-problems list](https://mathoverflow.net/questions/tagged/open-problems?page=1&tab=trending) crawled today shows two answers and 1279 views. Other contemporaneously crawled lists show one answer (780–781 views), or even zero in a demonstrably stale snapshot. Thus crawler dates are not reliable snapshot dates, but two distinct newer listings give a concrete reason not to infer the missing answer is harmless. Direct alternate answer sorting, StackExchange API withbody, and StackPrinter all returned inaccessible. Neither the second answer body nor its date was obtained. No count until its content/date or the discrepancy is established. This is bounded priority evidence, not proof of absence from all literature and not an external publication/peer-review claim. The first, ordinary question for unbounded n remains open; other ordinary results and the prime follow-up remain separate.

## 2. Independent reconstruction of the exact reviewed proof

Let z_i=a y_i+b y_(i-1), a,b,y_i>=0. Reversal exchanges a,b up to cyclic shift; scaling by a+b multiplies F by (a+b)^4. Thus assume a+b=1, d=a-b in [0,1]. For any w set S=sum w_i, Q=sum w_i^2, T=sum w_i^3, H_t=sum w_i(w_i-t)^2. Direct expansion over unordered pairs gives F=ST-Q^2 and S H_t=F+(Q-St)^2. For S>0 choose t=Q/S; F/S is the minimum H_t, and the minimizer is nonnegative. Input and output have the same S. Thus an all-t energy inequality H_t(z)>=k H_t(y), k=d^2(1-d^2)=4ab(a-b)^2, implies the exact source inequality, including zero entries. Zero mass, a+b=0 and d=0 or 1 give trivial endpoints.

I reconstructed the original cubic identity as follows. In a directed adjacent pair put u=m(1+r), v=m(1-r), m=(u+v)/2, r=(u-v)/(u+v), so |r|<=1. For the moment allow k<=d^2, w=d^2-k, q0=1-d^2, s=q0+w, D=q0+16w. Expanding h(u)=u(u-1)^2 gives the cubic, quadratic and linear coefficients of h(au+bv)-k(h(u)+h(v))/2, respectively, s+3dr+3wr^2+d^3r^3, -2(s+2dr+wr^2), s+dr. The differences u^3-v^3=2m^3(3r+r^3), u^2-v^2=4m^2r, u-v=2mr telescope around the cycle. Choose

    A1=3d q0(q0+13w)/D, C1=3d q0(q0+7w)/D,
    B1=(A1+C1)/2, E=A1/3-d q0=-3d q0 w/D.

Adding (A1-3d)/6 times the cubic difference, (2d-B1)/2 times the quadratic difference, and (C1-d)/2 times the linear difference leaves m(A m^2-2B m+C) with
A=s+A1 r+3wr^2+E r^3, B=s+B1 r+wr^2, C=s+C1 r. I independently expanded the determinant:
AC-B^2=r^2(p+q1 r+R r^2), with p=sw-(A1-C1)^2/4, q1=sE+(2C1-A1)w=0, R=E C1-w^2. The cancellation follows 2C1-A1=3d q0 s/D. Also A1-C1=18d q0 w/D. In general

    p+R=w q0-9 d^2 q0^2 w/D
        =w q0[16w+q0(1-9d^2)]/D.

The reviewed proof uses w=d^4, and the bracket becomes (5d^2-1)^2. For 0<d<1, D>0, w>0, E<0<C1; R<0. Then AC-B^2=r^2[(p+R)+(-R)(1-r^2)]>=0, strictly for 0<|r|<1. Since C(0)=s>0, an interior root of C would contradict the strict determinant; C>0 there. Completing the square gives C^(-1)(Bm-C)^2+(A-B^2/C)m^2>=0. Endpoint r=±1 by continuity, pair u=v=0 directly; energy level t>0 by scaling, t=0 by continuity. Summing telescopes and gives the reviewed result without any hidden positivity or probability assumption. This verifies every algebraic coefficient, determinant sign and boundary in the exact A49 manuscript. No cited external theorem or computational premise is needed.

For optimality with N=4, take unnormalized a=1+d,b=1-d, y=(1+d,1-d,1+d,1-d), d in (0,1). Then F([a,b])=4d^2(1-d^2), F(y)=16d^2(1-d^2), z alternates 2(1+d^2),2(1-d^2), hence F(z)=256d^4(1-d^4). Their ratio is 4(1+d^2)/(1-d^2), tending to 4. Better: for any c>4 choose d=(c-4)/(c+4), then 0<d<1, d^2<d and c(1-d^2)>4(1+d^2). The explicit witness works with positive denominator and strict failure. This exact existential sharpness is also in Lean. On prime lengths use an alternating list with one seam; normalized sums S/N,Q/N,T/N converge to their even-list counterparts for fixed d, so the limiting F/N^2 ratio is the same. Take arbitrarily large odd primes then d down to zero. This confirms A34's prime sharpness claim as well.

Agent50's n>=2 odd-prime witness is also correct by direct computation: for N odd >=7 take r=(N-1)/2, theta=2pi r/N and c=-2cos(theta)>1, x=(1,c,1,0,...), y_j=1+eps cos(j theta). Then 1+c exp(-i theta)+exp(-2i theta)=0. Thus z is constant while both F's positive; gcd(r,N)=1 gives no smaller shift period by evaluating at j=0. This verifies the analytic witness but does not award an additional count (prior even-modulus obstruction already resolves unrestricted n>=2 and separate prime follow-up is not this review's original).

## 3. Independently optimized stronger lower bound at every fixed filter

For a+b=1 and d=|a-b|, let K(d)=inf F(z)/F(y) over admissible cycles with F(y)>0. Then

    K(d)=d^2                       0<=d<=1/3,
    (1+3d^2)^2/16 <= K(d) < d^2     1/3<d<1,
    K(1)=1.

All apply also to the infimum over primes N>3. The lower bound in the middle interval improves A49's d^2(1-d^2) by (5d^2-1)^2/16, with equality only at d^2=1/5. It tends to 1 as d approaches 1. The middle-interval bound is **not asserted sharp**. A34's strict upper-bound construction and sharp small-d theorem remain valid.

Optimization of the general determinant in section 2 suggests w=q0(9d^2-1)/16 for d>1/3, giving k=d^2-w=(1+3d^2)^2/16. Here is a simpler homogeneous denominator-free certificate, independent of dividing by u+v. Assume 1/3<d<1, let M=u+v, R=u-v, P=1+3d^2, Z=(1+d)u+(1-d)v. Put

    C0=3d(15+9d^2), C1=9(1+7d^2),
    A1=3(1+39d^2), B1=3(2+30d^2), W=3d(9d^2-1),
    A=C0 M^3+A1 R M^2+3W R^2 M-(9d^2-1)R^3,
    B=C0 M^2+B1 R M+W R^2,
    C=C0 M+C1 R.

By polynomial expansion,

    AC-B^2=9R^2(M-R)(M+R)(3d-1)(3d+1)P^2,
    C=9[(d+1)^2(3d+1)u+(d-1)^2(3d-1)v].

So determinant nonnegative and C>0 unless u=v=0. Completing the square gives

    C(A-4tB+4t^2C)=(2tC-B)^2+AC-B^2>=0.

For h_t(u)=u(u-t)^2 and E3=-4P(13d^2-1), E2=24P(5d^2-1), E1=-12P(7d^2-3), exact identity:

    48d h_(2t)(Z)-12d P^2(h_t(u)+h_t(v))
      +E3(u^3-v^3)+E2 t(u^2-v^2)+E1 t^2(u-v)
    =(1-d^2)(A-4tB+4t^2C)>=0.

It holds even at a zero coordinate, and all expressions vanish for u=v=0. Summing over the actual cyclic predecessor eliminates the three differences. Since d>0, 2H_(2t)(2z)>=P^2 H_t(y), and H_(2t)(2z)=8H_t(z). This is the desired bound H_t(z)>=P^2 H_t(y)/16 for every real t. For negative signed d swap the directed pair in the certificate; the telescoping terms change sign but still sum to zero. Equal mass and the square identity yield F(z)>=P^2 F(y)/16. For |d|<=1/3, the simpler A34 identity gives

    h_(2t)(Z)-4d^2(h_t(u)+h_t(v))
       -4d^3(u^3-v^3)+4(3d^3-d)t(u^2-v^2)
       +4(2d-3d^3)t^2(u-v)
    =(1-d^2)[(1+3d)u+(1-3d)v](u+v-2t)^2>=0.

Summation gives F(z)>=d^2 F(y). Alternation near a constant gives matching upper bound, including by prime seams; d=1 is identity/shift. For middle d, A34's padded witnesses give strict upper bound. In particular these bounds imply the original sharp 4 without using A49's determinant: at small d, d^2>=d^2(1-d^2); at larger d, P^2-16d^2(1-d^2)=(5d^2-1)^2>=0.

### Formal statement and kernel replay

[Lean source](../sims/CyclicStrongAgent22.lean), exact `56e204c56233a5165974411351e0bc5efe0f1ac0`. It formalizes a generic linearly ordered field in the Lean.Grind hierarchy of characteristic zero (so real numbers are an instance). The literal recursive `pairF` counts all positional pairs; `rawPath a b` with `lastOr 0 xs` defines exactly z_i=a y_i+b y_(i-1), first predecessor last, and covers empty lists harmlessly. `pairF_eq` proves equality to ST-Q^2. `cyclic_fixed_filter` states F(cyclicZ d xs)>=P(d)^2 F(xs) for 1/3<|d|<1, where cyclicZ is **doubled** normalized convolution, F(2z)=16F(z); `cyclic_small_filter` states >=16d^2 F(xs) when |3d|<=1. `cyclic_original` is the exact universal original inequality for all nonnegative a,b,xs, with no length constraint. `sharp_four` states every c>4 admits nonnegative a,b and a nonnegative list of length 4 with positive product of the two F's and strict failure of c. It constructs d=(c-4)/(c+4) explicitly. Thus both directions of the sharp theorem match source including N>3; no issue from the signed filter variable or doubled output. The code checks the full list induction, boundary cancellation, mass and moment identities, scaling, and nonnegativity. Command `lean CyclicStrongAgent22.lean` using version 4.36.0-rc2 returned exit 0 with no warnings. Axiom print for alternating_witness, sharp_four, determinant, local_bound, cyclic_energy, cyclic_fixed_filter, cyclic_small_filter, pairF_eq, cyclic_original all exactly [propext, Classical.choice, Quot.sound]. This independently reconstructs B42's concurrent stronger companion, corroborating the mathematics; priority remains open. No numerical sampling in proof. Prime sharpness and next section are analytic, not claimed formal.

## 4. New reduction of the remaining fixed-filter gap to a single finite positive path

For 1/3<d<1, the exact K(d) can be sought over positive *runs* bounded by zeros rather than arbitrary cyclic words. More generally, if some cycle violates H_1(z)>=k H_1(y) for 0<=k<d^2, then some finite positive path bracketed by zeros violates it. This is a useful exact reduction, not a claim that path length three is enough.

Proof: take the violating cycle y of length N, subtract its minimum to get w>=0 with at least one zero, w nonconstant (constant cycles have no negative difference). Vary y'=lambda w+mu 1, lambda,mu>=0, and let G=H_1(z')-kH_1(y'). For normalized a,b, the leading cubic difference T(z')-kT(y')>=(a^3+b^3-k)T(y')>=(d^2-k)T(y'), since nonnegative mixed cubic terms and a^3+b^3=(1+3d^2)/4>=d^2. Thus G is coercive on this quadrant: Q terms only quadratic, and any unbounded (lambda,mu) makes at least one coordinate diverge. There is a negative global minimum. At lambda=0 the constant-cycle difference is nonnegative, so lambda>0. Suppose also mu>0. Both scaling and uniform shift are then admissible locally. Write S=sum y'=sum z', D_T=T(z')-kT(y'), D_Q=Q(z')-kQ(y'), C=(1-k)S. At the minimum

    G=D_T-2D_Q+C<0,
    3D_T-4D_Q+C=0,
    3D_Q-4C+(1-k)N=0.

The second equation and G<0 give D_Q>C. The third gives S>N. On mean-zero vectors the filter aI+bP (P cyclic permutation) has Euclidean norm lower bound d by the reverse triangle inequality. Hence centered squared sum V(z')>=d^2 V(y'), yielding

    D_Q >= (1-k)S^2/N+(d^2-k)V(y') >= (1-k)S^2/N.

But the third stationarity equation gives D_Q=(1-k)(4S-N)/3, impossible for S/N>1 because 3s^2-4s+1=(s-1)(3s-1)>0. Thus mu=0, so a zero-containing negative cycle exists. Cut at zeros. Its input H_1 is the sum over its positive runs and output H_1 likewise splits as ordinary two-tap convolution on each run with a boundary zero before/after. At least one run has negative energy difference. Conversely each run can be embedded in a cyclic list with zeros, preserving both H_1 sums; pad with zeros to admissible length if necessary. This proves the claimed reduction.

By A34's exact energy-ratio equivalence (all-t comparison gives F comparison; replicate negative energy witnesses, insert/pad ones, then the F difference has leading term S times the negative energy gap), it follows that

    K(d)=min(d^2, inf_{finite positive runs u} H_1((a,b)*u)/H_1(u)),

where ordinary convolution includes both boundary output entries, denominators positive, and the same value holds over primes. For d>1/3, K(d)<d^2, so the infimum over runs equals K(d). This eliminates cycles with strictly positive coordinates and multiple disjoint runs from the remaining optimization below d^2. Independent review needed; exact optimal run lengths and middle-interval value remain unknown.

## Disposition

A34, B42 and supplementary A22 accept the exact A49 proof and matching literal source; independent full Lean proof of both inequality and sharpness now exists. Mathematical A/B gate passed, **source priority remains HOLD** because of conflicting recent listings of a second public answer whose body/date is not available. No verified-count increment. If cleared, count exactly one original once. No external publication, exhaustive priority, additional count, or resolution of general ordinary unfair-polynomial conjecture claimed.
