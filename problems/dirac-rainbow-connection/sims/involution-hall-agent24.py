"""Direct replay of missing-involution Hall proof (r_B(j) in {0,2})."""
from itertools import product
import random

class Group:
    def __init__(self, mods):
        self.mods=mods
        self.elements=list(product(*map(range,mods)))
        self.zero=(0,)*len(mods)
        self.j=(mods[0]//2,)+(0,)*(len(mods)-1)
    def add(self,x,y): return tuple((a+b)%d for a,b,d in zip(x,y,self.mods))
    def neg(self,x): return tuple(-a%d for a,d in zip(x,self.mods))
    def sub(self,x,y): return self.add(x,self.neg(y))
    def cl(self,x): return min(x,self.neg(x))
    def cyclic(self,x):
        h={self.zero}; y=x
        while y not in h: h.add(y); y=self.add(y,x)
        return h

def matching(clauses, forbidden=None):
    used={}; chosen={}
    def aug(g,seen):
        for v,c in clauses[g]:
            if v==forbidden or v in seen: continue
            seen.add(v)
            if v not in used or aug(used[v],seen):
                used[v]=g; chosen[g]=(v,c); return True
        return False
    for g in clauses:
        if not aug(g,set()): return None
    return chosen

def construct(G,S):
    B=set(G.elements)-S-{G.zero}; assert G.j in B
    K=Group((G.mods[0]//2,)+G.mods[1:]); zero=K.zero
    pi=lambda x:(x[0]%K.mods[0],)+x[1:]
    fibers={z:set() for z in K.elements}
    for x in S: fibers[pi(x)].add(x)
    D={z for z in K.elements if len(fibers[z])==2}
    M={z for z in K.elements if z!=zero and not fibers[z]}
    assert len(M)<=1 and len(D)>=3+len(M)
    T=sorted({G.cl(g) for g in B})
    p=next(z for z in sorted(D) if K.neg(z)!=z)
    P={p,K.neg(p)}
    u,v=sorted(fibers[p]); split={G.cl(u):0,G.cl(v):1}
    color={G.cl(x):0 for z in D-P for x in fibers[z]}; color.update(split)
    splitelements={x for z in P for x in fibers[z]}
    def clauses_for(color):
        clauses={}
        for g in T:
            lits=set(); auto=False
            for x in splitelements:
                y=G.sub(g,x)
                if y not in S: continue
                a,b=G.cl(x),G.cl(y)
                if a==b: continue
                if b in color:
                    if color[a]!=color[b]: auto=True; break
                else: lits.add((b,1-color[a]))
            if auto or any((x,1-c) in lits for x,c in lits): continue
            clauses[g]=sorted(lits)
        return clauses
    clauses=clauses_for(color)
    ans=matching(clauses); repair=ans is None
    if repair:
        assert len(M)==1
        L=K.cyclic(K.add(p,p)); H=K.cyclic(p)
        assert next(iter(M)) in H and len(H)%4==2
        s=next(z for z in sorted(D) if z not in H)
        for g in list(clauses):
            z=pi(g)
            if z not in L or z==zero: continue
            x=next(iter(fibers[s])); y=G.sub(g,x)
            if y not in S: x=G.add(x,G.j); y=G.sub(g,x)
            assert y in S and G.cl(x)!=G.cl(y)
            saved=color.copy(); a,b=G.cl(x),G.cl(y)
            if b in color:
                assert pi(y) in D-P
                for yy in fibers[pi(y)]: color[G.cl(yy)]=1-color[a]
                new=clauses_for(color); new.pop(g,None)
                ans=matching(new)
            else:
                new=clauses.copy(); new.pop(g)
                ans=matching(new,forbidden=b)
                if ans is not None: color[b]=1-color[a]
            if ans is not None: break
            color=saved
        assert ans is not None, (G.mods,S,p,clauses)
    for _,(x,c) in ans.items(): color[x]=c
    for x in S: color.setdefault(G.cl(x),0)
    assert all(any(G.sub(g,x) in S and color[G.cl(x)]!=color[G.cl(G.sub(g,x))] for x in S) for g in B)
    return len(M),repair

def replay():
    rng=random.Random(2417); count=[0,0]; repairs=0
    mods=[(n,) for n in range(8,64,2)]+[(4,3,3),(8,3,3),(4,5,5),(12,3,3),(8,5,5),(4,3,9),(16,3,3)]
    for mod in mods:
        G=Group(mod); K=Group((mod[0]//2,)+mod[1:]); pi=lambda x:(x[0]%K.mods[0],)+x[1:]
        allf={z:set() for z in K.elements}
        for x in G.elements: allf[pi(x)].add(x)
        classes=sorted({K.cl(z) for z in K.elements if z!=K.zero})
        inv=next((z for z in classes if z==K.neg(z)),None)
        for t in range(2):
            if t and inv is None: continue
            mandatory=set() if inv is None or t else {inv}
            choices=[z for z in classes if z!=inv]
            for i in range(100):
                q=3+rng.randrange(3); D=set(mandatory)
                rng.shuffle(choices)
                for z in choices:
                    if len(D)>=q+t: break
                    D.update([z,K.neg(z)])
                if len(D)<q+t: continue
                S=set()
                for z in classes:
                    if t and z==inv: continue
                    if z in D: S.update(allf[z]); S.update(allf[K.neg(z)]); continue
                    x=rng.choice(sorted(allf[z])); S.update([x,G.neg(x)])
                n=len(G.elements)
                if len(S)<n//2+2: continue
                actual,rep=construct(G,S); assert actual==t
                count[t]+=1; repairs+=rep
    G=Group((12,3)); K=Group((6,3)); p=(1,0); s=(3,1)
    D={p,K.neg(p),s,K.neg(s)}; inv=(3,0)
    S=set()
    for z in sorted({K.cl(z) for z in K.elements if z not in {K.zero,inv}}):
        x=z
        if z in D: S.update([x,G.add(x,G.j),G.neg(x),G.neg(G.add(x,G.j))])
        else:
            if z==(2,0): x=G.add(x,G.j)
            S.update([x,G.neg(x)])
    actual,rep=construct(G,S); assert actual==1 and rep; count[1]+=1; repairs+=rep
    print('qualifying cases by t:',count,'deficient-path repairs:',repairs)
if __name__=='__main__': replay()
