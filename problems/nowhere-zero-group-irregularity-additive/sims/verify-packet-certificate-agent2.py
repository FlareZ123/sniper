#!/usr/bin/env python3
"""Independent exact check of the C=7 packet certificates (standard library)."""
from pathlib import Path
from itertools import product
import sys
ALPHABET='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz-_'
D={c:i for i,c in enumerate(ALPHABET)}
SHAPES=(4,3,3,2)
Z=(0,0,0)

def add(a,b): return (a[0]+b[0],a[1]+b[1],(a[2]+b[2])%3)
def neg(a): return (-a[0],-a[1],(-a[2])%3)
def diff(a,b): return add(a,neg(b))
def total(seq):
    s=Z
    for a in seq: s=add(s,a)
    return s

def atoms(k):
    assert 0<=k<5
    bases=[(1,0),(0,1),(1,1)] if k<2 else [(1,0),(0,1)][:k-2]
    xs=[(a,b,j) for x,y in bases for a,b,j in [(x,y,0),(x,y,1),(x,y,2),(-x,-y,0),(-x,-y,2),(-x,-y,1)]]
    if k: xs.extend([Z,(0,0,1),(0,0,2)])
    assert len(set(xs))==len(xs)
    return xs,len(bases)

def digits(s):
    assert len(s)%2==0
    return [64*D[s[i]]+D[s[i+1]] for i in range(0,len(s),2)]

def load(path):
    data={}; key=None
    for line in Path(path).read_text().splitlines():
        if line in ('TEMPLATES','PROFILES','RECIPES','BASE','PATCHES'):
            key=line;assert key not in data;data[key]=[]
        else: assert key;data[key].append('' if line=='.' else line)
    return data

def verify(path):
    data=load(path);profiles=[]
    assert len(data['TEMPLATES'])==len(data['PROFILES'])==94
    for s,claimed in zip(data['TEMPLATES'],data['PROFILES']):
        k,r=map(D.__getitem__,s[:2]);xs,npairs=atoms(k)
        refs=set(xs)|{Z}
        diffs={diff(u,v) for u in refs for v in refs if u!=v}
        guaranteed=diffs|{add(d,d) for d in diffs}
        counts=[0]*4; used=set();B=T=True;j=2
        while j<len(s):
            typ=D[s[j]];j+=1;assert 0<=typ<4
            ids=list(map(D.__getitem__,s[j:j+SHAPES[typ]]));j+=SHAPES[typ]
            assert len(ids)==SHAPES[typ] and len(set(ids))==len(ids)
            assert all(0<=i<len(xs) and i not in used for i in ids)
            used.update(ids);p=[xs[i] for i in ids];counts[typ]+=1
            if typ<2: assert total(p[1:])==p[0] and Z not in p[1:]
            elif typ==3: assert total(p)==Z and Z not in p
            else:
                B &= total(p)==Z
                T &= all(diff(p[i],total(p[j] for j in range(3) if j!=i)) in guaranteed for i in range(3))
        assert 0<=r<=sum(not any(6*i+j in used for j in range(6)) for i in range(npairs))
        q=(k,r,*counts,int(B)+2*int(T))
        assert q==tuple(map(D.__getitem__,claimed)),(q,claimed)
        profiles.append(q)
    recipes=[digits(s) for s in data['RECIPES']]
    assert len(recipes)==191 and all(all(0<=i<len(profiles) for i in r) for r in recipes)
    base=digits(data['BASE'][0]);assert len(base)==108 and len(data['BASE'])==1
    rows=[]
    for patch in data['PATCHES']:
        row=base.copy();a=digits(patch);assert len(a)%2==0
        for i,j in zip(a[::2],a[1::2]): assert 0<=i<108;row[i]=j
        assert all(0<=i<len(recipes) for i in row);rows.append(row)
    assert len(rows)==38
    fail=[];checked=0
    for mode,e,a,z,b in product(range(2),range(19),range(6),range(6),range(3)):
        exception=(e==0 and b==2 and ((a==4 and z==0) if mode else a+z in (4,10)))
        if exception:
            assert (a+z)%2==0 and (not mode or a%2==z%2==0)
            fail.append((mode,e,a,z,b));continue
        ts=[profiles[i] for i in recipes[rows[19*mode+e][18*a+3*z+b]]]
        k=max(0,(4*e+3*(a+z)+19-(6*b+3))//18)
        l=sum(t[0]<2 for t in ts);j=sum(max(0,t[0]-2) for t in ts)
        assert l<=k and j<=b and sum(t[0]!=0 for t in ts)<=1
        assert all(t[-1]&(1<<mode) for t in ts)
        E,A,Zc,P=(sum(t[i] for t in ts) for i in range(2,6))
        assert E<=e and A==a and Zc==z
        r=sum(t[1] for t in ts)+3*(k-l)+b-j;ee=e-E
        assert 4*(ee//6)+(0,1,2,3,3,4)[ee%6]<=r
        assert 4*ee+2*(ee%2)<=6*r
        assert (18*k+6*b+3-4*e-3*(a+z)-2)//2<=P+(6*r-4*ee-2*(ee%2))//2
        checked+=1
    assert checked==4097 and len(fail)==7
    print('PASS: 94 profiles, 190 recipes, 4097 residual combinations, 7 explicit parity exceptions')
    print('Exceptions:',fail)

if __name__=='__main__':
    verify(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('packet-certificate-agent2.txt'))
