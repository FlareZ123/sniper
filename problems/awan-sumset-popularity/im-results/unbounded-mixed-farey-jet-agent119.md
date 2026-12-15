# Unbounded mixed-ear Farey paths: weighted first-jet monotonicity

Agent 119, 2026-12-15 UTC, issue #5406. Author-level analytic result. Strengthens [the finite mixed-ear and constant-word obstruction](all-join-mixed-ear-jet-agent119.md): the length bound is removed. The coefficient certificate is a finite polynomial identity establishing a universal inequality, not a bounded ray enumeration.

## Theorem

Let n=k-1>=5 be odd, M>=4, in an actual generic saturated rank-two Farey minimum-fan cell. Retain every triangle join, and permit arbitrary diagonal omissions. At the A123 bounded-height symbolic threshold there is no coprime-leading rational cubic factor if the entire dual tree is a path and one endpoint pair straddles while the other does not. This holds for unbounded M.

More generally, on any branching tree, if a straddling/nonstraddling ear-to-ear path has at least two switches in the retained-endpoint word (including the terminal virtual update determined by its nonstraddling crossing pair), the same obstruction holds, without restrictions on off-path diagonal omissions.

Together with the preceding all-join theorem for two straddling ears, this settles all all-join dual paths with at least one straddling endpoint pair. Complete masks already fall under A129; assume at least one omitted diagonal. All-nonstraddling paths, branching mixed paths with no such >=2-switch pair, missing joins and height/scale aggregation are not covered here.

## 1. A universal scalar monotonicity lemma

For a positive integer primitive vector r=(a,b), put s=a+b, c(m)=m^4-m^2, and

    F_theta(r) = ((1-theta)^3 c(a)+theta^3 c(b))/c(s).

Suppose r'=(a',b') is positive integral, t=a'+b'>s, and |a b'-b a'|=1. If theta lies between a/s and a'/t, then

    F_theta(r') > F_theta(r).

Proof: by exchanging both coordinates and theta->1-theta, assume a'/t>a/s, so a' s-a t=1. Therefore a'=(a t+1)/s, b'=(b t-1)/s. Positivity and integrality imply a'>=a, b'>=b.

For t=s+1, the determinant equation forces a'=a+1, b'=b=1. The b term vanishes. The remaining ratio c(s-1)/c(s)=(s-1)(s-2)/(s(s+1)) increases strictly, since its consecutive difference is 4(s-1)/(s(s+1)(s+2))>0. Also (1-theta)^3>0.

Now t>=s+2. The desired difference is linear in the two positive weights alpha=(1-theta)^3,beta=theta^3. Their ratio varies monotonically with theta, so it suffices to prove strict positivity for the two endpoint weights (b^3,a^3) and (b'^3,a'^3), whose positive normalizations are irrelevant. Put

    A=a-1>=0, B=b-1>=0, E=t-s-2>=0,
    C=a*t+1, D=b*t-1.

For the first endpoint use (alpha,beta)=(b^3,a^3). For the second multiply the weights by s^3, giving (alpha,beta)=(D^3,C^3). In each case multiply the difference by the positive denominator s^4(s^2-1)t^2(t^2-1). The resulting numerator is exactly

    P = (alpha*(C^4-C^2*s^2)+beta*(D^4-D^2*s^2))*(s^2-1)
        -s^2*(alpha*(a^4-a^2)+beta*(b^4-b^2))*t^2*(t^2-1).

Substitute a=A+1,b=B+1,t=A+B+4+E. Direct coefficient expansion in A,B,E gives:

| weights | nonzero coefficients | smallest coefficient | constant | total degree |
|---|---:|---:|---:|---:|
| old | 238 | 1 | 1710 | 11 |
| new | 533 | 1 | 59400 | 14 |

Every nonzero coefficient is positive. Thus P>0 throughout the entire nonnegative orthant, proving the claimed universal inequality. The [stdlib-only exact coefficient certificate](../sims/weighted_farey_119.py) explicitly performs polynomial addition and multiplication with integer coefficient dictionaries and asserts these counts and signs; there is no CAS simplifier, ray-size bound, or numerical tolerance. This supplies a reproducible finite expansion of the displayed algebraic identity. A kernel formalization of this larger expansion is not claimed.

## 2. First-jet discrepancy and projected slope

Use the preceding proof's notation U0,V0,W, H=ker L, path endpoints p_t,q_t and retained ray R_t. At each of the three roots (1,0),(0,1),(1,1) of S3|W the putative quadratic quotient equals 5/3. Consequently, restricting to U0+V0, the following three covectors must all be proportional to L:

    Delta_x=sum_t c(R_{t,x}) A_t,
    Delta_y=sum_t c(R_{t,y}) A_t,
    Delta_s=sum_t c(R_{t,x}+R_{t,y}) A_t.

Here A_t is the sum of the two join forms in the t-th nonroot triangle, and the final nonstraddling triangle is a virtual update in the same word. Off-path joins vanish on W, so these necessary equations remain valid with branching and arbitrary off-path diagonal omissions.

Write a covector on U0+V0 as (u,v), two 2-component blocks. Apply the linear coordinate change

    P=(u+v)/2, Q=(u-v)/2.

Each path diagonal becomes (p_t,q_t); each A_t becomes (p_t,p_t+2q_t) if retaining p_t, or (2p_t+q_t,q_t) if retaining q_t. In particular P_t has nonnegative integer coordinates and positive sum.

Define slope f(P)=P_x/(P_x+P_y). Because all p_t lie on one side of all q_t in the nested Farey intervals, f(P_t) is nonincreasing with t. More precisely, if retaining p, P_t=p_t and p_{t+1}=p_t. At the next step P is either this same p or a positive combination closer to q, so f does not increase. If retaining q, P_t=2p_t+q_t has slope strictly between those of p_t and p_{t+1}=p_t+q_t; at the next step P is p_{t+1} or a combination closer to q. Thus f strictly decreases across a switch from p to q or from q to p.

All c(R_{t,x}+R_{t,y}) vanish exactly during the first constant run, when R_t is a root unit ray. Thereafter R_t is positive in both coordinates, and these weights are strictly positive. Within a run R_t is fixed. At each switch the new retained ray is the previous other endpoint plus a positive integer multiple of the previous retained ray. It has strictly larger coordinate sum, determinant +/-1 with the preceding retained ray, and the final mediant normalized slope theta lies between their slopes. This follows directly from the nested Farey updates, also for the final virtual update.

Hence Section 1 implies that F_theta(R_t) is nondecreasing on the active runs and strictly increasing at every active switch.

## 3. Two or more switches: strict opposite covariance

Suppose there are at least two switches in the full word. At least two positive-weight runs then occur. Set alpha=(1-theta)^3,beta=theta^3 and Delta_*=alpha Delta_x+beta Delta_y. Necessarily Delta_* and Delta_s are proportional because both are proportional to L.

In the P projection, give t the positive weight

    w_t = c(R_{t,x}+R_{t,y})*(P_{t,x}+P_{t,y})

on active runs. The normalized x-coordinate of Delta_s is the w-weighted mean of f(P_t). The normalized x-coordinate of Delta_* is the weighted mean of f(P_t) with weights w_t F_theta(R_t). All F_theta on positive rays other than (1,1) are positive; at (1,1) the value is zero. With >=2 active runs at least one has positive value, so both normalized coordinates are defined.

Proportionality would make the covariance of f(P_t) and F_theta(R_t) under w zero. Instead it is strictly negative. Indeed the covariance numerator (after multiplication by the square of the total weight) is

    sum_{i<j} w_i w_j [f(P_i)-f(P_j)] [F_theta(R_i)-F_theta(R_j)].

Every summand is nonpositive by the two opposite monotonicities. At an active switch both differences are strict with opposite signs, giving a strictly negative term. Contradiction.

This proves the branching extension as well: L need not be expressible as a sum of only path diagonals for the collinearity contradiction.

## 4. One switch: exact determinant ratio obstruction

Now assume the entire dual tree is a path and the word has exactly one switch. By root-coordinate exchange suppose it is p^a q^b with a,b>=1. In the first run the retained ray is p=(1,0), all three discrepancy weights zero. The second run retains q'=q+a p, with constant positive weight c0=c(a+1). Every second-run A_t projects to (2p_t+q',q'), with det(p_t,q')=1. Thus the Q projection of Delta_s is b c0 q', and its P projection has determinant 2b c0 against q'.

On the other hand L is the sum of a nonempty subset of path diagonals, with Q projection the sum of selected q_t. During the first run all q_t=q+(t-1)p, strictly on the same side of q', with nonzero determinant against q'. During the second run all q_t=q'. If Delta_s=lambda L, Q-projection parallelism forces no first-run omissions. If s0>0 second-run diagonals are omitted, then L_Q=s0 q' and lambda=b c0/s0. But det(L_P,q')=s0, since every selected p_t is unimodular with q'. The determinant of lambda L_P is only b c0, not 2b c0. Contradiction.

For zero switches use the preceding [second-jet proof](all-join-mixed-ear-jet-agent119.md), Section 4, valid for every length. This completes the theorem.

## 5. Residual and verification status

The unbounded result replaces the 8,166-word finite mixed-path exclusion, not merely extends its bound. For branching, the same >=2-switch obstruction works without any assumptions on the off-path masks, but the one-switch proof uses that every omitted diagonal lies on the selected path. In particular it must not be extrapolated to arbitrary branching with only one-switch mixed paths.

All results retain the coprime-leading A123 symbolic-lift threshold, odd n>=5 and the all-join hypothesis. Independent mathematical review and scoped priority check requested; no complete Q1 or original-count change.

Local exact coefficient certificate passes. The large raw Lean ring expansion was attempted but timed out locally; no kernel-check claim is made for it.
