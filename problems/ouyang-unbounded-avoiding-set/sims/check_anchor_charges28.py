"""Exact local event-subset certificate for a hole and three nonanchor labels.
Only the standard library. Coordinates are independent formal basis vectors.
"""
from itertools import permutations
from functools import lru_cache

ZERO=(0,0,0)
LABELS=[(1,0,0),(0,1,0),(0,0,1)]
S=[ZERO]+LABELS
add=lambda *v:tuple(map(sum,zip(*v)))
neg=lambda v:tuple(-x for x in v)
sub=lambda a,b:add(a,neg(b))

def geometry():
    E=[]
    def ev(k,t,s,u,A,D):
        E.append((k,t,s,u,frozenset(A),frozenset(D)))
    for t,s in permutations(range(3),2):
        T,X=LABELS[t],LABELS[s]
        ev('P',t,s,-1,[sub(X,T),X],[neg(T)])
        ev('Q',t,s,-1,[T],[sub(T,X),neg(X)])
    for t,s,u in permutations(range(3),3):
        T,X,U=LABELS[t],LABELS[s],LABELS[u]
        ev('M1',t,s,u,[T,neg(U)],[sub(T,U),neg(add(U,X))])
        ev('M2',t,s,u,[sub(X,U),X,add(X,T)],[neg(U),add(sub(X,U),T)])
        ev('M3',t,s,u,[sub(X,T),X,sub(sub(X,T),U)],[neg(T),sub(X,U),neg(add(T,U))])
    pts=sorted(set().union(*(e[4]|e[5] for e in E),{ZERO})); ix={x:i for i,x in enumerate(pts)}
    mask=lambda xs:sum(1<<ix[x] for x in xs)
    AN=[mask({sub(x,s) for s in S}&ix.keys()) for x in pts]
    DN=[mask({add(x,s) for s in S}&ix.keys()) for x in pts]
    hole=mask([ZERO])
    EM=[(k,t,s,u,mask(a),mask(d)) for k,t,s,u,a,d in E]
    return pts,AN,DN,hole,EM

def verify(w):
    pts,AN,DN,hole,EM=geometry()
    @lru_cache(None)
    def legal(a,d):
        if (a|d)&hole:return False
        for i in range(len(pts)):
            if (a>>i)&1 and (AN[i]&d).bit_count()>1:return False
            if (d>>i)&1 and (DN[i]&a).bit_count()>1:return False
        return True
    E=sorted(EM,key=lambda e:-w[e[1]])
    weights=[w[e[1]] for e in E]
    suff=[sum(weights[j:]) for j in range(len(E)+1)]
    double=sum(1<<(3*t+s) for t,s in permutations(range(3),2) if w[t]==2)
    limit=4*sum(w)-sum(x==2 for x in w)
    calls=0
    def check(i,a,d,val,p,q):
        nonlocal calls;calls+=1
        if val+suff[i]<=limit:return True
        if not legal(a,d):return True
        if i==len(E):return val-(p&q&double).bit_count()<=limit
        k,t,s,u,aa,dd=E[i]
        bit=1<<(3*t+s)
        return check(i+1,a|aa,d|dd,val+w[t],p|(bit if k=='P' else 0),q|(bit if k=='Q' else 0)) and check(i+1,a,d,val,p,q)
    ok=check(0,0,0,0,0,0)
    assert ok,(w,limit,calls)
    print('weights',w,'limit',limit,'nodes',calls,'PASS')
    return calls

if __name__=='__main__':
    assert len(geometry()[0])==25 and len(geometry()[-1])==30
    for b in range(4):verify([2]*b+[1]*(3-b))
