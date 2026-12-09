"""Direct replay of diagonal-coset +2 coloring and exact threshold arithmetic."""
from fractions import Fraction as Q
import random

def P(x): return x**3/2+20*x*x+3*x+4
X=Q(8*(13+2),9)
assert P(X)<Q(2*2**13,3)
assert Q(16,15)**3<2
assert 2**(13-8)>=2*13+4
assert X+2<2**13//4

def instance(h,r,y,e,seed):
    rng=random.Random(seed); n=h*2*r; k=2*r; gamma=r
    section={z for z in range(k) if (z%2)==(z%r in {1,r-1})}
    assert len(section)==r and {(z+gamma)%k for z in section}==set(range(k))-section
    Qset={z for z in range(n) if z%k in section}
    assert {(-z)%n for z in Qset}==Qset
    assert [g for g in range(k) if {(g-z)%k for z in section}.isdisjoint(section)]==[gamma]
    def classes(S): return sorted({min(z,(-z)%n) for z in S})
    def orbit(z): return {z,(-z)%n}
    Y={0} if 0 in Qset else set()
    choices=classes(Qset-Y); rng.shuffle(choices)
    for z in choices:
        if len(Y)>=y: break
        if len(Y|orbit(z))<=y: Y|=orbit(z)
    Xset=set(); choices=classes(set(range(n))-Qset-{0}); rng.shuffle(choices)
    for z in choices:
        if len(Xset)>=len(Y)+e: break
        Xset|=orbit(z)
    assert len(Xset)-len(Y)>=e
    S=Qset-Y|Xset
    return n,k,gamma,Qset,Y,Xset,S,rng

def construct(h,r,y,e,seed):
    n,k,gamma,Qset,Y,Xset,S,rng=instance(h,r,y,e,seed)
    cl=lambda z:min(z,(-z)%n)
    orbit=lambda z:{z,(-z)%n}
    x=len(Xset); y=len(Y); l=h.bit_length()-1
    S0=Qset-Y
    positions=sorted({z%k for z in Qset})
    blocks=sorted({min(z,(-z)%k) for z in positions})
    affected={min((gamma-a)%k,(a-gamma)%k) for a in Xset}
    exceptional=[g for g in range(gamma,n,k) if g not in S]
    partners={g:sorted({(g-a)%n for a in Xset}&S0) for g in exceptional}
    assert all(len(v)>=2 for v in partners.values())
    flips=set(); forbidden=set(); graph={}
    def C(z): return set(range(z,n,k))
    def diagonal(z,F):
        cos=C(z); valid=cos & S0; FF=cos&F
        if len(FF)>h//4: return False
        for g in range((2*z)%k,n,k):
            if g==0: continue
            if not any((g-f)%n in valid-FF for f in FF): return False
        return True
    small=9*x<8*(l+2)
    if small:
        for g,ps in partners.items():
            a,b=map(cl,ps[:2])
            if a==b: forbidden.add(a)
            else: graph.setdefault(a,set()).add(b); graph.setdefault(b,set()).add(a)
        assert len(forbidden)<=x*(x-1)
        assert all(len(v)<=2*x for v in graph.values())
        selected=set()
        for z in sorted(blocks,key=lambda z:(z not in affected,z)):
            cos=C(z); valid=cos&S0; yc=len(cos-valid)
            selfinv=z==(-z)%k
            F=set(); sums=set()
            three={3*a%n for a in cos}
            choices=sorted(valid); rng.shuffle(choices)
            for a in choices:
                if len(F)>=yc+3: break
                b=cl(a)
                if a in F or b in forbidden or graph.get(b,set())&selected: continue
                if selfinv:
                    if 4*a%n==0 or len(three)<h and a in three: continue
                    trial=F|orbit(a)
                    from collections import Counter
                    cnt=Counter((u-v)%n for u in trial for v in trial if u!=v)
                    t=len(trial)//2
                    if len(cnt)!=2*t*t or max(cnt.values(),default=0)>2 or n//2 in cnt: continue
                    F=trial
                else:
                    add={(a+b)%n for b in F}|{2*a%n}
                    if len(add)!=len(F)+1 or add&sums: continue
                    F.add(a); sums|=add
                selected.add(b)
            assert len(F)>=yc+3,(h,r,y,x,z,len(F),yc)
            flips|=F|{(-a)%n for a in F}
            assert diagonal(z,flips)
    else:
        reserved={cl(ps[0]) for ps in partners.values() if 4*len(ps)<3*x}
        assert len(reserved)<=4*y
        def pattern(z):
            cos=C(z); allowed=sorted({cl(a) for a in cos&S0}-reserved)
            chosen={a for a in allowed if rng.randrange(8)==0}
            return {a for b in chosen for a in orbit(b)}
        for z in blocks:
            for _ in range(1000):
                F=pattern(z)
                if diagonal(z,F): flips|=F; break
            else: raise AssertionError('no local sample')
        # These deterministic seeds also pass the joint exceptional test.
    assert all(any(a not in flips for a in ps) for ps in partners.values())
    assert all(len(C(z)&flips)<=h//4 for z in positions)
    assert all(diagonal(z,flips) for z in blocks)
    return 'small' if small else 'large',len(Xset),len(Y),len(flips)

if __name__=='__main__':
    for h,r,y,e,seed in [(8192,3,1,2,11),(8192,5,7,2,12),(8192,3,31,2,13),(8192,5,127,2,14),(8192,3,511,2,15)]:
        print(h,r,y,construct(h,r,y,e,seed))
    print('threshold arithmetic and direct diagonal/exceptional checks passed')
