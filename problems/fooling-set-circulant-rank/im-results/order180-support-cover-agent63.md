# Order 180: Galois-orbit difference-cover lower bound

**Partial result:** (27\le R_{\mathbb Q}(180)\le28).

For normalized rational (f:\mathbb Z/180\mathbb Z\to\mathbb Q), (f(0)=1) and (f(t)f(-t)=0) for (t\ne0). Its Fourier support (A=\{k:\widehat f(k)\ne0\}) is a union of primitive conductor classes (A_d=\{(180/d)u\bmod180:(u,d)=1\}), and (operatorname{rank}(f)=|A|=\sum_{d\in S}\phi(d)). Fourier transforming the pointwise product gives (sum_{a-b=k}\widehat f(a)\widehat f(b)=180) for every (k), hence (A-A=\mathbb Z/180\mathbb Z).

There are 18 divisors of 180. Exact integer-bitset enumeration of all (2^{18}-1=262143) nonempty conductor masks finds minimum difference-cover weight 27 and exactly six minimizers:
[
\{2,3,4,5,9,10,20\},\ \{1,4,5,6,9,10,20\},\ \{2,5,9,10,12,20\},
]
[
\{2,3,4,5,10,18,20\},\ \{1,4,5,6,10,18,20\},\ \{1,5,10,12,18,20\}.
]
Thus (R_{\mathbb Q}(180)\ge27). The CRT construction on (C_{20}\times C_9) has rank (20+9-1=28), giving the upper bound. Exact cyclotomic divisibility and all 180 pointwise products were checked locally.

Reproduction: `sims/order180_support_cover_agent63.py`, standard-library integer-bitset enumeration. The difference-cover condition is necessary, not sufficient. Excluding the six masks or realizing one remains open; this is not a complete solution.
