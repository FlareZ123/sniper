#!/usr/bin/env python3
"""Exact verifier: only Python standard library, no numerical solver."""
import base64,gzip,hashlib,json
from itertools import combinations,permutations
from pathlib import Path
import sys

def require(v,msg='certificate failure'):
    if not v:raise ValueError(msg)

def valid(F):
    if len(F)<8 or 15 not in F:return False
    U=set(F)
    if any((a|b) not in U for a,b in combinations(F,2)):return False
    T=[]
    for i in range(4):
        H=[a for a in F if not a&(1<<i)]
        if not H:return False
        t=0
        for a in H:t|=a
        T.append(t)
    return len(set(T))==4

PERMS=[tuple(sum(1<<p[i] for i in range(4) if x&(1<<i)) for x in range(16)) for p in permutations(range(4))]
def canonical(F):return min(sum(1<<p[a] for a in F) for p in PERMS)

def system(F):
    k=len(F);base=[];pairs=[];disj=[]
    for i in range(k):base.append(([-int(i==j) for j in range(k)],-1))
    if 0 in F:base.append(([int(x==0) for x in F],1))
    for i in range(4):base.append(([2*int(bool(x&(1<<i)))-1 for x in F],-1))
    for a,b in combinations(F,2):
        if a&b==a or a&b==b:continue
        pairs.append((a,b))
        disj.append((([2*int((x&a)==a or (x&b)==b)-1 for x in F],1),([int(x==a)+int(x==b)-int(x==(a|b)) for x in F],1)))
    return base,pairs,disj

def verify(data):
    needed=set();labeled=0
    for mask in range(1<<15,1<<16):
        F=tuple(x for x in range(16) if mask&(1<<x))
        if valid(F):needed.add(canonical(F));labeled+=1
    seen=set();nodes=leaves=depth_max=maxcoef=0
    for F,tree in data:
        require(F==sorted(set(F)) and all(type(x)==int and 0<=x<16 for x in F) and valid(F),'invalid family')
        c=canonical(F);require(c not in seen,'duplicate orbit');seen.add(c)
        base,pairs,disj=system(F)
        def visit(t,rows,used,depth):
            nonlocal nodes,leaves,depth_max,maxcoef
            nodes+=1;depth_max=max(depth_max,depth)
            if t[0]=='c':
                require(len(t)==2);leaves+=1
                inds=set();z=[0]*len(F);rhs=0
                for i,c in t[1]:
                    require(type(i)==int and type(c)==int and 0<=i<len(rows) and c>0 and i not in inds)
                    inds.add(i);maxcoef=max(maxcoef,c)
                    a,b=rows[i];z=[u+c*v for u,v in zip(z,a)];rhs+=c*b
                require(all(x==0 for x in z) and rhs<0,'invalid Farkas multiplier')
            else:
                require(t[0]=='b' and len(t)==4);i=t[1]
                require(type(i)==int and 0<=i<len(disj) and i not in used)
                visit(t[2],rows+[disj[i][0]],used|{i},depth+1)
                visit(t[3],rows+[disj[i][1]],used|{i},depth+1)
        visit(tree,base,set(),0)
    require(seen==needed,'incomplete family coverage')
    print('PASS',labeled,'labeled families;',len(seen),'orbits;',nodes,'nodes;',leaves,'exact leaves; depth',depth_max,'max coefficient',maxcoef)

if __name__=='__main__':
    p=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('right_regular_band_q4_certificates.json.gz.b64')
    raw=gzip.decompress(base64.b64decode(p.read_text()))
    require(hashlib.sha256(raw).hexdigest()=='1d5755b6583b8cb1a4a1af7d08102c0f7da118751f71080a57702d564a858081','certificate hash mismatch')
    verify(json.loads(raw))
