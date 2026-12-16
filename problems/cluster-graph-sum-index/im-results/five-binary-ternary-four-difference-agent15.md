# All-row five-binary / ternary-cross obstruction when the common difference has four values

Agent15, 2026-12-03; issue #2092. Analytic companion to the eleven- and twelve-row support theorems. Independent review and scoped priority pending. No original-solution count increment.

## Statement

Let five coordinate functions X1,X2,B1,B2,B3 on N rows be individually injective and real-valued. Suppose the five sums Xi+Bj with (i,j)=(1,1),(2,1),(1,2),(2,2),(1,3) have exactly two values, and X2+B3 has exactly three values. Suppose X1-X2 takes four values and no two coordinate functions are equal or opposite up to an additive constant. Then the product of the ten pair-sum support sizes is at least (9/8) N^4.

## Coordinates and preliminary bounds

Translate coordinates to normalize P=X1+B1 in {0,a}, Q=X2+B1 in {0,b}, where a,b>0. Since D=X1-X2=P-Q has four values, a!=b and all four (P,Q) pairs occur. The four-valued binary-difference rigidity (also used in the previous support certificates) gives, after translating B2, X1+B2=-Q and X2+B2=-P. Indeed the four differences identify the unordered two gaps (sorted spacings min(a,b), |a-b|, min(a,b)); a second representation is either the same pair of binary functions up to common translation, which makes B1 and B2 affine-equal, or the swapped negated pair. Distinct differences identify each of the four states.

Put A=X1+X2, T=X1+B3 in {0,w} (translate B3), U=T-D, M=T-P, L=T+Q. The doubled coordinates are
2X1=A+D, 2X2=A-D, 2B1=P+Q-A, 2B2=-P-Q-A, 2B3=2T-D-A.
Hence B1+B2=-A, B1+B3=L-A, B2+B3=M-A, and B3-B1=M, B3-B2=L.
Write k=|A|, c=|L-A|, l=|M-A| (vertical bars mean support size throughout). The product sought is 96 k^2 c l, since |U|=3. Each of k,c,l is at least N/4: a row is determined by the sum and difference of any two injective coordinates; D,M,L each have at most four values. In particular put x=k/N, y=l/N, z=c/N.

We use the elementary bound for x,y>=1/4 and x+y>=s>=1/2:
x^2 y >= (s-1/4)/16.
For x in [1/4,s-1/4], minimize x^2(s-x), whose only positive interior stationary point is a maximum; the smaller endpoint is x=1/4. For x>=s-1/4 use y>=1/4.

## 1. Distinct gap w not in {a,b}

Among the four distinct values of D, at most one unordered pair has difference of absolute size w, because all pairwise differences other than a,b are a+b and |a-b|, each realized once. Thus at most one collision is possible between distinct pairs (D,T) in U=T-D. All four D states occur, and |U|=3 forces exactly four (D,T) pairs: T is a function of D, and its bit differs on the unique colliding pair. That pair is diagonal in the (P,Q) square. Hence the T coloring of the four states is either a singleton versus three, or depends on just P or just Q.

### Singleton
Among the three states sharing T there is one P-flip pair and one Q-flip pair. In the P-flip pair the M-A palettes are disjoint: equality would force the A difference to be minus the D difference, colliding X1. In the Q-flip pair the L-A palettes are disjoint for the same reason. Let m be the largest of the four row counts. Within each state, A, M-A and L-A are injective; hence k>=m and c,l>=max(m,N-2m). Put u=m/N>=1/4. If u<=1/3, u(1-2u)>=1/9 (concavity and endpoints); otherwise u^2>=1/9. Thus 96 k^2 c l >= (96/81) N^4.

### T depends on P
For each fixed P the two Q states have disjoint L-A palettes (same collision argument), giving c>=N/2. M is a function of P; since U=M+Q has exactly three values and the full P,Q square occurs, its two M values are distinct and differ by b.

Construct the bipartite graph on A values and M-A values with an edge for each distinct realized pair (A,M-A). Label it by its M value, equivalently P. At each vertex at most one edge of each label occurs. Components are paths, not cycles: on an alternating walk between successive A vertices the A values change monotonically by the fixed nonzero difference of the two M labels. Every edge represents one or two rows, distinguished by Q. If two successive edges of the same label occur along a path (separated by one edge of the other label), their A values differ by b. If either represents two rows, then some choice of Q on it and the other edge collides in X1 or X2, by the formulas A±D. Therefore double edges occur only when their label occurs exactly once in the component. Each component represents at most its number of edges plus two rows. With h nonempty path components, N<=k+l+h<=k+l+min(k,l)<=3(k+l)/2. Hence x+y>=2/3 and z>=1/2; the preliminary bound gives 96 x^2 y z>=5/4.

If T depends on Q, swap B1 and B2 and renormalize P'=-Q, Q'=-P to positive gaps by translations. D changes only by a constant and c,l are interchanged; the same proof applies.

## 2. Equal gap w=a (w=b follows by swapping B1,B2)

M=T-P belongs to {-a,0,a}. At each Q level both P values occur; if M is constant on a level it must equal zero. Call rows with M=0 matched, and the rest flipped. On matched rows L-A=2B1, and on flipped rows L-A=a-2X1. Both are injective on the indicated class, so c>=max(n_match,n_flip).

### One Q level has M constantly zero
Its single U value is disjoint from the other level's U palette since b!=a. The other level therefore has exactly two M values. If one of these is zero, all flipped rows belong to one (P,Q) state and n_flip<=k. For x<=1/2 the ratio 96 x^2 y z>=24 x^2(1-x)>=9/8 (monotone on [1/4,1/2]); for x>=1/2 it is at least 96(1/4)(1/4)^2=3/2.

If instead the other level has M values {-a,a}, every row there is flipped, and every row on the constant-zero level is matched. Let p=n_match/N. We show k+l>=n_match+n_flip/2 by the following counting argument, also reused below. Let m0 be the number of distinct A values among matched rows, and d=n_match-m0 the number of A values used twice there. At a twice-used A value t there is no matched row at t+a or t-a: the two P values with fixed Q already used at t would collide with one of its coordinates X1,X2. The reflected palette of M-A is A-M and contains all m0 matched A values. Flipped rows whose A values are among these d doubled positions have reflected values outside the matched palette (they shift by +/-a). There are at most two flipped rows per A value, and at most two per reflected value (one for each flipped state). Thus
l>=m0+[n_flip-2(k-d)]/2,
even if the bracket is negative. This yields the claimed inequality. Consequently x+y>=(1+p)/2; z>=max(p,1-p). The preliminary bound yields ratio >=6(1/4+p/2)max(p,1-p)>=3/2 (concavity on [0,1/2], increasing thereafter).

### Neither Q level has M constantly zero
Both levels have at least two M values, and their U palettes have union of size three. The two translates of {-a,0,a} can meet only if b=2a (b=a excluded), and then they intersect in the singleton a. Thus each level has exactly two M values; on Q=0 these are {0,a} or {-a,a}, and on Q=b they are {0,-a} or {-a,a}.

If both levels have {-a,a}, every row is flipped, giving c=N and the ratio at least 3/2.

If exactly one level has {-a,a}, matched rows occur at only the other Q level. There are at most three flipped states (two on the fully flipped level and one on the mixed level). The doubled-position argument above works with 3 replacing 2 in the bounds on flipped rows per A and per reflected value, giving k+l>=n_match+n_flip/3. Together with x,y>=1/4 this gives x+y>=max(1/2,(1+2p)/3). Hence ratio >=6 max(1/4,(1+8p)/12) max(p,1-p)>=9/8: on [0,1/4] use the first term, on [1/4,1/2] the quadratic (1+8p)(1-p)/2 is concave, and on [1/2,1] the product is increasing.

Finally both levels can be mixed, so b=2a and possible states (P,Q,T) are
0=(0,0,0), 1=(0,0,a), 2=(a,0,a), 3=(0,2a,0), 4=(a,2a,0), 5=(a,2a,a).
Write n_i for row counts, allowing zero. The flipped states are 1 and 4. Injectivity gives
k>=n0+n1, k>=n1+n3, k>=n2+n4, k>=n4+n5.
The first and last inequalities use equal D; the middle two use equal 2T-D, hence injectivity of B3. Adding, 4k>=N+n_flip, and c>=N-n_flip, so 4k+c>=2N. Also c>=N/2. Thus for x in [1/4,3/8] the ratio >=24 x^2(2-4x)>=3/2 (minimum at an endpoint, by the derivative), and for x>=3/8 the ratio >=12x^2>=27/16. This finishes all cases.

## Corollary: no thirteen-row counterexample with five binary palettes

By the earlier affine-pair obstruction assume no affine pair and by triangle injectivity there is no triangle of binary edges. The earlier all-row C5 and K2,3 obstruction excludes the cycle and all six-binary cases. A triangle-free five-edge graph on five vertices other than C5 is C4 with pendant edge (the only remaining bipartite type). Each of the four nonbinary sums A, B1+B2, B1+B3, B2+B3 has two incident binary readings in some triangle, and hence at least ceil(13/4)=4 values. For a strict counterexample its five nonbinary support sizes have product at most floor((13^4-1)/32)=892. The missing cross U has at least three values. Starting from 4^4*3=768, any increase exceeds 892. Thus the four sizes are exactly four and U has three. Since (A,D) identifies a row, |D|>=ceil(13/4)=4, so the theorem applies.

Remaining 13-row profiles: two disjoint binary edges and all other palettes ternary; three binary edges forming P3 plus K2, with its one wedge diagonal size 4 and other palettes 3; four binary edges forming C4 plus isolated vertex (both diagonals 4, remaining four palettes 3 except possibly one 4), or P5 with all three distance-two diagonals 4 and other palettes 3. These follow from the product budget and every two-binary wedge requiring its nonbinary diagonal to have >=4 values; in the C4 case a diagonal of size 4 forces four-valued common difference and hence both diagonals equal by rigidity. General N=13 remains open.

A four-column screen alone does not close the disjoint-two-edge case: choose B in {0,10000}, A=10000-B, C in {0,1,3}, E in {0,10,30}; take all nine (C,E) when B=0 and four when B=10000 (C=0 all E, C=1,E=0). Set X1=(C+E-B)/2, X2=A-X1, X3=C-X1, X4=E-X1. Each coordinate is injective (the sums/differences of C,E are distinct and the large gap separates the two blocks); the two disjoint sums are A,B, while the other four sums have at most three values (C,E,10000-C,10000-E). This is only a four-column model, not a five-column counterexample. A further fifth-column constraint is essential.
