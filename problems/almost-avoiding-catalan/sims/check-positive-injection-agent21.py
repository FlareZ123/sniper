#!/usr/bin/env python3
"""Nine positive local rewrites replacing the signed alternating-path map.
Run from the same directory as check-structural-injection-agent21.py.
Only constant-size grammar tags are matched; payload trees are never ranked.
"""
from collections import defaultdict
from itertools import product
import argparse, importlib.util, pathlib
spec=importlib.util.spec_from_file_location('signed',pathlib.Path(__file__).with_name('check-structural-injection-agent21.py'))
signed=importlib.util.module_from_spec(spec);spec.loader.exec_module(signed)

# All exponents are relative to the common factor Y^3 C B.
RULES={
    'C': ([(0,1,0)], [(0,0,0),(1,1,0)]),
    'B': ([(0,0,1)], [(0,0,0),(1,0,1),(1,0,1)]),
    'BP': ([(0,0,1)], [(0,1,0),(1,1,1)]),
    '2B': ([(0,0,1),(0,0,1)], [(0,1,0),(0,1,1)])}
# side (0=R, 1=S), rule, direction (+1 forward, -1 inverse), factor.
STEPS=[(0,'C',1,(2,1,1)),(0,'BP',-1,(1,0,1)),
       (1,'BP',1,(2,0,1)),(1,'C',1,(1,0,0)),
       (1,'B',-1,(2,1,0)),(0,'2B',-1,(1,1,0)),
       (0,'B',1,(1,1,0)),(1,'BP',1,(0,0,0)),
       (0,'C',-1,(0,0,0))]

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))

def build():
    mons=[list(map(lambda m:sub(m,(3,1,1)),G)) for G in signed.GRAMMARS]
    unmatched=[set(range(len(G))) for G in mons]
    pairs=[{},{}];fw=[{},{}];rv=[{},{}]
    def pair():
        groups=[defaultdict(list),defaultdict(list)]
        for side in range(2):
            for i in sorted(unmatched[side]):groups[side][mons[side][i]].append(i)
        for m in sorted(groups[0].keys() & groups[1].keys()):
            for a,b in zip(groups[0][m],groups[1][m]):
                pairs[0][a]=b;pairs[1][b]=a
                unmatched[0].remove(a);unmatched[1].remove(b)
    pair()
    sizes=[]
    for side,name,direction,factor in STEPS:
        l,r=RULES[name]
        if direction<0:l,r=r,l
        ins=[];outs=[]
        for m in l:
            i=min(i for i in unmatched[side] if mons[side][i]==add(factor,m))
            unmatched[side].remove(i);ins.append(i)
        for m in r:
            i=len(mons[side]);mons[side].append(add(factor,m));unmatched[side].add(i);outs.append(i)
        move=(name,direction,factor,tuple(ins),tuple(outs))
        for i in ins:fw[side][i]=move
        for i in outs:rv[side][i]=move
        pair();sizes.append(sum(map(len,unmatched)))
    assert sizes==[13,10,9,8,6,6,4,3,0],sizes
    return mons,pairs,fw,rv
MONS,PAIRS,FORWARD,REVERSE=build()

def primitive(name,forward,t,ys,cs,bs):
    if name=='C':
        if forward:
            w,=cs
            return (0,(),(),()) if not w else (1,w[:1],(w[1:],),())
        return 0,(),((() if t==0 else ys+cs[0]),),()
    if name=='B':
        if forward:
            w,=bs
            return (0,(),(),()) if not w else (w[0][0],(w[0][1],),(),(w[1:],))
        return 0,(),(),((() if t==0 else ((t,ys[0]),)+bs[0]),)
    if name=='BP':
        if forward:
            w,=bs
            i=next((i for i,(c,p) in enumerate(w) if c==2),len(w))
            pre=tuple(p for c,p in w[:i])
            return (0,(),(pre,),()) if i==len(w) else (1,(w[i][1],),(pre,),(w[i+1:],))
        pre=tuple((1,p) for p in cs[0])
        return 0,(),(),((pre if t==0 else pre+((2,ys[0]),)+bs[0]),)
    assert name=='2B'
    if forward:
        if t==1:return 1,(),((),),bs
        w,=bs
        i=next((i for i,(c,p) in enumerate(w) if c==2),len(w))
        pre=tuple(p for c,p in w[:i])
        return (0,(),(pre,),()) if i==len(w) else (1,(),((w[i][1],)+pre,),(w[i+1:],))
    if t==0:return 0,(),(),(tuple((1,p) for p in cs[0]),)
    if not cs[0]:return 1,(),(),bs
    return 0,(),(),(tuple((1,p) for p in cs[0][1:])+((2,cs[0][0]),)+bs[0],)

def transform(obj,move,reverse=False):
    t,ys,cs,bs=obj
    name,direction,(d,a,b),ins,outs=move
    if reverse:ins,outs=outs,ins;direction=-direction
    u,Y,C,B=primitive(name,direction>0,ins.index(t),ys[d:],cs[a:],bs[b:])
    return outs[u],ys[:d]+Y,cs[:a]+C,bs[:b]+B

def local_map(obj,side=0):
    t,ys,cs,bs=obj
    common=(ys[:3],cs[:1],bs[:1]);obj=(t,ys[3:],cs[1:],bs[1:]);steps=0
    while obj[0] in FORWARD[side]:obj=transform(obj,FORWARD[side][obj[0]]);steps+=1
    t,ys,cs,bs=obj
    obj=(PAIRS[side][t],ys,cs,bs);side=1-side
    while obj[0] in REVERSE[side]:obj=transform(obj,REVERSE[side][obj[0]],True);steps+=1
    t,ys,cs,bs=obj
    return (t,common[0]+ys,common[1]+cs,common[2]+bs),steps

def main(max_tokens):
    tested=0;longest=0
    for n in range(max_tokens+1):
        expected={signed.skeleton(o) for o in signed.objects(1,n)}
        count=0
        for obj in signed.objects(0,n):
            out,k=local_map(obj,0);back,j=local_map(out,1)
            assert back==obj and j==k and sorted(signed.payloads(out))==list(range(n))
            expected.remove(signed.skeleton(out));count+=1
            longest=max(longest,k)
        assert not expected
        print(n,count);tested+=count
    print('positive round trips',tested,'longest local rewrite path',longest)

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--max-tokens',type=int,default=13)
    main(parser.parse_args().max_tokens)
