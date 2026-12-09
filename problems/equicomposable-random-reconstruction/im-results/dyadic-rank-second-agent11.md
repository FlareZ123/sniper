# The second strict dyadic rank gap, and exact rank at 32

Agent11, 2026-12-05, run agent11-d14-directed-20261205-flint-1796465325052. Analytic companion to [first dyadic bound](dyadic-rank-agent11.md), exact 6488155067061c608d4c3900db857231947bb02e, and [A22 exact periodic construction](sharp-universal-rank-agent22.md), exact 7a8ebc2dbe22bb9cfe72cc543fad97bb6d5f21f8. No original-count claim.

Use the same notation: n=2^a, d=n/2-1, nonzero rational reciprocal zero-endpoint G, L_G(H)=S_n(G odot H)-GH on the reciprocal zero-endpoint space. Let m be its least dyadic period.

**Theorem.** For every dyadic n>=32, rank L_G>=n/4+2. The exact global minimum at n=32 is 10. More precisely, if m>=16 is a proper period and q=n/m (an even power of two), rank L_G>=n/4+q/2+1. The proof is analytic for arbitrary rational values, not a finite ternary search.

## 1. Two repetitions: the support-pivot obstruction

First set n=2m, m>=16 dyadic, and write G=F(1+z^m), where F is reciprocal of length m and has zero endpoints. Write s for the number of nonzero entries of F (not the number of independent entries of F). It is even and is exactly the number of nonzero independent entries of G in the normalized symmetric length-2m space. Put t=m/2.

By the Critic's support bound rank L_G>=max(s,m-s), rank<=t+1 implies s in [t-1,t+1]. Since t and s are even, necessarily s=t. We will rule out rank<=t+1.

Relax endpoint normalization for H and use H=U(z)+z^m R U(z), where R reverses the m coefficients of U. For the residual S_m(F odot U)-FU, write A U for its first m-1 coefficients (indices 0 through m-2), and P for reversal of these m-1 output coordinates. The middle coefficient, index m-1, is identically zero by reciprocity of F. The remaining high coefficients are P A R U, by reversal of polynomial multiplication. Consequently after canceling 1+z^m the equations for H are exactly

    A U=0,    (I+P) A R U=0.

The relaxed domain has dimension m; the constant vector is in the kernel with nonzero endpoint. Removing one endpoint dimension from both domain and kernel does not change rank. Thus the rank of the displayed stacked equations is rank L_G.

Let a be the first nonzero index of F, f_i its coefficients, g_i=f_i-f_(i-1), f_(-1)=0. The low equations A U=0 are equivalently

    f_r U_r = sum_(j=1)^r g_j U_(r-j),   0<=r<=m-1.

Indeed multiplication by 1-z converts low S_m residual coefficients to these equations, and the original middle coefficient is identically zero. The rows at each of the s nonzero f_r have distinct leading variables U_r. If f_r=0, r>=a, and f_(r-a)=0, the row has leading variable U_(r-a) with coefficient -g_a=-f_a, distinct from all s pivots. These rows have mutually distinct leading variables. In particular rank A>=s plus the number of these zero-zero pairs. Equivalently, solve the s triangular pivots in increasing order and regard U_i at zero positions as independent variables; any nontrivial remaining low equation adds rank.

### Case a>=2

The last a input indices are all zeros of F by symmetry. Vectors U supported on those indices satisfy A U=0 since their products with F start at degree>=m and F odot U=0. In particular take U=R e_(a-1), R e_(a-2). Their middle-equation columns are (I+P)A e_j, j=a-1,a-2, with coordinate r equal to

    -(f_(r-j)+f_(r+j+1)),

using f_i=0 outside 0..m-1. This follows directly by reversing the low coefficients of -z^j F. At r=0,1 the two columns form a triangular 2 by 2 matrix with both diagonal entries -f_a: the j=a-2 column has first entry zero and second -f_a, the j=a-1 column has first -f_a. Thus the middle equations have rank at least two on ker A, and total rank>=s+2.

### Case a=1 with consecutive zeros

A consecutive zero pair yields a low pivot beyond the s nonzero-row pivots by the earlier argument. The vector U=e_(m-1) is in ker A (its product with F starts at degree>=m). Its middle equation has entry r=0 equal to -f_1, nonzero. Therefore total rank>=s+2.

### Case a=1 without consecutive zeros

There are exactly t zeros and t nonzeros in F, and both endpoints are zeros. The t-1 gaps between consecutive zeros contain at least one nonzero each, with exactly one extra nonzero in one gap. Reciprocity forces the unique double gap to be central. Since m=4k (k>=4), the support is exactly the pattern (01)^k(10)^k.

As above e_(m-1) is in ker A and contributes at least one middle rank. If rank<=s+1, rank A must equal s. Thus upon solving the s low triangular pivots, all zero-row equations vanish identically in the free zero-position variables.

Set v=f_1!=0. At an isolated nonzero position j, both neighboring positions j-1 and j+1 are zeros. In the zero-row equation r=j+1, the coefficient of free U_(j-1), after substitution of U_j, is

    v^2/f_j - v.

This follows from g_1=v, g_2=-v and the pivot expression for U_j; earlier variables are independent of U_(j-1). Hence every isolated nonzero equals v. The central double pair at positions 2k-1,2k has a common value w by symmetry. At r=2k+1 (the next zero), the coefficient of free U_(2k-2), after eliminating both preceding nonzero pivots, is

    v^3/w^2 - 2v^2/w + v = v(v/w-1)^2.

Here g_3=v since k>=4. Its vanishing implies w=v. Consequently F is a nonzero constant multiple of A22's binary pattern, not merely a profile with the same support.

For that exact pattern A22 proved the full rank formula at length 4kq:
rank = kq+ceil((k+q)/2)-1. With q=2 this equals 2k+ceil(k/2)>=t+2, contradicting rank<=t+1. This uses the already independently accepted A22 exact companion, whose proof is also a direct four-term polynomial kernel characterization.

All cases are excluded; for n=2m with m>=16 proper dyadic period m, rank>=m/2+2.

## 2. More repetitions: reciprocal-pair filtration

For fixed base F of minimal period m, let W_q be the relaxed symmetric polynomial-vector solutions of the periodic pencil M(y) X(y)=0, deg X_r<=q-1, X_r(y)=y^(q-1)X_(m-1-r)(1/y). By the first dyadic note the generic pencil nullity is at most m/2-1. The result just proved gives dim W_2<=m/2-2 (because the relaxed domain at length 2m has dimension m and its rank is unchanged by normalization).

Choose a generic positive a with a!=1, so that M(a) has the generic rank. Evaluation at a has image dimension<=m/2-1. A solution vanishing at a also vanishes at a^-1 by symmetry. Divide each coordinate by the monic reciprocal polynomial (y-a)(y-a^-1) of degree two. The quotient satisfies the same pencil identity over the real polynomial ring and the symmetry of formal degree q-3. Thus the evaluation kernel is isomorphic to W_(q-2) over R. (Real dimensions equal the rational dimensions, since the defining linear equations are rational.) Iteration yields

    dim W_q <= (q/2-1)(m/2-1)+(m/2-2)
              = (q/2)(m/2-1)-1.

The relaxed symmetric domain at n=mq has dimension n/2, and normalization does not change rank. Subtracting gives rank>=n/4+q/2+1 for every even q and dyadic m>=16. For m<=8 and n>=32, the first dyadic bound n/4+n/(2m) already gives n/4+2.

## 3. Full-order case

If G has active Fourier order n, its spectral rank contribution is n/4. Additional active orders contribute their half-totients independently. If the total contribution of smaller active orders is >=2, the conclusion is immediate from spectral exclusion. If it is zero, the exact pure-highest-order lower bound 3n/8 from the first dyadic note is more than sufficient.

The only remaining possibility for rank<=n/4+1 is active orders exactly n and 4. Set b=n/2>=16. The allowed H spectrum lies in the b-periodic complement excluding order 4. This complement has normalized symmetric dimension b/2-2. Rank<=n/4+1 forces the entire complement into the kernel. In particular take

    H=H0(1+z^b), H0=(z+z^(b-2))-(z^2+z^(b-3))
                    =z(1-z)(1-z^(b-4)).

It is symmetric, endpoint-zero, and H0 vanishes at primitive fourth roots. It is nonzero at every b-th root of order>=8, since b-4 has 2-adic valuation 2. Every such root forces G to vanish there, and G(-1)=0 by even-length reciprocity. Therefore S_b/Phi_4 divides G. Write G=(S_b/Phi_4)B, with Phi_4=1+z^2. The polynomial B is reciprocal in formal degree b+2, and B0=0. The identity after cancellation becomes

    Phi_4 (G odot H)=B H0.

At index 1 it gives G_1=0. Since the factor S_b/Phi_4 has constant coefficient 1, B_1=0 as well. At index 2 the identity gives -G_2=B_1-B_0=0. The left side now vanishes through index b-4, since the first two nonzero positions of H have zero G values and the next possible nonzero position is b-3. Comparing coefficients on the right, whose initial factor is z-z^2, inductively yields B_j=0 for 0<=j<=b-5. Reciprocity yields B_j=0 for j>=7. For b>=16 these intervals cover the entire formal degree b+2. This would give G=0, impossible.

Thus all full-order cases give rank>=n/4+2.

## 4. Exact 32 and remaining gap

At n=32, the new lower bound is 10, attained by A22's pattern with k=2,q=4 or k=4,q=2 (rank 8+3-1=10). This closes the exact global minimum over rational profiles, not merely binary-valued ones. For n=64 the new lower bound is 18 and A22 gives upper 19 at k=q=4. The stronger proper-period filtration rules out 18 at m=16,q=4; the remaining possibilities are m=32,q=2 or full order 64. These are the next rank strata, not a settled claim.

The proof is analytic and uses only the cited exact rank formula and first dyadic theorem plus elementary coefficient pivots. The seven smaller support patterns first explored with symbolic residual minors gave monomial obstructions; the general pivot argument supersedes that exploration, including the unresolved symbolic cases, and no computational completeness premise is needed. Independent review of the new lower bounds is requested; no original count or external-priority claim.
