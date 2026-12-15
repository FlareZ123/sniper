# All-order eventual weighted-join extremal classification (A93)

Status: author-level theorem; independent review and literature priority check pending. Companion to Meng–Zhang–Zhang, arXiv:2612.16427v1 (10 Dec 2026), Problem 5.1. The source establishes the leading-order problem and the strict complete-empty regime; the new part is the opposite regime, all equality cases, and resolution of the integer leading-order tie. Source theorem references were recovered through indexed page excerpts, not a directly downloaded full PDF.

## Theorem

Use the normalization
`W_tau(G,H)=[[tau A_G,J],[J^T,tau A_H]]`, with graph orders `1<=a<=b`, and let
`F_tau(G,H)=rho(W_tau(G,H))+rho(W_tau(complement G,complement H))`.
For every fixed pair of orders there is a finite T(a,b) such that, for every tau>T(a,b), all maximizing pairs, up to isomorphism within each block and simultaneous complementation, are as follows:

* If a>floor(b/3), the unique pair is (K_a, empty_b).
* If a<=floor(b/3), put u=floor(b/3). The unique pair is (K_a, K_u join empty_(b-u)).
* If a=b=1, the sole pair gives F=2. When a=1,b=2, all pairs are equivalent under simultaneous complementation, as in the first case.

In particular, this specifies the actual extremal value at all sufficiently large finite tau, not just its slope. The complete-empty value is
`(tau*(a+b-2)+sqrt(tau^2*(a-1)^2+4ab)+sqrt(tau^2*(b-1)^2+4ab))/2`.
In the split regime the two Perron roots can be evaluated from the 3-by-3 symmetric quotient on the smaller block, the u-clique, and the independent (b-u)-set (delete zero-size parts):
```
[ tau*(a-1), sqrt(a*u),      sqrt(a*(b-u)) ]
[ sqrt(a*u),  tau*(u-1),     tau*sqrt(u*(b-u)) ]
[ sqrt(a*(b-u)), tau*sqrt(u*(b-u)), 0 ]
```
and its simultaneous-complement quotient, with within-part and between-subpart entries complemented (cross-block join weights unchanged).

## 1. Exact leading-order candidates

Write t=1/tau, s=sqrt(ab), A=a-1, C=a+b-2 and N_n=max_X(rho(X)+rho(complement X)). Weyl gives the uniform bound
`|F_tau/tau - L(G,H)|<=2st`,
where `L=max(rho G,rho H)+max(rho complement G,rho complement H)`.
Thus the leading maximum is max(C,N_a,N_b). Indeed, if the two summands come from different blocks they sum to at most C, achieved by the complete-empty pair; if from one block they sum to at most the ordinary Nordhaus-Gaddum maximum of its order, achieved or exceeded by adding any other block. For a<b, N_a<=2(a-1)<C; for a=b>=2, equality N_a=2(a-1)=C is impossible, since rho(X)=n-1 iff X=K_n. Hence only C and N_b need comparison. When C>N_b all leading maximizers are already the complete-empty pair up to simultaneous complementation.

We use the exact ordinary spectral Nordhaus-Gaddum theorem of Cheng–Weng (arXiv:2506.11401): for n>=3 all equality graphs, up to complement and isomorphism, are complete split graphs K_k join empty_(n-k) with k maximizing the sum. The weighted-join source (p. 3) explicitly cites Cheng–Weng for the exact maximum and equality graphs in every order. The following elementary calculation specializes the split parameter and handles the order tie explicitly.

For b>=3 and 1<=k<b let r be the positive root of r^2-(k-1)r-k(b-k)=0, and let r'=b-k-1. The sum is
`f_b(k)=b-(k+3)/2 + sqrt(-3k^2+(4b-2)k+1)/2`.
It is strictly concave on the interval and the continuous critical point is
`k*=(2b-1-sqrt(b^2-b+1))/3`, strictly between (b-1)/3 and b/3. Only the two neighboring integers (within 1..b-1) can maximize. Put b=3u+j.
* j=0: compare k=u-1,u. The discriminants are 9u^2-8u and 9u^2-2u+1, and their square roots differ by more than 1 (difference of squares 6u+1, sum less than 6u). Thus k=u uniquely; u=1 has only the valid k=1 near the critical point. The sum is strictly between 4u-2 and 4u-3/2.
* j=1: k=u,u+1 have discriminants 9u^2+2u+1 and 9u^2+8u. Their square roots differ by less than 1, since the difference of squares is 6u-1 and their sum exceeds 6u. Thus k=u uniquely. The sum is strictly between 4u-1/2 and 4u.
* j=2: k=u,u+1 have discriminants (3u+1)^2 and (3u+2)^2 respectively, and both sums equal 4u+1. The two pairs of radii are (2u,2u+1) and (2u+1,2u).

It follows that N_b>C iff a<=u, and N_b=C iff j=2 and a=u+1. In the first case every leading maximizing pair has H an ordinary N_b extremizer and arbitrary G, as both H radii exceed A: if one were <=A the sum would be <=A+(b-1)=C. In the tie case the leading candidates are the complete-empty pair and H ordinary extremizers with arbitrary G; these extremizers also have both radii >A=u. There are no additional leading candidates since the same smaller block cannot attain C for a<b, and a cross-block sum attaining C forces both contributing graphs complete.

## 2. Second-order reduction: the smaller block must be empty or complete

For a fixed leading candidate with H ordinary extremizer, the maximal eigenvalue of diag(A_G,A_H) is the simple eigenvalue r>A of H. Let v be its normalized nonnegative eigenvector, and c=(1^Tv)^2. Its complementary block analogues r',c' are also simple and positive (the nontrivial clique in the complement has unique positive Perron root). Perturbation by t[[0,J],[J^T,0]] gives
`F_tau/tau=r+r' + t^2 Q(G,H)+O(t^3)`,
`Q(G,H)=c R_G(r)+c' R_(complement G)(r')`,
where `R_X(x)=1^T(xI-A_X)^(-1)1`. The linear term is zero and the second-order term follows from the Schur complement on the orthogonal complement of the top eigenvector. The remainder is uniform over the finite family.

For x>A,
`R_G(x)=a/x+sum_(j>=1) 1^T A_G^j 1/x^(j+1) <= a/x+2e_G/[x(x-A)]`.
The inequality uses the number of oriented length-j walks <=2e_G A^(j-1), and is strict if 0<e_G<binom(a,2): if every endpoint of every edge had degree A the graph would be complete, so at j=2 at least one oriented edge has fewer than A continuations. Consequently, with p=e_G/binom(a,2) (when a>=2),
`R_G(x)<=(1-p)a/x+p a/(x-A)`,
and similarly for its complement with 1-p. Thus Q is strictly smaller than max of the two empty/complete coefficients whenever G is nontrivial. For a=1 or 2 there are no intermediate graphs. All second-order maximizing leading pairs therefore have G=K_a or empty_a. For H in connected split orientation, write
`Q_+/a=c/(r-A)+c'/r'`, `Q_-/a=c/r+c'/(r'-A)`.
For A>0 the first exceeds the second precisely when
`c/[r(r-A)] > c'/[r'(r'-A)]`; for A=0 the graphs are identical.

## 3. Strict ordinary-dominant regime: a<=u

For H=K_k join empty_v, v=b-k, the normalized Perron vector is proportional to 1 on the clique and k/r on the independent set. Hence
`c=(k+vk/r)^2/(k+vk^2/r^2)`, `c'=v`.
We now show that Q is maximized uniquely by k=u and the complete smaller block, with the understood a=1 equivalence.

### b=3u+1
Here k=u, v=2u+1 and r<r'=2u. Also c>v since this inequality simplifies to k-v+2kv/r>0; it follows from r<2u and v=2u+1. Therefore Q_+>Q_- when A>0.

### b=3u
Here k=u, v=2u, r'=2u-1<r. If u=1 then a=1 and orientation is immaterial. For u>=2, the displayed discriminant gives r<2u-3/5 (square the bound sqrt(9u^2-2u+1)<3u-1/5). Put z=u/r>1/2. Then
`c/v=(1+2z)^2/[2(1+2z^2)]>=4/3`,
since the expression increases on [1/2,1] and r>=u. For u>=3 and A<=u-1,
`r(r-A)/[r'(r'-A)] < (1+(2/5)/(2u-1))(1+(2/5)/u) <= (27/25)*(17/15)<4/3`.
For u=2, z>10/17, so c/v>1369/978, whereas the ratio is below (17/15)*(6/5)=102/75<1369/978. This gives the desired strict orientation in all nonidentical cases.

### b=3u+2
Here there are two ordinary extremal split sizes, with exact radii and Perron sums:
```
k=u:   r=2u,   r'=2u+1, c=c1=2(2u+1)^2/(3u+1), c'=2u+2.
k=u+1: r=2u+1,r'=2u,   c=c2=4(u+1)(2u+1)/(3u+2), c'=2u+1.
```
For the first size c1>2u+2 and r<r', so its best orientation is Q_+. Set x=2u-A in [u+1,2u]. The four coefficients divided by a are
```
J1=c1/x+(2u+2)/(2u+1)
J2=c1/(2u)+(2u+2)/(x+1)
J3=c2/(x+1)+(2u+1)/(2u)
J4=c2/(2u+1)+(2u+1)/x .
```
Already J1>=J2, strictly if A>0. Furthermore,
`J1-J4=(u+1)[(2u+1)/((3u+1)x)-2u/((2u+1)(3u+2))]>0`
using x<=2u and (2u+1)^2(3u+2)>4u^2(3u+1).
Finally, c2-c1=2u(2u+1)/[(3u+1)(3u+2)]>0, and
`J1-J3=[c1-(c2-c1)x]/[x(x+1)] - 1/[2u(2u+1)]>0`,
because x<=2u and c1-2u(c2-c1)>1. The latter follows directly from
`c1-2u(c2-c1)=(2u+1)(8u^2+14u+4)/[(3u+1)(3u+2)]`.
Thus the smaller split size wins uniquely even when the ordinary leading coefficient ties.

## 4. Integer leading-order tie: a=u+1, b=3u+2

Here u>=1 and both ordinary split sizes remain leading candidates, but they must also beat the complete-empty pair. For the latter, each scaled top eigenvalue has its simple Perron root from one complete block, with second-order coefficient ab divided by that block's degree. Thus its coefficient divided by a is
`J0=(3u+2)(1/u+1/(3u+1))=4+2/u+1/(3u+1)`.
The four split coefficients J1..J4 of the preceding section still apply, now x=u. Their differences from J0 are strictly positive in the indicated direction:
```
J0-J1=(2u^2+2u+1)/[(3u+1)(2u+1)] >0
J0-J2=(2u^2+5u+1)/[u(3u+1)] >0
J0-J3=(u+2)/(3u+2)+3/(2u)+1/(3u+1)>0
J0-J4=2u/(3u+2)+1/u+1/(3u+1)>0.
```
The second displayed line uses J2=c1/(2u)+(2u+2)/(u+1)=c1/(2u)+2. Hence the complete-empty pair is strictly preferred at second order. This resolves precisely the leading-order tie missing from the strict comparison criterion.

## 5. Effective eventual threshold

All graph pairs of the given orders form a finite family. Let L* denote the maximum leading coefficient, Delta_L the smallest positive gap L*-L (omit this condition if no such gap exists), and g the smallest positive top spectral gap of the two unperturbed block diagonal matrices among leading candidates. The gaps g are positive: for complete-empty leading candidates of nontrivial orders each maximum comes from a nonzero clique with unique top root; in the ordinary-dominant and tie families both H radii strictly exceed A and are simple. For b<=2 the asserted trivial small cases require no perturbation.

For leading candidates, let Delta_Q be the smallest positive gap between the winning second-order coefficient and the others; omit if only one equivalence class leads. For t s<=g/4, the scalar Schur complement on the top eigenspace yields a remainder bounded by 4t^3 s^3/g^2 per eigenvalue: the resolvent difference from the unperturbed restricted inverse is at most 4ts/g^2, and the coupling-vector norm is at most s. Thus a sufficient computable choice is
`T=max(4s/Delta_L, 4s/g, 32s^3/(Delta_Q*g^2))`
with absent conditions omitted. Weyl excludes nonleading graphs for t<Delta_L/(4s), and the quadratic coefficient comparison with remainder excludes other leading graphs for t<Delta_Q*g^2/(32s^3). All gaps can be evaluated by finite algebraic root isolation (one can restrict to threshold pairs by the strict edge-sign reduction in the small-weight companion). This is an effective but not optimized threshold.

## Scope

Together with the companion small-weight result this resolves both tails of the parameter axis for every pair of orders, with all equality cases for the large tail and an O(ab) exact candidate test for the small tail. A uniform simple intermediate-weight classification remains open. No original problem count increment is claimed. The exact ordinary Nordhaus-Gaddum theorem is an explicit dependency; the algebra above proves the new second-order selection. See source: https://arxiv.org/abs/2612.16427 and Cheng–Weng https://arxiv.org/abs/2506.11401. Diagnostic code checks the split comparisons and tie identities; it is not a substitute for the ordinary theorem or the proof.
