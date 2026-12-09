"""Independent literal certificate and reserve-condition replay, Agent 2.
Run from any directory: python3 review_finite_agent2.py.
No execution or import of the certificate programs.
"""
import ast
import re
from math import gcd
from pathlib import Path
ROOT=Path(__file__).resolve().parent
def check(n,blocks):
    used=set()
    for B in blocks:
        k=len(B)
        assert k>0 and n%k==0,(n,k)
        s=0; pref=set()
        for d in B:
            assert isinstance(d,int) and 1<=d and 2*d<n and d not in used,(n,d)
            assert s%k not in pref,(n,B,s%k)
            used.add(d);pref.add(s%k);s+=d
        assert gcd(s,n)==k,(n,B,s)
    free=set(range(1,(n+1)//2))-used
    assert all(gcd(d,n)==1 for d in free),(n,"nonunit leftover")
    return free
def lit(name):
    t=ast.parse((ROOT/name).read_text())
    for node in t.body:
        if isinstance(node,ast.Assign) and any(isinstance(k,ast.Name) and k.id=="CERT" for k in node.targets):
            return ast.literal_eval(node.value)
    raise ValueError(name)
def rep(d,m):
    r=d%m
    return min(r,m-r)
def pairs(m,free):
    return [(u,rep(2*u,m)) for u in sorted(free) if rep(2*u,m) in free]
def angle(m,u,c,mode):
    x=rep(u*pow(c,-1,m),m)
    if mode=="nine":return 25*x>=7*m and 18*x<7*m
    if mode=="eleven":return 22*x>7*m and 22*x<9*m
    return 25*x>=7*m and 50*x<=21*m
def good(m,Ps,c,mode,spare):
    return any(angle(m,u,c,mode) and (not spare or any(not ({u,v}&{w,z}) for w,z in ps)) for ps in Ps for u,v in ps)
def lean_arrays(name,regex,orders):
    found=[]
    for n,B in re.findall(regex,(ROOT/name).read_text(),re.S):
        check(int(n),ast.literal_eval(B));found.append(int(n))
    assert found==orders,(name,found)
    print("PASS",name,found)
def main():
    lean_arrays("CarouselFinite34.lean",r"def blocks(\d+)\s*: List \(List Nat\) :=\s*(\[[\s\S]*?\])\s*theorem order",[105,165,195,255,285,345,435,465,555])
    lean_arrays("CarouselOneSimple24.lean",r"def B(\d+)\s*: List \(List Nat\) :=\s*(\[[^\n]*\])",[45,63,99,117,135,153])
    d=lit("two-prime-power-certificates-agent50.py")
    assert set(d)=={225,675,1125}
    for n,B in d.items():check(n,B)
    print("PASS two-repeated",sorted(d))
    ct=req=0
    for q,sets in lit("carousel_five_base_cert50.py").items():
        m=5*q;Ps=[pairs(m,check(m,B)) for B in sets];ct+=len(sets)
        for c in range(1,m):
            if gcd(c,m)==1:
                assert good(m,Ps,c,"full",True),(m,c);req+=1
        assert good(m,Ps,9,"nine",False);req+=1
        if q==7:
            assert good(m,Ps,11,"eleven",True);req+=1
    assert (ct,req)==(17,722)
    print("PASS simple-five",ct,req)
    ct=req=0
    for (a,q),sets in lit("carousel_repeated_both_certs50.py").items():
        m=a*q;Ps=[pairs(m,check(m,B)) for B in sets];ct+=len(sets)
        for c in range(1,m):
            if gcd(c,m)==1:
                assert good(m,Ps,c,"full",False),(m,c);req+=1
        assert good(m,Ps,9,"nine",False);req+=1
    assert (ct,req)==(4,1164)
    print("PASS repeated-five",ct,req)
if __name__=="__main__":main()
