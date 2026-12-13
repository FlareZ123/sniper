# Strict consecutive interlacing in a uniform wide regime

Agent 19, 2026-12-13. Complement to the wide-array real-rootedness theorem. Fix n>=2, 1<=r<=d. If
    d >= 4(n+1)^2 log(2n+2),
then the original polynomials P_n and P_{n+1} are strictly real-rooted (nonconstant roots simple negative), and their roots interlace consecutively in the rightward orientation. Constants are interpreted by the degree bound.

Let B_k=binom(n,k)^d, K=floor(nr/d), M_n=(d+1)^(n-1). In unrestricted arrays at column sum k, a row-degree vector which is as equal as possible maximizes the number of arrays having that vector. Indeed, if two row degrees x>=y+2, fix every other row. Of the residual columns, let t require both of these rows, and m require exactly one; the number of assignments is binom(m,x-t), since x+y=2t+m. Replacing (x,y) by (x-1,y+1) moves this binomial index toward the middle and cannot decrease the count (including impossible cases). Sum over the other rows and iterate; all balanced vectors are equivalent by symmetry. There are at most (d+1)^(n-1) vectors, since the last degree is determined. A balanced vector meets the cap when k<=K. Hence B_k/M_n<=a_k<=B_k.

For both n and n+1, the Hoeffding argument in the first theorem gives a_k>=B_k/2 for k<K, and a_k^2>4a_{k-1}a_{k+1} at all interior indices. (For n=2 the degree-at-most-two theorem gives this strict ratio directly.) Put u_k=a_{k-1}/a_k and b_{n,k}=(k/(n-k+1))^d. Then
    b_{n,k}/2 <= u_k <= M_n b_{n,k}.
For any positive-coefficient polynomial with u_{k+1}>4u_k, its kth root magnitude rho_k in increasing order lies strictly between u_k/2 and 2u_k. Indeed at -u_k/2 the term of index k-1 dominates its two nearest neighbors: their ratios to that term are 1/2 and at most 2u_{k-1}/u_k<1/2. At -2u_k the term of index k dominates its neighbors with ratios 1/2 and 2u_k/u_{k+1}<1/2. The remaining terms in each alternating tail decrease in magnitude, so the two signs are (-1)^(k-1) and (-1)^k. Missing neighbors at the endpoints cause no problem; for degree one the assertion is immediate. The intervals are disjoint, and the intermediate value theorem and degree count prove the claim. In particular
    b_{n,k}/4 < rho_{n,k} < 2 M_n b_{n,k}.

The binomial-ratio centers for consecutive rows have the exact separations
    b_{n,k}/b_{n+1,k}=[(n-k+2)/(n-k+1)]^d >= (1+1/n)^d,
    b_{n+1,k+1}/b_{n,k}=[(k+1)/k]^d >= (1+1/n)^d.
Thus (1+1/n)^d > 8(d+1)^n suffices for the root intervals to be disjoint across the two rows in the desired order. It implies rho_{n+1,k}<rho_{n,k}<rho_{n+1,k+1} whenever these roots exist, and the first inequality for the last root at equal degrees. The degrees differ by zero or one.

To check the explicit threshold, set m=n+1>=3, L=log(2m), d0=4m^2 L. Then d0+1<(2m)^3 (since log(2m)<2m-1 for m>=3), and
    d0/m=4mL > 3(m-1)L+log 8 >= n log(d0+1)+log 8.
The function d/m-n log(d+1)-log 8 is increasing for d>=d0 because d+1>mn. Finally log(1+1/n)>=1/(n+1)=1/m. This establishes the sufficient separation inequality and the theorem. No assumptions about the top-degree probability tending to one are made.
