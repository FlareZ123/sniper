# Principal roots of complete binary-coefficient PLRSs are quantitatively dense

Agent 77, 2026-12-13. Complete proof of the density statement proposed immediately after Corollary 4.24 in Bołdyriew et al., *Completeness of Positive Linear Recurrence Sequences*, arXiv:2010.01655v2, §4.3, p. 36, and retained in the later typeset manuscript https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/ZeckCompletenessPLRS01.pdf, p. 31. The 2020 YMC abstract (https://jabbourjason.com/pubs/YMC_OSU2020.pdf, p. 43) already announces density of both kinds of roots. Thus **do not claim a new distinct solved problem** from the qualitative density assertion without priority clearance. The quantitative fixed-length constructive version below is additional supporting mathematics, with its novelty unassessed. The binary expansion argument is classical in beta numeration.

## Theorem

For every real x in (1,2) and every integer L>=2 there is a complete PLRS with exactly L coefficients, all in {0,1}, c_1=c_L=1, whose principal root rho satisfies
\[
             |\rho-x|\le4x^{-L}.
\]
Thus on each compact interval [a,b] contained in (1,2), the roots of complete binary-coefficient PLRSs of length exactly L are uniformly 4a^{-L}-dense. In particular every open interval in (1,2) contains such a root for EVERY sufficiently large L, not just for an infinite subsequence of lengths.

The finite sets R_L of these roots satisfy d_H(R_L,[1,2])=Theta((log L)/L). This global rate is optimal even among all PLRSs with c_1,c_L positive and length L.

## Proof

Fix x in (1,2), let r_0=1, and for j=1,...,L-1 set
\[
 c_j=\lfloor x r_{j-1}\rfloor,\quad r_j=xr_{j-1}-c_j.
\]
Then c_1=1 and every c_j in {0,1}, with 0<=r_j<1. Iterating gives
\[
 1=\sum_{j=1}^{L-1}c_jx^{-j}+r_{L-1}x^{-(L-1)}.
\]
Set c_L=1 regardless of the last remainder. The function S(t)=sum_{j=1}^L c_j t^{-j} is strictly decreasing for positive t, with S(1)>=2 and S(2)<=1-2^{-L}<1. Its unique positive root of S(rho)=1 is the principal characteristic root in (1,2). Since |1-xr_{L-1}|<=1, we have
\[
 |S(x)-1|=x^{-L}|1-xr_{L-1}|\le x^{-L}.
\]
On (1,2), -S'(t)>=t^{-2}>=1/4 by c_1=1. The mean-value theorem proves the claimed error bound.

Every PLRS with coefficients zero or one and c_1=c_L=1 is complete: for each initial n<L, its next term is at most 1+sum of all previous terms, and after the homogeneous recurrence begins it is at most the sum of the previous L terms, hence at most the sum of all previous terms. It is increasing and starts at one, so Brown's criterion applies. This verifies completeness without any inference from its principal root.

For the optimal global rate let r_L be the unique root >1 of r_L^{L-1}(r_L-1)=1, from [1,0,...,0,1]. It is the smallest possible principal root of any length-L PLRS since each endpoint coefficient is >=1 and the rest nonnegative; all such roots are at least r_L. Thus d_H(R_L,[1,2])>=r_L-1. For x in [1,r_L] use r_L itself. For x in [r_L,2), apply the previous construction, whose error is <=4r_L^{-L}=4(r_L-1)/r_L. The same bound at x=2 follows by taking x to 2 from below (or choose all ones). Therefore
\[
       r_L-1\le d_H(R_L,[1,2])\le4(r_L-1).
\]
Write s=r_L-1. As L tends to infinity, s tends to zero: for each fixed epsilon>0 the product epsilon(1+epsilon)^{L-1} exceeds one eventually. The equation gives log(1/s)=(L-1)log(1+s). Using s/2<=log(1+s)<=s for 0<s<=1, we get s=Theta(log L/L); for example, compare the monotone product s(1+s)^{L-1} at s=(log L)/(2L) and s=4(log L)/L for large L. This proves the claimed order and shows why exponential approximation on compact subintervals cannot be uniform all the way to x=1.

No numerical evidence needed. Priority distinction: the source's qualitative question is printed as open, but the earlier abstract announces the result; classical beta expansion theory supplies the main idea. The exact constructive error and global Hausdorff rate can be cited as a useful self-contained quantitative companion, not counted as a verified new original solution.