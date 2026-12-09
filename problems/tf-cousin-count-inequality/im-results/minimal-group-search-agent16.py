"""Exhaustive independent discovery check of order-minimal counterexample.
Run: python minimal-group-search-agent16.py
Only standard library; the analytic proof in the review does not depend on this.
"""
from itertools import product
from collections import Counter

def generate(T, gens):
    seen={0}; queue=[0]
    for a in queue:
        for b in gens:
            c=T[a][b]
            if c not in seen:
                seen.add(c); queue.append(c)
    return seen

def generators(T):
    n=len(T); gs=[]; H={0}
    while len(H)<n:
        g=max((a for a in range(n) if a not in H),
              key=lambda a:len(generate(T,gs+[a])))
        gs.append(g); H=generate(T,gs)
    return gs

def orders(T):
    out=[]
    for a in range(len(T)):
        b=a; r=1
        while b:
            b=T[b][a]; r+=1
        out.append(r)
    return out

def maps(T,U,stop=False):
    # A bijection taking identity to identity and respecting every
    # right multiplication by a generating set is a group isomorphism.
    n=len(T); gs=generators(T); ot=orders(T); ou=orders(U)
    choices=[[a for a in range(1,n) if ou[a]==ot[g]] for g in gs]
    for images in product(*choices):
        if len(set(images))<len(gs):
            continue
        f=[-1]*n; f[0]=0; used={0}; queue=[0]; ok=True
        for a in queue:
            for g,b in zip(gs,images):
                c=T[a][g]; d=U[f[a]][b]
                if f[c]==-1:
                    if d in used:
                        ok=False; break
                    f[c]=d; used.add(d); queue.append(c)
                elif f[c]!=d:
                    ok=False; break
            if not ok:
                break
        if ok and len(queue)==n:
            yield tuple(f)
            if stop:
                return

def invs(T):
    return [row.index(0) for row in T]

def invariant(T):
    n=len(T); iv=invs(T)
    cs=[len({T[T[g][a]][iv[g]] for g in range(n)}) for a in range(n)]
    return tuple(sorted(Counter(orders(T)).items())),tuple(sorted(Counter(cs).items()))

def extensions(T):
    # Every nontrivial finite 2-group has a normal index-2 subgroup H.
    # For a coset representative t, phi=conjugation by t and h=t^2
    # obey phi^2=Inn(h), phi(h)=h. Enumerating them is complete.
    n=len(T); iv=invs(T)
    for phi in maps(T,T):
        phi2=[phi[phi[a]] for a in range(n)]
        for h in range(n):
            if phi[h]!=h or any(phi2[a]!=T[T[h][a]][iv[h]] for a in range(n)):
                continue
            yield tuple(tuple(
                T[T[a%n][phi[b%n] if a>=n else b%n]][h if a>=n and b>=n else 0]
                +n*((a//n)^(b//n)) for b in range(2*n)) for a in range(2*n))

def twisted_classes(T,phi):
    n=len(T); iv=invs(T)
    S={a for a in range(n) if T[a][phi[a]]==0}; orbits=[]
    while S:
        a=min(S); orbit={T[T[g][a]][phi[iv[g]]] for g in range(n)}
        assert orbit<=S and phi[a] in orbit
        S-=orbit; orbits.append(orbit)
    return orbits

def main():
    groups=[((0,),)]
    for n in [2,4,8,16]:
        buckets={}; count=0
        for T in groups:
            for U in extensions(T):
                bucket=buckets.setdefault(invariant(U),[])
                if any(next(maps(U,V,True),None) is not None for V in bucket):
                    continue
                bucket.append(U); count+=1
        groups=[T for bucket in buckets.values() for T in bucket]
        assert count=={2:1,4:2,8:5,16:14}[n]
        fail=[]; total=0
        for idx,T in enumerate(groups):
            for phi in maps(T,T):
                if any(phi[phi[a]]!=a for a in range(n)):
                    continue
                total+=1
                fixed=sum(phi[a]==a for a in range(n))
                classes=twisted_classes(T,phi)
                if len(classes)>fixed:
                    fail.append((idx,fixed,len(classes),T,phi))
        print(n,'groups',count,'involutory automorphisms',total,'failures',len(fail))
        if fail:
            print('first counterexample',fail[0])
            break

if __name__=='__main__':
    main()
