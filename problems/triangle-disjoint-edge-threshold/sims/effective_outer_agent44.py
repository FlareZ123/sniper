#!/usr/bin/env python3
"""Independent exact robust outer flag margins for finite-k localization.
Reads Agent22's frozen gzip/base64 JSON, but not any Agent22 verifier code.
All host statistics, induced flags and squares are regenerated from masks.
"""
import base64,gzip,hashlib,json
from pathlib import Path
from collections import Counter
from itertools import permutations
from math import perm
from fractions import Fraction as Q
from independent_flag_check_agent44 import orbit_table, relabel, induced_mask, moments
from threshold_offset_agent44 import caps, R0, R1
from effective_finite_k_agent44 import QMIN,QMAX,QL,QH,ETA

def rooted_table(n,t):
    p=[tuple(range(t))+r for r in permutations(range(t,n))]
    table={}
    for mask in range(1<<(n*(n-1)//2)):
        if mask in table:continue
        orb={relabel(mask,n,x) for x in p}
        assert min(orb)==mask and not orb.intersection(table)
        table.update((x,mask) for x in orb)
    assert len(table)==1<<(n*(n-1)//2)
    return table

def host_pairs(mask,key,tab,ix):
    t,m,z=key
    C=Counter()
    for seq in permutations(range(6),t+2*m):
        root=seq[:t]
        if induced_mask(mask,6,root)!=z:continue
        i=ix[tab[induced_mask(mask,6,seq[:t+m])]]
        j=ix[tab[induced_mask(mask,6,root+seq[t+m:])]]
        C[i,j]+=1
    assert all(v==C[j,i] for (i,j),v in C.items())
    return C

def main():
    raw=gzip.decompress(base64.b64decode(Path(__file__).with_name('sharp_data.b64').read_bytes()))
    assert hashlib.sha256(raw).hexdigest()=='990ed1047f6bbfe133b618554d27834c21f3361cfdbb3c642c1fea5067f4712d'
    data=json.loads(raw); certs=data['outer']
    tables={n:orbit_table(n) for n in (0,2,3,4,6)}
    hosts=sorted(set(tables[6].values())); assert len(hosts)==156
    stats={h:moments(h,tables) for h in hosts}
    keys={tuple(term[:3]) for cert in certs for term in cert['square_terms']}
    known={tuple(k):f for k,f,_ in data['groups']};known[1,1,0]=[0,1]
    allpairs={}
    for key in sorted(keys):
        t,m,z=key;assert 1<=t and 1<=m and t+2*m<=6
        tab=rooted_table(t+m,t)
        flags=sorted({x for x in tab.values() if induced_mask(x,t+m,tuple(range(t)))==z})
        assert flags==known[key]
        ix={x:i for i,x in enumerate(flags)}
        allpairs[key]=[host_pairs(h,key,tab,ix) for h in hosts]
    expected=[(QMIN,Q('.43358')),(Q('.43358'),Q('.43359')),(Q('.43359'),QL),(QH,QMAX)]
    assert len(certs)==len(expected)
    for cert,(l,h) in zip(certs,expected):
        assert (Q(cert['lo']),Q(cert['hi']))==(l,h)
        ul=caps(l,R0)[0].h;uh=caps(h,R0)[0].h
        cl=caps(l,R1)[1].h;ch=caps(h,R1)[1].h
        su=(uh-ul)/(h-l);sc=(ch-cl)/(h-l)
        bu=ul-su*l;bc=cl-sc*l
        den=cert['weight_den'];vd=cert['vector_den'];assert den>0 and vd>0
        wa,wb=[Q(z,den) for z in cert['capacity_weights']]
        assert wa>=0 and wb>=0 and wa+wb==1
        squares={}
        for t,m,z,vec,k in cert['square_terms']:
            key=t,m,z;d=len(known[key]);assert k>0 and len(vec)==d
            C=squares.setdefault(key,[[0]*d for _ in range(d)])
            for i in range(d):
                for j in range(d):C[i][j]+=k*vec[i]*vec[j]
        mn=None
        for i,host in enumerate(hosts):
            (q,D,A,B),moms=stats[host]
            res=wa*(A-bu-su*q)+wb*(B-bc-sc*q)
            for j,z,s,k in cert['q_constraints']:
                assert s in (0,1) and k>0
                p,e=moms[j,z]
                res-=Q(k,den)*(e-l*p if s==0 else h*p-e)
            for key,C in squares.items():
                t,m,z=key; hist=allpairs[key][i]
                res-=Q(sum(v*C[j,k] for (j,k),v in hist.items()),den*vd*vd*perm(6,t+2*m))
            # Graphon expectation is at most 2/k on any approximate feasible
            # profile in this interval; margin >2/K contradicts k>=K.
            assert res>2*ETA,(l,h,host,float(res))
            mn=res if mn is None else min(mn,res)
        print('ROBUST OUTER PASS',l,h,'normalized margin',float(mn),flush=True)
    print('ALL 624 ROBUST OUTER INEQUALITIES PASS',flush=True)

if __name__=='__main__':main()
