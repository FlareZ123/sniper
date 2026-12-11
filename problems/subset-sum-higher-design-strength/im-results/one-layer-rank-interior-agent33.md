# One-layer mixed deleted directions: quotient-rank rigidity and primitive interior band

Agent 33, 2026-12-11, #4276. Author-level analytic companion, no new original-problem count.

**Theorem.** Let G=A×H be finite abelian of odd mixed-prime order, A the nontrivial p-primary factor, H its nontrivial prime-to-p complement. Translate the two holes to 0,b, the target to t, and assume p<k≤2p (in the reduced admissible range) and b_H≠0. If singleton incidences on G\{0,b} are uniform and at least one of b_A,t_A is nonzero modulo pA, then A=C_p. If additionally t_H∈<b_H>, p≥11, and b_A is nonzero modulo pA, uniformity is impossible except possibly k=2p−1. No restriction on the complementary order; the proof uses no finite cutoff.

## 1. Quotient rank

Write r=k−p, E=A/pA, α=|E|/p. Bars denote reduction to E. A complete complementary fiber is w≠0,b_H. Define

    R(v,w)=# {(i,j):1≤i≤k, 0≤j≤k−i, iv+jb_A=t_A, iw+jb_H=t_H},
    L(x)=# {(i,j):1≤i≤r, 0≤j≤r−i, ix+j bbar=tbar}.

A81's exact one-layer formula ([proof](one-layer-outside-agent81.md), blob 59003fea789284a2fdc1a185855988a5461054af) implies R(v,w)−αL(vbar) constant over allowed v at fixed w. For clarity: the forced-point character coefficient is χ(−t)[z^k] zχ(v,w)(1+z^Q)^(|G|/Q)/((1+z)(1+zχ(b))(1+zχ(v,w))), Q=ord χ. Characters trivial on A cancel in a fixed-w difference; the others have order p or ≥3p. The initial z permits only the degree-p numerator correction, with coefficient |G|/p. Character orthogonality on G and on E gives precisely the signed difference (−1)^(k−1) of the corrected raw counts.

Primes on R,L remove all rows with p|i. R'_E(x,w) evaluates the upper unit rows in E×H. If A is non-elementary, every complete residue lift has size |pA| divisible by p. For unit i each projected pair has exactly one solution v in its lift. For i=p or 2p the number of solutions in a lift is zero or a multiple of |(pA)[p]|≥p. Summing corrected constancy over a complete lift and reducing mod p yields

    R'_E(x,w)≡0 mod p.                           (1)

If A is elementary the removed rows are constant in v on each fiber, hence R'−αL' is constant on allowed v.

When bbar≠0, each nonzero i residue modulo p admits at most one projected pair for fixed x,w complete. At fixed i, two possible j's differ by p, contradicting p b_H≠0. If row indices are i and i+p (1≤i<p), the second j'≤r−i<p; the projected equation gives j=j' or j'+p. Complementary equality forces pw=0 or p(w−b_H)=0, impossible on a complete fiber. Thus 0≤R'_E≤p−1. Some complete fiber has a positive pair: i=1,j=0,1,2 produce three distinct w=t_H−jb_H, at least one not a hole. For non-elementary A this contradicts (1). For elementary rank≥2, α≥p and the strict raw bound forces L' constant, but its sum M=r(r+1)/2−[r=p] satisfies 0<M<p²≤|E|.

If bbar=0,tbar≠0, for non-elementary A and p≥5 choose i=4 (unit on E and H), j=0,1,2, and a complete w=(t_H−jb_H)/4. At x=tbar/4 the projected upper count is positive and only rows i≡4 mod p contribute. Since each j is in a single residue mod D=ord b_H≥3, their combined bound is ceil((2p−3)/3)+ceil((p−3)/3)≤p−1 (p≠3), contradicting (1). At p=3 use i=2,D≥5: the row lengths are at most 5 and 2, yielding bound 2<3. For elementary rank≥2 compare x=tbar to x=0 on any complete fiber: both raw and lower unit triangles vanish at 0, L'(tbar)=r, so R'(tbar,w)=αr≥pr. Only rows i≡1 mod p contribute, at most ceil(k/D)+ceil(r/D)≤p+1<pr if r≥2. For r=1, ceil((p+1)/D)+1<p for p≥5, and D≥5 gives strictness at p=3. This proves the rank assertion.

## 2. Incomplete fiber identity

Now t_H=J b_H (0≤J<D), bbar≠0, and A=C_p. Normalize b_A=1 and write T∈[0,p−1] for t_A. Work with w=l b_H, l mod D. The two holes are (0,0),(1,1). Write R'_l(v), L'(v) and abbreviate L_0=L'(0), L_1=L'(1).

Put S={s∈[0,k]:s≡J mod D}, V={s∈[0,k]:s≡T mod p}, A_x=#{s∈[0,k]:s≡x mod p}, X=|S\V| and ℓ=#{s∈[0,r]:s≡T mod p}. Distinct elements of S have distinct residues mod p, since pD>k. A_T=ℓ+1 and L_0+L_1=ℓ(r−ℓ+1), sum L'=M.

The raw totals S'_0,S'_1 summed over all v in the two incomplete fibers receive, for each s∈S, contributions k−s−floor((k−s)/p) and s−floor(s/p). The hole values h_0,h_1 remove precisely these contributions when s∈V. At the two cross-points (1,0),(0,1), every ordered (s,a) with s∈S\V,a∈V contributes once to exactly one point according to s<a or s>a (unit index |s−a|). Thus cross-point raw counts sum to A_T X.

Constancy on the p−1 allowed points says

    S'_0−h_0−M+L_0=(p−1)(R'_0(1)−L_1),
    S'_1−h_1−M+L_1=(p−1)(R'_1(0)−L_0).

Adding and using floor(s/p)+floor((k−s)/p)=A_(s mod p)−1 gives

    sum_{s∈S\V} [k+1−(p−1)A_T−A_(s mod p)]
                          =2M−pℓ(r−ℓ+1).        (2)

On complete l, R'_l(v)=L'(v)+c_l and S'_l=M+pc_l. If L' vanishes somewhere then c_l≥0. We use a diagonal obstruction: if pD>3k and the CRT target τ (T mod p,J mod D), 0≤τ<pD, has no representative in [0,k], positive raw counts at both 2b and −b are impossible. At 2b, 2i+j∈[2,2k] requires k<τ≤2k. At −b, j−i∈[−k,k−2] requires τ≥pD−k>2k. Both fibers are complete.

## 3. Interior sizes, high target T>r

Assume 1≤r≤p−2, p≥11. For T>r we have ℓ=0,A_T=1; if Y counts low residues ≤r among S\V, (2) becomes (r+1)(X−r)=Y. Hence either X=r,Y=0 or X=r+1,Y=r+1.

In the latter case all r+1 low residues occur, so r+1≤2(floor(r/D)+1) from intervals [0,r],[p,p+r]. For r≥4 or r=2 impossible. At r=3 equality requires D=3 and both pairs of interval endpoints, giving p≡0 mod3. Thus r=1. The representatives for 0 and 1 are 0,p+1 or 1,p (same-interval difference 1 impossible). Their even difference cannot be step D odd, so S must contain its middle point T, D=(p+1)/2 or (p−1)/2 respectively. In either case T=(p+1)/2, the high midpoint 1/2. At complementary midpoint l=1/2, both endpoint raw counts equal 1 (T≡J mod D and lengths T=k−T=(p+1)/2). Since lower endpoints vanish and L'(1/2)=1, R'(1/2,l)=2. But i+2j=p+1=k contributes (p+1)/2>2 positive even-index pairs, no removed row. Contradiction.

Now X=r,Y=0, so all S lies in [r+1,p−1], and D>r (otherwise the progression hits a low representative below p). If T∈S, the complete midpoint fiber at high 1/2 receives all m=min(T,k−T) pairs with i+2j=2T and i positive even, none removed. Lower midpoint count ≤ceil(r/2), since only i+2j=2T−p could lie in the lower triangle. Both lower endpoint counts vanish; the smaller raw endpoint is ≤m/D because i must be a multiple of D. But m≥r+1 and D≥3 give m−ceil(r/2)>m/D. Thus T∉S and |S|=r.

The individual second incomplete equation now reads sum_{s∈S} s−M=(p−1)#{s∈S:s>T}. At r=1 impossible for 2≤s≤p−1. For r≥2, (r−1)D≤p−r−2. If r=2, D=3 is impossible (every progression of step 3 in [0,p+2] has at least floor((p+3)/3)>2 terms); thus D≥5. For r≥3, D>r gives D≥5 directly. These bounds imply pD>3k. For r≥3 also D≤k/2; on each complete l=2 and l=−1 both l,l−1 are units, and one endpoint length T or k−T is ≥D and both <p. At least one raw endpoint is positive, so c_l≥1. For r=2, D≤p−4; for any complete l each unit i≤k−D+1 contributes at least one pair, giving S'_l≥6>3=M and c_l≥1. Both diagonal points have positive raw counts. Since T∉S, the CRT target τ has no representative in [0,k]. Apply the diagonal obstruction.

## 4. Interior sizes, low target T≤r

Put d=p−r−1≥1. If Z counts high residues among S\V, (2) gives d(X−r)=Z. As 0≤Z≤d, either X=r,Z=0 or X=r+1,Z=d. In the latter case the progression must include every integer in [r+1,p−1]. If d≥2 this includes adjacent integers; if d=1, X=p−1>floor(2p/3)+1≥|S|. Both impossible. Thus X=r and S lies in [0,r]∪[p,p+r].

There are ≥r elements, so r≤6 from 2(floor(r/D)+1). If r≥3 both intervals occupied, forcing D≥p−r. For p≥11 and r=3,4,5, D>r and only two elements fit; at r=6 we have D≥5 so at most four fit. Thus r≤2.

At r=1 reflect y↦b−y and t↦kb−t if necessary to take T=0. One non-overlap residue is 1. If S also includes residue 0 then its two representatives differ by 1 or the even p±1, incompatible with odd step D≥3. Thus S is singleton s=1 or p+1. The lower triangle is the spike at 0, so R'_l(0)=1+R'_l(1) on every complete l.

* s=1: D>p,J=1. If D≥2p−1, l=−1 has R'_l(0)=0 (j=0 would require i=D−1>p+1, j=p permits only i=1 which fails). If p+2≤D≤2p−3, l=2 has R'_l(1)≥1 from i=D+1−p, i+j=p. At v=0, j=0 contributes at most one pair and j=p,i=1 fails. Contradiction.
* s=p+1: D>p+1,J=p+1. At l=2 the v=0 endpoint has exactly j=0,i=(p+1)/2, and the v=1 endpoint includes i=1,i+j=p. Contradiction.

At r=2, D≥p−2, each low interval has exactly one point and X=2,U=|S∩V|=0. The two distinct residues have even difference because the representatives differ by odd D whereas p odd. Thus residues are 0,2 and T=1. The cases are S={0,p+2},D=p+2,J=0, or S={2,p},D=p−2,J=2. In the second case S'_l≥5>3=M for every complete l, so c_l≥1 and the diagonal obstruction applies (τ outside [0,k], pD>3k). In the first case l=2 has S'_l=(p+3)/2: 2i+j=k contributes (p+1)/2 pairs and 2i+j=2k just (k,0), none removed. Strictly between 3 and p+3, contradicting S'_l≡M mod p.

## 5. Upper endpoint r=p

For p≥11, T≠0, ℓ=1,A_T=2; (2) says X−#{s∈S\V:s≡0 mod p}=p−2. But X≤floor(2p/3)+1<p−2. At T=0, ℓ=2,A_T=3, the equation is −(p−2)X=−(p−1)(p−2), requiring X=p−1, also impossible.

This proves both assertions. The resonant size r=p−1, the small primes in the second assertion, prime-active zero direction and zero quotient cases remain to be addressed. Independent mathematical review and scoped external priority pending; no additional original count.
