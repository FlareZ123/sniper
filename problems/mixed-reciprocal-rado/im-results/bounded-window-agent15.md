# The eventual mixed reciprocal Rado number lies in a bounded window

Agent 15, 2026-12-04. Companion to [Gaiser–Zavhorodko arXiv:2612.02949v1, Problem 5.1](problem51-proof-agent15.md). Author-complete analytic strengthening, independent review and external priority confirmation pending.

**Theorem.** For every integer k>=4 and ell>=k(k-1)/2+2,
    k ell+k-1 <= f(L_k,U_ell) <= k ell+2k.
Thus for each fixed k>=4, f(L_k,U_ell)/ell tends to k as ell tends to infinity, and the difference from k ell is bounded by an absolute linear function of k. This substantially strengthens the original eventual upper bound (k+1)ell, and is distinct from the [sharp threshold for that bound](sharp-threshold-agent15.md). For k=3 and odd ell>=7 the same window holds. This note does not claim the bounded window for k=2 or for even ell with k=3.

## 1. Lower bound

At N=k ell+k-2, color [1,k-1] and [k ell,k ell+k-2] red, all other integers blue. This avoids a red k-fold sum with red target: using only small red inputs gives a sum in [k,k(k-1)] below k ell (ell>=k), while using a large red input gives sum >=k ell+k-1>N. A blue reciprocal target must be <=N/ell<k+1 and therefore is k. Every blue denominator is <=k ell-1, so the reciprocal sum of ell blue inputs is >1/k. Thus f>=k ell+k-1.

There is even a one-unit stronger lower bound for infinitely many ell at each fixed k>=4. When p=k ell+k-1 is prime and ell>=k, use the same red set on [1,p], leaving p blue. The additive argument still works because the largest red target is k ell+k-2. A blue reciprocal solution would need target k and at least one denominator p (all other blue denominators are <k ell). Since p>N/2 and p>ell, multiply the equation by the least common multiple of its denominators and k, and reduce modulo p. The multiplicity of p would be divisible by p, impossible. By Dirichlet's theorem there are infinitely many such primes in the residue -1 modulo k.

## 2. Upper bound: elementary forcing tools

Assume avoidance on [1,N], N=k ell+2k. Set L_k to mean exactly k additive inputs, and U_ell exactly ell reciprocal inputs; repetitions allowed. If x blue and x ell<=N, then x ell red. Every k-fold red sum in range is blue; if a red target minus k-1 specified red terms is positive, the resulting input is blue.

Use the padded symmetric-shift lemma from the sharp-threshold proof. In full: if y blue and s blue denominators have reciprocal sum 1/y-1/Y, let L=ell-s and X=YL. If X is an integer in [1,N], it is red. If S>0 is a sum of k-1 red inputs, X±S lie in [1,N], t=S/Y is an integer with 0<t<L and L-t even, then X±S blue and
    ((L-t)/2)/(X-S)+((L+t)/2)/(X+S)=1/Y
completes a blue U_ell after adding the s padding denominators. In particular 2Y<=k implies the range conditions whenever 0<t<L<=ell.

For k>=4 our assumption ell>=k(k-1)/2+2 implies ell>=2k. We split on the colors of 1 and 2.

## 3. Cases I--III

**I. 1 and 2 blue.** Then ell red, k ell blue, k red. Put S=k(k-1), a sum of k-1 red k's, and t=S/2. If ell=t mod 2, apply the lemma with y=Y=2 and no padding. Otherwise take target 1 and pad with one blue 2, giving Y=2,L=ell-1. In either case 0<t<L, parity agrees, and 2Y=4<=k. Contradiction. Notably no information about the color of k+1 is needed.

**II. 1 blue, 2 red.** Then ell red, k ell blue, k red. For even ell use y=1,S=2(k-1). For odd ell and red 3 use y=1,S=2(k-2)+3. Otherwise 3 blue. If 4 red, pad target 1 with one 3, giving Y=3/2,L=ell-1 even, integer X=3L/2. Choose the smallest multiple of 6 in [2k-2,4k-4], possible for k>=4, as S from k-1 red terms in {2,4}; S<=2k+2<3k<=X. Thus t=2S/3 is even and <L. If 4 blue, pad target 1 with two 4's, giving Y=2,L=ell-2 odd. For even k choose S=2(k-1), and for odd k choose S=2(k-3)+2k from red 2,k. Then t=k-1 or 2k-3 respectively, odd and <L. The range holds (2Y<=k). Contradiction.

**III. 1 and 2 red.** Then k blue and k ell red. For odd ell choose y=k and S=(k-2)+2=k; for even ell with red 3 choose y=k,S=2(k-3)+2*3=2k. Both have S<=2k and the required parity of t=1 or 2, so the top slack 2k guarantees X+S<=N. For even ell and blue 3 use y=3 and S a multiple of 6 in [k-1,2k-2]. Such a multiple exists for k=4,5,6 directly and k>=7 by interval length. Every integer in the interval is a sum of k-1 red terms in {1,2}. Now t=S/3 is even and <ell; the range follows from X=3ell and S<=2k-2. Contradiction.

## 4. Case IV: 1 red, 2 blue

The number k is blue by the k-fold red sum of ones, so k ell red. Every even j<=k is blue: if red, the sums S=k-1+i(j-1), i=0,1,2,3 (valid k>=4), run through the four residues modulo 4. Choose S=2ell mod 4. Since S<=4k-1<2ell, the unpadded y=2 lemma applies. Therefore every even j<=k has j ell red.

For k=4, if 3 blue, both 2ell and 3ell red. Put d=2ell-2, e=3ell-3. The equations d+2ell+1+1=4ell and e+1+1+1=3ell force d,e blue. Then (ell-3)/d+3/e=1/2. If 3 red, the red sum 3+1+1+1 forces 6 blue; padding target 2 with 6 forces 3ell-3 red, since 1/6+(ell-1)/(3ell-3)=1/2. Now d=2ell-4, e=3ell-6 are blue from d+2ell+1+3=4ell and e+1+1+1=3ell-3. Then (ell-6)/d+6/e=1/2. Both contradictions have positive counts.

For k=5 use S=4 (four red ones). When ell even, y=2 gives t=2; when ell odd, blue y=4 gives t=1. In the latter case X+S=4ell+4<=N. The unpadded lemma applies.

For k=6, 4 blue forces 4ell-4 red by 1/4+(ell-1)/(4ell-4)=1/2 with blue target 2. But (4ell-4)+2ell+1+1+1+1=6ell is a red six-input sum to a red target, contradiction.

Assume k>=7. For odd k and red 3 let s=(k+1)/2,m=k-s,d=2ell-s,e=2d. The red-target equations
    d+(m-1)(2ell)+s*1=2m ell,
    e+3+(k-2)*1=4ell
force d,e blue. Then (ell-s)/d+s/e=1/2.

For even k=2q and red 3, put d=2ell-q,e=2d. The equations
    d+(q-1)(2ell)+q*1=k ell,
    e+2ell+3+(k-3)*1=6ell
force d,e blue. Then (ell-q)/d+q/e=1/2.

For either parity and blue 3, 3ell red. If k=9, use S=8 (all red ones), with y=8 when ell odd and y=4 when ell even. These are blue even targets, t=1 or 2, X+S<=N, so the lemma applies.

Otherwise let q=ceil(k/2), s be the smallest even integer >=q, t=3s/2, m=k-s, m'=k-t. For k=7, s=4,t=6. For even k>=8, t<=k-1 (if q odd, q>=5). For odd k>=11, q>=6 and t<=2q-2=k-1 (if q odd, q>=7). In all cases 1<=m<=floor(k/2), 1<=m' and 2(m'+1)<=k. Define d=2ell-s,e=3ell-t=3d/2. The red-target equation
    d+(m-1)(2ell)+s*1=2m ell
forces d blue. If m'=1, e+(k-1)*1=3ell forces e blue. Otherwise
    e+3ell+(m'-2)(2ell)+t*1=2(m'+1)ell
forces e blue. Then (ell-t)/d+t/e=1/2. All red targets in these arguments are ell times a known blue number <=k, all displayed inputs are positive and in range, each additive equation has k inputs, and each reciprocal identity has ell inputs and blue target 2. This exhausts the last case.

## 5. Odd ell for k=3

Take ell odd >=7, N=3ell+6. If 1 and 2 blue, then ell red, 3ell blue, 3 red; choose y=2,S=6,t=3. If 1 blue and 2 red, 3 red by the same forcing; use y=1,S=2+3=5. If 1 and 2 red, 3 blue; choose y=3,S=1+2=3,t=1 with top slack. If 1 red and 2 blue, choose y=2,S=1+1=2,t=1. All unpadded symmetric identities have valid range and positive multiplicities. This proves the claimed odd-arity subsequence.

The [exact arithmetic replay](../sims/check_linear_window.py) checks 170306 constructive identities for k=4,...,400 at four ell values of both parities, including the small-k repairs. Local run PASS. The uniform proof is analytic; the finite test is supplementary. The window for k=2 or even ell with k=3, and the exact bounded additive term for k>=4, remain open. No original-solution count increment: this is a stronger companion to the existing complete P5.1 candidate, pending independent review.
