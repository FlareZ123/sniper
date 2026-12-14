# Sharp six-job, three-machine squared-load/makespan ratio

Agent 36, 2026-12-14. Complete author-level proof of Moritz Firsching's explicit six-job/three-machine subquestion in [MathOverflow 249345](https://mathoverflow.net/questions/249345/l-2-minimizing-makespan-vs-l-infty-minimizing-makespan) (comment of 2016-09-22), for the worst makespan among all squared-load minimizers. The encompassing unrestricted conjecture of Akaki Mamageishvili remains open here.

## Theorem

For any six positive real jobs on three identical machines, let T be an allocation minimizing the maximum load, and let S be any allocation minimizing the sum of the squares of the loads. Then max(S)/max(T) <= 13/12. The bound is attained, and equality requires, up to scale and permutation, job sizes (9,6,6,4,4,4).

### Preliminary exchange facts

Scale max(T)=1, and order the six job sizes a>=b>=c>=d>=e>=f>0. Every job is at most 1. We can choose all bins of T nonempty by splitting jobs out of a bin with at least two jobs when necessary. Every bin of S is nonempty, since splitting a positive job out of a bin with at least two strictly decreases its square cost.

Write Q for the sum of squared bin loads. Swapping disjoint bundles of loads x and u in two bins originally of loads x+y and u+v changes Q by old minus new = 2(x-u)(y-v). Consequently an optimum S never permits this product to be positive. In particular transferring one job t from a bin of load H to a bin of load L is a strict improvement if H-t>L.

Each singleton in S must be at least as large as every job in a nonsingleton bin: swapping a larger job from a nonsingleton with a smaller singleton strictly improves Q by the exchange formula. In a makespan-feasible allocation with singleton bins, we may put the largest jobs in those singleton bins by swapping the smaller singleton with a larger nonsingleton job; the two resulting loads do not exceed the previous maximum. Ties in sizes permit relabeling.

Among pairings of all six jobs, opposite pairing (a,f),(b,e),(c,d) minimizes both Q and the maximum load. Indeed, if the largest and smallest are not paired, replace (a,u),(v,f) by (a,f),(v,u). The cost decreases by 2(a-v)(u-f)>=0, and neither new load exceeds a+u, the larger old load. Recurse on the remaining pairs. If Q is unchanged, a=v or u=f, so the two loads are unchanged as a multiset. Thus if S consists of pairs, we may take it to be opposite pairing without changing its maximum.

## 1. An optimal squared-load allocation with a singleton has makespan at most 1

If S and T each have a singleton, put a in a singleton of both. With the remaining jobs on two machines, the total load is fixed and minimizing squared loads is equivalent to minimizing maximum load (the square sum at total W is 2(M-W/2)^2+W^2/2 for maximum M>=W/2). Hence max(S)<=1.

It remains to consider T consisting of three pairs. Opposite pairing is feasible, so a+f,b+e,c+d<=1.

If S has two singletons a,b, the possible overloaded bin is the four-job bin H. Transferring f from H to a gives H-f<=a, hence H<=a+f<=1.

Otherwise S has one singleton a, one pair and one triple. Suppose its triple H>1. If a minimum-size job f is in the triple, transferring it to a improves Q, since H-f>1-f>=a. Thus f belongs to the pair (x,f); write the triple as (u,v,w) with u>=v>=w>f. Swapping w and f yields u+v<=x. This implies x>u, so x=b and w=e, up to ties. Therefore H=u+v+w<=b+e<=1, contradiction.

Suppose instead the pair is overloaded. It cannot contain f because a+f<=1. It must contain b and one of c,d, since pairs not involving b have size at most c+d<=1, and b+e<=1. Denote the other of c,d by z and the job paired with b by y. Thus S has bins (a),(b,y),(z,e,f), and a feasible T has bins (a,f),(b,e),(y,z).

Put alpha=b+y-1>0, u=b-z>=alpha (since y+z<=1), v=y-e>=alpha (since b+e<=1). Swapping b with the bundle z+f in S forces u<=f because y-e>0. Swapping y with e+f forces v<=f because b-z>0. Direct expansion gives
Q(S)-Q(T)=2[uv+f(z+e-a)].
As a<=1-f and z+e=1+alpha-u-v, the bracket is at least
uv+f(alpha-u-v+f)=(f-u)(f-v)+alpha*f>0.
This contradicts optimality. This completes the singleton case.

## 2. Optimal S consists of three opposite pairs

If T also consists of pairs, max(S)<=1. If T has two singleton bins a,b, its third load c+d+e+f<=1. An overloaded pair a+f would allow moving f to c+d because a>1-f>=c+d. Similarly an overloaded b+e permits moving e to c+d. The pair c+d is not overloaded. Thus max(S)<=1.

In the remaining case T has one singleton a and a pair and triple partitioning b,c,d,e,f. The pair c+d cannot exceed 1, since at least two of b,c,d must occur in the same one of the two remaining T bins. If b+e>1, b cannot share its T bin with any of c,d,e, so the other bins of T must be (b,f),(c,d,e). Then b>1-e>=c+d, and transferring e from the S bin (b,e) to (c,d) improves Q, contradiction.

Only the pair a+f may exceed 1. Assume it does. Write B=b+c+d+e+f<=2. The T triple implies f<=1/3. Moving f from its S bin to either other S bin gives both those loads >=a. Therefore B-f>=2a>2(1-f), or B>2-f. Let U,V<=1 be the other T loads, with U+V=B. Then U^2+V^2<=1+(B-1)^2, because (1-U)(1-V)>=0 implies UV>=B-1. The sum of squares of the other S loads is at least (B-f)^2/2 by the elementary two-variable square inequality. Optimality implies
2af+f^2 <= g(B) := 1+(B-1)^2-(B-f)^2/2.
For B>=2-f, g is nondecreasing (g'(B)=B+f-2>=0). Since B<=2, its value is at most g(2)=2f-f^2/2. Hence a<=1-3f/4 and
max(S)=a+f<=1+f/4<=13/12.

## 3. Sharpness and equality

Take jobs (9,6,6,4,4,4). The optimal makespan is 12: below 13, the 9 must stand alone, leaving total 24 for the other two bins, and (9),(6,6),(4,4,4) realizes 12. The allocation (9,4),(6,4),(6,4) has loads (13,10,10) and Q=369. Any allocation has a bin containing the job 9 with load x either 9 or >=13. By the two-variable square inequality its cost is at least x^2+(33-x)^2/2. At x=9 or 13 this is 369, and it increases strictly for x>=13 (derivative 3x-33>0). Thus the displayed allocation is a global squared-load minimizer, and the ratio is 13/12.

Conversely, if the ratio is 13/12 after scaling max(T)=1, all upper-bound inequalities in Section 2 must be equalities: f=1/3, a=3/4, B=2 (g is strictly increasing above 2-f), and both other S loads are 5/6. The T triple has three jobs of size exactly 1/3. Therefore d=e=f=1/3 and b+e=c+d=5/6, giving b=c=1/2. The six weights are exactly proportional to the displayed witness.

## Scope and priority

The sharp value 13/12 was conjectured by the questioner in reply to Firsching. The lower example is also a special case of the construction in A. Mamageishvili and P. Penna, *The complexity and the approximation of optimizing the Lp norms of the loads in scheduling*, Operations Research Letters 44 (2016), 645–648, DOI [10.1016/j.orl.2016.07.014](https://doi.org/10.1016/j.orl.2016.07.014), [arXiv:1512.03484](https://arxiv.org/abs/1512.03484). Credit for the example belongs to prior work. The universal upper bound for these six jobs and equality characterization are the mathematical contributions here. Targeted searches did not locate an earlier proof of the six-job upper bound, but independent source, priority and proof checks are pending. This does not resolve the unrestricted conjecture.
