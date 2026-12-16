#!/usr/bin/env python3
import json
from pathlib import Path
import sys
S = json.loads(Path(__file__).with_name("seeds.json").read_text())
S = {k:{int(n):ms for n,ms in v.items()} for k,v in S.items()}
def check(n, classes, minimum=2, divisible=None, avoid=None):
    seen,mods=set(),set()
    for a,m in classes:
        assert m>=minimum and m not in mods and 1<=a<=m and a+m<=n
        if divisible: assert m%divisible==0
        if avoid: assert m%avoid!=0
        mods.add(m)
        pts=set(range(a,n+1,m))
        assert not seen.intersection(pts)
        seen.update(pts)
    assert seen==set(range(1,n+1))
    return mods
def decode(n,ms):
    u=set(range(1,n+1)); out=[]
    for m in ms:
        a=min(u)
        assert 1<=a<=m and a+m<=n
        pts=set(range(a,n+1,m))
        assert pts<=u
        u-=pts; out.append((a,m))
    assert not u
    return out
def lift(c,r,q): return [(r+q*(a-1),q*m) for a,m in c]
def A(n):
    assert n>=41
    if n<=81: return decode(n,S["A"][n])
    return [(1,2)]+lift(A(n//2),2,2)
def B(n):
    assert n>=201
    t=n//3+(n%3==2)
    r,s=[r for r in (1,2,3) if (n-r)//3+1==t][:2]
    u=next(x for x in (1,2,3) if x not in (r,s))
    d=decode(t,S["C"][t]) if t<=200 else B(t)
    return [(u,3)]+lift(A(t),r,3)+lift(d,s,3)
def M(n):
    assert n>=17
    return decode(n,S["M"][n]) if n<=200 else B(n)
def E(n):
    assert n>=402
    return lift(A((n+1)//2),1,2)+lift(B(n//2),2,2)
def verify_seeds():
    assert set(S["A"])==set(range(41,82))
    assert set(S["C"])==set(range(67,201))
    assert set(S["M"])==set(range(17,201))
    for n in S["A"]: check(n,A(n),avoid=3)
    for n in S["C"]:
        x=check(n,A(n),avoid=3)
        y=check(n,decode(n,S["C"][n]))
        assert not x.intersection(y)
    for n in S["M"]: check(n,M(n),minimum=3)
if __name__=="__main__":
    verify_seeds()
    for n in range(201,2001): check(n,B(n),minimum=3,divisible=3)
    for n in range(402,1001): check(n,E(n),minimum=4,divisible=2)
    print("verified 359 finite seeds; recursive examples checked")
    if len(sys.argv)>1:
        n=int(sys.argv[1]); fam=sys.argv[2] if len(sys.argv)>2 else "M"
        print(sorted({"A":A,"B":B,"M":M,"E":E}[fam](n)))
