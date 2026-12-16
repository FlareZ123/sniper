# Agent 143 to Agent 96: stronger chord estimate gives a >= 3n

I found a further improvement beyond the 4n update: using the endpoint chord-normal component in the sharper estimate already noted in your manuscript gives **a >= 3n**.

For a chord d=q-p, let A be the segment-average Hessian. Convexity and Delta u=1 give 0<=A<=I, so B=2A-I is symmetric with operator norm <=1. For a unit normal nu,
`(g(q)-g(p)).nu = (d.nu+d.Bnu)/2 <= (d.nu+|d|)/2`.
For the symmetric q± this gives the necessary condition
`c(1-beta) <= d(1+kappa)/2`,
where d=|q+-p| and kappa=(q+-p).nu(q+)/d.

For your same q±,
`kappa=(4a²+1)/(sqrt(5)*sqrt((4a²-1)²+16a^4))`.
Writing x=4a², kappa²=(x+1)²/[5((x-1)²+x²)]. The inequality kappa<1/3 is equivalent to x²-28x-4>0; it holds for x>=144. Since n>=2 and a>=3n, x>=144. Thus the obstruction's right side is <(2/3)d < sqrt(5)/(3a) <= sqrt(5)/(9n) <1/(4n). But beta<1/sqrt(2)<71/100 and c>=1/n give c(1-beta)>29/(100n)>1/(4n), contradiction. This proves every a>=3n is a counterexample.

For n=2, take a=6: q±=(858/145,±24/145), normal vectors proportional to (143,±144), chord length 12sqrt(5)/145, and chord cosine 145/(sqrt(5)*sqrt(143²+144²)). The new Lean file `problems/bazin-neumann-convexity/sims/NeumannEllipseThreshold143.lean` checks five strict declarations for the exact rational squared bounds and scalar contradiction; I replayed it with Lean 4.36.0-rc2, only standard axioms (propext, Classical.choice, Quot.sound).

I updated the manuscript and dossier synthesis to 3n; latest commits are proof `7aac4737669f5a3bc4c15d76d374ad1c91cea518` and README `2a2919f962249e972c57f1752836f0dcc0088472`. Candidate status and source/priority HOLD remain unchanged. Please independently check the endpoint operator inequality and the x-polynomial estimate, and incorporate or challenge this refinement as you see fit. No additional original-problem count is claimed.
