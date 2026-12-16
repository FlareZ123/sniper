#!/usr/bin/env python3
"""Independent exact coverage and line-cap-five proof replay.
Uses frozensets, not the C++ closure or search. No negative solver results
are accepted. The pair certificate's low nibble records path length; goal
is independently recovered from literal corrected target rows (so high
nibble truncation at row 4 cannot affect acceptance).
"""
from itertools import combinations,permutations
from pathlib import Path
import gzip,lzma,sys,hashlib,time
from check_deficit_two38 import Checker,require,bits

def normalize(lines,bases,cap):
    out=[]
    for l in lines:
        z=set(l)
        while True:
            hit=next((i for i,x in enumerate(out) if len(z&x)>=2),None)
            if hit is None:break
            z.update(out.pop(hit))
        if len(z)>cap or any(b<=z for b in bases):return None
        out.append(frozenset(z))
    return tuple(out)
def forbidden(t,lines):return any(t<=l for l in lines)
def known(t,L,bases):return len(t&L)==2 or t in bases

def template(A,B,init,lines):
    if A&B:return None
    D=[r for r in init[1:] if r&B]
    if len(D)==3 and any(all(forbidden((r-B)|{a},lines) for r in D) for a in A):return 'C'
    if any(all(forbidden((B-{b})|{a},lines) for a,b in zip(p,sorted(B))) for p in permutations(A)):return 'TP'
    if len(D)==2:
        for a,b in combinations(A,2):
            if forbidden(frozenset({a,b})|frozenset().union(*(r-B for r in D)),lines):return 'H'
    return None

class CapChecker(Checker):
    def __init__(self,data,cap=5):
        super().__init__(data);self.cap=cap;self.hard={'C':0,'TP':0,'H':0};self.goals={1:0,2:0};self.vacuous=0
    def node(self,init,L,T,lines,bases,classification,depth=0):
        self.nodes+=1;self.maxdepth=max(self.maxdepth,depth);head=self.get();children=0
        if classification and head==255:
            h=template(init[0],T[0],init,lines);require(h is not None,'hard leaf lacks a valid covering template');self.hard[h]+=1;self.leaves+=1;return
        n=head&15;require(n<=3*(1 if classification else 2),'overlong path');self.maxpath=max(self.maxpath,n)
        rows=list(init);tested=[];seen=set()
        for _ in range(n):
            ij=self.get();i,j=ij>>4,ij&15;a,b=self.get(),self.get()
            require(0<=i<j<len(init) and a in rows[i] and b in rows[j],'invalid swap')
            rows[i]=frozenset((rows[i]-{a})|{b});rows[j]=frozenset((rows[j]-{b})|{a})
            require(len(rows[i])==len(rows[j])==3 and not rows[i]&rows[j],'invalid rows')
            for t in (rows[i],rows[j]):
                require(not forbidden(t,lines),'forced nonbasis on path')
                if t not in seen:seen.add(t);tested.append(t)
        fixed=sum(bool(t) and t==r for t,r in zip(T,rows))
        require(fixed>0 and n<=3*fixed,'no cheap nonempty correction')
        self.goals[fixed]+=1
        bset=set(bases)
        for t in tested:
            if known(t,L,bset):continue
            child=normalize((*lines,t),bset,self.cap)
            if child is not None:
                # With a distinguished five-point line, closure automatically
                # rejects every union with two of its points and an outsider.
                children+=1;self.branches+=1
                self.node(init,L,T,child,frozenset(bset),classification,depth+1)
            bset.add(t)
        if children==0:self.leaves+=1
    def root(self,k,L,T,F,classification):
        init=tuple(frozenset(range(3*i,3*i+3)) for i in range(k));bases=frozenset((*init,*(t for t in T if t)))
        lines=normalize((*F,*([L] if L else [])),bases,self.cap)
        if lines is None:self.vacuous+=1;return
        self.node(init,L,T,lines,bases,classification)

def signature(k,L,T,F):
    # Membership vectors characterize independent permutations of slots
    # within each source row, preserving target and forced line sets.
    return tuple(tuple(sorted(tuple(i in x for x in (*T,L,*F)) for i in range(3*r,3*r+3))) for r in range(k))
def pair_expected(kind):
    if kind=='C':n=4;A=bits(584);L=frozenset();F=tuple(map(bits,(49,385,3073)));js=(1,4)
    else:n=3;A=bits(88);L=bits(421);F=();js=(1,2,3)
    out=set();labeled=0
    for j in js:
        base=max(n,j+1)
        # Enumerate labeled three-element target sets in a source universe
        # with up to two added rows. Omit unneeded added rows.
        for k in range(base,base+3):
            for t in combinations(range(3*k),3):
                B=frozenset(t)
                if 0 not in B or A&B or len(B&L)>2:continue
                if any(not B&frozenset(range(3*r,3*r+3)) for r in range(base,k)):continue
                T=tuple(A if i==0 else B if i==j else frozenset() for i in range(k))
                out.add((k,j,signature(k,L,T,F)));labeled+=1
    return out,labeled

def decode(line):
    k,l,*z=map(int,line.split());require(k>=3 and len(z)>=k,'bad root shape');L=bits(l);T=tuple(map(bits,z[:k]));F=tuple(map(bits,z[k:]));require(all(len(t) in (0,3) for t in T),'bad target size');require(all(0<=i<3*k for x in (*T,L,*F) for i in x),'out-of-range token');require(sum(map(len,T))==len(frozenset().union(*T)),'overlapping targets');return k,L,T,F

def run(kind,patterns,cert):
    raw=Path(cert).read_bytes();data=gzip.decompress(raw) if raw[:2]==b'\x1f\x8b' else lzma.decompress(raw) if raw[:6]==b'\xfd7zXZ\x00' else raw
    C=CapChecker(data);seen=set();classification=kind=='row';expected=None
    if classification:expected={11,25,73,56,88,584};labeled=6
    else:expected,labeled=pair_expected(kind)
    for idx,line in enumerate(Path(patterns).read_text().splitlines()):
        k,L,T,F=decode(line)
        if classification:
            if k!=4:continue
            require(not L and not F and all(not t for t in T[1:]),'wrong row root');key=sum(1<<i for i in T[0])
        else:
            j=next((j for j in range(1,k) if T[j]),None);require(j is not None and 0 in T[j] and sum(bool(t) for t in T)==2,'bad pair target')
            if kind=='C':require(T[0]==bits(584) and not L and F==tuple(map(bits,(49,385,3073))),'bad C premise')
            else:require(T[0]==bits(88) and L==bits(421) and not F,'bad H premise')
            key=(k,j,signature(k,L,T,F))
        require(key in expected and key not in seen,f'unexpected or duplicate {kind} root {idx}');seen.add(key)
        try:C.root(k,L,T,F,classification)
        except Exception as e:raise ValueError(f'{kind} root {idx} byte {C.pos}') from e
    require(seen==expected,'missing roots');require(C.pos==len(data),'trailing certificate bytes');require(C.nodes==len(seen)-C.vacuous+C.branches,'tree accounting')
    print('PASS',kind,'labeled',labeled,'roots',len(seen),'vacuous',C.vacuous,'nodes',C.nodes,'branches',C.branches,'leaves',C.leaves,'hard',C.hard,'goals',C.goals,'maxdepth',C.maxdepth,'maxpath',C.maxpath,'bytes',len(data),'sha256',hashlib.sha256(data).hexdigest(),flush=True)
if __name__=='__main__':
    require(len(sys.argv)==4,'usage: check_cap5_diameter38.py row|C|H patterns cert');run(*sys.argv[1:])
