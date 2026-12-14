"""Exact threshold witness tests for all even-initial three-run bull words.
The arbitrary-parameter proof is analytic; this is a finite arithmetic check.
"""
from controlled35 import *

def check(a,t,b):
    # Complementary orientation: B[1^a0^t1^b].
    H=extend([14,21,3,1,2],'1'*a+'0'*t+'1'*b)
    F=extend([14,21,3,1,2],'1'*a)
    assert rankform(F)[1]==int(a%4==2)
    assert max(Counter(F).values())==1 and 0 not in F
    if a%4==2:
        N=1;family='Q'+str(b//2%2 if b%2==0 else 0)
        plus=flip(H,3,4);minus=flip(H,0,2)
        D,s=threshold(minus,N,family)
        assert s is not None
        assert threshold(plus,N,family)==(D,s)
        assert not fits(H,N,family,D,s)
    else:
        N=t-1; y=5+a; u=y+t
        plus=flip(H,y,0);minus=flip(H,y,u);small=delete(H,u)
        assert minus[y]!=minus[u]
        if b%2:
            family='S';D=rankform(H)[0];s=0
        else:
            family='Q'+str(1^(b//2%2));D=rankform(H)[0]+2;s=rankform(minus,norm=int(family=='Q1'))[2]
        assert not fits(H,N,family,D,s)
        assert all(fits(x,N,family,D,s) for x in (minus,plus))
        if N>1:
            assert small.count(small[u])==1
            assert fits(small,N,family,D,s)
    return True
if __name__=='__main__':
    n=0
    for a,t,b in product(range(2,17,2),range(2,11),range(2,11)):
        assert check(a,t,b);n+=1
    print(n,'three-run certificates PASS')

def check_largest_final(w):
    # w ends in one-run of length >=2, preceded by a strictly dominant zero-run.
    from itertools import groupby
    runs=[(k,len(list(g))) for k,g in groupby(w)]
    assert len(runs)>=3 and runs[-1][0]=='1'
    t=runs[-2][1];b=runs[-1][1]
    assert t>=2 and b>=2 and all(v<t for k,v in runs[:-2] if k=='0')
    H=extend([14,21,3,1,2],w);N=t-1; y=len(H)-b-t;u=y+t
    defects=[];p=5
    for k,v in runs[:-2]:
        if k=='1' and v%4==2:defects.append(p)
        p+=v
    if b%2 or not defects:
        plus=flip(H,y,0);minus=flip(H,y,u);small=delete(H,u)
        assert minus[y]!=minus[u]
        if b%2:
            family='S';D=rankform(H)[0];s=0
        else:
            family='Q'+str(1^(b//2%2));D=rankform(H)[0]+2;s=rankform(minus,norm=int(family=='Q1'))[2]
    elif len(defects)==1:
        x=defects[0];family='Q'+str(b//2%2);D=rankform(H)[0]+2
        minus=flip(H,x,x+1);plus=flip(H,x,y);small=delete(H,x)
        s=rankform(small,norm=int(family=='Q1'))[2]
        assert rankform(minus,norm=int(family=='Q1'))==(D-2,0,s)
        assert minus[x]==minus[x+1] and minus[x]!=0 # two offsets available, not forced same bag
    else:return False
    assert not fits(H,N,family,D,s)
    assert all(fits(z,N,family,D,s) for z in (plus,minus))
    if N>1:assert fits(small,N,family,D,s)
    return True

def check_separator(prefix,t,b,c,suffix):
    # Arbitrary prefix, 0^t 1^b 0 1^c, then suffix beginning 0 or empty.
    H=extend([14,21,3,1,2],prefix+'0'*t+'1'*b+'0'+'1'*c+suffix)
    u=5+len(prefix)+t;y=u+b
    plus=flip(H,u,y);minus=flip(H,u,u+1)
    r=rankform(H)[0];assert rankform(plus)[0]==rankform(minus)[0]==r-2
    c0=lambda z:max(max(Counter(z).values()),z.count(0)+1)
    assert c0(plus)<=c0(H) and c0(minus)<=c0(H)
    d=threshold(H,1,'S')[0]-2
    assert all(fits(z,1,'S',d,0) for z in(plus,minus))

if __name__=='__main__':
    import random
    rng=random.Random(3504);n=0
    for j in range(600):
        nr=rng.randrange(3,8); bits='10' if nr%2 else '01' # end 1
        t=rng.randrange(2,7);lens=[rng.randrange(1,t) if bits[i%2]=='0' else rng.randrange(1,7) for i in range(nr-2)]+[t,rng.randrange(2,7)]
        w=''.join(bits[i%2]*a for i,a in enumerate(lens));n+=check_largest_final(w)
    print(n,'dominant-final-run certificates PASS')
    n=0
    for j in range(300):
        p=''.join(rng.choices('01',k=rng.randrange(0,7)));s='0'+''.join(rng.choices('01',k=rng.randrange(0,7))) if j%2 else ''
        check_separator(p,rng.randrange(2,6),rng.choice((3,5,7)),rng.choice((1,3,5)),s);n+=1
    print(n,'odd separator certificates PASS')
