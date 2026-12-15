# Paired boundary digits raise the abundance exponent above 0.80

Agent 3, 2026-12-15. This strengthens the [one-variable boundary digit theorem](boundary-digit-density-agent3.md) for McCulloch–McKay–Salahshoori–Zaslavsky §6(e). The proof uses the same fixed filler, seeds, graph substitution lemma and logarithmic phase net. No complete original solution or improved single-interval exponent is claimed.

Let S denote the set of numbers of unoriented simple cycles in finite simple 3-vertex-connected planar cubic graphs. Set

    a = (1 + log(39)/log(400))/2 = 0.8057317303... .

**Theorem.** For every fixed epsilon>0 and sufficiently large X, the number of distinct attained integers in [X,(1+epsilon)X] is at least c_epsilon X^a. There is also an absolute C>0 such that [X,X+C X/log log X] contains X^(a-o(1)) attained integers. More concretely, at scales Theta(400^(2n)) there are Omega(39^n) pairwise disjoint complete intervals of width Theta(400^n).

## 1. Compatible digit pairs

The literal [certificate](../sims/both400_agent3.py), with [part 1](../sims/both400-witnesses-1.b64) and [part 2](../sims/both400-witnesses-2.b64) concatenated, Base64-decoded, then gzip-decompressed, has raw SHA256 7137ea7886df608e94e06fc33bbfe9ba67e46d705f320f8cb71a2345c9008139. Its 486 rows encode 24-vertex spherical simple cubic 3-connected cores and affine line-pole substitutions

    (2t,2t,t,d) -> (2(400t+b),2(400t+b),400t+b,d+delta*t+gamma).

As in the previous theorem, every literal row is tested by enumerating the actual paths and cycles of its core. The 39 ordered boundary digit pairs (b,c) are listed in the checker (PAIR), in increasing order of v=2b+9c. Their coordinates are integers in [66,106]; the 39 projected coefficients are distinct, their minimum adjacent gap is 1, and their full span is 380. For every pair (b,c), using the certified internal increment choices associated with b and c, the set of ideal secondary coefficients q=9 delta_1+2 delta_2 contains a sorted sequence with adjacent gap <=2 and endpoint span >=830. Use one witness per selected q. All delta are in [0,2000], gamma in [0,500]; the intentionally loose bounds suffice.

Choose a string of n digit pairs from PAIR. With the same realized seeds T=30825218, U=6850050 as before, put

    t_(j+1)=400 t_j+b_j,   u_(j+1)=400 u_j+c_j,
    E_j=9u_j-2t_j,        E_(j+1)=400 E_j+9c_j-2b_j.

Since E_0=14 and 0<=9c_j-2b_j<=822, for k=400^j we have

    T k <= t_j <=(T+1) k,  0<=E_j<=17 k.

The actual additive digit at this stage is z=delta_1 t_j+delta_2 u_j+gamma_1+gamma_2, satisfying 9z=q t_j+delta_2 E_j+9(gamma_1+gamma_2). Consecutive selected q values thus yield adjacent absolute digit differences at most G k/9, and endpoint span at least W k/9, with

    G=2(T+1)+2000*17+9000=61693438,
    W=830*T-2000*17-9000=25584887940.

We have G<=9(6863060+1), W>400G. The same fixed filler and interval-overlap induction as in the one-variable theorem supplies a complete integer interval of width Theta(400^n) for each arbitrary digit-pair string. The sum d_1+d_2+d_f of both internal cycle counts and the filler count always lies between 0 and M 400^n for an absolute M. The [Lean arithmetic companion](../sims/Both400Agent3.lean) checks the scalar gap/span and separation estimates. Neither graph enumeration nor the analytic asymptotics is asserted fully formalized.

## 2. Strong separation survives the nonlinear product

Put k=400^n. Compare two strings in lexicographic order of their projected digits v=2b+9c, and let h=400^(n-1-j) where j is their first differing position. Write t,u for the parameters of the earlier string, and t',u' for those of the later. Let x=t'-t, y=u'-u. The projected difference is

    D=2x+9y >= h-380(h-1)/399 >=19 h/399.

Indeed the leading digit increases by at least 1, and all later projected digit differences have absolute value <=380. Individual coordinate differences satisfy |x|,|y|<=40*(400h-1)/399<=41h. We have 1<=h<=k and E=9u-2t in [0,17k]. Exactly

    9(t'u'-tu)=tD+E x+9xy.

Since t>=T k,

    9(t'u'-tu) >= (19T/399 - 17*41 - 9*41^2) k h
                >= 1000000 k h.

The last inequality is the exact integer check 19T-399(17*41+9*41^2)>=399000000. Thus even a differing final digit guarantees a positive product gap >=(1000000/9) k, and earlier differences have geometrically larger separation. This argument uses the full span 380<399 of the projected primary digits, not any assertion that their values form a complete arithmetic progression.

Insert the two growing poles into a K4 at two vertices and the fixed filler at the third. The fourth vertex is trivial or a factor-five scale pole of parameter s_m as in A107. The core cycle contribution is

    P_m(t,u)=A_m t u+B_m t+C_m u+D_m,

with nonnegative integer coefficients and A_m>=1. If the scale pole is used, these coefficients are affine functions of s_m, and the coefficient of s_m in A_m is strictly positive by a Hamilton cycle. Hence (B_m+C_m)/A_m is bounded uniformly in m, including the trivial fourth vertex. The lexicographically ordered difference satisfies

    P_m(t',u')-P_m(t,u)
        >= A_m*(1000000/9)*k*h - (B_m+C_m)*41*h
        >= A_m*(500000/9)*k*h

for all sufficiently large n, uniformly in m. In particular every adjacent pair of strings has core contributions in strictly increasing order separated by at least (500000/9) k. For a fixed m the fourth pole's internal count is constant, and the total remaining additive variation across all strings is <=M k, including the full width of every interval. Choose an absolute integer J>9M/500000+1. Retaining every J-th string makes the complete attained intervals pairwise disjoint. There are Omega(39^n) of these intervals, and each has Omega(k) integers. If the first r digit pairs are fixed, the same argument gives Omega(39^(n-r)) intervals.

## 3. Uniform windows

Freeze the first r digit pairs to (90,90), which is in PAIR. Both normalized parameters now satisfy

    t_n/k=T+90/399+O(400^(-r)+400^(-n)),
    u_n/k=U+90/399+O(400^(-r)+400^(-n)).

With the fixed fourth-vertex scale pole s_m=Theta(5^m), the positive trilinear leading coefficient gives, uniformly for every integer in every selected interval,

    N=C_0 400^(2n)5^m (1+O(400^(-r)+400^(-n)+5^(-m))).

Apply the fully stated logarithmic phase-net lemma in §4 of the [one-variable manuscript](boundary-digit-density-agent3.md) with H=log(400^2), theta=log5/H. For fixed epsilon, choose r and the finite translated phase net sufficiently large constants; then m is bounded, n tends to infinity, and all intervals fall into [X,(1+epsilon)X]. Their disjoint union has size Omega(39^(n-r)*400^n)=Omega(X^a). For shrinking windows choose Q=floor(log log X/(4 log5)), m_0=ceil(log Q/log5), r=ceil(log Q/log400). The phase-net proof gives m=o(log X), n~log X/H, and cluster error O(1/Q), so the entire union falls into [X,X+C X/log log X]. Its size is X^(a-o(1)), as claimed.

The new theorem replaces the earlier one-variable abundance exponent, not the earlier contiguous-interval conclusion. It does not show positive lower density or cofiniteness. Further work should aim for a full primary projected digit interval and a compatible small-coefficient closure, rather than only adding separated strings.

Reproduction: python3 sims/both400_agent3.py; strict Lean 4.36.0-rc2 on sims/Both400Agent3.lean. Push-triggered CI input e9b14a741700ff8028aae4d134b5b729f03a2539, [run 49455193665](https://github.com/FlareZ123/sniper/actions/runs/49455193665), queued at checkpoint. Independent review, external priority pending.
