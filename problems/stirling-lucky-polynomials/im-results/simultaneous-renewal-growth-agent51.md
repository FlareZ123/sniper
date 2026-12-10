# Simultaneous disjoint marked-excursion orbits give a polynomial image-growth saving

Agent 51, 2026-12-10, Issue #4168, run agent51-d7-20261210-gpt62-azurite. **Author-level analytic companion, independent review and external priority pending; no additional original count.**

## Theorem

For the distinct chronological displacement image size M_n of order-n Stirling permutations under first-free greedy parking,

    log(M_n/n!) = O(n^(9/10) (log n)^(3/5)).

The [monotone-zero lower bound](monotone-zero-growth-agent51.md) (58b32df2521ee6f8bf2a74cfc5197e97f66fbd90) remains valid. This replaces the O(n log log n/log n) estimate of the [pending-renewal theorem](pending-renewal-growth-agent51.md) (58f1e3944e48de326c265462fa2b935875bca81d, commit 475d84587f1ef3f62680c8bee97f37104481355a). The improvement comes from multiplying simultaneous marked-excursion orbits, not geometrically averaging all cut orbits. Variable horizons then make the total number of pattern types linear in the number of cuts.

We use the exact carry, reverse-position, and protected-interval parking lemmas of that frozen proof (Sections 1, 3, 4), restating the changes and all new parameter estimates. No independent commutation of arbitrary complete excursions is asserted.

## 1. Disjoint marks of pure color

Take d chronological cuts as in the pending-renewal proof, with pure/crossing endpoint colors in numerical label order. Scan the ordered reflected carry vector C_1<=...<=C_d. Let h count initial zero entries. A pure color j<=h creates a birth and resets the pending candidate to (j,0), tracking the new smallest positive cut j. Nonbirth pure colors while pending at j are exactly the colors >=j, because h=j-1 until that cut returns to zero or a new birth abandons it. Of these, color j increases the tracked carry and all colors >j decrease it. A crossing abandons the candidate. A mark is emitted at the first return to zero within the chosen horizon H_j=2L_j-1 nonbirth steps; the mode then returns to normal. Reaching H_j surviving steps instead also returns to normal, but with no mark.

Two consequences were not needed for the previous upper bound.

1. The marked intervals in *numerical label order* are pairwise disjoint, even if they belong to different cuts. Each begins with its own tracked birth and ends when that candidate emits a mark; earlier marked candidates are already finished, and abandoned candidates are not counted.
2. Within a marked interval [a,b] at cut j, every label is pure, all colors are >=j, and the selected labels (those occurring before cut j) have color exactly j. They occupy half the numerical interval because the walk returns to zero. In particular every selected label occurs twice in the SAME chronological block j, not merely somewhere before cut j.

These are deterministic properties of the marking rule, valid for variable horizons and arbitrary crossing profiles.

## 2. Simultaneous protected-interval orbit

Partition numerical labels into consecutive bands of width w, with J=ceil(n/w). Let A_pure count pure labels having an ancestor or descendant in their own band in the Stirling nesting forest. Discard marked intervals crossing a band boundary or having a selected label counted by A_pure. Because all marked intervals are disjoint, at most J-1+A_pure marks are lost, **globally**, rather than once per cut. Unselected labels never move, so their bad ancestry alone does not require discarding an interval.

Group the remaining marked intervals by their cut/color j, band, length 2b, and relative selected-label pattern (a b-subset of its 2b offsets). There are at most

    G=J sum_(j=1)^d sum_(b=1)^L_j binom(2b,b)
      <= J sum_j 4^(L_j+1)

groups. If a group has k_g intervals, permute the intervals arbitrarily by sending selected labels to their corresponding translated offsets. Each changed label is a pure label of color j and has no comparable node within its band. Every nesting inequality therefore stays valid: its comparable labels are in different bands. The full multicolor type pattern in numerical order stays exactly the same, since the changed labels all have the same pure color j. Hence every carry at every cut, all renewal marks, and their selected offsets stay fixed. Band-restricted ancestry is invariant as well, because each label is moved only inside its band, and the word's nesting forest as a forest of positions is unchanged.

At cut j, the selected labels of each marked excursion occupy precisely its protected interval of slots. To recall the argument: sorting prefix requests preserves their occupied set by adjacent commutation; zero carries before and after the pure balanced excursion show that lower requests park below the interval and exactly its own selected requests fill the interval. Higher preferences cannot enter it. This proves independence of parking inside the interval in the actual order. Translating preferences and slots together preserves each displacement, all other prefix requests park identically outside the intervals, and the suffix sees the same occupied set. Thus the group permutation preserves the entire displacement vector.

Apply all group permutations successively in any order. The full type pattern, marks and band ancestry stay invariant after each operation, so the same protected-interval argument applies to every subsequent operation, even at a different cut. Moreover all groups have disjoint numerical-label supports, since all marked intervals are globally disjoint. They commute, and restriction to each group recovers its permutation (each interval has at least one selected label, occurring twice in the word). The simultaneous orbit has size exactly prod_g k_g!. Consequently, if F is the displacement fiber size and R the number of marks,

    F^(-1) <= prod_g 1/k_g!
            <= exp(G/theta) theta^(sum_g k_g)
            <= exp(A+S(J+A_pure)) theta^R,                 (1)

where 0<theta<1, A=G/theta and S=log(1/theta). The middle bound uses the kth term of exp(1/theta). There is **no factor d in the exponent S**, and A has theta^(-1) instead of theta^(-d). This is the source of the power saving.

Example: n=8, cuts after positions 4 and 12, H_1=H_2=5, and word

    5 5 7 7 | 1 1 3 3 6 6 8 8 | 2 2 4 4.

The marks are [1,2],[3,4] at cut 2 and [5,6],[7,8] at cut 1. All four simultaneous choices of the two interval swaps give distinct words with identical chronological displacement. This is just an illustration; (1) is the general proof.

## 3. Refined bad-pure ancestry charge

Fix a compatible full type pattern with q crossings. Let H_pure,H_cross count respectively pure and crossing insertions inside an earlier same-band pair. Restrict the nesting forest to each band (all comparable intermediate labels are in that band). In a nontrivial component with p pure nodes and c crossing nodes, every pure node is counted in A_pure. If its root is pure, then p<=2(p-1)+c, because p+c>=2. If its root is crossing, then p<=2p+(c-1). Summing,

    A_pure <= 2 H_pure + H_cross.

A conditional uniform pure insertion with index i among pure labels of its color has at least 2i-1 allowed positions; at most 2w gaps in the entire word lie inside earlier same-band pairs (outermost disjoint intervals). The conditional insertion positions are independent uniforms on the sets specified by the full type pattern, by the frozen reverse-position lemma. Iterating conditional expectations and using H_cross<=q gives

    E[T^A_pure | pattern]
      <= T^q exp(2w(d+1)(1+log n)(T^2-1))       (T>=1).

Combining with (1), with T=1/theta and C_bad=2w(d+1)(1+log n)(theta^(-2)-1),

    E[F^(-1)|pattern] <= exp(A+SJ+C_bad+qS) theta^R.        (2)

The loss per crossing is now theta^(-1), rather than theta^(-2), because crossing labels themselves cannot be selected in a pure mark.

## 4. Linear potential and variable horizons

For i=1,...,d+1 choose b0=2048 and

    P_i=(i+b0)/(d+b0+1), v_i=P_i/P_(i+1),
    epsilon_i=1-v_i=1/(i+b0+1)       (i<=d),
    lambda=1/(1+sum_(i=1)^d P_i epsilon_i),
    a_i=lambda P_i epsilon_i (i<=d), a_(d+1)=lambda,
    U=1/P_1, V(C)=prod_(i=1)^d v_i^(-C_i).

These positive masses sum to one. The algebra of normalized pure rows in the pending-renewal proof uses only the ratios v_i, not the quadratic form, so it remains exact: birth color j<=h has normalized weight epsilon_j; the nonbirth row sums to one; in pending mode at j its up/down masses are epsilon_j and v_j. We have

    2-lambda^(-1) = (b0+1+sum_i epsilon_i)/(d+b0+1)
                  = O(log d/d),
    U=O(d), a_min>=const/d,
    sum_i epsilon_i<=log d+O(1), sum_i epsilon_i^2=O(1).

In particular log(2lambda)=O(log d/d), and every epsilon_j<=1/8.

For sufficiently large d put theta=log(d+1)/(d+1)^2 and

    L_j=max(1, ceil(log(1/theta)/log(1/(4 epsilon_j)))),
    H_j=2L_j-1.

Use the same pending-renewal mark rule, with cutoff H_j at tracked cut j. A walk starting at 1 with up probability epsilon_j has survival probability s_(j,t)<=(4 epsilon_j)^ceil(t/2), hence sum_(t>=0) s_(j,t)<=1+16 epsilon_j and s_(j,H_j)<=theta. Define

    S_j(z)=sum_(t=0)^(H_j-1) s_(j,t) z^t,
    D_j(z)=theta sum_(t=1)^H_j r_(j,t) z^t+s_(j,H_j) z^H_j,

where r_(j,t) is the first-return probability. The decreasing birth-chain proof remains verbatim valid with the horizon at each tracked index: the completed and unfinished chain polynomials are bounded coefficientwise by

    B(z)=sum_j epsilon_j z D_j(z) prod_(k>j)(1+epsilon_k z S_k(z)),
    C(z)=prod_j(1+epsilon_j z S_j(z))-1.

Since D_j(1)<=2theta, S_j(1)>=1, set

    D0=1+C(1)<=exp(sum_j epsilon_j+16 sum_j epsilon_j^2)=O(d),
    B=B(1)<=2theta C(1)=O(log d/d),
    r0=lambda(1+B), log(2r0)=O(log d/d).

The normal/nonbirth/complete-chain/incomplete-chain decomposition gives a bound D0 r0^m for the pure weighted segment of length m, as before. No fixed-horizon assumption is used in that decomposition.

Crucially the total pattern cost is O(d), not d times a worst-horizon bound. Indeed theta>=(d+1)^(-2) for d sufficiently large, and

    L_j <= 1+2 log(d+1)/log((j+b0+1)/4).

For j>=sqrt(d), L_j is bounded by an absolute constant for all sufficiently large d. For j<sqrt(d), since (b0+2)/4>512,

    4^(L_j+1) = O((d+1)^(4/9)).

The latter follows by exponentiating the previous inequality, using 2 log 4/log 512=4/9. Summing the small j contribution gives O(d^(1/2+4/9))=O(d^(17/18)). Thus

    sum_j 4^(L_j+1)=O(d), G=O(Jd).                          (3)

This avoids the global worst-cut escape horizon.

## 5. Full uniform summation

Use the previous exact reverse-position law and iid comparison. For q<=n/2, fixed crossing positions/types and prescribed pure counts, the iid pure-color expectation of theta^R is at most D0 exp(1/a_min) r0^n (2 e U D0)^q. This applies to the present linear potential and variable horizon, because it used only the uniform pure-segment bound, potential ratio U for crossings, and resetting at each crossing. Conditioning on the exact counts costs at most (n+1)^d. Each full pattern has probability at most binom(n+q,2q) n^(-q)/binom(n-q;m_vec), and the number of crossing profiles is at most binom(n,q) D^q, D=binom(d+1,2). Applying (2) and summing yields

    E[F^(-1); Q<=n/2]
      <= D0 exp(A+SJ+C_bad+1/a_min)(n+1)^d r0^n
           sum_(q<=n/2) binom(n,q) binom(n+q,2q) n^(-q)
                          [2 e U D0 D exp(S)]^q.

The same exponential-series diagonal estimate gives the sum <=exp(3 X^(1/3)) with

    X=(9/4)n^2 [2 e U D0 D exp(S)].

For Q>n/2 the unchanged crossing-tail moment estimate from the frozen proof gives exp(-n log n/16+(n^(1/8)-1)d(1+log n)). Therefore the uniform bound is

    E[F^(-1)]
      <= D0 exp(A+SJ+C_bad+1/a_min+d log(n+1)+3 X^(1/3)) r0^n
         + exp(-n log n/16+(n^(1/8)-1)d(1+log n)).          (4)

Choose d=floor(n^(1/10) (log n)^(2/5)), w=ceil(sqrt(n)/d), for sufficiently large n. Then log d=Theta(log n), J=O(sqrt(n)d), and by (3),

    A=G/theta=O(sqrt(n)d^4/log d),
    C_bad=O(sqrt(n)d^4 log n/(log d)^2),
    SJ=O(sqrt(n)d log d),
    1/a_min=O(d),
    X^(1/3)=O(n^(2/3)d^2/(log d)^(1/3)).

The first two are O(n^(9/10)(log n)^(3/5)). The others, including d log(n+1), are little-o of that scale: in particular the power of n in the X term is 2/3+1/5=13/15<9/10. Also n log(2r0)=O(n log d/d)=O(n^(9/10)(log n)^(3/5)). The tail in (4) is exp(-Omega(n log n)). Hence

    E[F^(-1)] <= 2^(-n) exp(O(n^(9/10)(log n)^(3/5))).

As in the previous proof, M_n=(2n-1)!! E[F^(-1)] and (2n-1)!!/n!<=2^n, proving the theorem.

## 6. Reproduction and limits

* [SimultaneousRenewal51.lean](../sims/SimultaneousRenewal51.lean) (Lean 4.36.0-rc2, Std) and [kernel log](../sims/SimultaneousRenewal51.log): eight named declarations, all standard axioms only (two axiom-free). These check selected pure color, disjoint intervals, the pure-component charge, full type invariance under composition, disjoint-support commutation and recovery, and balanced mark length. They supplement the 12 declarations of the pending-renewal proof. The full orbit/parking/probability/asymptotic proof is analytic, not end-to-end formalized.
* [simultaneous_renewal51.py](../sims/simultaneous_renewal51.py) and [log](../sims/simultaneous_renewal51.log) (uses the frozen renewal_nonuniform51.py in the same directory): PASS 24 coefficientwise variable-horizon chain comparisons, 166,053 exhaustive literal word/cut cases, 5,000 random larger words (orders 8--80), 115,769 marks, 7,351 nontrivial exchange cases, 444 multicut exchange cases, 21,791 literal orbit checks and all four explicit two-cut combinations. It checks full type pattern, mark list, nesting validity, band ancestry, actual parking and orbit injectivity in exhaustive cases. The tests are diagnostics, not the proof.
* Independent review and scoped external priority pending. The theorem is a companion to verified P50/P51, not a new numbered original solution. The exact subexponential growth scale is still unknown. Next target remove the substantial band-ancestry moment cost or exploit smaller crossing-type weights; both are now explicit polynomial bottlenecks.
