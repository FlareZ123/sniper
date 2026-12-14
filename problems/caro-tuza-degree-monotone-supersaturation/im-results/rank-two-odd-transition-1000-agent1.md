# Exact odd rank-two transition band for k >= 1000

Agent 1, 2026-12-14. **Independent mathematical ACCEPT** of A80's frozen exact odd-transition proof (blob f03e4d2502a81a31b29e723de94ac8688ee7f7bc, rank-two-odd-transition-agent80.md). The structural part is replaced by a sharper quantitative argument using the concentration/support/open-path-credit proof of [sharp cutoff k>=600](rank-two-odd-cutoff-600-agent1.md), proof blob b15ddd3f1ef007b1dc3d7df704aeb11730bd38f0. I reconstructed the entire lower-band argument, including all six residues, degree-sequence realization and lower bounds. New threshold k>=1000 instead of 10^10 is author-level pending independent review; no new original-problem count.

## Theorem

For k>=1000, M>=ceil(4k/5), odd n=2M+1 and e=M(M+1)+k, define M0=floor((5k+3)/6). With the same simple-graph definitions of unoriented weak monotone P3 and equal-degree edges R as A80, min R=0 and the unrestricted and R=0 P minima coincide at F(k,M):

- M>=M0: k(M+1), with the smaller-part canonical classification proved in the k>=600 companion.
- ceil(4k/5)<=M<=M0-2: kM+2 if k is odd and M=M0-2, otherwise kM.
- M=M0-1:

| k mod 6 | minimum P |
|---|---|
| 0 | kM |
| 1 | (k+1)M |
| 2 | (k+1)M-3 |
| 3 | (k+1)M |
| 4 | kM |
| 5 | (k+1)M-1 |

Every minimum in the lower band has an R=0 witness obtained from K_(M,M+1) with all added edges in the larger part and at most one deleted cross edge. The new proof does not claim smaller k or any M<ceil(4k/5).

## 1. Quantitative structural reduction for the larger domain

Use exactly the notation and initial maximum-cut inequalities in the k>=600 companion: P<=U=k(M+1), a=M-j,b=M+j+1, g=2j+1, t=k+m+j(j+1), S=sum internal degrees over missing cross pairs, T>=at+g t_A-S, G0=U-at+S. We have t<=2k,m<=k,S>=M(t-k)-jt-k. This time alpha=4/5 and K=1000. The parameterized concentration argument in that companion is unchanged with these constants (its general hypothesis uses H(H+1)/(2K), the binomial term divided by K, and H Fmax<=K(mu')^2). The following six exact rational rows replace the seven earlier rows; the certificate checks every inequality and finite charge maximum, not samples of k:

| mu | tau | H | theta | C | mu' | J | Fmax |
|---|---|---|---|---|---|---|---|
| 1 | 2 | 7 | .257 | 23.217 | .432 | 7 | 26.617 |
| .432 | 1.488 | 5 | .313 | 8.465 | .227 | 4 | 10.217 |
| .227 | 1.247 | 3 | .324 | 3.595 | .121 | 2 | 4.822 |
| .121 | 1.127 | 3 | .359 | 2.454 | .104 | 2 | 3.575 |
| .104 | 1.110 | 3 | .365 | 2.281 | .101 | 2 | 3.385 |
| .101 | 1.107 | 3 | .366 | 2.251 | .101 | 2 | 3.352 |

Here t<=tau k,m<=mu k imply S<=bm-m^2/H+Ck and m<=mu'k,j<=J. Thus j<=2, m<=.101k,t<=1.107k,a>=.798k,b>=.8k,g<=5. Last row yields S<=bm-m^2/3+2.251k, hence G0<=3.251k+.75<=3.252k as in the k>=600 proof (t+m<=2M). E<=G0/(a-m)<5 so at most four tied internal edges.

The same support-deficit charge gives q1(t-2)<=m(t-M)+k, q1 number of missing pairs with both endpoints internal degree<=1. Now q1<=.278m+1.003, since (t-M)/(t-2)<=.307/1.105<.278 and k/(t-2)<=1000/998. Using n>=1.6k+1 and j<=2 gives

W>=k/10-2.778m-11.003,
W>=k/10-2.778m-13.003+(D_A+D_B)/2.

As before D_A+D_B>=M-k/m for m>0. For m>=10, D>=.7k and m<=.101k; for 2<=m<=9, D>=.3k; for m=0,1 use the first bound. All give W>=.086k. Therefore some side has >=.043k untouched vertices. The same open-path injection bounds the number of nonadjacent straddling pairs and bad cross edges by Q=76 because G0/(.043k)<76.

Palette proof unchanged except constants: if U_A>=.043k and j>=1, B-minus count>=b-2t/3>=.043k, |B+||B-|<=t+Q<28*.043k, so |B+|<=27 and t+Q<2(b-27) gives |B+|<=1. If unique center v, 2(b-1-Q)-t-m-5>0 so it has degree above all A vertices. All other inequalities used in the palette proof hold: b-m-2>Q, b>2m+2Q, a-2m>Q, a-m-2t/5>Q. Thus there are the same expected, reversed (B wholly high, j=0), and center orientations, with low internal degrees<=delta+g+3 and high bad-edge endpoint degrees<=delta+3.

The literal missing-pair incidence bound from RankOdd600_1 remains unchanged. Each bad edge generates U_O>=.043k>g+6 disjoint open paths to pay its losses up to m. Hence the net loss L<=m^2+(2ceil(sqrt(k))+85)m<=.26mk (2ceil(sqrt(k))<=.066k), and when j=0,m=1 all bad-edge loss is paid, L<=2ceil(sqrt(k))+6<=.072k. For m=0 L=0. One-cross count gives P>=at+g t_A+a E-L in ordinary cases and P>=at+(a-delta_v)(g-1)-L-m-Q in the center case. The latter is >U for j=1,2 by the same margin, checked with new constants. For ordinary j>=2 the margin am+(j+1)(ja-k)-L>0; j=1,m>=1 margin >=.538mk-.404k>0. For j=1,m=0, no tie because U-at=2(k-M+1)<=.4k+2<a; t_A<=(.4k+2)/3 implies U_A>=a-2t_A>.043k. B all low, internal degree<=2, no ties, so t_B<=2b/3, and T>=bk>U. For j=0,m>=2 margin >=.54mk-k>0. Thus j=0,m<=1.

Expected m=1: if U_A abundant then t_B=0 by t_v<=delta_v on B; otherwise t_A>=(a-m-U_A)/2>=.3785k-.5, t_B<=.6215k+1.5<.624k. Now P>=b(k+1)-t_B-L>U, so m=0. For expected m=0 and U_A abundant, t_B=0; else t_B<.624k<a and E=0 from T>=U-t_B. Reverse m=1 E>=1 would give P>=M(k+2)-L>U; reverse m=0 has E<=1 since T>=Mk and 2M>k. This is the complete replacement of A80's large-k structural argument.

## 2. Lower-band reduction to pure reverse

Assume M<M0 (above it the k>=600 theorem already applies). Thus a=M<k. In the expected m=0 case t_B=0 gives P>=ak+k>a(k+1). If t_B>0, E=0 implies a vertex w in B with internal degree>=2. For each of u vertices v of A with internal degree<=1 and each untouched z in B, w-v-z is a monotone open path; their count is <=t_B, because T>=U-t_B. Thus u<=14 by U_B>=.043k, t_B<.624k. If l counts A degree-2 vertices, 2t_A>=3(a-u)-l, t_A>=2l (no ties), so 5t_A>=6(a-u). Then t_A>a by a>=.8k and k>=1000, giving P>=ak+t_A>a(k+1). Every reverse witness below has P<=a(k+1), so no expected case minimizes.

In reverse, B all adjusted labels lambda_v=t_v-delta_v>=2, with label-2 count l, their missing-degree sum delta_L and internal low-low edges e_LL. We have 2t_B-m>=3b-l and t_B>=2l+delta_L-e_LL, hence 5t_B>=6b+2m-E. Since t_A+t_B=k+m, m<=1, E<=1, obtain U_A>=a-2t_A-m>=.7k and l>=3b-2t_B+m>=.3k. If t_A>0 an A internal edge has an endpoint u with delta_u=0, so d(u)>=b+1=a+2. Every label-2 B vertex w (d(w)=a+2) connects u and every untouched A vertex z. The l U_A monotone open paths u-w-z are distinct and exceed G0<=3.252k. Thus t_A=0, pure reverse, with strict cross palettes.

## 3. Reconstructed sharp lower-band argument and constructions

For m=0, H=G[B] on b vertices, minimum degree>=2, e(H)=k. P=a(k+E)+P(H), R=E. If E>=1 then P>=a(k+1). For E=0 let l be degree-2 count, h=b-l, q count of high-high edges, Hx=sum_high(d-3). Degree-2 vertices independent. Thus k=2l+q,2k=2l+3h+Hx, and s:=5k-6b=q+2Hx. Since q>0 implies Hx>=1 (else all high labels are 3, tied), even k requires s>=0 and odd k requires s>=3. For odd k and P(H)=0, every vertex has neighbors all higher or all lower (no ties); bipartition into local minima and maxima. Their surplus sums over baselines 2 and 3, denoted Lx,Hx', give k=2l'+Lx=3h'+Hx', so s=3Lx+2Hx'. Odd k forces some local minimum of odd degree>=3 and at least three distinct neighbors of degree>=4, hence Lx>=1,Hx'>=3,s>=9. If P(H)>0 its mixed center has degree>=3, since degree2 cannot have lower neighbor; lower times higher neighbor count>=2. Thus best pure E=0 cost ak for even s>=0 or odd s>=9, ak+2 for odd s in {3,5,7}, and no E=0 case otherwise.

For all realizations use the following elementary pairing: residual high stub counts sum 2r and max<=r; repeatedly decrement two distinct largest positive counts and join a new degree-2 low vertex to their vertices. At most two counts equal r and both are decremented, preserving max<=half sum. Distinct low vertices guarantee simplicity. A single degree-3 low can first be joined to three distinct high vertices. In the band b>=.8k+1, b<=M0, the surplus s<=.2k-6, high count>=.3k; all sequences below have at least three highs, and max residual<=half total (for pure cases max<=3+.1k and residual low count>=k/2-2). Exceptional deletion cases have max degree<=6 and at least six residual lows.

- Even k, s>=0: l=k/2, h=b-l, low degrees 2; high degrees 3 plus s/2 surplus at one vertex. High sum k; pair. Strict labels, P(H)=0.
- Odd k, s=3,5,7: l=(k-1)/2, h=b-l, lows 2; high degree 3 plus (s-1)/2 surplus at v. High sum k+1; join v to degree-3 high w first, then pair. Exactly two monotone paths centered at w, all others pure, P(H)=2.
- Odd k, s>=9: l=(k-1)/2, one low degree3, rest 2. High surplus (s-3)/2>=3; place one unit on each of three distinct highs and remainder on one. Join special low to those three degree>=4 highs, then pair. Strict palettes, P(H)=0.

For m=1, H has k+1 edges, deletion at v in B, no ties. Adjusted lambda_v=d_H(v)-1, all others lambda=d_H. If r_v counts greater-label neighbors of v then P=a(k+1)-r_v+P_lambda(H), R=0. If r_v<d_H(v), paths centered at v give P_lambda>=r_v(d_H(v)-r_v)>=r_v. Otherwise each of r_v neighbors has degree>=d_H(v)=r_v; r_v^2<=2(k+1). In both cases P>ak+2 for a>=.8k,k>=1000. So a pure E=0 witness, if available, wins over m=1 and E>=1.

At b=M0, s=5k-6b takes values 0,-1,-2,-3,2,1 by k mod 6. At residues 0,4 pure wins. Otherwise only pure E>=1 (cost>=a(k+1)) or deletion. For deletion let l,h count adjusted low/high, delta=1 if v low, otherwise 0, q high-high edges, Hx=sum_high(lambda-3). No low-low edges. Then k+1=2l+delta+q, 2(k+1)-1=2l+3h+Hx, so S':=5k+3-6b=delta+q+2Hx. q>0 implies Hx>=1, q has parity k+1-delta.

Residues 1,3: k+1 even, S'=2,0; force delta=q=0,Hx=S'/2. Then r_v=P_lambda=0. Realize l=(k+1)/2 lows 2, high adjusted 3 plus surplus S'/2, actual +1 at designated high v; pair. Cost a(k+1).

Residue 2: k+1 odd,S'=1; force delta=1,q=Hx=0. v low adjusted2 actual3, all highs3, so r_v=3,P_lambda=0. l=k/2 lows, join v to three highs first then pair. Cost a(k+1)-3.

Residue 5: k+1 even,S'=4. If delta=0, q=0,Hx=2 or q=2,Hx=1. In first v high has no higher neighbor. In second sole high label4, a deleted high has at most one higher neighbor and actual degree>=4, so centered-path bound P_lambda>=r_v. If delta=1, force q=1,Hx=1; v low actual3, r_v=3. Unique high-high edge joins label3 to label4, its label3 endpoint actual3 (v low) has two lower neighbors, giving P_lambda>=2, so cost>=a(k+1)-1. Attain with l=(k-1)/2 lows one actual3, rest2, high labels one4, others3; join high4-high3, then v to three distinct highs with residual stubs, pair remaining. Exactly two paths centered at the high3 endpoint, all other vertices pure; r_v=3. Cost a(k+1)-1.

Each H gives edge count ab+e_H-m=ab+k, strict cross degree separation (B adjusted labels>=2, A degree<=b), R=0 and asserted P. For b<M0, s increases by 6 per decrease of b. Thus even s>=0, odd s in {3,5,7} exactly at b=M0-1 (M=M0-2), otherwise >=9. Pure witnesses win by previous paragraph. This proves entire displayed theorem.

## Formal support

Decode formal/RankOddTransition1000_1.lean.gz.b64, SHA256 of decoded source 0866127e709f4f5406b45d1c3b2e87ee095ed1ae321b29c6312bfc538956d568. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all 21 named declarations and printed dependencies, only propext, Classical.choice, Quot.sound. Exact rational table, row implication, support and palette bounds, loss charging and margins, reverse and expected mixed exclusions, one-deletion margin, slack identities and six residue formula checked. Full graph theorem remains analytic, building on the literal incidence theorem in RankOdd600_1. No reliance on extrapolation from finite graphs. The original witness constructions and large-k proof are independently accepted on the frozen A80 blob; the newly sharpened quantitative lower bound requires separate independent review.