"""Exact independent valuation-type clique/constructive-color checks (stdlib)."""
from itertools import product
from math import prod

def solve(k,q, exhaustive=True):
    n=len(k)
    def g(i,s): return 1 if s==0 else (q[i]-1)*q[i]**(s-1)
    def wt(d): return prod(g(i,s) for i,s in enumerate(d))
    def adj(d,e):
        if not any(a+b>c for a,b,c in zip(d,e,k)): return False
        x=[i for i in range(n) if d[i]<k[i]]
        y=[i for i in range(n) if e[i]<k[i]]
        return not(len(x)==1 and x==y and k[x[0]]==1)
    D=[d for d in product(*(range(v+1) for v in k)) if any(d) and d!=k]
    D=[d for d in D if (wt(d)>1 and adj(d,d)) or any(d!=e and adj(d,e) for e in D)]
    if n==1:
        K=sum(g(0,s) for s in range(k[0]//2+1,k[0]))+(k[0]>=4 and k[0]%2==0)
        if k[0]<3: K=0
        colors={}; pos=0
        for d in sorted(D,reverse=True):
            s=d[0]
            if 2*s>k[0]: colors[d]=set(range(pos,pos+wt(d)));pos+=wt(d)
        for d in D:
            if d in colors:continue
            used=set().union(*(colors[e] for e in colors if adj(d,e)))
            colors[d]={min(set(range(K))-used)}
    elif n==2 and k==(1,1): K=0;colors={}
    else:
        axes=[{d for d in D if d[i]>0 and sum(s>0 for s in d)==1} for i in range(n)]
        faces=[{d for d in D if d[i]<k[i] and all(d[j]==k[j] for j in range(n) if j!=i) and (n>2 or d[i]>0)} for i in range(n)]
        G=set(D)-set().union(*axes,*faces)
        assert sum(map(len,axes+faces))+len(G)==len(D)
        comp=lambda d:tuple(c-a for a,c in zip(d,k))
        assert {comp(d) for d in G}==G
        pairs=[(d,comp(d)) for d in sorted(G) if d<=comp(d)]
        def middle(P):return sum((int(P(d)) if d==e else max(wt(d)*int(P(d)),wt(e)*int(P(e)))) for d,e in pairs)
        def face(j,P):
            return sum((wt(d) if k[j]>1 else 1) for d in faces[j] if P(d))
        def b(i,s):
            return 1 if n==2 and s==k[i] and k[1-i]==1 else g(i,s)
        def axis(i,m):
            if 2*m>k[i]:return sum(b(i,s) for s in range(m,k[i]+1))
            return 1+sum(b(i,s) for s in range(k[i]-m+1,k[i]+1))
        M=middle(lambda d:True)+sum(face(j,lambda d:True) for j in range(n))
        def F(i,m):
            P=lambda d:d[i]+m>k[i]
            return middle(P)+sum(face(j,P) for j in range(n))
        K=max([M]+[F(i,m)+axis(i,m) for i in range(n) for m in range(1,k[i]+1)])
        colors={};pos=0
        for d,e in pairs:
            if d==e:colors[d]={pos};pos+=1
            else:
                for f in (d,e):colors[f]=set(range(pos,pos+wt(f)))
                pos+=max(wt(d),wt(e))
        for j in range(n):
            for d in sorted(faces[j]):
                cap=wt(d) if k[j]>1 else 1
                colors[d]=set(range(pos,pos+cap));pos+=cap
        assert pos==M
        nonaxis=set(colors)
        for i in range(n):
            used=set()
            for d in sorted(axes[i],key=lambda d:-d[i]):
                m=d[i]
                forbid=set().union(*(colors[e] for e in nonaxis if adj(d,e)))
                assert len(forbid)==F(i,m),(k,q,i,m,len(forbid),F(i,m))
                avail=set(range(K))-forbid
                if 2*m>k[i]:
                    assert used<=avail
                    free=sorted(avail-used);cap=b(i,m)
                    assert len(free)>=cap
                    colors[d]=set(free[:cap]);used|=colors[d]
                else:
                    hused=set().union(*(colors[e] for e in axes[i] if e in colors and adj(d,e)))
                    assert hused<=avail
                    colors[d]={min(avail-hused)}
    assert set(colors)==set(D)
    for i,d in enumerate(D):
        assert colors[d] and max(colors[d])<K and min(colors[d])>=0
        if adj(d,d):assert len(colors[d])==wt(d)
        for e in D[i+1:]:
            if adj(d,e):assert not colors[d]&colors[e],(k,q,d,e)
    # Independent exhaustive weighted clique search on compressed type graph.
    if exhaustive:
        caps=[wt(d) if adj(d,d) else 1 for d in D]
        nbr=[{j for j,e in enumerate(D) if j!=i and adj(d,e)} for i,d in enumerate(D)]
        best=0
        def rec(P,W):
            nonlocal best
            best=max(best,W)
            if W+sum(caps[i] for i in P)<=best:return
            while P:
                if W+sum(caps[i] for i in P)<=best:return
                i=max(P,key=lambda j:(caps[j],len(nbr[j]&P)))
                P.remove(i);rec(P&nbr[i],W+caps[i])
        rec(set(range(len(D))),0)
        assert best==K,(k,q,best,K)
    return len(D), K

if __name__=='__main__':
    count=types=0
    for n in range(1,5):
        for k in product(range(1,6 if n==1 else 4 if n<=2 else 3),repeat=n):
            for q in product((2,3),repeat=n):
                size,K=solve(k,q,exhaustive=(n<=3 or sum(k)<=6));count+=1;types+=size
    print(f'{count} profiles, {types} types: proper coloring PASS; exhaustive clique on 286 profiles PASS')
    # Literal ring-product zero-divisor and annihilator-witness verification.
    for pp in [((2,3),),((3,3),),((2,1),(3,1)),((2,1),(2,2)),((2,2),(3,1)),((2,2),(2,2)),((2,1),(2,1),(2,2))]:
        q=tuple(p for p,a in pp);k=tuple(a for p,a in pp);mod=tuple(p**a for p,a in pp)
        V=list(product(*(range(m) for m in mod)));z=(0,)*len(k)
        def zero(x,y):return all(a*b%m==0 for a,b,m in zip(x,y,mod))
        ann={x:[a for a in V if a!=z and zero(a,x)] for x in V if x!=z}
        E=[x for x in ann if ann[x]]
        def defi(x):
            out=[]
            for v,(p,a) in zip(x,pp):
                s=a
                while s and v%p==0:v//=p;s-=1
                out.append(s)
            return tuple(out)
        for i,x in enumerate(E):
            for y in E[i+1:]:
                d,e=defi(x),defi(y);I=[j for j,s in enumerate(d) if s<k[j]];J=[j for j,s in enumerate(e) if s<k[j]]
                model=any(a+b>c for a,b,c in zip(d,e,k)) and not(len(I)==1 and I==J and k[I[0]]==1)
                literal=not zero(x,y) and any(zero(a,b) for a in ann[x] for b in ann[y])
                assert model==literal,(pp,x,y)
        print('literal PASS',pp,len(E))
