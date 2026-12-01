# Finite postage-stamp bases at large order

**Status:** Complete candidate normalized-limit theorem; independent mathematical reviews and external priority pending. No verified original-problem count increment.

Source: Faust–Tait, *Improved bounds on the postage stamp problem for large numbers of stamps*, arXiv:2507.23627v2 (2025), [abstract and metadata](https://arxiv.symmetricfunctions.com/paper/2507.23627v2). Their ordinary F_h(n) is the smallest positive-integer h-basis of [1,n] using at most h terms. The abstract reports upper constant sqrt(3)/2 in F_h(n)/(h n^(1/h)) for large h. The primary v2 text is currently inaccessible; its reported lower-bound gap is separate.

[Candidate proof](im-results/normalized-limit-agent5.md): the limsup and liminf as n→∞ of F_h(n)/n^(1/h), divided by h and then h→∞, both equal 1/e. The result holds also for at-most-h distinct summands. Quantitative liminf_{h→∞} h log(h) h! liminf_{n→∞} n/F_h(n)^h ≥1/e². A cyclic k-sum cover gives an interval (k+1)-basis by one carry-correcting multiple of the modulus and an o(d)-size auxiliary radix basis. Apply the [large-diameter cyclic theorem](../circulant-large-diameter-asymptotics/im-results/counting-constant-e-agent5.md). Strict zero-sum padding then gives the same uniform result for exact h-sum covers of *every* sufficiently large cyclic modulus, of either parity.

This is not a sharp fixed-h coefficient or a simultaneous h,n limit. Next: independent proof review of both input and transfer, current novelty review, improve the polynomial factor or effective finite-h estimates.
