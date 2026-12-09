"""Exact restricted minimum-order search for WOWII 184/185.
Run: python3 far_clique_blowup_agent20.py 9
Standard library only. Proof: ../im-results/far-clique-blowup-agent20.md.
"""
from itertools import permutations, product, combinations
from collections import Counter
import sys,time

def bits(mask):
    while mask:
        bit=mask&-mask; mask^=bit; yield bit.bit_length()-1

def far_masks(adj):
    n=len(adj); full=(1<<n)-1; F=[]
    for i,a in enumerate(adj):
        reach=a|(1<<i)
        for j in bits(a): reach|=adj[j]
        F.append(full^reach)
    if not any(f==0 for f in F): return None
    if not any(F[i]&F[j] for i,f in enumerate(F) for j in bits(f)): return None
    return tuple(F)

def canonical(adj):
    n=len(adj)
    degree=[a.bit_count() for a in adj]; keys=sorted(set(degree))
    c=[keys.index(d) for d in degree]
    while True:
        sig=[(c[i],tuple(sorted(c[j] for j in bits(adj[i])))) for i in range(n)]
        keys=sorted(set(sig)); d=[keys.index(s) for s in sig]
        if c==d: break
        c=d
    cells=[[i for i in range(n) if c[i]==a] for a in sorted(set(c))]
    ps=[]
    for cell in cells:
        a=cell[0]
        if all(((adj[a]^adj[b])&~((1<<a)|(1<<b)))==0 for b in cell):
            ps.append([tuple(cell)])
        else: ps.append(permutations(cell))
    best=None
    for order_cells in product(*ps):
        order=tuple(v for cell in order_cells for v in cell)
        out=tuple(sum(((adj[v]>>w)&1)<<i for i,w in enumerate(order)) for v in order)
        if best is None or out<best: best=out
    return best

def from_edges(n,edges):
    A=[0]*n
    for u,v in edges: A[u]|=1<<v; A[v]|=1<<u
    return tuple(A)

def extend(classes):
    n=len(next(iter(classes))); out=set()
    for adj in classes:
        for a in range(1,1<<n):
            new=tuple(x|(((a>>i)&1)<<n) for i,x in enumerate(adj))+(a,)
            if far_masks(new): out.add(canonical(new))
    return out

def seeds():
    classes={i:set() for i in range(6,8)}
    for mask in range(2):
        E=[(0,1),(0,4),(0,5),(2,4),(3,5)]+([(4,5)] if mask else [])
        classes[6].add(canonical(from_edges(6,E)))
    classes[7]=extend(classes[6])
    for mask in range(8):
        E=[(0,4),(0,5),(0,6),(1,4),(2,5),(3,6)]+[
            p for i,p in enumerate(combinations(range(4,7),2)) if (mask>>i)&1]
        classes[7].add(canonical(from_edges(7,E)))
    return classes

def gamma_and_bip_masks(adj):
    n=len(adj); full=(1<<n)-1; gamma=n; B=[0]*(1<<n); nb=[0]*(1<<n)
    for mask in range(1,1<<n):
        bit=mask&-mask; i=bit.bit_length()-1
        nb[mask]=nb[mask^bit]|adj[i]
        if mask.bit_count()<gamma and (nb[mask]|mask)==full:
            reached=bit; q=bit
            while q:
                x=q&-q; q^=x; j=x.bit_length()-1
                y=adj[j]&mask&~reached; reached|=y; q|=y
            if reached==mask: gamma=mask.bit_count()
        k=mask.bit_count()
        if any(B[mask^(1<<j)]<k-1 for j in bits(mask)):
            B[mask]=max(B[mask^(1<<j)] for j in bits(mask)); continue
        todo=mask; col=[0,0]; ok=True
        while todo and ok:
            bit=todo&-todo; todo^=bit; col[0]|=bit; q=[(bit.bit_length()-1,0)]
            while q and ok:
                v,c=q.pop(); neigh=adj[v]&mask
                if neigh&col[c]: ok=False; break
                new=neigh&todo; todo^=new; col[1-c]|=new
                q.extend((i,1-c) for i in bits(new))
        B[mask]=k if ok else k-1
    return gamma,B,nb

def far_cliques(F):
    def go(mask,can):
        yield mask
        while can:
            bit=can&-can; can^=bit; i=bit.bit_length()-1
            yield from go(mask|bit,can&F[i])
    return go(0,sum(1<<i for i,f in enumerate(F) if f))

def analyze(adj,limit184,limit185):
    n=len(adj); F=far_masks(adj); assert F
    M=sum(f!=0 for f in F); e=sum(f.bit_count() for f in F)//2
    gamma,B,nb=gamma_and_bip_masks(adj); full=(1<<n)-1
    stats=Counter(); witness=[None,None]; best=[limit184,limit185]
    if B[full]>gamma+2: return witness,stats
    Pvals={0:B[full]}
    for P in sorted(far_cliques(F)):
        if not P: b=B[full]
        else:
            b=max(2*P.bit_count()+B[full&~(P|nb[P])],
                  max(Pvals[P^(1<<v)] for v in bits(P)))
            Pvals[P]=b
        if b>gamma+2: continue
        stats['allowed_cliques']+=1
        stats[f'allowed_size_{P.bit_count()}']+=1
        assert b==gamma+2
        deg=[(F[i].bit_count(),i) for i in bits(P)]; x=[0]*n; E=e
        for X in range(max(best)-n+1):
            if X and not deg: break
            if X:
                d,i=max(deg,key=lambda di:(di[0]-x[di[1]],-di[1]))
                E+=X-1+d-x[i]; x[i]+=1
            for k,den in enumerate(((M+X)*(n+X-1),(n+X)*(n+X-1))):
                if n+X<best[k] and 4*E>den:
                    best[k]=n+X
                    witness[k]=(adj,tuple(1+y for y in x),gamma,b,E,M+X,4*E-den,den)
    return witness,stats

def check(maxn):
    cls=seeds(); limits=[22,42]; winners=[None,None]; stats=Counter()
    for n in range(6,maxn+1):
        t=time.monotonic()
        if n>7: cls[n]=extend(cls[n-1])
        count=0
        for adj in sorted(cls[n]):
            if any((adj[i]|(1<<i))==(adj[j]|(1<<j)) for i,j in combinations(range(n),2)):
                continue
            count+=1
            w,s=analyze(adj,*limits); stats.update(s)
            for k,ww in enumerate(w):
                if ww and sum(ww[1])<limits[k]:
                    limits[k]=sum(ww[1]); winners[k]=ww
                    print('NEW',184+k,'order',limits[k],ww,flush=True)
        print('n',n,'classes',len(cls[n]),'twinfree',count,'limits',limits,
              'seconds',time.monotonic()-t,'stats',stats,flush=True)
    if maxn==9:
        assert limits==[16,30]
        assert stats==Counter(allowed_cliques=111,allowed_size_1=63,
                              allowed_size_2=28,allowed_size_0=20)
    return limits,winners,stats

if __name__=='__main__': print(check(int(sys.argv[1]) if len(sys.argv)>1 else 9))
