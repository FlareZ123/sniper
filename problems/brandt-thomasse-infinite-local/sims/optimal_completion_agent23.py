"""Exact optimal induced finite completion in an ordered Vega datum.
Outer mask bits: X,Y,A0,A1,A2,B0,B1,B2. An inner input position is a twin
class; mandatory[i] means that at least one W vertex belongs to that class.
Costs count added vertices; retain all W multiplicities outside the algorithm.
No external dependencies. --check adds exhaustive small-word diagnostics.
"""
from itertools import combinations, product
from collections import defaultdict
import argparse
X,Y=0,1
A=lambda i:2+i%3
B=lambda i:5+i%3
SHELL=252
EMPTY=(-1,0)

def bit(mask,i):return bool(mask>>i&1)
def edge_outer(i,j):
    if i>j:i,j=j,i
    return (i,j)==(X,Y) or (i==X and 2<=j<5) or (i==Y and 5<=j<8) or (2<=i<5<=j and i-2!=j-5)

def adjacency(colors,mask):
    types=[i for i in range(8) if bit(mask,i)]
    n=len(types)+len(colors);adj=[0]*n;t=len(types)
    for i,j in combinations(range(n),2):
        if j<t:e=edge_outer(types[i],types[j])
        elif i<t:e=types[i] in (A(colors[j-t]),B(colors[j-t]))
        else:e=(colors[j-t]-colors[i-t])%3==1
        if e:adj[i]|=1<<j;adj[j]|=1<<i
    return adj

def saturated(adj):
    return len(adj)>=2 and all(adj[i]>>j&1 or adj[i]&adj[j] for i,j in combinations(range(len(adj)),2))

def c6free(adj):
    # In a triangle-free graph, an induced C6 iff an independent triple has
    # one witness for each pair which misses the third. The witnesses are
    # distinct and pairwise nonadjacent because any two share an endpoint.
    for i,j,k in combinations(range(len(adj)),3):
        if (adj[i]>>j&1) or (adj[i]>>k&1) or (adj[j]>>k&1):continue
        if (adj[i]&adj[j]&~adj[k]) and (adj[i]&adj[k]&~adj[j]) and (adj[j]&adj[k]&~adj[i]):return False
    return True

def admissible(first,h,mask):
    """h is 0,1,2 or actual number of forward runs >=3.
    For h>=3 only h mod 3 matters (3,4,5 are canonical states).
    """
    if h<=2:return saturated(adj:=adjacency([(first+i)%3 for i in range(h)],mask)) and c6free(adj)
    if mask&3:return mask&SHELL==SHELL and h%3!=0
    if mask&SHELL==SHELL:return False
    f=first;t=(first+h-1)%3
    if f==t and not(bit(mask,A(f)) or bit(mask,B(f))):return False
    for i,j in ((f-1,f),(t+1,t)):
        if bit(mask,A(i)) and not bit(mask,B(j)):return False
        if bit(mask,B(i)) and not bit(mask,A(j)):return False
    for i,j in combinations(range(3),2):
        k=3-i-j
        if bit(mask,A(i)) and bit(mask,A(j)) and not bit(mask,B(k)):return False
        if bit(mask,B(i)) and bit(mask,B(j)) and not bit(mask,A(k)):return False
    return True

def advance(state,c):
    f,h=state
    if h==0:return c,1
    last=(f+h-1)%3
    if c==last:return state
    if c!=(last+1)%3:return None
    return f,3 if h==5 else h+1

def min_completion(colors,mandatory,available=255,required=0,trace=False):
    """Return minimum added vertices and optional chosen classes + outer mask.
    colors/mandatory are finite sequences in increasing inner-class order.
    All required outer types must be available; W multiplicities are retained.
    Runtime linear in number of positions with 16-state DP; optional traceback
    stores predecessor maps, not whole selected subsequences in each state.
    """
    assert len(colors)==len(mandatory) and required&~available==0
    dp={EMPTY:0};history=[]
    for c,must in zip(colors,mandatory):
        nxt={};prev={}
        def put(s,cost,old,take):
            if s not in nxt or cost<nxt[s]:nxt[s]=cost;prev[s]=(old,take)
        for s,cost in dp.items():
            if not must:put(s,cost,s,False)
            q=advance(s,c)
            if q is not None:put(q,cost+(not must),s,True)
        dp=nxt
        if trace:history.append(prev)
    candidates=[(cost+(mask&~required).bit_count(),s,mask) for s,cost in dp.items() for mask in range(256) if mask&~available==0 and required&~mask==0 and admissible(*s,mask)]
    if not candidates:return None
    val,state,mask=min(candidates)
    if not trace:return val
    chosen=[]
    for i in range(len(colors)-1,-1,-1):
        state,take=history[i][state]
        if take:chosen.append(i)
    assert state==EMPTY
    return val,tuple(reversed(chosen)),mask

def exact_andrasfai(colors):
    """Minimum added vertices, for nonempty W in ordered Andrasfai (or core).
    colors lists all prescribed vertices in order, repeated classes allowed.
    """
    assert colors
    b=1;f=0
    for a,c in zip(colors,colors[1:]):
        if a!=c:b+=1;f+=(c-a)%3==2
    return f+((b+f)%3==1)

def check():
    # Analytic table independently compared with direct saturation and C6.
    # For no apex, for all h>=3 the only saturated non-Andrasfai mask is
    # the complete six-vertex shell, which fails D2. Verify finite sample.
    for h in range(3,44):
        for mask in range(0,256,4):
            adj=adjacency([i%3 for i in range(h)],mask)
            assert admissible(0,h,mask)==(saturated(adj) and c6free(adj)),(h,mask)
    print('No-apex classifier: 2,624 direct graph checks PASS')
    # Brute optimum over all subsets of the inner word and outer masks.
    # This brute route computes admissibility via the reduced word condition;
    # for reverse neighboring runs, saturation fails independent of outer.
    def brute(colors,mandatory,available,required):
        opts=[i for i,x in enumerate(mandatory) if not x];best=None
        for m in range(1<<len(opts)):
            take={i for i,x in enumerate(mandatory) if x}|{i for j,i in enumerate(opts) if m>>j&1}
            w=[colors[i] for i in sorted(take)];runs=[]
            for c in w:
                if not runs or runs[-1]!=c:runs.append(c)
            if any((b-a)%3!=1 for a,b in zip(runs,runs[1:])):continue
            for mask in range(256):
                if mask&~available or required&~mask:continue
                if admissible(runs[0] if runs else -1,len(runs),mask):
                    cost=m.bit_count()+(mask&~required).bit_count()
                    if best is None or cost<best:best=cost
        return best
    import random
    rng=random.Random(231812)
    ncases=500
    for _ in range(ncases):
        h=rng.randrange(4,11);colors=[i%3 for i in range(h)]
        if h%3==0:colors=colors[:-1]
        mandatory=[rng.randrange(2)==1 for c in colors]
        available=rng.choice([253,255]);required=rng.randrange(256)&available
        got=min_completion(colors,mandatory,available,required,trace=True)
        want=brute(colors,mandatory,available,required)
        assert got is not None and got[0]==want,(colors,mandatory,required,got,want)
        v,ind,mask=got
        assert all(not x or i in ind for i,x in enumerate(mandatory))
        assert v==sum(not mandatory[i] for i in ind)+(mask&~required).bit_count()
        assert saturated(adjacency([colors[i] for i in ind],mask))
    print('500 exact optimal-completion brute comparisons PASS')
    for n in range(1,100):
        colors=[(2*i)%3 for i in range(n)]
        assert n+exact_andrasfai(colors)==2*n-1+(n%3==1)
    print('Pointwise Andrasfai sharp formula PASS')
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--check',action='store_true');args=p.parse_args()
    if args.check:check()
