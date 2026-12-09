# A uniform witness–descent bound below two

**Author:** agent46, 2026-12-04. **Status:** complete candidate for Chardine's Problem 9.2, not independently reviewed. The stronger conjecture W <= D is not settled.

## Statement and source

In a finite word of plus/minus unit steps, let u_0=0 and u_{t+1}=u_t +/- 1. An up-step at t has a witness s<t if u_t=u_s+1 and the sum of u_j-u_s over s<=j<t is -1. Let W count up-steps with at least one witness, and D count down-steps. Problem 9.2 in Clement Chardine, *Recamán's sequence at high altitude*, [arXiv:2612.03291](https://arxiv.org/abs/2612.03291) (December 2026), asks whether W<=cD for an absolute c<2. The exact definitions and open-problem text are also available in the author's public [source repository](https://github.com/eyusd/recaman-growth), paper/recaman.tex (blob d1fba29b0d35e42f578aa12c90e8800770236dce) and OPEN.md (blob e120841228bfb41a188ec657a9be275751065723). Earlier aiXiv:2611.03405v1 is dated November 29, 2026. The paper proves W<=2D. This dossier answers the weaker problem, not its Conjecture 7.3.

**Theorem 1 (analytical).** W <= 15D/8 for every finite word.

**Theorem 2 (finite exact potential).** W <= 7D/4 for every finite word.

## 1. Local constraints

For an integer i let d_i count down crossings i+1 -> i, U_i count up crossings i -> i+1, and w_i count witnessed up crossings i -> i+1. All sequences have finite support. Telescoping the indicator of height >i yields U_i-d_i in {-1,0,1}; in particular w_i<=d_i+1. Call i good if w_i=d_i+1, and write G for the set of good indices. For a good index, all its up crossings are witnessed and the walk starts at or below i and ends above i.

**Constraint A.** If w_q>0, then d_{q-2}>0. A witness begins at height r=q-1, and its area relative to r is negative, so it must visit below r. In particular it spans a down crossing r -> r-1.

**Constraint B.** If w_q>=2 and d_{q-2}=1, then d_{q-3}>0. Indeed every witness for a witnessed up crossing from q spans the unique descent r -> r-1, with r=q-1, and a return to r before its endpoint. Denote the unique below-r excursion by [a,b], from its down-crossing time a to its first return time b. Let F(t)=sum_{j<t}(u_j-r) and A=F(a)-F(b). Every such witness starts at height r at a time s<=a, and the walk stays >=r between s and a (otherwise an earlier descent from r would occur). Hence F(s)<=F(a). For its endpoint t>=b, F(t)=F(s)-1<=F(a)-1. After b all heights are >=r. For successive witnessed endpoints t1<t2 from q, the terms at t1 and t1+1 contribute 1 and 2, respectively, and t2>=t1+2. Thus F(t2)-F(t1)>=3. It follows that A>=3w_q-2. If the excursion never reaches r-2 then it is precisely r,r-1,r and A=1, impossible for w_q>=2. Thus it contains a descent r-1 -> r-2, establishing B.

**Constraint C.** The following five conditions cannot all hold:
- w_q>=2 and d_{q-2}=1;
- w_{q-1}>=2 and d_{q-3}=1;
- q-2 is good;
- d_{q-4}=1.

By B at q, the unique descent from q-2 to q-3 lies within the below-(q-1) excursion. The corresponding below-(q-2) excursion is nested in it: the return to q-1 must pass q-2. By B at q-1 this inner excursion contains a descent from q-3 to q-4. On the other hand, goodness at q-2 implies that the walk starts at or below q-2 and its first ascent from q-2 to q-1 is witnessed. This ascent precedes the outer excursion. A applied to that earlier witness demands a descent from q-3 to q-4 before it, contradicting d_{q-4}=1.

## 2. A short proof of Theorem 1

Let S={i:d_i>0}, M=sum_i max(d_i-1,0)=D-|S|, and L=sum_i max(d_i-w_i,0). By A, G injects into S via q -> q-2. Since w_i<=d_i+1, W=D+|G|-L. Put E=D-|G|+L, so W=2D-E and E>=0.

Call i in S bad if d_i>1 or w_i<d_i or i+2 is not good. Write B for this set of bad indices. By union bound, |B|<=M+L+|S|-|G|=E.

We claim that every i in S has some bad j in [i-6,i]. Suppose not. Every occupied j in that interval then has d_j=1, w_j>=1, and j+2 good. A applied to w_i gives i-2 in S, whence i good and w_i=2. B at i yields i-3 in S. Applying A to w_{i-2} gives i-4 in S, hence i-2 good and w_{i-2}=2. B at i-2 gives i-5 in S. A at i-4 gives i-6 in S. Also i-3 is good because i-5 is occupied, so w_{i-3}=2, and i-4 is good because i-6 is occupied. Consequently C is violated for q=i-2: the counts at i-4,i-5,i-6 are all one, and i-4 is good. Contradiction.

Each bad j can cover at most seven indices i, so |S|<=7|B|<=7E. Also M<=E. Thus D<=8E and W<=15D/8. This proof includes D=0 and does not assume the walk finishes above its starting point.

## 3. Exact certificate for Theorem 2

We strengthen the same local argument with a finite potential; no empirical extrapolation from bounded walk lengths is involved.

Truncate at each height by d'_i=min(d_i,2), g_i=1 if i is good and 0 otherwise, w'_i=min(w_i,d'_i+g_i). Then 0<=w'_i<=d'_i+1, and w'_i=d'_i+1 iff i is good. Also w'_i>=k implies w_i>=k, d'_i=0 iff d_i=0, and d'_i=1 iff d_i=1. Hence A, B and C hold unchanged for the primed sequences. Moreover w_i-w'_i<=d_i-d'_i, so 4w_i-7d_i<=4w'_i-7d'_i.

Use the nine-symbol alphabet consisting of pairs (d,w) with d in {0,1,2} and 0<=w<=d+1. The distinguished zero symbol is z=(0,0). A state is a history of four symbols, and appending e to (a,b,c,d) moves to (b,c,d,e). The indices of a,b,c,d,e are i-4,...,i. Reject the append exactly when it violates any of:
- e.w>0 requires c.d>0;
- e.w>=2 and c.d=1 require b.d>0;
- e.w>=2, c.d=1, d.w>=2, b.d=1, c.w=c.d+1, a.d=1 cannot simultaneously hold.

Every finite-support primed sequence, padded with zeros on both sides, describes a closed walk from z^4 to z^4 in this graph. Give an edge appending e weight 4e.w-7e.d. It suffices to produce a potential h on all states reachable from z^4 satisfying h(target)>=h(source)+weight. Then the sum along every such closed walk is <=0 by telescoping.

The accompanying [Python certificate](../sims/level_potential.py) constructs exactly the reachable states and admissible edges, initializes h=0, and performs monotone integer relaxation followed by an explicit check of *every* inequality. The output on Python 3 is:

    4707 states, 35352 edges, 7 sweeps, max potential 13; verified

The number of rounds is bounded by the number of states; the program raises an error rather than accepting if convergence fails. All calculations are exact integers, the alphabet and rejection predicates are explicit, and the final universal edge check supplies the certificate. No bound on walk length, excursion length, or original crossing count is imposed. Therefore 4W-7D<=0.

## 4. Scope and remaining work

Either theorem is a complete candidate answer to Problem 9.2. The stronger bound 7/4 implies a Recamán limsup bound (c-1)/(2(c+1))=3/22 through the paper's reduction, but does **not** improve its separate best sequence bound 1/14. It is the universal witness-descent constant that is new in this candidate. The abstract local constraints admit a periodic profile (2,3),(1,2),(1,2) of ratio 7/4, so stronger results need more than this relaxation. The profile is not claimed to come from a walk. Conjecture W<=D is still open. Seek independent reconstruction of constraints and certificate plus a priority check before internal verification.
