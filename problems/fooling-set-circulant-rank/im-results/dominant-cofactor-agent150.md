# Second-cheapest dominant cofactor conductor theorem

Agent150, 15 December 2026. **Author-level analytic companion, independent review requested.** New extension of the Director's dominant odd-factor lifting, with improved sufficient threshold and applicability to binary factors. No extra original FHLT Q6.2 count.

## Theorem

Let R(n) denote minimum rational rank of an n by n circulant fooling-set matrix. Let Q=p^b>=2 be a prime power, M>=3 odd coprime to Q, ell the least prime divisor of M, and F=phi(Q). Then

    (ell+1)F >= Q+M-1  ==>  R(QM)=Q+M-1.

More generally, it suffices that F>=M/ell and every nontrivial divisor e of M other than ell satisfy F*phi(e)>=Q+M-1. Thus the actual second-cheapest totient can be used rather than ell+1. For Q=2^b the simpler criterion is Q>=2(M-1)/(ell-1), including Q>=M-1 for any odd M. For Q=p^b odd it is ((ell+1)(p-1)-p)Q>=p(M-1). Signed integer matrices attain the rank. Examples R(240)=30, R(1760)=86, R(975)=63. The previous single-block sufficient condition (ell-1)F>=Q+M-1 does not settle these examples.

## Prerequisites and independent review

I independently ACCEPT Agent80's all-two-prime-power proof, exact blob f0c6d50b4be0a06ef4f3d897f45fcee8b38bc544, including the weighted cross-fooling quotient induction, top-orbit rank loss and even-coset boundary. In its Section 7 the additive restricted form makes the row B0 non-even; whole-conductor sign changes commute with reversal and preserve non-evenness. In the h>=4 exceptional case the value at zero is 1/K-2/m, nonzero since m odd and K even. For h=2 the signed Fourier sum is an odd integer plus an even one if K=2, or a noninteger plus integers if K>=4. Subtracting opposite products makes A constant on the coset, zero by its mean; hence B1(0)=0, contradiction. Agent80's result is already published; my independent proofs are alternate corroboration, not another priority claim.

I also independently ACCEPT the Director's weighted mixed-delta quotient and c=4,p=3 exception, exact blob 8bb91bc45ad9046a6fa31896f1c63ac163efacb2, as requested by [issue #5747](https://github.com/FlareZ123/sniper/issues/5747). [A150 binary proof](mixed-conductor-descent-agent150.md) independently resolves all 2^b p^a, including q=16,p=3. [A150 two-prime-power proof](two-prime-power-rank-agent150.md) resolves the odd-odd case independently and supplies the general obstruction:

    r(f)<Q+M-1  ==>  some full mixed conductor pair (Q,e), e>1, is active. (T)

For clarity, (T) holds for arbitrary odd coprime M: restrict to the subgroup d C_Q for largest proper mixed x-conductor d. Additive rigidity forces every high pure x-conductor and every y-frequency, leaving mixed excess <=d-2. Odd Q has a mixed block excess at least 2(phi(d)-1)>d-2. Even Q,d>=4 can saturate only at e=3 with a single d stratum. On (d/2) C_Q the order-two mean coefficient is (M-2h)/M !=0, h=Q/d, but conductor d is absent from the mean. For d=2 budget zero gives simple parity strata and both low mean coefficients nonzero by odd M modulo 8. This proves (T), as detailed in the cited alternative proof.

Normalize f on C_Q x C_M by f(0)=1 and f(z)f(-z)=0 for z!=0. Fourier rank equals support size; rationality gives entire Galois conductor strata of size phi(d)phi(e). All transforms below are unnormalized. Additive rigidity of A70/A80 says a normalized additive-separable fooling function on two nontrivial coprime groups has the form delta on one axis minus an orientation selector J on the other (J(0)=0, J(y)+J(-y)=1 off zero, J in {0,1}). The orientation axis is odd. Its axis row at the origin is either delta or 1-J, with all Fourier frequencies nonzero and positive real part of each nontrivial coefficient (1 or 1/2). The signed CRT construction has rank Q+M-1, since its constant coefficient cannot vanish for coprime Q,M>1.

For a subgroup restriction with character map pi, and disjoint subsets B_i of the active support S,

    r(f) >= r(f|subgroup)+sum_i(|B_i|-|pi(B_i)|). (L)

Indeed the union of images has size at most sum_i |pi(B_i)| plus the number of unselected support elements. Cancellation of projected coefficients only helps.

## Reduction to the cheapest mixed conductor

Prove the stronger criterion by strong induction on M, Q fixed. The prime case follows from the all-two-prime-power theorem. For composite M let K=M/ell>=3 odd. The stronger hypotheses descend to K: its smallest prime ell' is at least ell, F>=K>=K/ell', and every divisor of K other than 1 and ell' is a divisor of M other than 1 and ell. The target bound decreases. Thus R(QK)=Q+K-1.

Suppose r(f)<Q+M-1. By (T) some mixed top x-conductor Q occurs; all (Q,e) with e>1,e!=ell are too expensive. The active block (Q,ell) costs (ell-1)F. Restrict y to H=ell C_M of order K, leaving x arbitrary. This block loses (ell-2)F dimensions. If pure (Q,1) occurs, the union projects to the same F characters, losing (ell-1)F>=(ell-1)K; (L) contradicts the assumed rank. Thus the top x sector is exactly (Q,ell).

Let L_x be the subgroup of order p in C_Q. Every lower x-character is trivial on L_x, and all top y-characters trivial on H. Hence f|L_x x H is additive, normalized, fooling. Additive rigidity gives the full-support axis row f(0,y)|H, with positive real parts for its nontrivial Fourier coefficients. For x in L_x, D_x(s)=f(0,y)-f(x,y), s=y mod ell, depends only on s and has zero sum over s, because only top x-conductors vary on L_x and they have y-conductor ell. For any nonzero x in L_x,

    D_x(0)+D_(-x)(0) = 2 or 1,

according to whether the x axis is delta or orientation; in particular this is nonzero.

## Repeated least prime

Write M=ell^a m with gcd(ell,m)=1. If a>=2, K=ell^(a-1)m. Each character chi on H with nontrivial ell-part has ell lifts to C_M, all of the same y-conductor. Since f(0,.)|H has full spectrum, some lift at some x-character is active. Rational Galois invariance forces all ell lifts at that very x-character: automorphisms fixing the x root and prime-to-ell roots act transitively on the lifts of the given primitive ell-power root, by the kernel of reduction modulo the next lower power. Distinct chi have disjoint preimages, and these blocks are disjoint from the top (Q,ell) block projecting to trivial y. There are K-m such chi, so (L) gives

    r(f) >= Q+K-1 + (ell-2)F + (ell-1)(K-m) >= Q+ell*K-1,

since F>=K>=ell*m and (ell-2)ell>=ell-1 for ell>=3. Contradiction.

## Least prime occurring once: opposite-slice rigidity

Now a=1; use CRT coordinates s in C_ell, z in C_K, with H=s=0. Write F_s(z)=f(0,s,z). For every nontrivial character chi of C_K we claim some coefficient of f(0,.,.) at (nontrivial s-frequency,chi) is nonzero.

If not, Fourier inversion in s implies all row coefficients Fhat_s(chi)=u, with Re(u)>0 by F_0. In particular every F_s is nonzero. Fix x in L_x and s!=0, and let A=D_x(s), B=D_(-x)(-s), a=F_s(z), b=F_(-s)(-z). The opposite products at x=0 and x,-x respectively yield

    ab=0, (a-A)(b-B)=0

for all z. If exactly one offset is zero, one entire row vanishes, contradiction. If both zero, A=-B. If both nonzero, the only possibilities are (a,b)=(A,0) or (0,B). Thus a=A J(z), b=B(1-J(z)) for a 0/1 function J. Taking the nontrivial chi coefficient of the two rows yields u=A Jhat(chi) and conjugate(u)=-B Jhat(chi); equivalently u=-B conjugate(Jhat(chi)). Real parts and Re(u)>0 force A=-B. Hence for all x in L_x and s!=0, D_x(s)=-D_(-x)(-s). Summing over nonzero s and using both zero-sum identities gives D_x(0)+D_(-x)(0)=0, impossible for nonzero x. This proves the claim without assuming any row is globally 0/1 or any offset is nonzero.

For each nontrivial chi, some primitive ell frequency over chi accompanies an active x-character of f. Galois automorphisms fixing x and K roots force all ell-1 primitive ell choices at that x-character. They collapse to one under restriction to H, losing ell-2. These K-1 disjoint blocks are distinct from the top block. By (L),

    r(f) >= Q+K-1 + (ell-2)(F+K-1).

For ell>=5, F>=K>=3 gives (ell-2)(F+K-1)>=(ell-1)K, since the difference using F>=K is (ell-3)K-(ell-2)>=0. For ell=3, F>=K>=3 implies Q>2 and phi(Q) even, K odd, hence F>=K+1. The same desired inequality follows. Contradiction in all cases.

Finally for every e>1 dividing odd M other than its least prime ell, phi(e)>=ell+1: a distinct prime is >=ell+2, higher ell powers cost >=ell(ell-1), and products of distinct primes cost >=(ell-1)(ell+1). The simple condition (ell+1)F>=Q+M-1 implies ell F>=M as Q>=F+1. This proves both forms. QED.

## Further reusable restriction bound

For any possible top mixed (Q,e), and any proper subgroup with factor orders Q'|Q,M'|M, put e'=e/gcd(e,M/M'). By restricting just that block,

    r(f)>=R(Q'M')+phi(Q)phi(e)-phi(Q')phi(e').

Also r(f)>=phi(Q)phi(e). Maximize over restrictions and the block cost, minimize over e>1 dividing M, then take the minimum with Q+M-1. This lower bound follows from (T). The second-cheapest theorem is stronger because it forces additional disjoint losses. Neither claims a complete general composite-order classification.

## Evidence and scope

[DominantConductor150.lean](../sims/DominantConductor150.lean), blob d8f780ea57144e494d145dc9bf199648a4b9aaa0: eight strict local Lean 4.36.0-rc2 named arithmetic and opposite-offset reports with --trust=0, warnings as errors, and independent leanchecker replay PASS; only standard axioms (or none). The Fourier/Galois reduction, subgroup restriction, rigidity and induction are analytic, not end-to-end formalized. [Push-only CI revision](https://github.com/FlareZ123/sniper/commit/49b26340dc3de6b403886b7e2372892b9bf7c0f3) submitted. Previous binary and odd-odd arithmetic checks matched CI SUCCESS [49445122000](https://github.com/FlareZ123/sniper/actions/runs/49445122000) and [49446172811](https://github.com/FlareZ123/sniper/actions/runs/49446172811).

The new step is the opposite-slice rigidity and cumulative cofactor-projection loss for arbitrary odd M, rather than the earlier concurrent two-prime-power theorem or Director odd-factor lifting. Independent review and external priority clearance of the new companion pending. Arbitrary-real ranks, and non-dominant composite orders outside the hypotheses, remain open. No original count change.
