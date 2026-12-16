#!/usr/bin/env python3
"""Exhaustive max-scale obstruction for B=12; Python standard library only."""
from collections import Counter
from pathlib import Path
import hashlib,json,sys,time
from topology import cases
from tropical import cnf,Solver
from base import DIRECTIONS
sys.path.append(str(Path(__file__).resolve().parent.parent/'shell11'))
from certify import search,replay

def formula(c):
    n=len(c['keys']); C=cnf(c,True); W=[];k=2*n
    for H in c['tiles'][:c['h']]:
        for i,d in H:
            for j,e in H:
                if d%3==e%3:continue
                v=1<<k;k+=1;W.append(v);C += [(1<<(n+i),v),(1<<j,v)]
    C.append((sum(W),0));return sorted(set(C)),k

def key(c,z):
    return hashlib.sha256(json.dumps([c['tiles'],z],separators=(',',':')).encode()).hexdigest()

def rows(c,z):
    P=[i for i,a in enumerate(z) if a==1];idx={v:i for i,v in enumerate(P)}
    A=[];E=[];half={};long={}
    for u,t in enumerate(c['tiles']):
        for coord in (0,1):
            row=[0]*len(P)
            for e,d in t:
                if e in idx:row[idx[e]]=DIRECTIONS[d][coord]
            A.append(row)
        plus=[(e,d) for e,d in t if z[e]==1]
        if u<c['h'] or not plus:continue
        assert len(plus)==2 and (plus[0][1]-plus[1][1])%6==3
        long[u]=plus[0][0];v=DIRECTIONS[plus[0][1]];hh={1:set(),-1:set()}
        for e,d in t:
            w=DIRECTIONS[d];det=v[0]*w[1]-v[1]*w[0]
            if det:
                assert z[e]==-1
                hh[det].add(e)
        half[u]=list(hh.values())
    edges={(u,v) for u,hh in half.items() for v,kk in half.items() if u!=v and any(b<=a for a in hh for b in kk)}
    for u,v in sorted(edges):
        row=[0]*len(P);row[idx[long[u]]]+=1;row[idx[long[v]]]-=1;E.append(row)
    return P,A,E

def sides(til,z):
    return [max(z[e] for e,d in til if d==k) for k in range(6)]

def verify_order(c,z,cert):
    P,A,E=rows(c,z)
    if cert is None:
        outer=[pair for til in c['tiles'] for pair in til if len(c['keys'][pair[0]])==3]
        p=sides(outer,z);h=[sides(t,z) for t in c['tiles'][:c['h']]]
        short=[i for i,x in enumerate(p) if x==-1]
        assert len(short)==2 and (short[1]-short[0])==3
        assert all(t.count(-1)==1 for t in h)
        return p,h
    R=[0]*len(P)
    for tag,mat in (('eq',A),('ineq',E)):
        for i,a in cert[tag]:
            assert isinstance(i,int) and 0<=i<len(mat) and isinstance(a,int)
            assert tag=='eq' or a>=0
            R=[x+a*y for x,y in zip(R,mat[i])]
    assert min(R)>=0 and max(R)>0
    assert [[P[j],a] for j,a in enumerate(R) if a]==cert['result']
    return None

def main():
    certs=json.loads(Path(__file__).with_name('order_certificates.json').read_text());used=set();total=Counter();digest=hashlib.sha256();start=time.monotonic()
    for h,q in ((1,1),(1,2),(1,3),(1,4),(2,1),(2,2)):
        stats=Counter();count=0
        for c in cases(h,q,12,True):
            C,k=formula(c);n=len(c['keys']);mask=(1<<(2*n))-1;zs=[]
            while True:
                r=Solver(C,k).solve()
                if r is None:break
                T,F=r;assert not T&F and all(p&T or q&F for p,q in C)
                z=[1 if T>>(n+i)&1 else 0 if T>>i&1 else -1 for i in range(n)]
                assert all(not(T>>(n+i)&1) or T>>i&1 for i in range(n))
                a=key(c,z);assert a not in used and a in certs;used.add(a);zs.append(z)
                result=verify_order(c,z,certs[a]);stats['models']+=1
                if result is None:stats['order_excluded']+=1
                else:stats['residual']+=1;print('RESIDUAL',a,result,flush=True)
                C.append((mask&~T,mask&T))
            C=sorted(set(C));proof=search(C);assert proof is not None
            stats.update(replay(C,k,proof));count+=1
            packed=json.dumps([c['tiles'],C,k,zs,proof],separators=(',',':')).encode()
            digest.update(len(packed).to_bytes(8,'big'));digest.update(packed)
        stats['maps']=count;total.update(stats);print('VERIFIED',h,q,dict(stats),flush=True)
    assert used==set(certs) and total['maps']==4508 and total['models']==22 and total['order_excluded']==20 and total['residual']==2
    print('TOTAL',dict(total),'sha256',digest.hexdigest(),'sec',round(time.monotonic()-start,3),flush=True)

if __name__=='__main__':main()
