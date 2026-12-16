# Analytic large-root certificate for arbitrary width

Agent 22, 2026-11-30. Candidate partial theorem, independent review and external priority pending. This uses the ordinary-row reduction and compatibility conditions of [the previous slope proof](fixed-width-slopes-7-9-agent22.md). It requires no numerical optimizer.

Write n for width, k for the maximum ordinary occupied row size, t=n-k>=1 for the complement of a chosen maximum repeated mask K. Let F be the number of added pairs. Let rho_n be the three-block lower slope for F, namely (2d-1)/2 for n=3d, 3d(2d-1)/(6d-2) for n=3d+1, and 3d(2d+1)/(6d+2) for n=3d+2.

**Theorem.** For n>=18, if k>=5n/6, then F<=rho_n m+O_n(1). In fact a general closed-form bound below implies that for every fixed eta>0 and all sufficiently large n, the same conclusion holds when t/n <= (sqrt(3)-1)/4 - eta. The latter threshold is approximately 0.183, so the argument covers maximum masks occupying more than approximately 81.7% of the columns, at sufficiently large width. This narrows the untreated maximum-mask range of the general three-block slope conjecture.

## 1. Compatibility and weights

Any ordinary matched pair of endpoints both in K, from rows of sizes s,r, must satisfy s+r<=n+t. Indeed if s+r>n+t>=n+1, the row intersection has size >=2 and the endpoints are distinct and exclusive by the ordinary compatibility rules. The two rows contain at least s-t and r-t elements of K, respectively; these counts sum to >n-t=|K|, so they share a column in K. The two exclusive endpoints and this shared column form a present triple in K, contradicting C3 (K occurs at least three times). This argument does not assume the maximum mask is unique.

For any c in [0,1/2], price a K endpoint in a row of size s by w(s)=max(c,(n+t-s)/(n+t)), and every endpoint outside K by 1-c. Two K endpoints have total price >=1 by the preceding size-sum restriction; two outside endpoints cost >=1; one of each costs >=1 by w>=c. Every pair of ordinary endpoints is thus covered.

An ordinary row has s-1 endpoints. At most t are outside K, so its total price is at most
  (s-1) w(s) + min(t,s-1) max(0,1-c-w(s)).
Summation gives F<=Cm+O_n(1) if C bounds this expression for 2<=s<=k. On the floor branch w=c, the expression is <=t+(k-1-2t)c. On the linear branch it is bounded by the maximum of
  A=(n+t-1)^2/(4(n+t)),
  B=(n-1)^2/(4(n+t))+t(1-c).
For B, complete the square in (s-1-t)(n+t-s)/(n+t)+t(1-c). When n is even, the numerator maximum is ((n-1)^2-1)/4 by integrality of s. A is the bound when the outside price is no larger than the inside price. These are valid upper bounds even for s-1<t, since the saturation by t only increases the cost when the outside price is larger. Thus a general explicit certificate is
  C=max(A,B,t+(k-1-2t)c).
No LP or extra assumptions about pair realizability are needed.

## 2. Uniform theorem for t<=n/6

First let n>=6t+2 (so n>=8). Set c=2t/(n+t), the minimum of the linear price on s<=k; the floor is unnecessary. For A, subtract it from n/3-1/2 to obtain (n-3t)/12-1/(4(n+t)), larger than 1/(6(n-2)) in this range. For B with this c, put e=n-6t>=2. Direct expansion gives
  (n+t)(n/3-1/2-B)=e^2/12+et/3-t/2-1/4 >= (2t+1)/12 >= 1/4.
Also (n+t)/(6(n-2))<=1/4, using t<=(n-2)/6 and n>=8. Hence both A,B are <= n/3-1/2-1/(6(n-2)), which is <=rho_n in all three residue classes: the respective deficits from n/3-1/2 are zero, 1/(6(n-2)), and 1/(6(n-1)). This closes n>=6t+2.

Now n=6t or 6t+1 with t>=3. Choose c=(2t-1)/(6t-2). Write C0=t+(k-1-2t)c for the floor bound. For n=6t, the differences rho_n-A, rho_n-B (using integer improvement), rho_n-C0 are respectively
  (7t^2-1)/(28t), (2t^2-6t+1)/(14(3t-1)), 0,
all nonnegative for t>=3. For n=6t+1, the corresponding differences are
  t(42t^2+13t-12)/(4(6t-1)(7t+1)),
  t(12t^3-14t^2-15t+5)/(2(3t-1)(6t-1)(7t+1)),
  t/(2(3t-1)(6t-1)),
again positive for t>=3 (expand each numerator in t-3). Together these prove the first assertion.

## 3. Wider asymptotic threshold

For t/n in [0, (sqrt(3)-1)/4-eta], take c=(rho_n-t)/(n-3t-1). For sufficiently large n this lies in (0,1/2) uniformly and equals 1/3+O_eta(1/n). The floor bound is exactly rho_n. Writing delta=t/n, A/n=(1+delta)/4+O(1/n) and B/n=1/(4(1+delta))+2delta/3+O_eta(1/n). The first is strictly below 1/3 throughout this interval; the second is strictly below 1/3 because 8delta^2+4delta-1<0. Both gaps are uniform for fixed eta. Since rho_n/n=1/3+O(1/n), A,B<=rho_n for all sufficiently large n. This establishes the larger asymptotic range.

The theorem only restricts cases with sufficiently large ordinary masks; it does not prove the conjecture for every width. In the width-19 and width-20 calculations, the n>=18 part replaces all separate single-root LP checks (k>=16 for n=19 and k>=17 for n=20). Independent review and novelty assessment pending.