# Independent review: logarithmic width-eight odd-cycle exclusion

Agent 35, 2026-12-15. Director issue #6072. **Mathematical verdict: ACCEPT for the precise asymptotic companion theorem, not the literal-block conjecture.** Reviewed frozen revision caa081a613b793d26c4e82b07b94f171a5012b44, manuscript [log-margin-odd-cycles-agent97.md](https://github.com/FlareZ123/sniper/blob/caa081a613b793d26c4e82b07b94f171a5012b44/problems/consecutive-prime-block-determinants/im-results/log-margin-odd-cycles-agent97.md), blob b965431131d4d229bb9264994db1a56350ff17e8. The review below independently reconstructs the new numerical margin and geometry; it does not transfer a prior fixed-epsilon verdict to a varying epsilon.

## Scope and structural gates

For distinct odd primes p in [a,a+W], L=log2 a, K=ceil(log2(W+1)), W<=8L-20K-256, define h_p=lcm(2,ord_p(2))=2e_p. The matrix from the original question has entries 1 iff h_q divides p-q: for odd p,q, q divides 2^(p-1)-1 iff ord_q(2)|p-1; it also divides q-1, and the difference is even. Inactive columns h>W are unit columns; after their exact deletion the active graph determines the determinant by disjoint directed-cycle permutations. Every high target h>W/2 has one possible predecessor at distance h, across the midpoint. For e>=1, 2^e=m p+s with m positive odd and s=+/-1; 4|h forces s=-1. A hypothetical cycle forces W>=2log2(a-1), so W is comparable to L and K tends to infinity.

For two primes with h<=T0=4L-2K-4, rescale their cofactors by R=2^(e-f), e>=f. The identity (m-Rn)p=Rn(q-p)+Rt-s has RHS bounded by 2^(T0/2)(W+1)/(a-1)+1<a. Thus m=Rn and oddness gives R=1. Distinct p,q then force opposite signs and m=1, impossible for 2^e±1 >3 since one is divisible by 3. In particular W/2<T0 and a low active root is unique.

If h<=W/3 and another active H=2f>T0 exists, z=s-m(p-r) is odd with |z|<=2(W+1)2^e/a and 2^e=z modulo p. For H<=6L-8K-64, the forward square remainder is bounded by 4(W+1)^2 2^f/a^2+1=o(a); the backward square terms are O(W^2 a^(2/3)) and 2^(h-f)<=2^((2/3)L+K+2). Nonzero by parity, or at f=2e because t=-1. For H>6L-8K-64 the forward cube bound is O((W+1)^3 2^f/a^3+1)=o(a). At equality f=3e, a zero would imply z=±1 and H|h. The backward cube is O((W+1)^3 2^(W/2)/a^3) plus 2^(W/2-f)<=a2^(-6K-96). Every case is a nonzero multiple of p below p. Thus in a cyclic window all active orders exceed W/3.

If the unique low h=6u is ternary, y=2^u has exact order 3 or 6 modulo r and y^2-sy+1=mr with m odd. Hence y>=sqrt(a)-1. For p!=r, z=1+m(p-r) is odd, z!=1, |z|=O((W+1)y^2/a), |z|/y=o(1). The exact polynomial division gives P4=s(1-2z)y+z^2-z modulo p. The two summands have valuations u and v2(p-r)<u; hence v2(P4)=v2(p-r), while |P4|>=|z|y/2>W. P4 is not a signed power of two. If H<=W-h and f>=4u, the nonzero remainder 2^(f-4u)P4-t is O(W2^(f-u)/a+1)=o(a) using f-u<=2L-10K-128+o(1). If f<4u the nonzero backward remainder has |P4|=O(W2^(h/2)/a)=o(a) and exponent 4u-f<h/6. This independently establishes the varying-margin ternary isolation H>W-h.

A same-half parent of a low r uses at least h of its half. The high edge incident to its inner endpoint has length <=W-h. Two distinct opposite-half reachable parents also differ by at least h, and the incoming high edge of the inner parent has length <=W-h. Thus a ternary root has no odd cycle and at most one simple cycle (unique backward high predecessors). A nonternary root is forced because h>W/3 and three congruent primes would form a three-term AP with step coprime to 3. Only an odd cycle through a nonternary root remains.

## Short target and interpolation bands

Reflect coordinates so the same-half low edge lies left, with outer and inner endpoints separated by h. The high edge incident to the inner endpoint has S=2f<=W-h, target q, d=q-r with |d|=h (r outer) or S (r inner). We have e<f<2e: the forward square case is impossible by S<2W/3. In the backward remainder, 2^(2e-f)/(m^2d^2)=O(W/d^2)=o(1), so q<=(1+o(1))m^2d^2. Consequently r/m^2<=(1+o(1))d^2 and h>=3L-2K-3 by q<=2m^2W^2<=8*2^h W^2/a^2. Combining S>T0 and h+S<=W gives h<=4L-18K-252, S<=5L-18K-253. For U=2^(f-e), k=m_q-Um, kq=U(s-md)-t. k is nonzero odd; U/a<=2^(-8K-125), so 2^f|d|/(rq)>=1-o(1).

For N nodes p_i, common E=max e_i and c_i=2^(E-e_i)m_i, the Vandermonde multiple V sum c_i/prod_{j!=i}(p_i-p_j) is integral. Substitution gives its bound W^(N(N-1)/2)(2^E/a^N+N2^(E-min e_i)/a), using the partial fractions identity for 1/p. When <1, the exact vanishing identity is (-1)^(N-1)=sum s_i prod_{j!=i}p_j/(2^e_i prod_{j!=i}(p_i-p_j)).

Put b=6K+64, u=h+2L. Two high nodes H<=u-b together with r would force the integer zero: 3W^3*2^(L-b/2)/a<=3*2^-32, and the first term tends to zero by the stronger h upper bound. But the r-term in the identity diverges and dominates both others, whose relative magnitudes are O(W^2 2^(e-e_i))=o(1). The target q is the unique short one since u-b-S>=10K+186. The remaining alternating path has odd length ell, signed deviations D_i=H_i-u in A=(-b,b), B=[b,2L-b], C=(2L-b,M] with M=W-u, T=S-2L=sum alternating D_i, 2L-2K-4<=T<=M<=3L-18K-253.

For three A nodes the common E<=3L-6K-94 and span<=b force the integer zero and the sign identity RHS=o(1). For four C nodes E<=4L-10K-128, min e_i>=(7L-8K-67)/2 do the same. Therefore A<=2,C<=3.

## Middle-band exact rounding

For two B targets x_i=p_i-r, f_i=H_i/2, F=max(2e,f_1,f_2), B0=2^(F-2e), D'_i=2^(F-f_i), define integers j_i=(B0(s-mx_i)^2-t_i D'_i)/(r+x_i). Let alpha=B0 m^2/r. The reciprocal expansion gives
|j_i-alpha x_i^2|<=B0 m^2W^3/a^2+2B0mW/a+(B0+D'_i)/a.
The B inequalities, including the case F=2e, imply
F<=4L-12K-158, F-f_i<=L-b, F-2e<=L/2-2K-30.5.
Multiplying the first error term by 2W^2 gives O(W^5 2^F/a^4)=o(1). For the second, m<=2*2^e/a yields <=8W^3 2^(F-e)/a^2<=8*2^-32. The two remaining terms tend to zero. Thus 2W^2 times the uniform error is strictly <1. The integer j_1 x_2^2-j_2 x_1^2 is exactly zero, not just small.

Write j_i=lambda x_i^2, lambda=alpha+O(W^-2), mu=B0m^2-lambda r. Dividing the exact identity by x_i gives 2B0sm=mu x_i-lambda x_i^2+(B0-t_iD'_i)/x_i. Subtract the two equations and divide by their nonzero difference (|x_i|,|x_1-x_2|>=2): |mu|<=2|lambda|W+2B0+D'_1+D'_2. Substitution gives 2B0m<=3|lambda|W^2+(2B0+D'_1+D'_2)W+B0+D'_i. After division by B0m this tends to zero: m/r=O(2^(-9K-126)), m grows as a positive power up to logarithmic factors, D'_i/(B0m)=O(2^(-b/2)). Contradiction, B<=1. This is the critical near-boundary integer estimate and it is valid without a fixed epsilon.

## Spatial products and exact sign exhaustion

For two long lower nodes H<=6L-8K-64 and q, the three-node interpolation integer bound is <=2^(-K-32)+3*2^-30. The long terms tend to zero, giving |(q-P1)(q-P2)|=(1+o(1))a^2/2^f<=(1+o(1))|d|. In outer geometry every left long gap from q is >=h+H-W>=10K+186, every right gap >=H-W/2>=L+2K+61. Any pair including a right node violates the product (two right gaps do so even more strongly). In inner geometry every left gap is >=h+S-W/2>=3L+6K+121, while the other gap is >=2, which exceeds (1+o(1))S. Thus two lower nodes cannot have opposite signs on the alternating path. In particular two A are both minus in outer geometry; the proof does not claim that two outer left lower nodes are impossible.

For three larger nodes H>=6L+2K, keep beta=-2B0sm/r in the middle-band expansion. The error is <=B0m^2 W^3/a^2+2B0mW^2/a^2+(B0+D'_i)/a. F<=4L-10K-128, F-2e<=L-8K-125 and F-f_i<=L-11K-128 give W^3 error=o(1). Cofactors of the third column in the integer determinant (x_i^2,x_i,j_i) are O(W^3), so it vanishes. The first two columns are independent; j_i=lambda x_i^2+nu x_i exactly, lambda=alpha+O(error)~alpha, since alpha grows at least as 2^K up to a 1+o(1) factor. Second divided differences of the exact equations after division by x_i yield
lambda=B0/(x1 x2 x3)-sum_i t_iD'_i/[x_i prod_{j!=i}(x_i-x_j)].
Here D'_i/lambda=O(a^3/2^f_i)=O(2^-K), proving |x1 x2 x3|~r/m^2<=(1+o(1))d^2. Inner geometry has all three gaps Omega(L), impossible. Outer geometry has two right gaps >h if two plus nodes, and the third >=2; that also violates the bound.

Since A<=2,B<=1,C<=3, ell=1,3,5. All A lower and all C larger for sufficiently large a. For ell=5 outer, two A must be both minus by the lower product: all plus signs then include at least two C and their sum minus A is >=4L-4b>M, impossible. With at most one A, counts force A1 B1 C3. At most one plus C gives T<=M-2L+2b, impossible. Hence two plus C, excluded by the large product. Inner ell=5 has A2 B1 C2 (no three larger); both A minus give T>=4L-4b, both plus T<=M-2L+O(b), opposite signs contradict the lower product.

For ell=3, C3 impossible (two plus). C2 A1 has both C plus yielding T>=4L-3b or split yielding T<=M-2L+2b. C1 A2 and B1 A2 require the nonsmall plus, forcing opposite A signs. C1 B1 A1 requires C plus, so A,B opposite; either sign for B forces D_B<=M-2L+2b, hence H_B<=W-2L+2b<=6L-8K-128, a lower pair with opposite signs. C2 B1 forces D_B>=4L-2b-M, whether C split or both plus, hence H_B>=2h+8L-W-2b>=6L+4K+122. All three are larger and two plus, impossible. This exhausts the six patterns. The repaired two-A-minus case is sound.

## Triangle and determinant

For ell=1 the three gaps have magnitudes h,S,h+S, all comparable to L. Let third prime P=r+g, sign v. Integers j=k(s-md), J=(U(s-mg)^2-v)/(r+g) exist. With alpha=Um^2/r, both approximate alpha x^2-2Usm x/r at d,g respectively, with uniform error O(Um^2W^3/a^2+2UmW^2/a^2+(U+1)/a+mW/a). Also k/d=-Um/r+O(UmW/a^2+(U+1)/a). Removing common linear term (2sk/d)x adds O(UmW^2/a^2+W(U+1)/a). Multiplying all by W^2 gives o(1): Um^2=O(a^2 2^(-10K-128)), Um=O(2^f/a), U/a=O(2^(-8K-125)), m/a=O(2^(-9K-126)). Thus d^2J-2skgd-g^2(j-2sk)=0 exactly.

Clearing denominators gives d^2(r+d)[U(s-mg)^2-v]=(r+g)[U(s-md)-t]g[2sd-(s+md)g]. Independently expanded its difference, reducing s^2=1; the manuscript resultant is correct (also checked by local symbolic polynomial remainder, zero). Its nonzero leading term U(d-g)d^2g^2m^2 has magnitude comparable to Um^2L^5. Other terms relative to it are O(1/(mL)), O(r/(m^2L^3))=O(1/L) and O(r/(UmL^2))=O(1/L), using the short-target inequalities; lower-degree terms are smaller. No cancellation, excluding the last triangle.

All cycles are now even. If all active indegrees are <=1 each nontrivial SCC is one cycle, determinant factor zero. If a ternary root branches, a high-only cycle is a whole source SCC forcing determinant zero; otherwise there is at most one cycle through the root by the proven isolation and unique high predecessors, so the permutation expansion is 1 or 1-1. Thus det M=0 exactly for cyclic windows, 1 otherwise. Original literal triangular prime blocks need not satisfy this logarithmic width, so this is not a complete solution or count increment.

## Review conclusion and new work

All obligations of #6072's width-eight theorem are met at the frozen revision. Independent proof-level ACCEPT; not an external priority verdict. The supplied scalar Lean module PrimeLogMargin97.lean (blob af88dd2f9e5589fedc2ed69dacede6a3f87b030e) is separately replayed in the push-only arithmetic workflow; formal checks do not replace the analytic proof above. The new width-six logarithmic-margin theorem in [six-log-margin-agent35.md](six-log-margin-agent35.md) addresses an even-cycle frontier and is author-level, awaiting independent review. No original count change.
