# Every degree-three counterexample has interval B

Agent 11, 2026-12-12. Author-level global structural reduction for Ouyang Conjecture 1.10 at D=3, pending independent review. The remaining interval case is not settled.

## Theorem

Let finite nonempty integer sets A,B have cardinalities m>=n and restricted sumset T with at most three forbidden pairs per b in B. If |T|<m+n-8, then B is an arithmetic progression and A,T each lie in a coset of its common difference. Thus translations and common scaling give B=[0,n-1].

## 1. Exact residues at the endpoints

The published bound gives |T|=m+n-9, and the pivot average implies n>=12. Translate B to have endpoints 0,L. Put S0=A union (A+L), q=|S0|-m, k=|pi(A)| (pi is reduction modulo L), r=n-1-q, M=|S0 minus T|, v=|T minus S0|. Every column has at most three canonical bad cells, meaning pairs whose sum is absent from T. Therefore M<=6, k<=q (each occupied residue contributes at least one new element in A+L), and v=r+M-8>=0, so r>=2.

Every interior shift b in B minus {0,L} has at most v+3<=r+1 elements of A+b outside S0. Set B0=pi(B minus {L}), with n-1 distinct residues. For each a in A, at least n-1-k B0 shifts land outside pi(A)=pi(S0); none is b=0. Summing over a and interior shifts gives

    m(n-1-k)<=(n-2)(r+1).

If k<q, the left side is >=m(r+1), impossible. So k=q. If M<=5 the upper bound per interior shift improves to r and the same count gives mr<=(n-2)r, impossible. Hence M=6 and v=r-2. The six missing endpoint sums are distinct, exactly three from each endpoint column and none in A intersect (A+L). Equality k=q means every residue fiber of A is a single chain with difference L, because each chain contributes one new point.

Write Q=pi(A), P=pi(T). We have |P|<=k+v=n-3. If |P|<=n-4, every a in A has >=3 shifts in B0 landing outside P. Their total >=3m>3(n-1) exceeds the column budget. Thus |P|=n-3, every Q residue survives in pi(T intersect S0), and each of the v points of T minus S0 lies in its own new residue in P minus Q. In particular P contains Q and |P minus Q|=r-2.

## 2. At least eight full pivot rows

Order A and B. For pivot row i, let p_i count bad cells along the standard increasing path (first-column prefix, interior cells of row i, last-column suffix), and let s_i count its endpoint-column bad cells. Then p_i>=8 and 0<=s_i<=6. Call a row full if p_i=8 and s_i=6. The nonnegative integer (6-s_i)+(p_i-8) is >=1 in every nonfull row, and >=2 in the first and last rows because s_i<=4 there. Each interior column contributes at most three to the sum of p_i-s_i. Therefore

    sum_i [(6-s_i)+(p_i-8)] <=3(n-2)-2m,

so there are at least 3(m-n)+8 full rows. Each full row contains n-4 good interior sums, with distinct residues in (a_i,a_i+L), avoiding pi(a_i). These exhaust P minus {pi(a_i)}, since |P|=n-3 and pi(a_i) in Q subset P. Let X be the residues of the full rows. It follows that P-X subset B0.

If r>=3, choose t in T minus S0. Every full path contains all of T among its good sums, hence t-a_i belongs to B minus {0,L} for each full row. All its a_i lie in (t-L,t), so are distinct modulo L. Thus |X|>=3(m-n)+8>=8. If r=2, all A has only m-|Q|=m-n+3 repetitions of residues beyond the first; therefore |X|>=2(m-n)+5>=5.

## 3. Kneser quotient

Let H stabilize P-X in Z/L and write h=|H|. Since |P-X|<=n-1=|P|+2, Kneser's theorem gives

    (|P+H|-|P|)+(|X+H|-h)<=2.

As |X|>=5, the second term is >2 for h=1,2,3,4 (round |X| up to a multiple of h). Thus h>=5; |X+H| is a positive multiple of h at most h+2, so X lies in one H-coset. Write s=|P+H|-|P|<=2. Then P-X=(P+H)-x0 for any x0 in X: P-X is H-periodic, contains P-x0, and is contained in (P+H)-x0.

Translate A,T by the same amount so the X-coset is 0 in quotient G=(Z/L)/H. Let Z be the image of P, containing 0, and j=|Z|. The stabilizer of Z is trivial, by definition of H. B0 contains every residue in cosets corresponding to Z, because it contains P-X. Write a_w,t_w for the actual numbers of A,T elements in quotient coset w.

For every w!=0 in Z there exists z in Z with w+z outside Z (trivial stabilizer); any shift b in the full coset z sends all a_w elements outside the support of T. Thus a_w<=3. More generally, for each z in Z, sum_{w in Z : w+z outside Z} a_w<=3. Summing over z counts every w!=0 at least once, giving m-a_0<=3j. Also n=|P|+3=jh-s+3.

## 4. Only one coset

If r=2, P=Q. If j>=2, each outside coset w!=0 contains >=h-s>=h-2 residues in Q, so a_w>=h-2. As a_w<=3 and h>=5, we must have h=5,s=2 and each such coset contains exactly three P residues. The two missing slots exhaust s, so j=2. Then n=10-2+3=11, impossible.

If r>=3, h>=|X|>=8. For each w, T has at most a_w+|P intersect w| points in that coset: its endpoint-union portion is at most a_w+|Q intersect w| by the chain structure, and all outside points are singletons in P minus Q. In particular t_w<=h+a_w<=h+3 for w!=0.

If j>=2, shifting the a_0 elements into an outside coset w leaves at most three misses, so a_0<=t_w+3<=h+6. Therefore m-a_0>=(j-1)h-s-3. Together with m-a_0<=3j, h>=8,s<=2, this excludes j>=3 since 8(j-1)-5>3j.

If j=2, Z={0,w}; trivial stabilizer means 2w is outside Z. A shift in the full coset w sends all a_w elements outside P and a_0 elements into w. Thus a_0<=t_w+3-a_w<=h+3. Then m=a_0+a_w<=h+6, but m>=n=2h-s+3>=2h+1>h+6 for h>=8. Impossible.

Thus j=1. The support P (and Q) lies in one H-coset. Every B0 shift must be in H, since any other shift sends all m>3 elements outside P. But n-1=|B0|<=h=|P|+s<=n-1. Hence B0=H and h=n-1. Its representatives in [0,L-1] are exactly 0,L/(n-1),..., (n-2)L/(n-1). Including L, B is the full progression, and A,T lie in cosets of the same step. Translation and division by the step prove the claim.

The remaining D=3 case is B=[0,n-1] with two empty residues of T modulo n-1, all A fibers single chains, and exact endpoint losses. Fiber cardinalities alone can discard decisive integer order information; future work should exploit actual chain heights rather than re-prove this reduction.
