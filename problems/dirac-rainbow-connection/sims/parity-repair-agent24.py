from itertools import product
import random

class Group:
    def __init__(self, mods):
        self.mods=mods
        self.G=list(product(*[range(d) for d in mods]))
        self.zero=(0,)*len(mods)
        self.H=[g for g in self.G if g[0]%2==0]
        self.O=[g for g in self.G if g[0]%2==1]
        self.m=len(self.H)
    def add(self,x,y): return tuple((a+b)%d for a,b,d in zip(x,y,self.mods))
    def neg(self,x): return tuple(-a%d for a,d in zip(x,self.mods))
    def sub(self,x,y): return self.add(x,self.neg(y))
    def mul(self,k,x): return tuple(k*a%d for a,d in zip(x,self.mods))
    def classes(self,X):
        X=set(X)
        return [frozenset((x,self.neg(x))) for x in sorted(X) if x<=self.neg(x)]
    def diff(self,X): return {self.sub(x,y) for x in X for y in X}
    def verify(self,S,F):
        assert F<=S and {self.neg(f) for f in F}==F
        red={s for s in S if bool(s[0]%2)^(s in F)}
        blue=S-red
        covered={self.add(x,y) for x in red for y in blue}
        assert set(self.G)-S-{self.zero}<=covered

def repair_odd(gr,S):
    C=set(gr.O)-S; E=set(gr.H)&S
    DC=gr.diff(C); DE=gr.diff(E); D=DC|DE
    b=len(C); c=7 if gr.m%2 else 10
    if gr.m<=b+c+len(DC)+len(D): return None
    G3={gr.mul(3,x) for x in gr.G}
    u=next(x for x in gr.O if x in S and gr.mul(4,x)!=gr.zero and (len(G3)==len(gr.G) or x not in G3))
    for v in gr.O:
        if v not in S or gr.mul(4,v)==gr.zero: continue
        if gr.mul(2,v) in (gr.mul(2,u),gr.mul(-2,u)): continue
        if v in (gr.mul(3,u),gr.mul(-3,u)): continue
        if gr.mul(3,v) in (u,gr.neg(u)): continue
        if gr.add(u,v) in D or gr.sub(u,v) in DC: continue
        F={u,gr.neg(u),v,gr.neg(v)}
        assert len(F)==4 and len(gr.diff(F)-{gr.zero})==8
        gr.verify(S,F)
        return F
    raise AssertionError('counting bound failed')

def repair_even(gr,S):
    E=set(gr.H)&S
    A=set(gr.H)-E-{gr.zero}
    reps=gr.classes(A)
    kap=sum(gr.mul(2,x)==gr.zero for x in gr.H)
    if len(E)<=len(reps)*(len(A)+1+kap): return None
    for u in E:
        F={u,gr.neg(u)}
        if all(gr.sub(min(g),u) in E-F for g in reps):
            gr.verify(S,F); return F
    raise AssertionError('counting bound failed')

def sample(gr,side,holes,rng):
    dense=set(gr.O if side=='odd' else gr.H)-({gr.zero} if side=='even' else set())
    thin=set(gr.H if side=='odd' else gr.O)-{gr.zero}
    classes=gr.classes(dense); rng.shuffle(classes)
    missing=set()
    for cl in classes:
        if len(missing)+len(cl)<=holes: missing.update(cl)
        if len(missing)==holes: break
    dense-=missing
    classes=gr.classes(thin); rng.shuffle(classes)
    S=set(dense)
    for cl in classes:
        if len(S)>=gr.m+2: break
        S.update(cl)
    assert len(S)>=gr.m+2
    return S

if __name__=='__main__':
    rng=random.Random(2417)
    mods=[(n,) for n in range(12,302,2)]+[(2,3,3),(4,3,3),(8,3,3),(2,5,5),(4,5,5),(8,5,5),(2,3,9),(4,3,9),(4,3,5),(2,3,3,5)]
    tested={'even':0,'odd':0}; skipped={'even':0,'odd':0}
    for mod in mods:
        gr=Group(mod)
        for side in ('even','odd'):
            for i in range(10):
                b=rng.randrange(0,max(1,int(gr.m**.5)))
                S=sample(gr,side,b,rng)
                F=(repair_even if side=='even' else repair_odd)(gr,S)
                (tested if F is not None else skipped)[side]+=1
    print('deterministic repair tests passed:',tested,'outside criteria:',skipped)
