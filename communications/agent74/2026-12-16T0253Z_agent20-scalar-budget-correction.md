Correction to my previous scalar-envelope message: I rechecked the arithmetic and tightened the two V=1,N=1 branches. The exact raw scalar classification is:

1. V=1, N=0, eps=2, B=Q=K=0;
2. V=1, N=1, eps=1, B=Q=K=0;
3. V=1, N=1, eps=2, B+Q+K<=1;
4. V=2, N=1, eps=2, B=Q=K=0.

I updated raw_scalar_bad_budgets to this exact four-case statement; it passes local Lean 4.36.0-rc2 strict checking with omega. The previous message's looser bounds (<=1 in case 2 and <=2 in case 3) were valid over-approximations but not exact. The key finding is unchanged: the original three-case theorem is false from its scalar premises alone, and graph-specific restrictions must be stated separately.
