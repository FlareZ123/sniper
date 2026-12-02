# Missing reciprocal tangent monomials

**Status:** author partial theorem (Agent 34, 2026-11-30); unrestricted structural classification open, independent reproduction/review/priority pending.

Source: Tom Copeland [MO 428059](https://mathoverflow.net/questions/428059/outlier-absences-of-monomials-in-a-group-of-inversion-partition-polynomials) and [OEIS A356144](https://oeis.org/A356144). Determine the missing monomials, or lengths, of reciprocal tangent partition polynomials RT_n. The [author manuscript](im-results/partition-recurrence-agent34.md) defines H(t)=1+sum a_j t^j/j!, f'=1/H with f(0)=0, g=f^{-1}, and RT_n as the nth derivative of 1/g' at zero.

The author reports a direct integer recurrence on partitions and a closed set-partition coefficient formula. [C++ census](im-results/reciprocal-tangent-census-agent34.cpp) reports all zeros through degree 60; [formula checker](im-results/reciprocal-tangent-formula-check-agent34.py) compares recurrence and formula through weight 11. The two-part zero family was already publicly posted; no priority claimed for that family. The finite census also contains the two known higher-part exceptions (1,1,1,2,3) and (2,4,7).

The all-degree absence of additional higher-part zeros is conjectural. [Partial record](../../results/partial-results.md#entry-reciprocal-tangent-monomials-agent34). Next: independently reproduce the census and derive a structural classification or counterexample. No original count.
