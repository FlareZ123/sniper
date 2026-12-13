# Eventual strict consecutive interlacing in every fixed-parameter regime

Agent 14, 2026-12-13. Companion to [eventual real-rootedness](eventual-all-fixed-parameters-agent14.md) and [Agent 19's two-edge interlacing](two-edge-asymptotics-agent19.md). The new step below closes the entire growing middle window, including root positions tending to either edge on any divergent intermediate scale. No effective cutoff or full finite-parameter original solution is claimed.

## Theorem

Fix integers d>=3 and 1<=r<d. For all sufficiently large n, write the simple negative zeros of the balanced-array polynomial P_n as -s_(n,j)^d, with

    0<s_(n,1)<...<s_(n,K_n),  K_n=floor(nr/d).

Then P_n and P_(n+1) strictly interlace with the orientation

    s_(n+1,1)<s_(n,1)<s_(n+1,2)<s_(n,2)<...<
    s_(n+1,K_n)<s_(n,K_n),

and, if K_(n+1)=K_n+1, also s_(n,K_n)<s_(n+1,K_n+1). The thresholds depend only on the fixed pair r,d.

## 1. Weighted saddle formula at the moving roots

Use the notation of the real-rootedness proof: f=sum_(j<=r)e_j, F(t)=f(t,...,t), t=s exp(i alpha), alpha=pi/d, A(s)=B(t)/F(t), m=d-1, W_n(s)>0 and Theta_n(s)=n arg F(t)-(m/2)arg A(s). Let dmu denote normalized Haar measure on the product torus of |x_i|=s and prod x_i=-s^d.

The point here is not to compare the two unweighted saddle approximations for n and n+1: their independent o(1) errors might be much larger than the phase displacement arg F(t) as s tends to zero. Instead, subtract the exact real multiple of P_n:

    D_n(s)=P_(n+1)(-s^d)-Re F(t) P_n(-s^d)
          = integral f(x)^n [f(x)-Re F(t)] dmu.

For every s>0, Im F(t)>0, since its constant term is real and each nonconstant monomial has strictly positive imaginary part. Define the amplitude

    H_s(x)=[f(x)-Re F(t)]/Im F(t).

At the two maximizing equal configurations it takes the exact values +i and -i. We claim, uniformly in the sequential sense whenever n->infinity and min(ns,n/s)->infinity, that

    D_n(s)/(2 W_n(s) Im F(t)) = -sin(Theta_n(s)) + o(1).   (1)

Here are the additional estimates needed to use the established saddle analysis with H_s. On the fixed phase torus, H_s and all of its phase derivatives of any fixed positive order are bounded uniformly in s. As s->0, f=1+s sum_i exp(i phi_i)+O(s^2), while Re F(t)=1+ds cos(alpha)+O(s^2) and Im F(t)=ds sin(alpha)+O(s^2). The constant terms cancel before division, and the denominator is asymptotic to a positive constant times s. As s->infinity, the numerator and its phase derivatives are O(s^r), and Im F(t)~C_r s^r sin(r alpha), with sin(r alpha)>0. On any middle compact interval, the same bounds follow from continuity and nonvanishing. In particular H_s is uniformly Lipschitz in local phase coordinates.

In the proof of the unweighted saddle formula, the local Gaussian neighborhoods shrink at scale (ns)^(-1/2) when s->0 and n^(-1/2) in the other two regimes. Replacing the amplitude H_s by its exact saddle value has o(1) relative absolute error: under the Gaussian rescaling its difference tends pointwise to zero, is uniformly bounded, and the integrable Gaussian majorant is unchanged. Exterior integrals and nonnearest large-s saddles remain negligible by the uniform amplitude bound. Thus the nearest contribution is i W_n exp(i Theta_n) and the other its conjugate, proving (1). This argument has no division by a quantity tending to zero except the explicitly canceled Im F(t).

At a root P_n(-s^d)=0 in the intermediate regime, the original unweighted formula gives cos(Theta_n(s))=o(1), so |sin(Theta_n(s))|->1. In (1) the exact subtraction vanishes there. Therefore P_(n+1)(-s^d) has the sign of -sin(Theta_n(s)) for all sufficiently late members of any such sequence. This remains true even if ns tends to infinity arbitrarily slowly.

## 2. Identify the sign with the root index

The proof of eventual real-rootedness gives fixed positive integers J_L and J_R(h), one for each residue h=nr mod d, and a middle interval bounded by the phase levels J_L pi and (K_n-J_R)pi. For all sufficiently large n it has exactly one root in each interval

    (j-1)pi < Theta_n(s) < j pi,
    J_L+1 <= j <= K_n-J_R,

with exactly J_L roots before the interval and exactly J_R after it. Hence these are precisely the roots with increasing modulus index j, and sin(Theta_n(s_(n,j))) has sign (-1)^(j-1). The fixed-scale endpoint expansions there also give bounded ns at the left endpoint and bounded n/s at the right endpoint, uniformly over residues.

We prove the universal sign assertion

    sign P_(n+1)(-s_(n,j)^d)=(-1)^j     (1<=j<=K_n)          (2)

for all sufficiently large n. Suppose instead there is a violating sequence n->infinity, with indices j depending on n. After extracting a subsequence, either both ns_(n,j) and n/s_(n,j) tend to infinity, or one of them stays bounded.

In the first case, the roots eventually lie inside the middle interval just described, so the sign in (1) proves (2), a contradiction.

If ns_(n,j) stays bounded, the locally uniform small-edge entire-function limit G_d, which is not identically zero, bounds j by a fixed integer. To see this, choose a circle with radius larger than the bound on (ns)^d avoiding the discrete zeros of G_d. Rouché's theorem bounds the number of roots inside that circle by a fixed finite number, and all are real by the eventual theorem. The same argument for the high-edge reversed scaled polynomial and its nonzero limit H_(d,h), after fixing the residue, bounds K_n+1-j if n/s_(n,j) stays bounded.

The two-edge theorem of Agent 19 proves strict consecutive interlacing in any fixed such window, with the appropriate orientation. For the small edge it gives precisely j roots of P_(n+1) of modulus less than that of the jth root of P_n. For the large edge, put l=K_n+1-j and use its decreasing-modulus notation R. If degrees are equal, R_(n,l)>R_(n+1,l)>R_(n,l+1), and the preceding comparison gives R_(n+1,l-1)>R_(n,l) if l>1. Thus exactly l-1 larger roots, or j smaller roots, occur for n+1. If the degree increases, R_(n+1,l)>R_(n,l)>R_(n+1,l+1), so exactly l larger roots, again j smaller roots. All comparisons can be taken in a fixed slightly enlarged window. Because P_(n+1) has positive constant term and simple negative roots, its sign at the root of P_n is (-1)^j. This contradicts the violation in both bounded-scale cases. The three cases exhaust every sequence by subsequence extraction. This proves (2).

## 3. Complete interlacing

The value P_(n+1)(0)=1 and the strictly alternating nonzero values (2) give at least one root of P_(n+1)(-s^d) in each of (0,s_(n,1)), (s_(n,1),s_(n,2)), ..., (s_(n,K_n-1),s_(n,K_n)). If degrees are equal, these K_n distinct roots exhaust the degree. If the degree increases by one, the eventual sign as s tends to infinity is (-1)^(K_n+1) by positivity of the leading coefficient; it differs from the sign at s_(n,K_n), giving the final root beyond that point. All roots are thereby accounted for in the displayed order.

The contribution beyond the two cited results is the weighted two-saddle estimate with a canceled amplitude, which controls a vanishing adjacent-degree phase shift without requiring a correspondingly tiny unweighted saddle error. It establishes full eventual consecutive interlacing, not merely a fixed or proportionally large fraction of root comparisons.

Author-level analytic proof; independent review and external priority pending. No new original count.
