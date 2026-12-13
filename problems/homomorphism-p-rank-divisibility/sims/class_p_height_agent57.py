"""Finite diagnostics for the class-p Jordan filter, not an exhaustive theorem proof."""
from itertools import product
from math import comb
from random import Random

class Jordan:
    def __init__(self, p, j):
        self.p, self.j, self.q = p, j, p**j
        self.zero = ((0,)*p,0,0)
        self.x = ((0,)*p,1,0)
        self.y = ((0,)*p,0,1)
        self.z = ((0,)*(p-1)+(1,),0,0)
        self.table = [[comb(a,k)%self.q if k<=a else 0 for k in range(p)] for a in range(self.q)]
    def mul(self, g, h):
        k,a,b=g; l,c,d=h; p,q=self.p,self.q
        out=[(k[i]+sum(self.table[a][t]*l[i-t] for t in range(i+1)))%q for i in range(p)]
        out[-1]=(out[-1]+(b+d)//q*(q//p))%q
        return (tuple(out),(a+c)%q,(b+d)%q)
    def pow(self,g,n):
        r=self.zero
        while n:
            if n&1:r=self.mul(r,g)
            n//=2;g=self.mul(g,g)
        return r
    def proj(self,g):return g[1:]
    def commute(self,g,h):return self.mul(g,h)==self.mul(h,g)
    def check(self):
        p,q=self.p,self.q
        rng=Random(p*100+self.j)
        size=q**(p+2)
        gs=(((k),a,b) for k in product(range(q),repeat=p) for a,b in product(range(q),repeat=2)) if size<=100000 else ((tuple(rng.randrange(q) for _ in range(p)),rng.randrange(q),rng.randrange(q)) for _ in range(5000))
        cnt=0
        for g in gs:
            k,a,b=g;expected=((0,)*(p-1)+((q//p*(pow(a,p-1,p)*k[0]+b))%q,),0,0)
            assert self.pow(g,q)==expected,(p,q,g,expected,self.pow(g,q))
            assert self.pow(g,p*q)==self.zero
            cnt+=1
        v=self.mul(self.pow(self.y,p),self.pow(self.z,q-1))
        xp=self.pow(self.x,p)
        assert self.pow(v,q//p)==self.zero
        assert self.pow(xp,q//p)==self.zero
        assert self.commute(v,xp)
        assert self.proj(v)==(0,p%q) and self.proj(xp)==(p%q,0)
        for b in range(p):
            g=((( -b)%p,)+(0,)*(p-1),1,b)
            assert self.pow(g,q)==self.zero and self.commute(g,v)
            assert self.proj(g)==(1,b)
        # Exhaustive lifting on the blocked line's inverse image, including a
        # higher-height primitive generator together with lower-height generators.
        for a,b in product(range(q),repeat=2):
            if a%p:continue
            if b%p: # primitive: may be used by a source generator of height j+1
                g=self.mul(self.pow(xp,a//p),self.pow(self.y,b))
                assert self.pow(g,p*q)==self.zero
            else:
                g=self.mul(self.pow(xp,a//p),self.pow(v,b//p))
                # split pT section preserves the exact order of the projection
                t=1
                while a*t%q or b*t%q:t*=p
                assert self.pow(g,t)==self.zero
            assert self.proj(g)==(a,b)
            assert self.commute(g,v) and self.commute(g,xp) and self.commute(g,self.y)
        print('p,j =',p,self.j,'power checks:',cnt,'; sections and higher-height lift checks PASS')

# Literal reduced-row census for one old height-1 pair and several new blocks.
# Old pair admits all rank-one maps supported on high source factors, but
# low-supported mixed-line maps are blocked. For a general old map use actual
# normal-form enumeration, including commutation and source-order restrictions.
def old_lifts(p, heights):
    G=Jordan(p,1); q=p
    opts={}
    for a,b,h in product(range(p),range(p),set(heights)):
        opts[(a,b,h)]=[g for k in product(range(p),repeat=p) if G.pow(g:=(k,a,b),p**h)==G.zero]
    rows=list(product(range(p),repeat=len(heights)))
    def lifts(r,t):
        # A basis change blocks mixed line (1,1) instead of (0,1).
        pools=[opts[((a-b)%p,b,h)] for a,b,h in zip(r,t,heights)]
        def dfs(chosen,i):
            if i==len(pools):return True
            return any(dfs(chosen+[g],i+1) for g in pools[i] if all(G.commute(g,u) for u in chosen))
        return dfs([],0)
    return rows,{(r,t):lifts(r,t) for r,t in product(rows,repeat=2)}

def dep(a,b,p):
    return all((a[i]*b[j]-a[j]*b[i])%p==0 for i in range(len(a)) for j in range(i))

def rows_check(p,heights,blocks,pad):
    allrows,ok=old_lifts(p,heights)
    v2=[r for r in allrows if all(x==0 for x,h in zip(r,heights) if h<2)]
    z1,z2=len(allrows),len(v2)
    # Coordinates are (block, height); block 0 is old pair, -1 padding.
    coords=[(0,1),(0,1)]+[(i+1,h) for i,(b,a) in enumerate(blocks) for h in [2]*b+[1]*a]+[(-1,1)]*pad
    cross=[(i,j) for i,(bi,hi) in enumerate(coords) for j,(bj,hj) in enumerate(coords[:i]) if bi!=bj and max(hi,hj)==2]
    observed=0
    for rr in product(*(v2 if h==2 else allrows for _,h in coords)):
        if not ok[rr[0],rr[1]]:continue
        good=True
        for i,j in cross:
            if coords[i][1]==coords[j][1]==2:
                good=not(any(rr[i]) and any(rr[j]))
            else:good=dep(rr[i],rr[j],p)
            if not good:break
        observed+=good
    c=2+sum(a for _,a in blocks)+pad
    pred=sum(ok.values())*z1**(c-2)
    for b,a in blocks:
        sb=(p**b-1)//(p-1)
        wb=z2**b-1-sb*(z2-1)
        pred+=(wb+(z2-1)*sb*p**(c-a))*z1**a
    assert observed==pred,(p,heights,blocks,pad,observed,pred)
    print('row census',p,heights,blocks,pad,'=',pred,'PASS')

if __name__=='__main__':
    for p,j in [(2,1),(2,2),(2,3),(3,1),(3,2),(5,1),(5,3),(7,2)]:Jordan(p,j).check()
    for p,heights,blocks,pad in [(2,(1,2),[(2,1),(1,0)],0),(2,(2,2),[(2,0),(1,1)],0),(2,(1,1),[(2,1),(1,0)],1),(2,(1,2,2),[(2,0),(1,0)],0),(3,(1,2),[(1,0),(1,0)],1)]:rows_check(p,heights,blocks,pad)
