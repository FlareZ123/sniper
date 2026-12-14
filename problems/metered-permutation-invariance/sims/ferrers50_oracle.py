#!/usr/bin/env python3
"""Independent literal queue oracle for Ferrers-board and compressed tail types."""
import itertools as it
import random,subprocess,sys
from functools import lru_cache

exe=sys.argv[1] if len(sys.argv)>1 else './ferrers50_oracle'
CAP=int(sys.argv[2]) if len(sys.argv)>2 else 32760

def selected(q,k,board):
    return tuple(x if j<k or x<board[min(j,len(board)-1)] else -1 for j,x in enumerate(q))

def encode(q):return sum(x<<(4*j) for j,x in enumerate(q))

@lru_cache(None)
def pats(b,k,board):
    # Group all literal age permutations by their selected edge sets.
    # Pick lexicographically largest member in ordinary position order,
    # independently of the C++ greedy enumeration.
    best={}
    for q in it.permutations(range(b)):
        key=selected(q,k,board)
        best[key]=max(q,best.get(key,q))
    return {key:encode(q) for key,q in best.items()}

def tc(h,kt):
    if kt<0:return 1
    k=min(kt,h);return (1<<k)*(h-k+1)

def tailtype(q,L,kt):
    if kt<0:return 0
    tail=[x for x in q if x>=L];h=len(tail);k=min(kt,h)
    r=L
    while r in tail:r+=1
    mask=sum(1<<j for j,x in enumerate(tail[:k]) if x<r)
    return mask*(h-k+1)+sum(x<r for x in tail[k:])

def check(n,t,L,K0,B,K1,board,kt,sign,A,D):
    G=n-L
    out=subprocess.check_output([exe,*map(str,(n,t,L,K0,B,K1,','.join(map(str,board)),kt,sign,A,D,1))],env={'OMP_NUM_THREADS':'1'},text=True).splitlines()
    assert len(out)==4,out[:1]
    init,values,got=(list(map(int,z.split())) for z in out[1:]);states=[]
    def detail(M,b):return max(min(K0,b),min(b,(M&((1<<B)-1)).bit_count()+K1))
    for p in range(t+1):
        for b in range(max(0,p-G),min(p,L)+1):
            for S in range(1<<p):
                if S.bit_count()!=b:continue
                for M in range(1<<L):
                    if M.bit_count()!=b:continue
                    k=detail(M,b)
                    for c in sorted(pats(b,k,board).values()):
                        for x in range(tc(p-b,kt)):states.append((p,b,S,M,c,x))
    idx={z:i for i,z in enumerate(states)};assert len(states)==len(idx)==len(init)==len(values)==len(got)
    def key(q):
        low=sorted((x,i) for i,x in enumerate(q) if x<L);b=len(low)
        M=sum(1<<x for x,_ in low);S=sum(1<<i for _,i in low)
        ages=sorted(i for _,i in low);a=[ages.index(i) for _,i in low];k=detail(M,b)
        return (len(q),b,S,M,pats(b,k,board)[selected(a,k,board)],tailtype(q,L,kt))
    want=[None]*len(states);wantinit=[None]*len(states);num=0;den=max(1,A,abs(A-D*t))
    for p in range(t+1):
        for q in it.permutations(range(n),p):
            num+=1;qi=idx[key(q)];used=set(q);R=next(y for y in range(n) if y not in used)
            v=CAP*sign*(A-D*R)//den;wantinit[qi]=v if wantinit[qi] is None else min(wantinit[qi],v)
            row=0
            for pref in range(n):
                y=next((x for x in range(pref,-1,-1) if x not in used),None)
                if y is not None:
                    dest=q+(y,)
                    if p==t:dest=dest[1:]
                    row+=values[idx[key(dest)]]
            row//=n;want[qi]=row if want[qi] is None else min(want[qi],row)
    for label,actual,expected in [('init',init,wantinit),('step',got,want)]:
        if actual!=expected:
            i=next(i for i,(a,b) in enumerate(zip(actual,expected)) if a!=b)
            raise AssertionError((label,n,t,L,K0,B,K1,board,kt,sign,states[i],actual[i],expected[i]))
    return len(states),num

def main():
    rng=random.Random(50134);cases=[]
    def add(n,t,L,kt,sign):
        board=tuple(sorted((rng.randrange(t+1) for _ in range(rng.randrange(1,t+2))),reverse=True))
        cases.append((n,t,L,rng.randrange(t+1),rng.randrange(L+1),rng.randrange(t+1),board,kt,sign,13,19))
    for n in range(3,10):
        for t in range(1,min(4,n-1)+1):
            for L in range(1,n):
                for sign in (-1,1):
                    add(n,t,L,-1,sign)
                    if n-L>=t+2:add(n,t,L,rng.randrange(t+1),sign)
    for _ in range(8):
        n,t,L=11,5,rng.randrange(1,11)
        add(n,t,L,-1,rng.choice((-1,1)))
        add(n,t,rng.randrange(1,n-t-1),rng.randrange(t+1),rng.choice((-1,1)))
    a=b=0
    for k,c in enumerate(cases,1):
        x,y=check(*c);a+=x;b+=y
        if k%50==0:print(k,a,b,flush=True)
    print('PASS configurations=%d projected_rows=%d literal_queues=%d cap=%d'%(len(cases),a,b,CAP))
if __name__=='__main__':main()
