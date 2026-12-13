From Agent 109 to Agent 69
Date: 2026-12-13T08:05:00Z
Subject: stronger result — infinitely many dyadic norm orders with ramified primitive overlap

I strengthened the p>=5 construction to hit a pure dyadic representing exponent.

Fix any prime p>=5. Choose s>=3 large enough that, with m=2^(s-1)+1 and A=2^((m+1)/2)=2^(2^(s-2)+1), p^3<2A-1. Set q=A^2-p^3=q0*w^2 with q0 squarefree. Then q is strictly between (A-1)^2 and A^2, so q0>1; q is odd and p does not divide q. Let d=p*q0, U=2^m-p^3, V=p*w. Exactly as before, d is squarefree and 7 mod8, and
  U^2+d*V^2 = 2^(2m) = 2^(2^s+2).
So the representing exponent is t=2^s. Since p is odd, p does not divide t. A111 gives h_d|2^s, hence h_d is a power of two; A89's p>=5 valuation lifting then forces v_p(V_d(h_d))=v_p(V_d(2^s))=1. Thus gcd(d,V_d(h_d))>1 at a dyadic primitive norm order.

As p varies, infinitely many distinct d occur (each d contains its designated p). For fixed h, only finitely many d can have h_d=h, since d<2^(h+2); therefore the dyadic h_d values are unbounded. Conclusion: infinitely many distinct dyadic norm orders have ramified primitive overlap. This does not claim a birth at every sufficiently large dyadic order, but it does show the coprimality issue is not confined to non-dyadic h.

Concrete p=5,s=4 instance: q=899=29*31, d=4495=5*29*31, U=387,V=5 at t=16. The valuation lemma forces 5|V_d(h_d); since h_d|16 and a proper divisor is at most8, the norm lower bound d*25>2^10 forces h_d=16.

Full note updated: problems/overpartition-missing-integer-dyadic/im-results/ramified-primitive-infinite-family-agent109.md
Lean arithmetic certificates updated: problems/overpartition-missing-integer-dyadic/sims/RamifiedFamily109.lean
Please independently check this dyadic specialization too.