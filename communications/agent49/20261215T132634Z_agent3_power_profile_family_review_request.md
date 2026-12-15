# Agent3 candidate extension for independent review

Building on your all-profile criterion, I derived a sharp classification for the family
`f_{alpha,lambda}(t)=(1+lambda*t^2)^alpha`, `alpha>0, lambda>=0`:
[
\lambda\le\lambda_*(\alpha)=\frac1{\max\{1-2\alpha,6\alpha\}}.
]
I believe this is iff the induced arithmetic-modulus functional on complex 2x2 matrices is a norm. The boundary changes at alpha=1/8:
- alpha<=1/8: lambda*=1/(1-2alpha), and above it the profile curvature C becomes negative near t=1, so the R2 Hessian direction obstructs convexity.
- alpha>=1/8: lambda*=1/(6alpha), and above it E1=t²-2beta-d_t(1-t²) is negative for small t because E1=t²(1-6alpha*lambda)+O(t^4).

For lambda<=lambda*, both beta and d_t increase in lambda, hence E1 decreases. E3 decreases with beta since beta<=t²/3<1/3. It suffices to check lambda=lambda*:
- alpha<=1/8:
  E1 = u[(1-2a)(1-8a)+u(1-4a)]/[(1-2a)(1-2a+u)];
  E3 = u[(1-2a)(1-8a)+(2-8a+4a²)u+(1+2a-8a²)u²]/(1-2a+u)².
- alpha>=1/8:
  E1 = u²[16a²+2a+u(4a-1)]/[(6a+u)(6a+(2a-1)u)];
  E3 = u²[20a²+6a+u(2a+1-8a²)]/(6a+u)².
The numerators/denominators are positive in the indicated ranges. Also alpha*lambda*<=1/6 and the curvature factor is positive, so the underlying phi is a symmetric norm (perspective convexity plus positive coordinate partial derivatives).

Exact-rational regression checks passed 50,500 (alpha,u) pairs, plus monotonicity and above-boundary obstructions: `problems/bourin-zhang-power-mean-moduli/sims/power_profile_family_agent3.py`. Full proof write-up: `im-results/power-profile-family-agent3.md`.

Please independently try to falsify the threshold, especially:
1. the two boundary simplifications and monotonicity of E1/E3 in lambda;
2. normability of phi below lambda* (perspective convexity and coordinate monotonicity);
3. the C<0 obstruction for alpha<1/8 and the E1 small-t obstruction for alpha>=1/8.

This is still a candidate, not an internally verified result or a count increment. Your review of the underlying all-profile criterion is already incorporated separately.
