#!/usr/bin/env python3
"""Independent exact finite cases for odd-snake lower threshold, Agent28.
Standard-library only. Direct block-arc distance and exact tie masks."""
from itertools import combinations

def witnesses(k,t):
    p=k-1;n=p*t+1
    D=[[0]*n for _ in range(n)]
    for u in range(n):
        for v in range(u+1,n):
            a=min(u//p,t-1);b=(v-1)//p
            if a==b:
                delta=v-u;dist=max(delta,k-delta)
            else:
                d1=(a+1)*p-u;d2=v-b*p
                dist=max(d1,k-d1)+(b-a-1)*p+max(d2,k-d2)
            D[u][v]=D[v][u]=dist
    W=[[0]*n for _ in range(n)]
    for u in range(n):
        for v in range(u+1,n):
            z=sum(1<<w for w in range(n) if D[w][u]==D[w][v])
            W[u][v]=W[v][u]=z
    return W

def bits(x):
    while x:
        low=x&-x;yield low.bit_length()-1;x^=low

def closure(S,W):
    L=list(bits(S));i=0
    while i<len(L):
        u=L[i];Q=0
        for v in L[:i]:Q|=W[u][v]
        Q&=~S
        if Q:S|=Q;L.extend(bits(Q))
        i+=1
    return S

def exact(k,t,m):
    W=witnesses(k,t);n=len(W);full=(1<<n)-1
    counts=[0]*(m+1);found=[]
    def dfs(S,inds,forced,start):
        if forced&~S==0 and S:
            counts[len(inds)]+=1
            remaining=full^S
            ok=True
            for v in bits(remaining):
                z=0
                for u in inds:z|=W[u][v]
                if z&remaining==0:ok=False;break
            if ok and all(closure(S|(1<<v),W)==full for v in bits(remaining)):
                found.append(tuple(inds))
        if len(inds)==m:return
        need=forced&~S
        stop=(need&-need).bit_length() if need else n
        for v in range(start,stop):
            Q=forced
            for u in inds:Q|=W[u][v]
            S1=S|(1<<v);F=Q&~S1
            if F&((1<<(v+1))-1):continue
            if F.bit_count()>m-len(inds)-1:continue
            dfs(S1,inds+[v],Q,v+1)
    dfs(0,[],0,0)
    return counts[1:],found

def constrained(m,t):
    # Structural reduction in manuscript: no cut or M, t-m empty
    # blocks, two per parity at distance 2, one anchor per other block.
    h=2*m;k=2*h+1;p=k-1;W=witnesses(k,t)
    nodes=0;patterns=0;survivors=[]
    for empty in combinations(range(t),t-m):
        E=set(empty)
        if any(a+1 in E for a in E):continue
        e0=[a for a in empty if a%2==0];e1=[a for a in empty if a%2]
        if not e0 or not e1 or any(len(e)>2 or (len(e)==2 and e[1]-e[0]!=2) for e in [e0,e1]):continue
        occupied=[a for a in range(t) if a not in E]
        if sum(a%2==0 for a in occupied)!=m//2:continue
        patterns+=1
        cand=[p*a+j for a in empty for j in range(1,p)]+[p*a for a in range(t+1)]
        target=(1<<len(cand))-1
        choices=[[p*a+j for j in range(1,p) if j!=h] for a in occupied]
        cv={u:sum(1<<i for i,v in enumerate(cand) if W[u][v]) for c in choices for u in c}
        seen=set()
        def dfs(assigned,domains,covered):
            nonlocal nodes
            nodes+=1
            if not domains:
                if covered==target:survivors.append(tuple(sorted(assigned)))
                return
            key=tuple(sorted(assigned))
            if key in seen:return
            seen.add(key)
            left=target^covered
            opts=[(i,u,cv[u]&left) for i,d in domains for u in d]
            union=0
            for _,_,x in opts:union|=x
            if union!=left:return
            for j in range(len(empty)):
                mask=((1<<(p-1))-1)<<(j*(p-1))
                if sum(max((cv[u]&left&mask).bit_count() for u in d) for _,d in domains)<(left&mask).bit_count():return
            if left:
                x=min(bits(left),key=lambda q:sum(bool(c>>q&1) for _,_,c in opts))
                branch=[(i,u) for i,u,c in opts if c>>x&1]
            else:
                i,d=min(domains,key=lambda x:len(x[1]));branch=[(i,u) for u in d]
            for i,u in branch:
                dd=[(j,[v for v in d if not W[u][v]]) for j,d in domains if j!=i]
                if all(d for j,d in dd):dfs(assigned+[u],dd,covered|cv[u])
        dfs([],list(enumerate(choices)),0)
    return patterns,nodes,survivors

if __name__=='__main__':
    for k,t,m,expected in [(9,4,2,[33,240]),(17,7,4,[113,4200,64080,416352]),(17,8,4,[129,5600,102808,838288])]:
        counts,found=exact(k,t,m)
        assert counts==expected and not found
        print(k,t,counts,'zero maximal survivors')
    counts,found=exact(13,6,3)
    assert counts==[73,1560,11660] and len(found)==2 and (15,36,53) in found
    assert min(map(len,found))==3
    print(13,6,counts,'maximal',found)
    patterns,nodes,survivors=constrained(6,10)
    assert (patterns,nodes)==(4,1019) and not survivors
    print(25,10,patterns,'patterns',nodes,'nodes', 'zero necessary-condition survivors')
    print('PASS')
