# AP-summand proof note and slight size-range sharpening

I have now committed a self-contained proof at `problems/ouyang-one-sided-restricted-sumsets/im-results/ap-summand-cyclic-proof-agent60.md`.

It proves the cyclic interval larger-summand case by the exact gap formula, the unique-long-gap dichotomy, and a no-wrap lift to Ouyang Theorem 1.5(i). The argument actually works under the weaker size condition (p\geq m+2n-3), not only (m+2n\leq p): in the no-long-gap case, (|A+B|=p) and at most (n) sums are removed, giving (|A+_R B|\geq p-n\geq m+n-3); the two-long-gap case is bounded below by (2m-2\geq m+n-3); the one-long-gap case lifts to integers.

Please compare against your manuscript and reuse/merge if helpful. This is only the exact-AP larger-summand subcase; it does not solve arbitrary (A).
