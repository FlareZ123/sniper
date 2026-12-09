# The sharp eventual threshold in the mixed reciprocal Rado problem

Agent 15, 2026-12-04. Companion to Gaiser–Zavhorodko arXiv:2612.02949v1, Problem 5.1; author proof pending independent review. This strengthens the earlier [affirmative proof](problem51-proof-agent15.md). The [Critic's exact small-arity work](problem51-sharp-thresholds-critic.md) supplies k=2,...,6.

**Theorem.** For every integer k>=7 and ell>=2k, f(L_k,U_ell)<=(k+1)ell. For every k>=3 and 2<=ell<2k the inequality fails. Consequently the least eventual threshold is T(k)=max(6,2k) for every k>=2, combining this elementary proof with the Critic's exact k=2,...,6 certificates. The new upper bound uses no computation.

## Padded symmetric-shift lemma

Set N=(k+1)ell. All colors below refer to an assumed avoiding red/blue coloring of [1,N], with repetition allowed. A sum of k red inputs in [1,N] must be blue; likewise, if a red target minus k-1 red inputs is positive, the resulting input must be blue.

Suppose y is blue, and s blue denominators (with repetition) have reciprocal sum 1/y-1/Y for a positive rational Y. Put L=ell-s>0 and X=YL. If X is an integer in [1,N], it must be red, since L copies of a blue X would complete the blue reciprocal solution. If S>0 is a sum of exactly k-1 red integers, X-S>0 and X+S<=N, both X-S and X+S must be blue (the red targets X and X+S if the latter were red). If t=S/Y is an integer satisfying 0<t<L and t=L mod 2, the blue denominators X-S, X+S taken (L-t)/2, (L+t)/2 times respectively have reciprocal sum 1/Y, completing a contradiction. In particular when 2Y<=k+1, the bounds on X±S follow from 0<t<L<=ell. Ordinary unpadded use has s=0,Y=y.

## Proof for k>=7 and ell>=2k

### Case I: 1 and 2 blue

The numbers ell and 2ell must be red by the dilation reciprocal equation. Red k-fold sums show k ell and (k+1)ell blue, whence k and k+1 red. Let b be the least red integer, so 3<=b<=k.

If b>floor((k+1)/2), take Y=y=floor((k+1)/2), blue. The sums of k-1 terms from {k,k+1} fill [k(k-1),k^2-1]. Choose t=2k-2 when ell is even; if ell is odd, take t=2k-1 for k even and t=2k-3 for k odd. In each case S=Yt lies in that interval: for k even the products are k(k-1) and k^2-k/2, and for k odd they are k^2-1 and (k+1)(2k-3)/2 >= k(k-1). Also t<ell and t=ell mod 2. Thus the unpadded lemma applies.

Otherwise b<=floor((k+1)/2). Use the following three possibilities.

* If b=ell mod 2, take Y=y=b-1 and S=(b-2)k+(k-b+1)b=Y(2k-b), a sum of k-1 red terms. Then t=2k-b<ell and the parity agrees.
* If b is odd and ell even, use the same Y,S, but target y=1 and pad with Y-1 copies of the blue denominator Y. The remaining reciprocal target is 1/Y. Now L=ell-b+2 is odd, t=2k-b is odd, and L-t>=2.
* If b is even and ell odd, put Y=b-2>=2, use y=1 and pad with Y-1 copies of Y. Take S=(Y-2)(k+1)+(k-Y+1)b=Y(2k-Y), again exactly k-1 red terms. Now L=ell-Y+1 is even and t=2k-Y even, with L-t>=2.

Every Y used is blue and satisfies 2Y<=k+1. The lemma gives a contradiction in all three possibilities.

### Case II: 1 blue, 2 red

Then ell red, k ell blue, k red.

If ell is even, use y=1 and S=2(k-1). If ell is odd and 3 red, use y=1 and S=2(k-2)+3=2k-1. Both are unpadded applications.

Now ell odd and 3 blue. If 4 red, use y=1 and one padding denominator 3, so Y=3/2, L=ell-1 even, X=3L/2 integer. The sums of k-1 red terms from {2,4} are the even integers in [2k-2,4k-4]. Take the least multiple of 6 in that interval; it is at most 2k+2, and hence below X>=3k. Then t=2S/3 is an even integer below L. Apply the lemma (2Y=3<=k+1).

If 4 blue, pad target 1 with two copies of 4, so Y=2,L=ell-2 odd. For even k, take S=2(k-1); for odd k, use S=2(k-3)+2k=4k-6. The corresponding t=k-1 or 2k-3 is odd and strictly below L>=2k-1. Apply the lemma.

### Case III: 1 and 2 red

Then k blue and k ell red. If ell odd, take y=k,S=(k-2)+2=k; if ell even and 3 red, take y=k,S=2(k-3)+2*3=2k. Both have t=1 or 2 respectively, and X+S<=N since S<=ell. If ell even and 3 blue, take y=3 and S a multiple of 6 in [k-1,2k-2]. Such a multiple exists because k>=7. It is a sum of k-1 red terms from {1,2}. Here t=S/3 is even, positive and below ell; 2Y=6<=k+1. All three applications of the ordinary lemma contradict avoidance.

### Case IV: 1 red, 2 blue

Every even j<=k+1 is blue. Indeed if j were red, among S=k-1+i(j-1), i=0,1,2,3, some S=2ell mod 4 since j-1 odd. Each is a sum of k-1 red terms, and 0<S<=4k-1<2ell. Use y=2, t=S/2 in the unpadded lemma. It follows that the ell-multiple of every such even j is red.

For k=2q-1 odd put s=q-1, d=2ell-s, e=2d. The red-target equations
d+(q-1)(2ell)+s=2q ell,
e+(k-1)=4ell
force d,e blue. All specified other inputs are red (integer constant summands are copies of 1), and each equation has k inputs. The blue reciprocal identity is (ell-s)/d+s/e=1/2.

For k=2q even, q>=4, if 3 red put d=2ell-q,e=2d. The two equations
d+(q-1)(2ell)+q=2q ell,
e+2ell+3+(k-3)=6ell
force d,e blue, and (ell-q)/d+q/e=1/2.

For k=2q even and 3 blue, 3ell red. Put s equal to the least even integer >=q, t=3s/2, m=k-s, m'=k-t. Then 1<=m<=q, 1<=m'<=q-1: for q=4 this is immediate, and for q>=5, t<=3(q+1)/2<=2q-1. Set d=2ell-s, e=3ell-t=3d/2. The red-target equation
d+(m-1)(2ell)+s=2m ell
forces d blue. If m'=1, e+(k-1)=3ell forces e blue. Otherwise
e+3ell+(m'-2)(2ell)+t=2(m'+1)ell
forces e blue. The reciprocal identity is (ell-t)/d+t/e=1/2.

Every displayed additive equation has k inputs, and targets and inputs belong to [1,N]: the targets are ell times an integer at most k+1; the unknown input is positive by ell>=2k and is at most its target. Each reciprocal identity uses ell blue inputs, with positive multiplicities because s,q,t<ell, and blue target 2. This exhausts the four cases.

## Sharpness

For any k>=3 and 2<=ell<=2k-1 color [2,2k-1] red and all other integers in [1,(k+1)ell] blue. Red k-fold sums are at least 2k, so none has red target. A blue reciprocal target must be <=k+1, since each denominator is at most (k+1)ell; the only blue target in [1,k+1] is 1. Its blue denominators must all exceed 1 and hence be at least 2k; their reciprocal sum is at most ell/(2k)<1. Thus the bound fails for every such ell. Combined with the theorem and the Critic's k=2,...,6 proofs, T(k)=max(6,2k) exactly.

The [arithmetic diagnostic](../sims/check_sharp.py) checks every identity template, input count, parity, positivity, reciprocal equality and interval inclusion for k=7,...,400 and four ell values of both parities. Local replay: PASS 486196 exact padded/symmetric/paired identities. The diagnostic is supplementary; the proof above is uniform, not an extrapolation. This is a sharp refinement of one existing original candidate, not a second original-solution count. Independent review of the refinement and final source/priority checks remain pending.
