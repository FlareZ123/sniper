#!/usr/bin/env python3
"""Project all repeated-row groups jointly, using exact quotient coordinates."""
import sys
from collections import defaultdict

def projection(rows):
    typ=[int(x,16) for x in rows];groups=defaultdict(list)
    for i,x in enumerate(typ):groups[x].append(i)
    z=[sum((x>>b&1)<<j for j,x in enumerate(typ)) for b in range(4)]
    piv={}
    for x in z:
        while x:
            i=x.bit_length()-1
            if i in piv:x^=piv[i]
            else:piv[i]=x;break
    assert len(piv)==4
    free=[i for i in range(len(rows)) if i not in piv]
    forms=[]
    for g in groups.values():
        for i in g[1:]:forms.append((1<<g[0])^(1<<i))
    assert all(not ((f&v).bit_count()&1) for f in forms for v in z)
    cols=[sum((f>>i&1)<<j for j,f in enumerate(forms)) for i in free]
    p=[0]*(1<<len(free))
    for x in range(1,len(p)):p[x]=p[x&(x-1)]^cols[(x&-x).bit_length()-1]
    assert len(set(p))==1<<len(forms)
    return len(forms),p

def run(shape_file,dump_file):
    rows={int(x.split()[0]):x.split()[-1] for x in open(shape_file)};a=[];seen=set()
    for s in open(dump_file):
        if s.startswith('L '):
            _,l,x=s.split();assert int(l)==len(a)+1;a.append(x);continue
        id=int(s.split()[0]);assert id in rows and id not in seen and len(a)==15
        seen.add(id);n,p=projection(rows[id]);print(id,n)
        for x in a:
            assert len(x)==len(p) and all(t in '0123' for t in x)
            v=sorted({p[j] for j,t in enumerate(x) if int(t)})
            print(len(v),*v)
        a=[]
    assert not a and seen==set(rows)

if __name__=='__main__':run(sys.argv[1],sys.argv[2])
