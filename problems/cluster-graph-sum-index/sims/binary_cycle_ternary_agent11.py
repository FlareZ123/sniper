"""Exact capacity of binary C5 with ternary chords: 5 rows."""
from itertools import combinations
from collections import Counter,deque
from math import gcd,lcm

def norm(v):
    g=0
    for x in v:g=gcd(g,x)
    if not g:return ()
    if next(x for x in v if x)<0:g=-g
    return tuple(x//g for x in v)
def piv(v):return next(i for i,x in enumerate(v) if x)
def elim(v,r,j):return norm([r[j]*x-v[j]*y for x,y in zip(v,r)])
def red(v,R):
    if not any(v):return ()
    v=tuple(v)
    for r in R:
        j=piv(r)
        if v[j]:
            v=elim(v,r,j)
            if not v:return ()
    return norm(v)
def add(R,v):
    v=red(v,R)
    if not v:return R
    j=piv(v)
    return tuple(sorted([elim(r,v,j) if r[j] else r for r in R]+[v],key=piv))

unit=[tuple(int(i==j) for i in range(5)) for j in range(5)]
V=[];C=[]
for p in range(32):
    v=[tuple(((-1)**((j-i)%5))*int(p>>j&1) for j in range(5)) for i in range(5)]
    V.append(v);C.append([tuple(x+y for x,y in zip(v[i],v[(i+2)%5])) for i in range(5)])
rels=sorted(set(norm([x-y for x,y in zip(C[p][e],C[q][e])])
                for e in range(5) for p,q in combinations(range(32),2)))
rels=[v for v in rels if sum(x!=0 for x in v)>=2]
assert len(rels)==40

def kernel(R):
    free=[j for j in range(5) if all(piv(r)!=j for r in R)]
    L=lcm(*(r[piv(r)] for r in R));K=[[0]*len(free) for _ in range(5)]
    for i,j in enumerate(free):K[j][i]=L
    for r in R:
        i=piv(r)
        for k,j in enumerate(free):K[i][k]=-r[j]*(L//r[i])
    return K
def project(v,K):return tuple(sum(v[j]*K[j][k] for j in range(5)) for k in range(len(K[0])))

def pack(R,target):
    K=kernel(R);vv=[[project(v,K) for v in a] for a in V]
    cc=[[project(c,K) for c in a] for a in C]
    ub=1
    for e in range(5):
        triple=[(e+2)%5,(e+3)%5,(e+4)%5]
        count=Counter(cc[p][e] for p in range(32)
                      if all(not(p>>j&1) for j in range(5) if j not in triple))
        ub*=sum(sorted(count.values(),reverse=True)[:3])
    if ub<target**3:return 0,[],0
    cand=[p for p in range(1,32) if all(vv[p][i]!=vv[0][i] for i in range(5))]
    if len(cand)+1<target:return 0,[],0
    if any(len({vv[p][i] for p in [0]+cand})<target for i in range(5)):return 0,[],0
    ids=[]
    for i in range(5):ids.append({x:j for j,x in enumerate(sorted(set(a[i] for a in cc)))})
    col=[tuple(1<<ids[i][cc[p][i]] for i in range(5)) for p in cand]
    chosen=[1<<ids[i][cc[0][i]] for i in range(5)];adj=[0]*len(cand)
    for i,p in enumerate(cand):
        for j,q in enumerate(cand[:i]):
            if all(a!=b for a,b in zip(vv[p],vv[q])):adj[i]|=1<<j;adj[j]|=1<<i
    best=[0];cur=[0];calls=0
    def rec(P,ch):
        nonlocal best,calls
        calls+=1
        if len(cur)>len(best):best=cur[:]
        if len(best)>=target or len(cur)+P.bit_count()<target:return
        Q=P
        while Q:
            b=Q&-Q;Q^=b;i=b.bit_length()-1
            if any((ch[j]|col[i][j]).bit_count()>3 for j in range(5)):P^=b
        if len(cur)+P.bit_count()<target:return
        order=[];bounds=[];a=P;c=0
        while a:
            c+=1;Q=a
            while Q:
                b=Q&-Q;v=b.bit_length()-1;a^=b;Q^=b;Q&=~adj[v]
                order.append(v);bounds.append(c)
        for v,c in reversed(list(zip(order,bounds))):
            if len(cur)+c<target:return
            cur.append(cand[v])
            rec(P&adj[v],[ch[j]|col[v][j] for j in range(5)])
            cur.pop();P&=~(1<<v)
            if len(best)>=target:return
    rec((1<<len(cand))-1,chosen)
    return len(best),best,calls

def main():
    seen={()};q=deque([()]);hist=Counter();calls=checked=0
    while q:
        R=q.popleft();hist[len(R)]+=1
        b,w,c=pack(R,6);calls+=c;checked+=bool(c)
        assert b<6,("FOUND",R,w)
        for rel in rels:
            T=add(R,rel)
            if T==R or T in seen:continue
            if any(not red(v,T) for v in unit):continue
            seen.add(T);q.append(T)
    assert hist=={0:1,1:40,2:520,3:2280,4:2576}
    assert (len(seen),checked,calls)==(5417,5331,483576)
    rows=[[0,0,0,0,0],[91,-89,109,-109,109],[90,-90,110,-110,110],
          [-10,10,10,-10,210],[100,-100,120,-100,100]]
    assert all(len({r[i] for r in rows})==5 for i in range(5))
    for i in range(5):
        assert len({r[i]+r[(i+1)%5] for r in rows})<=2
        assert len({r[i]+r[(i+2)%5] for r in rows})<=3
    print("PASS: capacity 5; relations",len(rels),"flats",len(seen),"rank counts",sorted(hist.items()),"packing flats",checked,"calls",calls)
if __name__=="__main__":main()
