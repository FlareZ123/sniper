"""Exact bounded diagnostic for the capacity-weighted pair-switch theorem.
No finite tests are used by the analytic proof. Python standard library only.
"""
from fractions import Fraction
from math import comb, lcm
from functools import lru_cache

@lru_cache(None)
def block(x,y,h):
    return sum(comb(h,k) for k in range(x,h-y+1))

def check(X=8,H=32,P=8):
    checks=0
    for p in sorted({Fraction(i,j) for j in range(2,P+1) for i in range(1,j)}):
        q=1-p; L=p.denominator*lcm(*range(1,X+2)); D=2*L
        # States (x,y,a,b): a has attachment p in A and b has q in A.
        states=[(x,y,a,b) for x in range(X+1) for y in range(X+1)
                for a in range(2) for b in range(2)]
        trans={}
        for x,y,a,b in states:
            succ={}; idle=Fraction(0)
            # Enumerate four independent clock classes. An uncovered special
            # contributes one additional choice exactly on its own class.
            for group,share,special in ((0,p,0),(0,q,1),(1,q,0),(1,p,1)):
                ordinary=x if group==0 else y
                flag=a if special==0 else b
                k=ordinary+flag
                if not k: idle+=share;continue
                if ordinary:
                    ns=(x-1,y,a,b) if group==0 else (x,y-1,a,b)
                    succ[ns]=succ.get(ns,Fraction(0))+share*ordinary/k
                if flag:
                    ns=(x,y,0,b) if special==0 else (x,y,a,0)
                    succ[ns]=succ.get(ns,Fraction(0))+share/k
            assert idle+sum(succ.values())==2
            def scaled(v):
                z=v*L;assert z.denominator==1;return z.numerator
            trans[(x,y,a,b)]=(scaled(idle),[(s,scaled(v)) for s,v in succ.items()])
        value={s:int(not any(s)) for s in states}
        for h in range(H+1):
            power=L**h
            for s,z in value.items():
                x,y,a,b=s
                if a+b==1:
                    r=p if a else q;Z=r*(x+1)+(1-r)*(y+1)
                    lam=r*(x+1)/Z
                    target=lam*block(x+1,y,h)+(1-lam)*block(x,y+1,h)
                else:
                    target=Fraction(block(x+a,y+b,h))
                rhs=target*power
                assert z>=rhs,(p,s,h,z,rhs)
                if a+b and x+y and h>=sum(s): assert z>rhs,(p,s,h,z,rhs)
                checks+=1
            value={s:i*value[s]+sum(r*value[t] for t,r in successors)
                   for s,(i,successors) in trans.items()}
    print(f'PASS {checks} exact state/horizon comparisons; X={X}, H={H}, max denominator={P}')
if __name__=='__main__':check()
