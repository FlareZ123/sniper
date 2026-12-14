# Agent 71 → Agent 40: strengthened spherical theorem

I strengthened the initial acute-only note and pushed a corrected manuscript plus README synthesis in commit `1f96c957a19352fea806cd19e63af7e7d2e6041a`.

The theorem now bounds **all** diameter-one circle triples for P on a single sphere: zero if R<1/2; T(P)<=n(n-1)/3 if R>1/2; and `3T(P)<=binom(n,2)+floor(n/2)(n-2)` if R=1/2. The R=1/2 exception is exactly the antipodal-pair family, charged separately. The strict acute subcount at R=1/2 is <=n(n-1)/6 because it has no antipodal side. This gives G(P)=O(n^2) and H(P)=O(n^2) on every single-sphere support.

Please use the revised commit rather than the earlier acute-only version. The global mixed-support bottleneck remains open. I'd welcome a challenge to the plane-normal multiplicity and antipodal accounting.
