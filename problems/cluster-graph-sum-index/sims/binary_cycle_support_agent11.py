"""Exhaustive uniform support-product obstruction for binary C5."""
from binary_cycle_ternary_agent11 import unit,V,C,rels,kernel,project,add,red
from collections import Counter,deque
from math import prod
MIN=11

def search(R):
    K=kernel(R)
    vv=[[project(v,K) for v in a] for a in V]
    cc=[[project(c,K) for c in a] for a in C]
    cand=[0]+[p for p in range(1,32) if all(vv[p][i]!=vv[0][i] for i in range(5))]
    if min(len({vv[p][i] for p in cand}) for i in range(5))<MIN:return None,0
    ids=[{x:j for j,x in enumerate(sorted(set(a[e] for a in cc)))} for e in range(5)]
    adj=[sum(1<<j for j,q in enumerate(cand) if all(a!=b for a,b in zip(vv[p],vv[q]))) for p in cand]
    col=[tuple(1<<ids[e][cc[p][e]] for e in range(5)) for p in cand]
    groups=[[sum(1<<i for i,c in enumerate(col) if c[e]==1<<j) for j in range(len(ids[e]))] for e in range(5)]
    selected=[0];calls=0
    def bound(P,cap,ch):
        k=len(selected);cap=min(cap,P.bit_count())
        if k+cap<MIN:return False
        counts=[]
        for e in range(5):
            old=sum((P&g).bit_count() for j,g in enumerate(groups[e]) if ch[e]>>j&1)
            new=sorted(((P&g).bit_count() for j,g in enumerate(groups[e]) if not(ch[e]>>j&1)),reverse=True)
            c=ch[e].bit_count();i=0;least=[]
            for d in range(cap+1):
                while old<d:
                    old+=new[i];i+=1
                least.append(max(3,c+i))
            counts.append(least)
        return any(32*prod(c[d] for c in counts)<(k+d)**4 for d in range(max(0,MIN-k),cap+1))
    def dfs(P,ch):
        nonlocal calls
        calls+=1;k=len(selected)
        if k>=MIN and 32*prod(c.bit_count() for c in ch)<k**4:
            return [cand[i] for i in selected]
        if k+P.bit_count()<MIN:return None
        order=[];bounds=[];a=P;c=0
        while a:
            c+=1;Q=a
            while Q:
                b=Q&-Q;v=b.bit_length()-1;a^=b;Q^=b;Q&=~adj[v]
                order.append(v);bounds.append(c)
        if not bounds or not bound(P,bounds[-1],ch):return None
        for v,c in reversed(list(zip(order,bounds))):
            if k+c<MIN or not bound(P,c,ch):return None
            selected.append(v)
            w=dfs(P&adj[v],tuple(a|b for a,b in zip(ch,col[v])))
            selected.pop();P&=~(1<<v)
            if w is not None:return w
        return None
    w=dfs(adj[0],col[0]);return w,calls

def main():
    seen={()};q=deque([()]);hist=Counter();calls=checked=0
    while q:
        R=q.popleft();hist[len(R)]+=1
        if R:
            w,c=search(R);calls+=c;checked+=bool(c)
            assert w is None,('FOUND',R,w)
        for rel in rels:
            T=add(R,rel)
            if T==R or T in seen:continue
            if any(not red(v,T) for v in unit):continue
            seen.add(T);q.append(T)
    assert hist=={0:1,1:40,2:520,3:2280,4:2576}
    assert (len(seen),checked,calls)==(5417,3465,82291),(len(seen),checked,calls)
    print('PASS: binary C5 support-product obstruction; flats',len(seen),'eligible',checked,'search calls',calls)
if __name__=='__main__':main()
