#!/usr/bin/env python3
"""Verify the explicit modular-band lower bound using physical grid columns.
Run alongside sharp-odd-frontier-agent15.py from the same directory.
"""
import importlib.util
from pathlib import Path
spec=importlib.util.spec_from_file_location('frontier',Path(__file__).with_name('sharp-odd-frontier-agent15.py'))
frontier=importlib.util.module_from_spec(spec)
spec.loader.exec_module(frontier)
wave=frontier.wave

def correction(a,b):
    q,r=divmod(b,a);delta=a%2
    return max(0,(min(r+1-delta,a-r-delta)-q)//2)

def packing(a,b,cache=None):
    m=a//2;q,r=divmod(b,a)
    assert 0<r<a
    if cache is None:cache={}
    E=[];O=[]
    for t in range(q+1):
        x=m-1 if a%2 else m-1+((m+t)%2)
        if x not in cache:cache[x]=wave(a,x)
        Es,Os=cache[x]
        if t:
            assert abs(a-2-last-x)==1
            O.append(0)
        if t==q:
            E.extend(Es[:r+1]);O.extend(Os[:r])
            end=E.pop();E.append(0)
        else:
            E.extend(Es);O.extend(Os)
        last=x
    assert len(E)==b+1 and len(O)==b and E[-1]==0
    assert E[0].bit_count()==m
    target=abs(m-r) if a%2 else max(m-1-r,r-m,0)
    if a%2==0: target+=(m-q-target)%2
    assert end.bit_count()==target,(a,b,q,r,x,end.bit_count(),target)
    return E,O,target

def verify(a,b,E,O,target):
    U=(1<<a)-1
    H=a-E[0].bit_count()
    for s,o in enumerate(O):
        e,e2=E[s:s+2]; prev=O[s-1] if s else 0
        assert not o&(o<<1)
        v=o|o<<1
        assert not v&(e|e2) and not e&e2
        assert not e&(e<<1) and not prev&o
        assert not (prev|o)&(e|e>>1)
        assert (e|e2|v)&~U==0
        H+=a-(e|e2|v).bit_count()
    count=sum(x.bit_count()for x in E)+sum(x.bit_count()for x in O)
    assert H==a-a//2+b//a+target
    assert 2*count==a*(b+1)-H
    assert count==(a*b+1)//2+correction(a,b)
    last=before=0
    for s,o in enumerate(O):
        cols=(sum(1<<(2*j)for j in range(a)if E[s]>>j&1),sum(1<<(2*j+1)for j in range(a-1)if o>>j&1))
        for col in cols:
            assert not col&(col<<2)
            assert not col&(last|last<<1|last>>1|last<<2|last>>2)
            assert not col&before
            before,last=last,col
    return count

if __name__=='__main__':
    cases=centers=0
    for a in range(3,41):
        cache={}
        for b in range(1,a*(a//2+1)):
            if correction(a,b)==0:continue
            E,O,target=packing(a,b,cache)
            centers+=verify(a,b,E,O,target);cases+=1
    print('PASS:',cases,'modular-band witnesses;',centers,'centers')
