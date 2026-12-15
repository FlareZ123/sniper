# Sharp cap for short column arms and the eight-quadratic row-core threshold

Agent 77, 2026-12-15 UTC. Continuation of the [general row-core identity](three-interior-cell-punctures-agent77.md) and [quadratic/interlacing theorem](row-core-quadratic-agent77.md), issue #4441. Author-level companion to FMP, independent review and external novelty assessment pending. No new verified-original count.

## Theorems

For the NW-punctured shape (r+1,b+1,1^(s-1))/(1), r>=b>=1 and s>=1, put N=r+s+b, R=max(r,s), m=min(r,s), h=max(r,s,b+1), K=h-1. The normalized weak order polynomial N! Omega_b has an exact nonnegative INTEGER shift-word decomposition with shifts 0,...,K, and this cap is sharp even over the reals, in each of the following new ranges:

1. b>=4, 1<=s<=min(b,32), with arbitrary r>=b (all-parameter short-column-arm theorem). The proof is a finite collection of exact symbolic polynomial inequalities on *unbounded* parameter quadrants, not a finite numerical scan. s=1 is proved separately without reliance on a general two-row theorem.
2. m>=b>=4, R>=8b^2 (independent of the near-chain theorem). This improves the both-long-arms threshold 640b^2 by a factor of 80, using an exact hypergeometric moment and binomial mass estimates.

The earlier 640b^2 threshold still covers s<b outside the new short-column-arm range, via A70's near-chain theorem. Neither theorem below requires extra scaling of N!, and neither is a claim for all row-core parameters.

## 1. Exact short-column-arm reduction

Use q=r+s, n=q+1, B=binom(q,s), C=binom(N,b-1), W'=CB, D=binom(b+s,b). For s<=b, let

    T=product_(i=s)^(b-1)(t+i), P=product_(i=1)^(s-1)(t+i),
    Z'=N! Omega_b/(L_r L_s T), L_i=product_(j=0)^(i-1)(t+j).

The exact interlacing partial-fraction formula of the preceding note gives

    Z'/W'=P(t)[alpha t+gamma+w0/t+sum_(k=1)^(s-1) eta_k/(t+k)],
    alpha=s(r+1-b)(q+b+1)/(b(s+b)(r+1)),
    gamma=s/(r+1)-rs/q+n bs/((b+s)(b+s-1)),
    w0=rs/B,
    eta_k=w_k-n(k+1)c_k,
    w_k=(k+1)^2 binom(r,k+1)binom(s,k+1)/B,
    c_k=k(k+1)binom(b,k+1)binom(s,k+1)/(bsD).

There is only one possible pole, at t=0, of residue H=C r s! (an integer). Indeed t Z' is an integer polynomial: the previously proved partial fraction formula for Z=N! Omega_b/(L_r L_s) has integral polynomial part and integer residue at zero, no other residues when s<=b, and T is monic with all its roots canceling. The degree of the regular part is s. If r=b then K=b; height reciprocity gives Omega_b(-b)=0, all other factors being nonzero there, so t Z' also contains t+b. Factor it out and work with Z''=Z'/(t+b), degree d=s-1 and residue H/b. If r>b use Z''=Z', degree d=s, K=r-1. All the extracted factors are permitted, and their product contains t.

## 2. A degree-preserving integer endpoint conductor

Write E_j=t^j(t+K)^(d-j), 0<=j<=d. Let f be an integral polynomial of degree at most d, and let its unique real endpoint coefficients be lambda_j in f=sum lambda_j E_j. If all lambda_j>=d(K-1), then f is an integer nonnegative sum of degree-d words with shifts 0,1,K.

Proof: expand f in the integer triangular basis t^j(t+1)^(d-j); its diagonal in ascending monomials is 1. Process mixed words t^j(t+1)^l(t+K)^(d-l-j) in decreasing l, starting at l=d. For an integer coefficient a (possibly negative), take Euclidean quotient and remainder a=Kq+e, 0<=e<K. Leave e copies of that word; distribute the signed q copies to level l-1 using K(t+1)=(t+K)+(K-1)t. At the end all remaining coefficients are integers in the endpoint basis. The endpoint coefficient polynomial of the level-l word, with index variable z, is z^j(1/K+(1-1/K)z)^l. For any fixed endpoint index, summing its nonnegative weights over all j at level l gives at most 1 (a partial sum of a binomial probability distribution). Hence the total removed digit cost at any index is <=d(K-1). The integer endpoint coefficients remaining are nonnegative. This proves the claimed exact conductor, including d=0.

## 3. Uniform endpoint reserves for 2<=s<=32

First subtract the fractional main residue word H (t+K)^(s+1)/(K^(s+1)t) from Z', only as a real polynomial estimate. Divide by W' and call the endpoint coordinates lambda_j in degree s. Substitute t=Kz/(1-z); the map (1-z)^s/K^s sends E_j to z^j. Put e_i=i+(K-i)z and P_E=product_(i=1)^(s-1)e_i. The exact coefficient polynomial is

    M(z)=K^(s+1) sum_(j=0)^s lambda_j z^j
        = alpha K^2 z P_E + gamma K(1-z)P_E
          + w0[(1-z)^2 P_E-(s-1)!]/z
          + K(1-z)^2 sum_(k=1)^(s-1) eta_k P_E/e_k.         (1)

The displayed division by z is exact because P_E(0)=(s-1)!, and P_E/e_k is an ordinary polynomial. At r=b the last coefficient is zero, since both Z' and its fractional main word have a factor t+K. Dividing by t+K leaves precisely the lower endpoint coordinates in degree s-1 (same W'). The fractional main residue after this division has residue H/b, as required.

The following exact symbolic lemma is certified for each integer s=2,...,32: with u,v nonnegative real variables, put b=max(4,s)+u, either r=b+1+v,K=r-1, or r=b,K=b. For each j=0,...,d, the polynomial

    [z^j] (den M(z)) - (s-1)! K den,
    den=b product_(i=1)^s(r+i) product_(i=1)^s(b+i),

has nonnegative integer coefficients in u,v. For the boundary r=b the degree-s coefficient of den M is identically zero. Since den is strictly positive in both parameter quadrants, this proves

    lambda_j >= (s-1)!/K^s   for all j=0,...,d.             (2)

For explicit reproducibility, [rowshort77.py](../sims/rowshort77.py) constructs den times (1) using exact integer polynomial rings, avoiding rational simplification and numerical approximations. If R_s=product_(i=1)^s(r+i), B_s=product_(i=1)^s(b+i), its cleared coefficients are obtained by cancelling the indicated factors in:

    den alpha = s(r+1-b)(q+b+1) (R_s/(r+1)) (B_s/(b+s)),
    den gamma = bs (R_s/(r+1)) B_s - brs (R_s/(r+s)) B_s
                + nb^2s R_s (B_s/((b+s)(b+s-1))),
    den w0 = b B_s rs s!,
    den w_k = b B_s (k+1)^2 binom(s,k+1) (s!/(k+1)!) product_(j=0)^k(r-j),
    den c_k = b R_s k binom(s,k+1) ((s-1)!/k!) product_(j=1)^k(b-j).

These are integer-polynomial identities, so the finite coefficient test is an exact proof of the lemma on unbounded r,b. The 62 quadrant checks have 905,169 nonzero coefficients after subtracting the required margin, all nonnegative. The program also independently checks 288 explicit full-degree integer constructions and 864 conditional-count evaluations, including s=1, boundary and off-boundary points. The infinite statement depends on the symbolic tests, not on the diagnostic points.

Convert the fractional estimate into an actual integer decomposition. Multiply (2) by W'=CB. Since B>=r^s/s!, K<=r, b>=4 and b-1<=N/2,

    W' lambda_j >= C/s >= binom(N,3)/s >= (r+s)^3/(6s) >= 4rs/3.

The last inequality follows from (r+s)^2>=4rs and r+s>=2s. Transport the actual residue of Z'' with base-K digits and degree d+1, as in the preceding note. Compared to the fractional all-K main term, each digit word with shifts x_i in [0,K] has regular excess

    [product_i(t+x_i) - beta (t+K)^(d+1)]/t,
    beta=product_i x_i/K^(d+1).

This is multiaffine in the shifts. At a cube vertex it is zero (all K) or a degree-d endpoint word (at least one zero). Thus every endpoint coefficient of the excess is between 0 and 1, for every choice in the cube. Integral main copies match their fractional share exactly; at most d+1 digits remain. By (2) and the mass bound, the integral residual has all endpoint coordinates at least 4rs/3-(d+1)>=d(K-1), using d<=s,K<=r,rs>=8. Apply section 2. Multiplying back the extracted factors and using the residue words of the original full degree yields the exact unscaled integer decomposition.

### The one-column-arm case s=1

For b>=4 and r>b let K=r-1. Here W'=C(r+1), and the degree-one endpoint coefficients after fractional residue transport, divided by W', are

    lambda0=(gamma-2w0/K)/K,
    lambda1=alpha-w0/K^2-lambda0.

With s=1 in the exact formula of section 1, their respective denominators are (b+1)(r-1)^2(r+1) and b times that denominator, and their numerators are

    n0=-br^2-b+r^3+r^2-r-3,
    n1=b^2r-br^3-2br^2+2br+2b+r^4+r^3-3r^2-r+2.

On substituting b=4+u,r=b+1+v, both 2n0-(b+1)(r+1) and 2n1-b(b+1)(r+1) have nonnegative integer coefficients (the small exact checks are in the same program). Thus both lambda_j>=1/(2K^2). Also C>=binom(r+b+1,3)>=binom(r+5,3)>=2(r-1)^2, since (r+5)(r+4)(r+3)-12(r-1)^2=r^3+71r+48. The actual reserve is at least r+1, enough for at most two digit costs and the degree-one conductor. At r=b, after factoring t+b the numerator of Z'' is the integral linear polynomial a t+H/b, with H/b=C and a=2C/b. Then a>=0 and aK=2C>=C, so a copies of a shift in 0,...,K, with total shift C, give the representation (Euclidean division by K). This proves s=1 for all b>=4 as well.

## 4. Eight-quadratic threshold with both arms at least b

We retain the exact notation and constructions of sections 2--4 of the [previous quadratic proof](row-core-quadratic-agent77.md), but improve their numerical inequalities. Assume m>=b>=4, R>=8b^2, K=R-1. In particular R>=128. Let W=pB with p=N!/(q+1)!, and write p_j=[t^j]P_b(t) where P_b=product_(i=1)^(b-1)(t+i)/(b-1)!. As before p_j=0 outside 0<=j<b. After fractional all-zero main residue subtraction at k>=b and removal of the simple pole at zero (before its regular transport cost), the normalized regular polynomial G satisfies

    g0 >= s/(r+1),
    g_j >= (alpha-J2) p_(j-1), 1<=j<=b,
    g_j <= alpha p_(j-1)+C0 p_j+w0 p_(j+1),
    C0=s/(r+1)+2+n b/(s+b),
    J2=sum_(k>=1) w_k/k^2.

These are precisely the coefficient estimates in the preceding proof, retaining J2 rather than its crude upper bound 4. For g0 use J1-mu>=1-2w0-1/B>=0; this is valid here since B>=16R^3/3 below. All residue rounding estimates and the coefficient-aligned radix carry formula in that proof are unchanged.

**Improved moment.** Let L have probabilities Pr(L=l)=binom(r,l)binom(s,l)/B, the hypergeometric count of successes when s objects are selected from r successes and s failures. Increasing r adds a success; couple by adding it at an independent uniform rank to a random permutation and selecting its first s objects. The count cannot decrease. By symmetry in r,s the same monotonicity holds in s. Since max(r,s)>=128 and min(r,s)>=4, L dominates the model (128,4). Put phi(l)=(l/(l-1))^2 for l>=2, phi(0)=phi(1)=4; it is nonincreasing. Then J2<=E phi(L)<=E phi(L_(128,4)). In the latter model F=4-L is the failure count, E F=16/132 and E binom(F,2)=36/binom(132,2). Consequently

    J2 <= 16/9+(9/4-16/9)*16/132+(4-9/4)*36/binom(132,2) < 2.

**Leading coefficient.** If s=R, alpha>=R/[b(b+1)]>=32/5 since (r+1-b)/(r+1)>=1/(b+1) and (q+b+1)/(R+b)>=1. If r=R, then (r+1-b)/(r+1)>=2/3 and s/(s+b)>=1/2, so alpha>=R/(3b)>=8b/3.

**Improved binomial mass.** B>=binom(R+b,b)>=R^b/b!, hence for b>=4,

    B/R^3 >= (8b^2)^(b-3)/b! >= 16/3,
    B/(3^b R^2) >= (8b^2)^(b-2)/(3^b b!) >= 2048/243.

The right sides are the values at b=4; the sequences increase, since their successive ratios are respectively 8(b+1)(1+1/b)^(2b-6) and (8/3)(b+1)(1+1/b)^(2b-4). The earlier residue excess bound

    E_j <= (b+1)(2*3^b+m) binom(b,j) R^(b-j)

uses only K>=R-1 and (q+b)/K<=3, rs/K^2<=2, all valid under the present threshold. Dividing at j=0 by W>=R^(b-1)B gives

    E0/W <= (b+1)/R*(2*243/2048+3/16) < b/(R+1) <= s/(r+1).

At j>=1 use p_(j-1)>=1/(b-1)! and binom(b,j)<=2^b. Then E_j/(W p_(j-1))<=F_b+G_b, where

    F_b=2(b+1)6^b b!(b-1)!/(8b^2)^b,
    G_b=(b+1)2^b b!(b-1)!/(8b^2)^(b-1).

Their successive ratios are less than 3/4 and 1/4 respectively, directly by cancellation of factorials. F_4+G_4=6525/524288 < 1/64. Thus, for the integral regular polynomial f after actual residue transport,

    f0>=0,
    f_j >= W(alpha-2-1/64)p_(j-1),
    f_j <= W(alpha p_(j-1)+C0 p_j+w0 p_(j+1)).              (3)

## 5. Improved aligned carry estimate

The prior degree-preserving carry and its adjacent symmetric-coefficient comparison apply with S=b(b-1)/2 and x=S/K<=1/15. The total prior carry cost to any coefficient j>=1, divided by W p_(j-1), is at most

    alpha(e^x-1)+C0(b/K)e^x+w0[b^2/K+(b^2/K^2)e^x]
      + b 2^(b+1)(b-1)! R^(1-j)/B.                        (4)

The last term, bounding all digit overhead, is <=F_b<1/64. Also e^x<=15/14, e^x-1<=1/14 by the geometric series, w0<=1, and b^2/K<=16/127, so the w0 term is <1/7.

If s=R, then

    C0 b/K <= R/K+2b/K+2b^2/K <= 168/127 <4/3.

Hence (4) is at most alpha/14+11/7+1/64, strictly less than alpha-2-1/64 for alpha>=32/5. If r=R, then n/(s+b)<=(R+b+1)/(2b), giving

    C0 b/K <= 3b/K+b(R+b+1)/(2K) <= 3b/5 <= 9alpha/40.

Thus (4) is less than alpha/3+1/6, strictly less than alpha-2-1/64 for alpha>=8b/3. In both cases the lower bound (3) survives all previous carries. Start with f0>=0, carry the constant, subtract it and divide by t, and induct. Each subsequent constant remains nonnegative and the last leading coefficient is an integer >=0. This gives an exact nonnegative integral shift-word construction of the original degree, without fractional terms in the final answer.

Sharpness in both new ranges follows from order-polynomial reciprocity: any cap K'<h-1 would force every nonzero degree-N allowed word to have the same strict sign at -K'-1, whereas the order polynomial vanishes there.

## 6. Status

These proofs reduce the remaining both-long-arm range from R<640b^2 to R<8b^2 and settle the short-column-arm range through s=32 with no bound on b or r. The short-arm symbolic coefficients are verified for only the indicated 31 lengths, not claimed for arbitrary s. The companion theorem still needs independent review and external priority assessment. No new verified-original count.
