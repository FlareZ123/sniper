#!/usr/bin/env python3
"""Replay equality-order certificates with exact integer arithmetic only."""
import argparse, hashlib, itertools, json, re
from pathlib import Path
SOURCE_SHA = 'b09ca09fd06ab47733f90bfaf7d8f81cd7733d5fab60d04554a6c152abf2cd14'
ABC = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
U = 32767
MS = range(1,16)
V = [(0,a) for a in MS] + [(1,a) for a in MS] + [(2,a,b) for a,b in itertools.combinations(MS,2)]
def req(x,msg):
    if not x: raise ValueError(msg)
def mask(f): return sum(1<<(a-1) for a in MS if f(a))
def bit(s,a): return (s>>(a-1))&1
S = [mask(lambda a: a & (1<<i)) for i in range(4)]
KNOWN = S+[U-(S[i]|S[j]) for i,j in itertools.combinations(range(4),2)]+[S[i]|(S[j]&S[k]) for i in range(4) for j,k in itertools.combinations([a for a in range(4) if a!=i],2)]+[mask(lambda a:a.bit_count()>=3)]
def n(v): return int(v[0]==0)
def m(v): return int(v[0]==1)
def nc(s,v): return bit(s,v[1]) if v[0]==0 else 0
def mc(s,v): return bit(s,v[1]) if v[0]==1 else 0
def cc(s,v): return bit(s,v[1])^bit(s,v[2]) if v[0]==2 else 0
def row(t,s,v):
    if t==0: return 2*(cc(s,v)-nc(s,v))
    if t==1: return 2*(cc(s,v)-mc(s,v))
    req(t==2,'row kind')
    return n(v)-2*nc(s,v)
def tight(i,v): return cc(S[i],v)-mc(S[i],v)
def me(v): return 5*m(v)-2*n(v)
def parse_source(src):
    cuts=json.loads(re.search(r'def cutDict : Array Nat := #(\[[^\n]+\])',src)[1])
    tree=json.loads(re.search(r'def preorder : List Int := (\[[^\n]+\])',src)[1])
    packed=re.findall(r'"([A-Za-z0-9+/]+)"',src.split('def packedRows : List String := [')[1].split('\n]')[0])
    return cuts,tree,packed
def check(cuts,tree,packed,new):
    req(len(packed)==49,'packed count')
    entries={a[0]:a for a in new}
    req(len(new)==len(entries)==13,'entry uniqueness')
    pos=0; seen=set(); strict=0; oldcount=0; newcount=0; certcount=0
    empty=[]; divisible=[]
    def visit(path):
        nonlocal pos,strict,oldcount,newcount,certcount
        req(pos<len(tree),'truncated tree')
        q=tree[pos]; pos+=1
        if q>=0:
            req(0<q<U,'invalid split')
            visit(path+[q]); visit(path+[U-q]); return
        i=-q-1
        req(0<=i<len(packed) and i not in seen,'invalid or duplicate leaf')
        seen.add(i); z=packed[i]
        req(len(z)>=12 and len(z)%4==0,'bad packed length')
        a=[64*ABC.index(x)+ABC.index(y) for x,y in zip(z[::2],z[1::2])]
        d,B,*rest=a; z=rest[:4]
        req(d>0 and 5*B>=4*d,'bad original bound')
        terms=[]
        for t,w in zip(rest[4::2],rest[5::2]):
            req(0<=t//3<len(cuts),'invalid cut index')
            terms.append((t%3,cuts[t//3],w))
        def adm(s): return 0<s<U and any(s&k==s for k in KNOWN+path)
        req(all(0<=t<3 and w>0 and adm(s) for t,s,w in terms),'invalid old term')
        slack=[2*d*m(v)-B*n(v)-sum(w*row(t,s,v) for t,s,w in terms)+2*sum(w*tight(j,v) for j,w in enumerate(z)) for v in V]
        req(min(slack)>=0,f'old coefficient leaf {i}')
        oldcount+=len(V)
        if 5*B>4*d:
            strict+=1; req(i not in entries,'unexpected strict entry'); return
        req(i in entries,'missing equality entry')
        _,typ,*duals=entries[i]
        req((typ=='empty' and len(duals)==1) or (typ=='divisible' and len(duals)==2),'bad target count')
        (empty if typ=='empty' else divisible).append(i)
        def eq(j,v):
            if j<4: return tight(j,v)
            if j==4+len(terms): return me(v)
            t,s,_=terms[j-4]; return row(t,s,v)
        for j,(den,A,E) in enumerate(duals):
            req(type(den)==int and den>0,'nonpositive denominator')
            req(all(type(w)==int and 0<=t<3 and w>0 and adm(s) for t,s,w in A),'bad new row')
            req(all(type(w)==int and 0<=l<=4+len(terms) and w!=0 for l,w in E),'bad equality index')
            for v,sig in zip(V,slack):
                if sig: continue
                target=-n(v) if typ=='empty' else (1 if j==0 else -1)*(15*int(v==(0,1))-2*n(v))
                rhs=sum(w*row(t,s,v) for t,s,w in A)+sum(w*eq(l,v) for l,w in E)
                req(den*target>=rhs,f'new coefficient leaf {i}, dual {j}, variable {v}')
                newcount+=1
            certcount+=1
    visit([])
    req(pos==len(tree) and seen==set(range(49)),'incomplete decision tree')
    req(strict==36 and len(empty)==9 and len(divisible)==4,'equality leaf counts')
    return dict(leaves=len(seen),strict=strict,empty=sorted(empty),divisible=sorted(divisible),old_checks=oldcount,new_checks=newcount,new_certificates=certcount)
def main():
    here=Path(__file__).resolve().parent
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--source',type=Path,default=here.parent/'formal'/'CheegerFourSharpDirector.lean')
    p.add_argument('--duals',type=Path,default=here/'cheeger-equality-duals-agent57.json')
    a=p.parse_args(); raw=a.source.read_bytes()
    req(hashlib.sha256(raw).hexdigest()==SOURCE_SHA,'not the pinned original source')
    print('PASS',json.dumps(check(*parse_source(raw.decode()),json.loads(a.duals.read_text())),sort_keys=True))
if __name__=='__main__': main()
