#!/usr/bin/env python3
"""Uniform 16-class defect count, independent finite abacus checks, and optional full census.
No external dependencies.  Run from the directory containing uniform_trace50.py.
The manuscript proves the uniform inflation and asymptotics; finite tests are diagnostics.
"""
from collections import Counter, defaultdict
from functools import lru_cache
from math import comb
import argparse
from uniform_trace50 import count

TEMPLATES = ('0140323214','0140322134','0124033214','0124032134',
             '0432102134','0140321234','0124034321','0123403214')
SHIFTED = {1,2}

def inflate(s,p):
    return tuple(r for c in s for r in (range(p-1,3,-1) if c=='4' else (int(c),)))

def bits(x):
    while x:
        t=x&-x
        yield t.bit_length()-1
        x-=t

def make_search(p,n):
    M=p*((n+3*p)//p+1)
    mask=(1<<(2*M+1))-1
    residues=[sum(1<<j for j in range(i,2*M+1,p)) for i in range(p)]
    @lru_cache(maxsize=300000)
    def moves(B):
        prev=(B<<1)|1
        adds=prev&~B&mask
        rem=B&~prev&mask
        out=[]
        for c in bits(adds):
            r=c%p; below=residues[r]&((1<<c)-1)
            dg=(adds&below).bit_count()-(rem&below).bit_count()
            out.append((r,B^((1<<c)|(1<<(c-1))),dg))
        return out
    def expand(st):
        byres=defaultdict(Counter)
        for b,d,m in st:
            for r,b2,dg in moves(b):
                byres[r][b2,d+dg]+=m
        for r,v in byres.items():
            yield r,tuple(sorted((b,d,m) for (b,d),m in v.items()))
    def from_word(w):
        st=(((1<<M)-1,0,1),)
        for r in w:
            st=dict(expand(st)).get(r,())
            if not st:break
        return st
    def decode(st):
        return sorted((tuple(c-M for c in bits(b) if c>=M),
                       tuple(c-M for c in bits(((1<<M)-1)&~b)),d,m) for b,d,m in st)
    return expand,from_word,decode

def criterion(st):
    byshape=defaultdict(Counter)
    for b,d,m in st:byshape[b][d]+=m
    c=sum(m for _,_,m in st)
    u=0
    for f in byshape.values():
        for a,x in f.items():
            for b,y in f.items():
                if a+b>0 and (a+b)%2==0:
                    if a<b:u+=x*y
                    elif a==b:u+=x*(x+1)//2
    return max(0,c-1-u)

def trace(w,p):
    return tuple(tuple(r for r in w if r in {i,(i+1)%p}) for i in range(p))

def check_prefixes(p):
    ex,fw,dec=make_search(p,3*p+5)
    traces=set()
    for i,tmpl in enumerate(TEMPLATES):
        st=fw(())
        for token in tmpl:
            if token=='4' and p>=6:
                for P,H,d,m in dec(st):
                    assert not [x for x in P if x%p in {4,p-1}]
                    assert [x for x in H if x%p in {4,p-1}]==[-1]
                    assert not [x for x in P+H if 5<=x%p<p-1]
            for r in inflate(token,p):st=dict(ex(st))[r]
        offsets=(-1,1) if i in SHIFTED else (0,)
        expected=sorted((P,tuple(x-p for x in P),d+q,1)
                        for P,d in [((0,3),0),((1,3),1),((0,4),1),((1,4),2)] for q in offsets)
        assert dec(st)==expected,(p,i,dec(st),expected)
        w=inflate(tmpl+'04323',p)
        assert len(w)==3*p
        fin=fw(w)
        assert criterion(fin)==1,(p,i,dec(fin))
        assert sum(m for _,_,m in fin)==(8 if i in SHIFTED else 4)
        assert sorted(Counter(w).items())==[(r,2 if r==1 else 4 if r==3 else 3) for r in range(p)]
        for ww in [w,tuple(-r%p for r in w)]:
            t=trace(ww,p);assert t not in traces;traces.add(t)
    assert len(traces)==16

def C(n,k):return comb(n,k) if 0<=k<=n else 0
def U(h,j):
    return sum((h+j-r+1)*(C(h+j-r,j)-C(h+j-r,j-r)) for r in range(1,h+1))
def Q(h,k):
    return C(2*h-k-1,h-k)-C(2*h-k-1,h-k-1)
def V(h,k):
    return sum((h-k+t)*(C(h-1-k+t,t)-C(h-1-k+t,t-k)) for t in range(h-1))

def class_IV(h):
    # Suffix sums of the explicit nested ballot formula in the manuscript.
    qs=[0]+[Q(h,k) for k in range(1,h+1)]
    vs=[0]+[V(h,k) for k in range(1,h)]+[0]
    qtail=vtail=z=ztail=ans=0
    for j in range(h,-1,-1):
        qtail+=qs[j];vtail+=vs[j]
        if j==h:continue
        z+=qtail;ztail+=z+vtail
        ans+=U(h,j)*ztail
    return ans

def bound(p):
    out=[count(inflate(w+'04323',p),p) for w in TEMPLATES]
    sizes=[v for v,_ in out]
    assert sizes[3]==class_IV(p-3)
    return 2*sum(sizes),sizes,sum(s for _,s in out)

def full_census(p):
    # State multiplicities count residue words, not tableau paths.
    # The complete path sum at every level checks against the involution recurrence.
    ex,fw,dec=make_search(p,3*p+5)
    level={fw(()):1};I=1;prev=0;total_states=0
    for n in range(3*p+1):
        total_states+=len(level)
        assert sum(v*sum(m for _,_,m in s) for s,v in level.items())==I
        defect=sum(v*criterion(s) for s,v in level.items())
        if n<3*p:
            assert defect==0,(p,n,defect)
            nxt=defaultdict(int)
            for s,v in level.items():
                for _,t in ex(s):nxt[t]+=v
            level=nxt
        else:
            assert defect==bound(p)[0],(p,n,defect)
            print('full census',p,'states',total_states,'final words',sum(level.values()),'criterion defect',defect)
        prev,I=I,I+n*prev

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--max-p',type=int,default=60)
    ap.add_argument('--census',action='store_true');args=ap.parse_args()
    total_states=0
    for p in range(5,args.max_p+1):
        check_prefixes(p)
        L,ss,states=bound(p);total_states+=states
        if p in [5,7,11,13,17,19]:print(p,L,ss)
    print('PASS',args.max_p-4,'parameters;',total_states,'dependence ideals')
    if args.census:
        for p in (5,7,11):full_census(p)
if __name__=='__main__':main()
