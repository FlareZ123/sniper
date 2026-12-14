#!/usr/bin/env python3
"""Exact three-step diagonal classification and sharp Rayleigh witness."""
from collections import Counter
from endpoint_obstructions32 import deficit_steps, literal_steps


def fibers(H, steps):
    cur = {H: [1]}
    for i in range(3):
        new = {}
        for S, a in cur.items():
            for T, lucky, w in steps(S):
                b = new.setdefault(T, [0] * (1 << (i + 1)))
                for mask, x in enumerate(a):
                    b[mask | (lucky << i)] += x*w
        cur = new
    return cur


def diag(cs):
    a = [0]*4
    for i,c in enumerate(cs):
        a[i.bit_count()] += c
    return a


def diff(T,H):
    return sorted((Counter(T)-Counter(H)).elements())


def formula(H,T,a):
    J=len(H)+1; M=max(H); c=H.count(M); h=J+1-M
    if a[3] and a[1]:
        x,y,z=diff(T,H)
        assert not diff(H,T)
        if x==z==M:
            A=(h+1)*(c+2)+h*(c+1)+c
            B=h*(c+1)*(c+2)+c*(h+1)*(c+2)+c*(c+1)
            C=c*(c+1)*(c+2)
            assert a==[C,B,A,1]
            return 'cubic'
        if x==z:
            t=J+1-x
            assert a==[0,2*t,3*t+2,1]
            return 'equal_high'
        if x==y<z:
            t=J+1-x; s=max(0,J+1-z); C=c if x==M else 0; D=C+1
            A=(s+1)*D if z<=J else 0
            assert a==[0,(s+C)*D,A+t*D+C,1]
            return 'low_pair'
        if x<y==z:
            A=J+2-y; C=c if x==M else 0
            assert a==[0,A*C,A+C,1]
            return 'high_pair'
        raise AssertionError((H,T,a))
    if a[0] and a[2]:
        plus=diff(T,H); minus=diff(H,T)
        if not minus:
            v,vv,u=plus
            assert v==vv<u==M
            d=H.count(v)+1
            assert a==[3*c*c*d,d*(h*(4*c+1)+4*c-1),d*(2*h+2),0]
            return 'retains_max'
        assert minus==[M] and c==1
        v,vv,u,uu=plus
        assert v==vv<=u==uu<M
        d=H.count(v)+1; e=H.count(u)+1; R=M-u
        if v<u:
            assert a==[d*e*(2*R+3*e),d*(e*(4*h+2*R+4)-1),d,0]
            return 'distinct_low_pairs'
        assert a==[d*(d+2)*(R+d+1),d*((d+2)*(2*h+R+1)+d+1),d,0]
        return 'equal_low_pairs'
    inds=[i for i,x in enumerate(a) if x]
    assert max(inds)-min(inds)<=1,(H,T,a)
    return 'linear_or_monomial'


def real_roots(a):
    while a and not a[0]: a=a[1:]
    while a and not a[-1]: a=a[:-1]
    if len(a)<=2: return True
    if len(a)==3: return a[1]**2>=4*a[0]*a[2]
    d,c,b,a=a
    return b*b*c*c-4*a*c**3-4*b**3*d-27*a*a*d*d+18*a*b*c*d>=0


def main():
    level={()}; count=Counter()
    for m in range(1,8):
        level={T for S in level for T,_,_ in deficit_steps(S)}
        for H in level:
            f=fibers(H,deficit_steps)
            assert f==fibers(H,literal_steps)
            for T,cs in f.items():
                a=diag(cs)
                count[formula(H,T,a)]+=1
                assert real_roots(a)
        print('PASS',m,dict(count),flush=True)
    cs=fibers((1,),deficit_steps)[(1,)*4]
    assert cs==[6,12,9,9,2,4,1,1]
    a,b,c,d=[cs[i]-6*cs[i+4] for i in range(4)]
    assert (a,b,c,d)==(-6,-12,3,3) and b*c-a*d==-18
    print('PASS',sum(count.values()),'fibers and shortest Rayleigh witness')


if __name__=='__main__': main()
