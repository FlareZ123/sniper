"""Constructive triangle-free compression; every output checked by distance."""
from collections import deque,Counter
from pathlib import Path
import random,sys
def distances(n,edges):
    A=[[] for _ in range(n)]
    for u,v in edges:A[u].append(v);A[v].append(u)
    D=[]
    for u in range(n):
        d=[-1]*n;d[u]=0;q=deque([u])
        while q:
            x=q.popleft()
            for y in A[x]:
                if d[y]<0:d[y]=d[x]+1;q.append(y)
        D.append(d)
    return A,D

def path(A,D,u,v):
    p=[u]
    while u!=v:
        u=next(x for x in A[u] if D[x][v]==D[u][v]-1);p.append(u)
    return p

def compress(A,D,blocks):
    n=len(A);S=[];F=[];t=0
    for u,m in blocks:S.append(t);F.append(t+m-1);t+=m
    e=t
    for j,(u,m) in enumerate(blocks):
        for i,(v,k) in enumerate(blocks[:j]):assert D[u][v]>=F[j]-S[i]+1
    tau=[min(S[i]+D[u][v] for i,(u,m) in enumerate(blocks)) for v in range(n)]
    out=[];counts=Counter();i=0;tail=False
    def orig(j,r=None):out.append((blocks[j][0],S[j] if r is None else r))
    def ins(v,r,a):
        assert tau[v]==a,(blocks,v,tau[v],a)
        assert v not in [u for u,m in blocks]
        out.append((v,r))
    def prev(j):
        return [min(S[k]+D[u][v] for k,(u,m) in enumerate(blocks[:j+1])) for v in range(n)]
    while i<len(blocks):
        u,m=blocks[i];s=S[i]
        if m==1:orig(i);i+=1;counts['S']+=1;continue
        if i+1==len(blocks):orig(i);tail=True;i+=1;counts['D']+=1;continue
        b,mb=blocks[i+1]
        if mb==2:
            f=prev(i);v=next(v for v in path(A,D,u,b) if f[v]==s+2)
            orig(i);ins(v,s+1,s+2);orig(i+1);i+=2;counts['DD']+=1;continue
        if i+2==len(blocks):orig(i);orig(i+1);tail=True;i+=2;counts['DS']+=1;continue
        c,mc=blocks[i+2]
        if mc==1:orig(i);orig(i+1);orig(i+2);i+=3;counts['DSS']+=1;continue
        f=prev(i);p=path(A,D,u,c)
        j=next(j for j in range(len(p)-1) if f[p[j]]==s+2 and f[p[j+1]]==s+3)
        x,y=p[j],p[j+1]
        if D[b][x]>=2:
            orig(i);ins(x,s+1,s+2);orig(i+1);orig(i+2);counts['DSD_x']+=1
        elif y!=b:
            assert D[b][x]==1 and D[b][y]==2
            orig(i);orig(i+1);ins(y,s+3,s+3);orig(i+2,s+4);counts['DSD_y']+=1
        else:
            z=next((z for z in p[j+2:] if f[z]==s+3 and D[b][z]>=2),None)
            if z is not None:
                orig(i);orig(i+1);ins(z,s+3,s+3);orig(i+2,s+4);counts['DSD_z']+=1
            else:
                z=p[j+2];assert D[b][z]==1 and D[x][z]==2
                orig(i);ins(x,s+1,s+2);ins(z,s+2,s+3);orig(i+2);counts['DSD_xy']+=1
        i+=3
    assert all(out[j][1]>out[j-1][1] for j in range(1,len(out)))
    for j,(u,r) in enumerate(out):
        for k,(v,rp) in enumerate(out[:j]):assert D[u][v]>=j-k+1,(blocks,out,j,k,D[u][v])
    if tail:
        w=A[out[-1][0]][0]
        assert all(D[u][w]>len(out)-1-j for j,(u,r) in enumerate(out)),(blocks,out,w)
    assert 4*(len(out)+int(tail))>=3*e
    return counts

def random_blocks(D,rng):
    n=len(D);blocks=[];S=[];t=0
    while True:
        valid=[]
        for u in range(n):
            for m in (1,2):
                if all(D[v][u]>=t+m-s for (v,k),s in zip(blocks,S)):valid.append((u,m))
        if not valid:break
        u,m=rng.choice(valid);blocks.append((u,m));S.append(t);t+=m
    return blocks

def run():
    import networkx as nx
    sys.path.insert(0,str(Path(__file__).resolve().parents[2]/'cooling-lexicographic-spectrum'/'sims'))
    from check_spectrum import cooling,lex_independent
    count=0;states=0
    for n in range(2,11):
        for g in nx.nonisomorphic_trees(n):
            E=list(g.edges());c,_,s=cooling(n,E);states+=s
            for h in (2,3):
                v,_,s=cooling(*lex_independent(n,E,h));states+=s
                assert v<=4*c//3+1,(n,E,h,c,v)
            count+=1
        print('trees',n,count,states,flush=True)
    rng=random.Random(24324);counts=Counter();num=0
    for i in range(2500):
        n=rng.randrange(5,70);spine=rng.randrange(1,n)
        E=[(j-1,j) for j in range(1,spine)]+[(j,rng.randrange(j)) for j in range(spine,n)]
        A,D=distances(n,E)
        for _ in range(8):
            blocks=random_blocks(D,rng);counts.update(compress(A,D,blocks));num+=1
    print('PASS tree random',count,states,num,dict(counts),flush=True)
    rng=random.Random(24325);counts=Counter();num=0
    for i in range(1200):
        n=rng.randrange(5,70);spine=rng.randrange(1,n)
        E=[(j-1,j) for j in range(1,spine)]+[(j,rng.randrange(j)) for j in range(spine,n)]
        color=[0]*n
        for u,v in E:color[u]=1-color[v] if u>v else color[u];color[v]=1-color[u] if v>u else color[v]
        present={tuple(sorted(e)) for e in E}
        for u in range(n):
            for v in range(u+1,n):
                if color[u]!=color[v] and (u,v) not in present and rng.random()<0.03:E.append((u,v))
        A,D=distances(n,E)
        for _ in range(8):
            blocks=random_blocks(D,rng);counts.update(compress(A,D,blocks));num+=1
    print('PASS bipartite random',num,dict(counts),flush=True)
if __name__=='__main__':run()
