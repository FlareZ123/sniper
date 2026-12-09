"""Verify the finite witness archive; construct arbitrary lengths."""
from pathlib import Path
import base64,zlib,sys
raw=zlib.decompress(base64.b64decode(Path(__file__).with_name('seeds.b64').read_text()))
assert len(raw)==5134 and raw[-1]==0
it=iter(raw[:-1].split(b'\0'))
def verify(n,cs,minmod=2,required=(),no3=False,all3=False):
    a=[0]*n; mods=set()
    for m,r in cs:
        assert minmod<=m<n and 1<=r<=m and r+m<=n and m not in mods
        if no3: assert m%3
        if all3: assert m%3==0
        mods.add(m)
        for j in range(r-1,n,m):
            assert not a[j]
            a[j]=m
    assert all(a) and set(required)<=mods
    return a
def read(n,**kw):
    rem=set(range(1,n+1));cs=[]
    for m in next(it):
        r=min(rem); c=set(range(r,n+1,m))
        assert c<=rem
        rem-=c;cs.append((m,r))
    verify(n,cs,**kw)
    return cs
A={n:read(n,no3=True) for n in range(41,82)}
P={}
for n in range(43,129):
    a,b=read(n,required=(2,)),read(n,required=(3,))
    assert {m for m,r in a}.isdisjoint({m for m,r in b})
    P[n]=(a,b)
S={n:read(n,minmod=3,required=(3,6,9) if n>=25 else ()) for n in range(17,129)}
assert next(it,None) is None
def lift(cs,k,r):return [(k*m,r+k*(a-1)) for m,a in cs]
def no3(n):
    assert n>=41
    return A[n] if n<=81 else [(2,1)]+lift(no3(n//2),2,2)
def all3(n):
    assert n>=129
    sizes=[(n-r)//3+1 for r in (1,2,3)]
    r,s=next((r,s) for r in (1,2,3) for s in range(r+1,4) if sizes[r-1]==sizes[s-1])
    t=6-r-s;m=sizes[r-1]
    assert 43<=m<n
    a,b=P[m] if m<=128 else (no3(m),all3(m))
    return [(3,t)]+lift(a,3,r)+lift(b,3,s)
def construct(n):
    assert n>=17
    cs=S[n] if n<=128 else all3(n)
    a=verify(n,cs,minmod=3,required=(3,6,9) if n>=25 else (),all3=n>=129)
    if n>=25 and not any(a[j:j+3]==[9,6,3] for j in range(n-2)):
        cs=[(m,(n-r)%m+1) for m,r in cs]
        a=verify(n,cs,minmod=3,required=(3,6,9),all3=n>=129)
        assert any(a[j:j+3]==[9,6,3] for j in range(n-2))
    return cs
if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='--seeds':
        for name,d in [('A',A),('P',P),('S',S)]:
            for n,cs in d.items():
                sets=cs if name=='P' else (cs,)
                print(name,n,':',' | '.join(' '.join(str(m) for m,r in c) for c in sets))
    elif len(sys.argv)>1: print(construct(int(sys.argv[1])))
    else:
        for n in range(17,2001):construct(n)
        print('PASS: 325 seeds; n=17..2000 constructed and checked')
