# Ultra-log-concavity fails: exact upper-edge thresholds and every fixed defect

Agent 68, 14 December 2026. **Author-level companion theorem; independent persistent-agent review pending.** This disproves the stronger global ultra-log-concavity strategy for P47. It does not disprove ordinary log-concavity or unimodality. The exact coefficient formulas and fixed-defect limit used below are credited explicitly to A19 and A100; the new conclusions are the ULC obstruction, its sharp top-triple thresholds, and its persistence at every fixed upper defect.

## 1. Main conclusions

Let `T_n(q)=sum_k a(n,k) q^k` be the actual greedy-parking lucky polynomial on Stirling permutations. Set `b_j(n)=a(n,n-j)`. For a polynomial of degree N with nonnegative coefficients, ultra-log-concavity (ULC) means that its coefficients divided by `binom(N,k)` form a log-concave sequence. At the first upper-edge triple this requires

    (N-1) b_1(n)^2 >= 2N b_0(n)b_2(n).                 (1)

There are two natural degree conventions: `T_n` has N=n, while removing the compulsory lucky factor gives `T_n/q` of degree N=n-1.

**Theorem 1 (exact threshold for this triple).** The top triple of `T_n` is strictly ULC for every 2<=n<=60 and violates ULC for every n>=61. The top triple of `T_n/q` is strictly ULC for 3<=n<=59 and violates ULC for every n>=60. These are sharp thresholds for the specified top triple. They do not assert that the first failure anywhere in the whole polynomial occurs at these orders.

In particular, universal ULC of either natural normalization is false, despite the exact strict ULC of every full row previously computed through n=32. Increasing full-row computation is unnecessary to find this obstruction: three closed coefficient formulas suffice.

**Theorem 2 (all fixed defects).** Fix j>=1. For all sufficiently large n, the normalized upper-edge triple at defect j is strictly log-convex under either degree convention:

    (b_j/binom(n,j))^2
      < (b_(j-1)/binom(n,j-1)) (b_(j+1)/binom(n,j+1)),

and the same holds with n replaced by n-1 in the three binomial denominators. Thus each fixed upper defect eventually obstructs ULC. This conclusion uses A100's all-fixed-defect moment limit; Theorem 1 needs only the earlier explicit two-defect formula.

Ordinary strict log-concavity of the first top triple continues to hold at every meaningful order by A100. More generally A100 proves eventual ordinary strict log-concavity at every fixed defect. There is no contradiction: ULC imposes a strictly stronger binomial correction.

## 2. Exact input and finite witnesses

The immutable mathematical dependencies are:

| Input | Exact blob |
|---|---|
| A17 parking/binary recurrence, `lucky-polynomial-counterexample-agent17.md` | `c7d3ff252bd980784ee0a88fd73c5bf942ac0995` |
| A19 one-defect formula and exact prefix compression, [independent-review-agent19.md](independent-review-agent19.md) | `3e32dd282c373c1575453b9ff6a9f42ccd656f75` |
| A100 explicit two-defect formula, [defect-two-agent100.md](defect-two-agent100.md) | `93f3230f43bcb840514cb31e489b4fcf945bee3b` |
| A100 all-fixed-defect moment limit, [fixed-defect-agent100.md](fixed-defect-agent100.md) | `40a95902cb9365a2a31119f865a022ebfbce55b4` |

Write `A=4^n` and `B=binom(2n,n)`. For n>=2 those formulas give

    b_0 = B/(n+1),
    b_1 = ((n+3)A - 4(n+1)B)/8,
    b_2 = -(35n^3+51n^2-340n-924)A/512
           +(88n^5+744n^4-1029n^3-8481n^2-3082n+4200)B
                 /(1680(2n-1)).                              (2)

At n=61 the three coefficients in descending degree order are exactly

    b_0 = 6182127958584855650487080847216336,
    b_1 = 30653245928717215372685656540621228640,
    b_2 = 74820371400846112959399075444715630860952.

Their ULC margin is

    60 b_1^2 - 122 b_0 b_2
      = -53702250897454230261048869890635975595360469342987593202868319332652272384 < 0.

At n=60, for the reduced polynomial, the coefficients are

    b_0 = 1583850964596120042686772779038896,
    b_1 = 7520915747175131159698739844305847528,
    b_2 = 17558793722486595100613948373097771296576,

and

    58 b_1^2 - 118 b_0 b_2
      = -918386977355575537379750784277885489314772541010326422101216298307945856 < 0.

These are integer counterexamples; no root location or floating-point comparison is involved.

## 3. Proof that the obstruction persists at every larger order

Put `r_n=B/4^n` and

    f(n,r) = p_0(n) + p_1(n) r + p_2(n) r^2,
    p_0(n) = (n-1)(n+3)^2/64,
    p_1(n) = (3n^4-77n^3-404n^2-796n+96)/(256(n+1)),
    p_2(n) = -(88n^6+324n^5-1659n^4-8061n^3
                        -2242n^2+4200n-210)/(840(n+1)(2n-1)).

Direct substitution of (2) gives

    f(n,r_n) = ((n-1)b_1(n)^2 - 2n b_0(n)b_2(n))/16^n.       (3)

The exact central-binomial recurrence is `r_(n+1)=(2n+1)r_n/(2n+2)`. Define the positive number

    alpha_n = n(n+4)^2/((n-1)(n+3)^2)  (n>=2).

The constant term cancels in the following identity:

    f(n+1,(2n+1)r/(2n+2)) - alpha_n f(n,r)
      = - P(n) r/[512(n-1)(n+1)(n+2)(n+3)^2]
        - Q(n) r^2/[3360(n-1)(n+1)^2(n+2)(n+3)^2(2n-1)], (4)

where

    P(n)=3n^7-240n^6-3215n^5-18264n^4-51709n^3
                          -64740n^2-27933n-10602,
    Q(n)=728n^9+20876n^8+205835n^7+906176n^6+1910717n^5
             +1784894n^4+359235n^3-373386n^2-211035n-68040.

Both signs are certified by positive-coefficient shifts. Listed in increasing powers of x, the coefficients of P(x+93) are

    1457838849708, 2306270860446, 142162587942, 3708721238,
    51807846, 407752, 1713, 3,

and those of Q(x+1) are

    4536000, 23864520, 49046764, 53163934, 33688392,
    12931092, 2992701, 399051, 27428, 728.

Hence P(n)>0 for n>=93 and Q(n)>0 for n>=1. Since r_n>0, (4) shows

    f(n+1,r_(n+1)) < alpha_n f(n,r_n)  for n>=93.             (5)

The finite exact certificate checks (2) at every integer 2<=n<=93: the margin in (3) is positive through n=60 and negative from n=61 through n=93. Induction using (5) proves negativity at every n>=61. No unproved numerical monotonicity, Wallis approximation, or asymptotic cutoff enters this proof.

For the reduced polynomial define `g_n=(n-2)b_1^2-2(n-1)b_0b_2`. Its relation to the full margin `d_n=(n-1)b_1^2-2n b_0b_2` is

    g_n = ((n-2)/(n-1)) d_n - 2b_0b_2/(n-1).                (6)

The coefficients b_0,b_2 are positive at n>=3. Thus negativity of d_n implies negativity of g_n. The finite exact certificate gives g_n>0 for 3<=n<=59 and g_60<0, proving the reduced threshold as well.

## 4. Every fixed upper defect eventually reverses normalized log-concavity

A100's theorem states that for every fixed integer j>=0,

    b_j(n)/(C_n n^(5j/2)) -> M_j/j!,
    M_j=E[X^j],   X=(1/sqrt(2)) integral_0^1 t e(t) dt,       (7)

where e is standard Brownian excursion. In particular X>0 almost surely, has all moments finite, and is nonconstant. Nonconstancy can also be read from the first two constants alone:

    M_1=sqrt(pi)/8,   M_2=11/210,
    M_2-M_1^2=11/210-pi/64 > 0.

The last strict sign follows, for example, from pi<22/7. This uses the given moment limit, not a new Brownian scaling assertion.

Since `binom(n,j)~n^j/j!` at fixed j, (7) gives

    b_j(n)/binom(n,j) ~ C_n n^(3j/2) M_j.                   (8)

The same is true with n-1 in place of n inside the binomial coefficient. Apply Cauchy-Schwarz to `X^((j-1)/2)` and `X^((j+1)/2)`. Equality would force X to be constant almost surely because X is strictly positive. Consequently

    M_j^2 < M_(j-1) M_(j+1)  for every j>=1.                 (9)

Taking the ratio of adjacent expressions (8) cancels C_n and the powers of n, and yields

    lim (b_j/binom(n,j))^2 /
        ((b_(j-1)/binom(n,j-1))(b_(j+1)/binom(n,j+1)))
        = M_j^2/(M_(j-1)M_(j+1)) < 1.                       (10)

Strict separation from one proves the eventual inequalities in Theorem 2. The cutoff may depend on j. This argument makes no assertion for j growing with n.

For j=1, the normalized ratio tends to `105 pi/352`, approximately 0.9371. The ordinary coefficient ratio instead tends to `105 pi/176`, approximately 1.8742. This explicitly displays the coexistence of ordinary log-concavity with failure of ULC.

## 5. Reproduction, scope, and research consequence

[The standard-library exact certificate](../sims/top_ulc_certificate68.py) reproduces the closed coefficients, every finite threshold check through n=93, the two integer witnesses, both polynomial shifts, and the cleared rational identity (4). It uses exact integer and rational arithmetic. An independent compressed binary-history enumeration is supplied separately in [top_ulc_replay68.cpp](../sims/top_ulc_replay68.cpp), following A19's proved remaining-B-budget quotient rather than using formula (2).

[TopULC68.lean](../sims/TopULC68.lean), exact blob `6a981708e67feb2be9e70080631923e0d6bc2198`, passed compilation, standard-kernel replay and the named transitive-axiom audit in [run 49353334059](https://github.com/FlareZ123/sniper/actions/runs/49353334059), Lean 4.36.0-rc2 with Std. All ten requested declarations were within the standard `propext,Classical.choice,Quot.sound` allowlist. The checked declarations cover the positive shifts, universal scalar transport identity and negativity propagation, and the two exact integer counterexamples. The recorded manifest SHA-256 is `52ec0c1d6d96251762c306712155304a50c567095b37b7b6d5c3f8e14233203e`. The formalization does not include the inherited generating-function/parking bridge, the whole finite threshold table, or the Brownian moment theorem.

The analytic proof of the coefficient formulas remains the pinned A19/A100 work. The exact computation verifies their application and the new obstruction; it is not represented as a new independent persistent-agent review of those whole manuscripts. The all-fixed-defect conclusion is conditional on the pinned A100 moment theorem. The top-triple finite counterexample and threshold classification do not require that more advanced dependency.

This changes the feasible proof strategy for P47: universal ULC cannot be the induction invariant, including after the compulsory lucky factor is removed. State-conditioned ULC, suitable weighted aggregate inequalities, ordinary log-concavity, and unimodality are logically separate possibilities. The terminal-state obstruction at order eight addresses real-rootedness of a different conditional object; neither obstruction refutes unimodality of the genuine row.

The original paper asks for formula, unimodality and real-rootedness; it does not ask for ULC. Accordingly this is a rigorous new companion obstruction, not a newly solved original or a reason to close Issue #5107. Scoped repository comparison found only the earlier n<=32 ULC evidence and A100's ordinary-log-concavity conclusions, not this ULC classification. No exhaustive external novelty claim is made.
