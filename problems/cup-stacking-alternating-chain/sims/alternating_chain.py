"""Explicit all-target legal-move certificates for the alternating chain.
Only standard library. The no-state proof uses the checked local metric
conditions plus the universal two-odd-module lemma, not a heuristic search.
Run: python alternating_chain.py [max_k] (default 5).
"""
from collections import deque
import sys


def graph(k, stage):
    """stage=0,...,2k; 2j is good, 2j+1 is bad."""
    assert 0 <= stage <= 2*k
    m=k+6
    while m%6 not in (3,5):m+=1
    C=list(range(m)); A=[]; U=[]; near=[]; deep=[]; E=set()
    def edge(u,v): E.add(tuple(sorted((u,v))))
    def clique(L):
        for i,u in enumerate(L):
            for v in L[i+1:]:edge(u,v)
    clique(C)
    v=m
    for i in range(k):
        a=list(range(v,v+15));v+=15
        u=list(range(v,v+9));v+=9
        A.append(a);U.append(u);near.append(u[:-1]);deep.append(u[-1])
        clique(a);clique(u)
        for w in a+u[:-1]:edge(i,w)
        if stage>=2*i+1:edge(i,u[-1])
        if stage>=2*i+2:edge(a[0],u[0])
    G=[set() for _ in range(v)]
    for u,w in E:G[u].add(w);G[w].add(u)
    D=[]
    for s in range(v):
        ds=[-1]*v;ds[s]=0;q=deque([s])
        while q:
            x=q.popleft()
            for y in G[x]:
                if ds[y]<0:ds[y]=ds[x]+1;q.append(y)
        assert min(ds)>=0;D.append(ds)
    return C,A,U,near,deep,G,D,E


def good_certificate(k,j,t,data):
    C,A,U,near,deep,G,D,E=data
    n=len(G);moves=[];used={t}
    def singleton(v):
        assert v not in used and D[v][t]==1
        used.add(v);moves.append((v,t))
    def group(L,root):
        assert root in L and len(set(L))==len(L) and not (used&set(L))
        assert D[root][t]==len(L)
        for x in L:
            if x!=root:
                assert D[x][root]==1
                moves.append((x,root))
        moves.append((root,t));used.update(L)
    def blocks(L,s,roots=None):
        L=list(L);assert len(L)%s==0
        roots=L if roots is None else list(roots)
        count=len(L)//s;R=roots[:count];assert len(R)==count and set(R)<=set(L)
        X=[v for v in L if v not in R]
        for i,r in enumerate(R):group([r]+X[i*(s-1):(i+1)*(s-1)],r)
    def repaired(i):
        a,u=A[i],U[i];x,y=a[0],u[0]
        if t in a or t in u:
            P,Q=(a,u) if t in a else (u,a)
            p,q=P[0],Q[0]
            if t==p:singleton(q);blocks(Q[1:],2)
            else:group([p,q],q);blocks(Q[1:],2)
            for z in P:
                if z not in used:singleton(z)
        else:
            d=D[i][t]+1
            if d==1:
                for z in a+u:singleton(z)
            elif d==2:
                group([x,y],x);blocks(a[1:],2);blocks(u[1:],2)
            elif d==3:blocks(a,3);blocks(u,3)
            else:
                assert d==4
                group(a[:3]+[y],x);blocks(a[3:],4);blocks(u[1:],4)
    owner=next((i for i in range(k) if t in A[i] or t in U[i]),None)
    deep_target=owner is not None and owner>=j and t==deep[owner]
    free=[v for v in C if v!=t]
    spend_anchor=None;extra=[]
    if deep_target:
        f=[v for v in C if v!=owner and (v>=k or v<j)]
        assert len(f)>=6
        if len(f)%3==0:
            spend_anchor=next(i for i in range(j,k) if i!=owner)
            extra=f[:4]
            for v in extra:free.remove(v)
    for i in range(k):
        if i<j:repaired(i);continue
        a,u=A[i],U[i]
        # Unrepaired anchor.
        if t in a:
            for z in a:
                if z!=t:singleton(z)
        else:
            d=D[i][t]+1
            if d==1:
                for z in a:singleton(z)
            elif d==2:
                group([i,a[0]],a[0]);free.remove(i);blocks(a[1:],2)
            elif d==3:blocks(a,3)
            else:
                assert d==4
                group([i]+a[:3],a[0]);free.remove(i)
                if i==spend_anchor:
                    for h in range(2):
                        x,y=extra[2*h:2*h+2];p,q=a[3+2*h:5+2*h]
                        assert not (used&{x,y,p,q})
                        assert D[x][y]==1 and D[x][p]==2 and D[q][p]==1 and D[p][t]==4
                        moves.extend([(y,x),(x,p),(q,p),(p,t)]);used.update([x,y,p,q])
                    blocks(a[7:],4)
                else:blocks(a[3:],4)
        # Unrepaired trigger: eight near labels, one deep label.
        if t in u:
            for z in u:
                if z!=t:singleton(z)
        else:
            d=D[i][t]
            if d==0:
                group([u[0],u[-1]],u[-1])
                for z in u[1:-1]:singleton(z)
            elif d==1:
                group(u[:2]+[u[-1]],u[-1]);blocks(u[2:-1],2)
            elif d==2:blocks(u,3,u[:-1])
            else:
                assert d==3
                group(u[:4],u[0]);group(u[4:],u[-1])
    if owner is None:
        for v in free:singleton(v)
    elif not deep_target:
        if owner in free:singleton(owner);free.remove(owner)
        blocks(free,2)
    else:
        assert owner in free
        f=[v for v in free if v!=owner]
        if len(f)%3==1:
            group([owner,f[0]],owner);blocks(f[1:],3)
        else:
            assert len(f)%3==2
            blocks(free,3,f)
    assert used==set(range(n)) and len(moves)==n-1
    cups=[1]*n
    for x,y in moves:
        assert cups[x]>0 and cups[y]>0 and D[x][y]==cups[x],(k,j,t,x,y,cups[x],D[x][y])
        cups[y]+=cups[x];cups[x]=0
    assert cups[t]==n and sum(cups)==n
    return moves


def bad_metric(k,i,data):
    C,A,U,near,deep,G,D,E=data
    t=k # dummy core vertex
    assert max(D[t])<=3 and D[i][t]==1
    for L in (A[i],U[i]):
        S=set(L)
        assert len(S)%2==1 and all(D[z][t]==2 for z in S)
        for z in S:
            assert G[z]-S=={i}
            assert all(D[z][w]!=2 for w in range(len(G)) if D[w][t]==3)
    # Any final group containing i cannot also contain labels from both
    # modules: its size would be 3 and all three labels have distance <3.
    return t


if __name__=='__main__':
    K=int(sys.argv[1]) if len(sys.argv)>1 else 5
    total=0
    for k in range(1,K+1):
        last=None;count=0
        for stage in range(2*k+1):
            data=graph(k,stage);E=data[-1]
            if last is not None:assert last<E and len(E-last)==1
            last=E
            if stage%2==0:
                for t in range(len(data[-2])):good_certificate(k,stage//2,t,data);count+=1
            else:bad_metric(k,stage//2,data)
        total+=count
        print(f'k={k}: {len(data[-2])} vertices, {2*k+1} stages, {count} verified all-target plays, {k} bad-state metric checks')
    print(f'PASS: {total} legal plays')
