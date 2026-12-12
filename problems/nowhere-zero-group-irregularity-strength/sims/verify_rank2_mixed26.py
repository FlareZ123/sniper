"""Exact replay of rank-two star-packet certificates (no solver needed).
Run with Python 3, without -O. See the accompanying manuscript for the
unbounded reduction and the shared MixedUnique26.lean local tiles.
"""
from itertools import product
import base64, json, zlib
from pathlib import Path


def ops(mods):
    def add(a,b):
        return tuple((x+y)%m if m else x+y for x,y,m in zip(a,b,mods))
    def neg(a):
        return tuple(-x%m if m else -x for x,m in zip(a,mods))
    return (0,)*len(mods),add,neg


def generic(g,b):
    n=2*g+b; mods=(2,2,3)+(0,)*n; zero,add,neg=ops(mods)
    atoms=[(*k,*(0,)*n) for k in product(range(2),range(2),range(3))]
    def coset(vs):
        v=[0]*n
        for i,k in vs: v[i]+=k
        for h in range(3):
            x=(0,0,h,*v);atoms.extend([x,neg(x)])
    pos=0
    for _ in range(g):
        coset([(pos,1)]);coset([(pos+1,1)]);coset([(pos,1),(pos+1,1)]);pos+=2
    for _ in range(b):coset([(pos,1)]);pos+=1
    assert pos==n
    return atoms,zero,add,neg


def linked(ms,B,b):
    mods=tuple(ms)+(3,)+(0,)*b;zero,add,neg=ops(mods)
    atoms=[(*k,h,*(0,)*b) for k in B for h in range(3)]
    for j in range(b):
        v=[0]*b;v[j]=1
        for h in range(3):
            x=(0,0,0,h,*v);atoms.extend([x,neg(x)])
    return atoms,zero,add,neg


def base_cover(name,ms,q,B,T):
    # q counts the finite odd coordinate interval or cyclic factor.
    expected={'c8':([8,2,1],1),'c5':([4,2,5],5),
              'c23':([4,2,23],23),'c29':([4,2,29],29),
              'i5new':([4,2,0],11),'i8':([4,2,0],17)}
    assert (ms,q)==expected[name]
    zero,add,neg=ops(ms)
    assert len(B)==16 and len(set(B))==16 and zero in B
    assert {neg(x) for x in B}==set(B)
    z=range(q) if ms[-1] else range(-q//2+1,q//2+1)
    whole=set(product(range(ms[0]),range(ms[1]),z))
    covered=list(B)
    for t in T:
        t=list(map(tuple,t));assert len(t)==3 and add(add(t[0],t[1]),t[2])==zero
        six=t+[neg(x) for x in t];assert len(set(six))==6
        covered+=six
    assert len(covered)==len(set(covered))==len(whole) and set(covered)==whole
    assert {x for x in whole if neg(x)==x}<=set(B)


def cover(region,profile,encoded):
    atoms,zero,add,neg=region;e,a,p=profile
    assert atoms[0]==zero and len(atoms)==len(set(atoms))
    ids=[ord(c)-33 for c in encoded]
    assert sorted(ids)==list(range(len(atoms)))
    pos=0
    for size,count in ((4,e),(3,a),(2,p)):
        for _ in range(count):
            group=[atoms[i] for i in ids[pos:pos+size]];pos+=size
            assert len(group)==size
            if size==2:
                assert group[0]!=zero and group[1]==neg(group[0])
            else:
                c,*leaves=group;assert all(x!=zero for x in leaves)
                s=zero
                for x in leaves:s=add(s,x)
                assert s==c
    assert pos==len(ids)


def profiles(N):
    for e in range(1,N//4+1):
        for a in range(0,(N-4*e)//3+1,2):
            if e+a>=2:yield e,a,(N-4*e-3*a)//2


def terminal(g,b):
    for e,a,p in profiles(12+18*g+6*b):
        if g and (p>=9 or (a>=6 and e+a>=8) or
                  (e>=4 and a>=2 and e+a>=7) or
                  (e>=5 and p>=1 and e+a>=6)):continue
        if 3*g+b>=4 and e>=7 and e+a>=8:continue
        yield e,a,p


def main():
    path=Path(__file__).with_name('rank2_mixed26.json.zlib.b64')
    D=json.loads(zlib.decompress(base64.b64decode(path.read_bytes(),validate=True)))
    expected={(g,b) for g in range(2) for b in range(3) if list(terminal(g,b))}
    seen=set();counts=[0,0]
    for g,b,codes in D['r0']:
        assert (g,b) in expected-seen;seen.add((g,b));ps=list(terminal(g,b))
        assert len(codes)==len(ps)
        reg=generic(g,b)
        for prf,code in zip(ps,codes):cover(reg,prf,code);counts[0]+=1
    assert seen==expected
    seen=set()
    for name,ms,q,B,T,codes,pure in D['linked']:
        assert name not in seen;seen.add(name);B=list(map(tuple,B));base_cover(name,ms,q,B,T)
        ps=list(profiles(48));assert len(codes)==len(ps)
        reg=linked(ms,B,0)
        for prf,code in zip(ps,codes):cover(reg,prf,code);counts[1]+=1
        cover(linked(ms,B,2),(15,0,0),pure);counts[1]+=1
    assert seen=={'c8','c5','c23','c29','i5new','i8'}
    assert counts==[37,312]
    print('PASS 6 relative reserve tilings, 37 generic and 312 linked packet covers')

if __name__=='__main__':main()
