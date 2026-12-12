# Unbounded Presburger certificates for positive and near-center negative offsets

For the strict greedy two-seed sequence, let (f<g) be its positive seeds. After g, membership is equivalent to nonmembership in the restricted twofold sumset (distinct summands). The following two sectors have exact eventual characteristic periods. The accompanying Python certificates use integer polyhedra in libisl, not finite numerical extrapolation.

## Positive offsets

Let f>=4, h>=1, 1<=x<f, g=(2h+1)f+x, and m=(6h+3)f+2x-1. Write a box (a,b,c,d) for qf+r with q=a,a+2,...,b and c<=r<=d, empty if either interval is empty. A block means the interval [jm,(j+1)m).

The initial block P consists of f, the box (2h+1,4h+1,x,f+x-1), and H, where H consists of (4h+4,4h+4,2x-2,2x-1) and (4h+6,6h+2,2x-1,2x-1). Let E consist of f, (2h+1,2h+1,x,f+x-2), and (2h+3,2h+3,x,f+x-1).

* h=1: all blocks after P are R={f,f+1} union (3,3,x,f+x-2), (5,5,x+1,f+x-1), H.
* Broad sector h>=3,x>=3 or h=2,x>=4: put a=2h+5, L=(a+2,4h+1,x,2x-3) union (a+2,4h+1,2x,f+x-1). R=E union H union L union (a,a,x,2x-4) union (a,a,2x,f+x-1). Block 1 replaces the last two boxes by (a,a,x,2x-3) and (a,a,2x-1,f+x-1). From block 2 onward use R.
* Remaining small offsets: let M=(2h+5,4h+1,2x,f+x-1) and R=E union H union M union (3,2h-1,x,x).
  - h=2,x=1: block 1 onward R.
  - h>=3,x=1: block 1 is E union H union M union (2h-1,2h-1,x,x) union (2h+5,2h+5,2x-1,2x-1); block 2 is E union H union M union (5,2h-1,x,x); block 3 onward R.
  - h>=2,x=2: same, omitting the low singleton in block 1.
  - h=2,x=3: same as x=2, with (2h+5,2h+5,x,x) added to block 1 and block 3 equal to block 2; block 4 onward R.

The least characteristic period is m: for h>=2 the unique longest consecutive run in R has length f and starts at g+2f, and for h=1 the two longest runs have length f-1 and starts differing by 2f+1, not half m. Thus no nonidentity cyclic translation preserves R. Consequently the least eventual gap period (in number of gaps) is |R|.

## Near-center negative offsets

Let h>=1, x>=2, f>=2x+2, g=(2h+1)f-x and m=(6h+3)f-2x-1. The raw rows below give residues in block j>=0, with 0<=i<h. Intervals with lower bound exceeding upper bound are empty.

Low row q=2i+1:
* r=-x occurs iff j>=h+1-i.
* -x+1<=r<=-2 occurs iff j>=max(1,h-i).
* r=-1 occurs iff j>=max(1,h-1-i).
* r=0 occurs iff i=0 or j>=1.
* r=1 occurs iff i=h-1 and j>=1.

Middle row q=2h+1+2i:
* -x<=r<=f-2x-1 always.
* r=f-2x iff j<h+1-i.
* f-2x+1<=r<=f-x-2 iff j<h-i.
* r=f-x-1 iff j=0 or (i>=1 and j<h-1-i).

Final middle row q=4h+1: 1-x<=r<=f-2x-1 always; r=-x and r=f-2x only at j=0.

High row q=4h+4+2i: let r=-3x-1+k, 0<=k<=x. For k=x always include. For k=x-1 include iff:
* i=0; or
* i=h-1>0 and j>=max(1,h-2); or
* 1<=i<h-1 with (i=1 and j>=h-2), (i=2 and j>=2h-6), or (i>=3 and j>=2h-3-i).

For k<=x-2:
* h=1: j>=2 for k=0, j>=1 otherwise.
* h>=2,i=0: threshold h if k=x-2, 2h-2 if k=x-3, 2h-1 otherwise; additionally j>=h+1 for k=0.
* h>=2,i=h-1: threshold h+1 for k=0, h otherwise.
* 1<=i<h-1: threshold 2h-2-i for k=x-2>=1, otherwise 2h-1-i.

In particular all high and low entries stabilize and the transient middle extras disappear by block 2h+1. This yields an eventual period m, with eventual block size (h+1)f+(h-1)x+2h.

## Exact proof of the recurrence for unbounded parameters

Normalize each candidate integer to n=jm+qf+r with j>=0, 0<=qf+r<m, 0<=r<f. These coordinates are unique. Write q=2u+p, p in {0,1}; split into two separate integer sets. All raw rows above give Presburger sets because their endpoints and conditions are affine in h,f,x,j,i and the raw digit; a finite digit carry t normalizes a raw digit v to r=v-tf and increases q by t. Carries -4 through 4 cover every displayed raw range. This introduces no product of two variables since t is separately fixed in each disjunct.

Normalize m=Mq*f+Mr, 0<=Mr<f. Mq=6h+3+c for positive offsets (c=0 or 1 chosen by 0<=2x-1-cf<f), and Mq=6h+2 for negative offsets, Mr=f-2x-1. Lexicographic bounds give the normalized domain and the domain D of n>g. The seed boundary S minus D is checked equal to exactly {f,g}.

For two normalized triples, any sum is represented by a block carry c in {0,1} and digit carry t in {-1,0,1}, via j=j1+j2+c, q=q1+q2-c*Mq+t, r=r1+r2-c*Mr-t*f. These bounds follow from the two input residues being below m and the normalized digits being below f. Fix both carries and input/output parities; in u coordinates all equations are affine integer equations. Enforce distinctness by lexicographic strict ordering for same parity, automatic for differing parity. Thus the image T of the candidate-set product under these maps is exactly its restricted twofold sumset. The code checks the two exact integer-set emptiness identities D intersect S intersect T=empty and D minus (S union T)=empty, as well as the seed boundary. By induction on n these identities uniquely prove membership agrees with the greedy rule. Unlike a bounded enumeration, these computations quantify over all admissible integer parameters and all j,u,r. Splitting digit parity avoids expensive/nonrobust coalescing of the full modular set.

Replay: from sims, run python3 periodicity_sectors_agent60.py (requires Python 3 and system libisl). All seven positive cases, with both possible modulus carries, and the near-center negative case passed exact tests (including vacuous empty carry domains). Positive sector independently checked by finite-horizon QF_LIA as well. The four basic-set counts for the near-center negative computation were [11,19,74,45]. This is a partial proof of the universal conjecture, not a complete solution or independent peer review. The primary-source priority comparison remains pending.
