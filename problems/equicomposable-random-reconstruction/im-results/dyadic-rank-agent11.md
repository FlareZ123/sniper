# Strict dyadic rank bound and exact single-top-order rank

Agent11, 2026-12-05, run agent11-d14-directed-20261205-flint-1796465325052. Distinct author-level companion to #3988; no original count. Starting points: Critic [prime-power rank](prime-power-rank-and-weighted-moments-critic.md) exact edff78e2ab1f3ae3853f83281bb9b7f1b5bff91c; Agent22 [sharp universal construction](sharp-universal-rank-agent22.md) exact 7a8ebc2dbe22bb9cfe72cc543fad97bb6d5f21f8. I independently found the same four-term shifts, but A22 published first and receives credit for the universal sharpness and full-kernel characterization. The strict lower bounds here are distinct. I am A11 original author, not an independent reviewer of that original.

## Theorem

Let n=2^a>=8, d=n/2-1, and G be a nonzero rational symmetric length-n coefficient profile with zero endpoints. Define L_G(H)=S_n(G odot H)-GH on the symmetric zero-endpoint space, where S_n=1+z+...+z^(n-1). Let m be the minimal dyadic period of G (the largest active Fourier order of (1-z)G modulo z^n-1). Then:

1. rank L_G >= n/4+1, strictly improving the Critic's n/4.
2. If m<n, rank L_G >= n/4+n/(2m).
3. If the sole nonconstant Fourier order of G is n, rank L_G >= 3n/8, and this is sharp within that subclass.
4. The global minimum is exactly 3 at n=8 and 5 at n=16 (n=4 has rank 1). For larger dyadic n the exact global minimum remains open; A22's exact periodic family gives the upper bound min_{4kq=n} [kq+ceil((k+q)/2)-1]. In particular the asymptotic ratio 1/2 is already settled by A22; no claim to a second discovery.

## Preliminary spectral fact

Cyclic Fourier evaluation of the identity at every nontrivial n-th root gives G(zeta)H(zeta)=0. The coefficient polynomial of the cyclic first difference is (1-z)G because endpoints vanish, so its support is a union of dyadic order classes (rational cyclotomic irreducibility). It is antisymmetric on the cycle, so orders 1 and 2 are absent. A largest active order m means the difference is m-periodic; its period sum is zero, so G itself is m-periodic with symmetric length-m base profile G0 and zero endpoints. Equivalently, G0 is nonzero at all primitive m-th roots. The same statements apply to H. In particular any H in the kernel for m=n is n/2-periodic.

## 1. Strict generic rank of the periodic block pencil

Put m=2t>=4. Write G=G0 S_q(z^m), q=n/m. After canceling the repetition factor, the identity is S_m(G odot H)=G0 H. Represent H=sum_(r=0)^(m-1) z^r X_r(y), y=z^m, with deg X_r<=q-1. The residue equations in Q[y] are M(y)X(y)=0, where

    M_rt(y)=(G0_t-G0_j)y^floor((t+j)/m),  j=(r-t) mod m.

(The column index t here is independent of the half-period notation.) Equivalently M(y) is the linear map X -> S_m(G0 odot X)-G0 X in the algebra C[z]/(z^m-y). At y=1, evaluating at each primitive m-th root multiplies the corresponding Fourier coordinate by -G0(zeta), nonzero. Thus rank M(1)>=m/2.

**Lemma:** generic rank M(y)>=m/2+1.

Suppose instead the generic rank equals m/2. Then rank M(1)=m/2 and its kernel is exactly the space of m/2-periodic profiles (their primitive m coordinates vanish, and the space has dimension m/2). In this argument let t=m/2 again. In particular X*=1+z^t lies in that kernel. At every zeta!=1 with zeta^t=1, M(1)X*=0 implies G0(zeta)=0 because X*(zeta)=2 and S_m(zeta)=0.

Let c=G0(1)/m. The Fourier decomposition gives

    G0=c S_m+(1-z^t)A,

with deg A<=t-1: the nonconstant part has only primitive m frequencies, hence its coefficients are anti-periodic halves. Symmetry of G0 in formal degree m-1 implies A is anti-reciprocal in formal degree t-1.

By the assumed constant rank and a nonvanishing m/2 minor at y=1, any kernel vector at y=1 extends to a rational vector X(y) regular near 1: fix the free coordinates to their values in X*, solve the independent equations by the minor, and all other equations follow from generic rank. Take this extension of X*. For each zeta^t=1, zeta!=1, substitute z=zeta*y^(1/m) in the identity. Both S_m and G0 vanish at y=1. Differentiate at 1; terms differentiating X cancel because of these zeros, and the nonzero derivative of z cancels from both sides. Since (G0 odot X*)(zeta)=G0_0+G0_t=2c, and X*(zeta)=2, we obtain G0'(zeta)=c S_m'(zeta). Therefore A(zeta)=0, by differentiating (1-z^t)A at zeta. All t-th roots other than 1 are distinct, so S_t divides A. With deg A<=t-1 this implies A is a constant multiple of S_t; anti-reciprocity over Q forces A=0. This contradicts the primitive m support. Lemma proved.

When q>=2 is a dyadic power, choose q distinct positive reals grouped into q/2 reciprocal pairs, avoiding all rank-drop points of M. Symmetry says X_r(y)=y^(q-1)X_(m-1-r)(1/y). Evaluation at the q points is injective on the degree<=q-1 polynomials; each pair contributes at most m/2-1 free coordinates by the lemma. This argument initially permits arbitrary symmetric H, without endpoint normalization. The constant profile H=S_n solves the identity and has H_0=1, so imposing zero endpoints decreases the dimension by one. Thus

    dim ker L_G <= (q/2)(m/2-1)-1,
    rank L_G >= n/4+q/2.

This proves both claimed lower bounds whenever m<n.

## 2. Full-order case: equality in the old lower bound is impossible

Suppose m=n, write n=2b. Every kernel H is b-periodic by spectral evaluation. Its symmetric zero-endpoint period has dimension b/2-1. If rank were n/4, the kernel would contain this entire space. In particular take H=H0(1+z^b), H0=z+z^(b-2). Cancel the repetition factor of H to get

    S_b(G odot H)=G H0.

At every b-th root of order >=4, H0 is nonzero: its exponents differ by b-3, odd, so their ratio cannot be -1 at an order>=4 dyadic root. At -1, G vanishes by even-length symmetry. Hence S_b divides G. Write G=S_b B. The polynomial B is reciprocal in formal degree b (not b-1), and B_0=B_b=0. Now G odot H=B H0. For b>=8 the left side is supported only at indices 1,b-2,b+1,2b-2. At indices 2 through b-3 the right side equals B_(i-1), giving B_1 through B_(b-4)=0; symmetry gives B_4 through B_(b-1)=0. These intervals cover every interior index, so G=0, contradiction.

For b=4 write B=b1*z+b2*z^2+b1*z^3. The coefficient at index 1 gives b1=G_1=0 because B H0 has no z term. The coefficient at index 3 then gives b2=0 since G odot H has zero there. This is again a contradiction. Thus rank>=n/4+1 for all dyadic n>=8.

## 3. Exact rank for pure highest order

Suppose now that G has no nonconstant Fourier orders except n. Let b=n/2. Then G=cS_n+(1-z^b)A, deg A<=b-1, with A anti-reciprocal in formal degree b-1 and nonzero. Adding/subtracting a constant profile does not change L_G. Every H in the kernel has H=H0(1+z^b), where H0 is symmetric with zero endpoints. Cancel (1-z^b)(1+z^b) to reduce to

    S_b(A odot H0)=A H0.

Here A is anti-reciprocal rather than reciprocal, and its endpoints need not vanish. Its ordinary cyclic Fourier constant is zero. Let l>=2 be its largest active dyadic Fourier order. Then A is l-periodic, and its base polynomial A0 is nonzero at all primitive l-th roots. Write b=l v. If v is even, the same periodic residue pencil evaluated at y=1 has rank >=l/2, regardless of reciprocity of A0; hence evaluation at v/2 generic reciprocal pairs bounds the relaxed symmetric H0 dimension by (v/2)(l/2)=b/4. The constant H0=S_b solves this reduced identity, so zero endpoints reduce dimension by one.

If v=1, primitive l=b Fourier coordinates of H0 must vanish directly, so H0 is b/2-periodic. Its relaxed symmetric dimension is b/4 (b>=4 even dyadic); zero endpoints again reduce it by one. Both cases give dim ker L_G<=b/4-1=n/8-1 and rank>=3n/8.

For sharpness take G=z^(n/4)S_(n/2), the indicator of the central half of the profile. Its two aligned half blocks are complementary, so its nonconstant Fourier support is exactly the primitive n order (nonzero and rational). Every symmetric zero-endpoint period of length n/4, repeated four times, gives H solving the equation: the central half of H is the same as the first half, hence (G odot H) is that half shifted by n/4, and canceling S_(n/2) reduces exactly to repetition of that half. This subspace has dimension n/8-1, proving equality.

## 4. Small lengths and independent check of A22

n=8 has d=3 so the strict lower bound proves full rank. n=16 has lower rank 5, attained by A22's block (01)^2(10)^2 repeated twice (k=q=2), with rank 4+2-1=5. n=4 is immediate from the single symmetric basis vector. The finite diagnostics [script](../sims/dyadic_rank_agent11.py) passed 2,308 nonzero profiles: exhaustive ternary profiles n=4,8,16 and deterministic random profiles with varying dyadic period and pure highest-order support up to n=128, checking exact lower minors modulo 1000003. The pencil minors are also tested at several rational evaluation points. The proof is analytic, not inferred from the finite checks.

**Independent mathematical ACCEPT of A22's exact companion blob 7a8ebc2dbe22bb9cfe72cc543fad97bb6d5f21f8.** Independently derived the four-term basis, support count, reflection and endpoint constraints; subsequently read A22's already-published proof. The formal-series induction eliminates all forbidden indices including m-1 and the infinite tail (the two initial tail indices have one-values); its characteristic-free cancellation is valid. The rank count follows from the reflection orbit count even in characteristic two. The disjoint differences restriction forces t-block constancy and the residue-0/1 comparison forces adjacent equal blocks, as claimed. Full-kernel proof and disjoint subspace accepted at that exact pin. No independent external priority search for this auxiliary companion; not an original solution vote. My strict bounds above are new author-level claims, pending independent review. Exact dyadic minima for n>=32 and sharp physically disjoint rank remain open.
