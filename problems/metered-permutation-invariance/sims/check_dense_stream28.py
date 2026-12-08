#!/usr/bin/env python3
"""Check exact integer relative-interval certificate logs, no floating point."""
from fractions import Fraction as Q
from pathlib import Path
import sys
from math import perm
from collections import defaultdict
from itertools import permutations
import subprocess
import tempfile

def pow2(e): return Q(2)**e

def read(path):
    rows=[list(map(int,l.split())) for l in Path(path).read_text().splitlines() if l.strip() and not l.startswith('#')]
    n,t,N,C=rows[0]; assert N==perm(n,t) and C==(n+1-t)*(n+1)**(t-1)
    ratio={}; count={}; E=Q(1)
    for m in range(t): count[m]=(Q(1),Q(1)) if m==0 else (Q((n+1-m)*(n+1)**(m-1)),)*2
    for expected,(k,e,mn,mx,ln,ld,hn,hd,dot) in enumerate(rows[1:]):
        assert k==expected
        assert 0<mn<=mx<(1<<30) and ld>0 and hd>0 and dot>0
        if k:
            shift=0
            while (n*prevmax >> shift)>=(1<<30): shift+=1
            assert e==preve+shift and ln>0 and hn>0 and Q(ln,ld)<=Q(hn,hd)
            ratio[t+k]=(Q(ln,ld)/E,Q(hn,hd)*E)
            E*=1+Q(1,mn)
        else:
            assert e==-29 and mn==mx==1<<29 and dot==C*(1<<29)
        count[t+k]=(dot*pow2(e),dot*pow2(e)*E)
        preve,prevmax=e,mx
    return n,t,ratio,count,E

def compare(a,b):
    n,t,rt,ct,Et=read(a);nn,s,rs,cs,Es=read(b)
    assert n==nn and s==t+1
    # ratio at index m is A(m)/A(m-1). Bounds from a componentwise
    # inequality at one horizon remain valid for every later ratio.
    lt=(Q(0),0);us=(Q(n+1),0);last=min(max(rt),max(rs))
    for m in range(s+1,last+1):
        lt=max(lt,(rt[m][0],m));us=min(us,(rs[m][1],m))
        if lt[0]>us[0]:
            # Ratios strictly ordered at every m>=M. Use short containment
            # through m<=s+2+max(t,s-t) and exact prefix interval thereafter.
            M=max(lt[1],us[1]);short=s+2+max(t,s-t)
            assert M-1<=min(max(ct),max(cs))
            for k in range(short+1,M):
                assert ct[k][0]>cs[k][1], (k,ct[k],cs[k])
            print('PASS n,t,s,M',n,t,s,M,'last prefix checked',max(short,M-1))
            print('certified ratios (approx display only)',float(lt[0]),float(us[0]),'at',lt[1],us[1])
            print('exact rounded margins',int(lt[0]*10**6),(us[0]*10**6).__ceil__())
            print('max relative uncertainty in logs',float(Et-1),float(Es-1))
            return
    print('Not yet separated. Best:',float(lt[0]),float(us[0]),'at',lt[1],us[1])
def exact_prefix(n,t,H):
    d={():1}; A=[1]
    for _ in range(H):
        nd=defaultdict(int)
        for q,w in d.items():
            prev=0
            for h in range(1,n+1):
                if h not in q:
                    nd[(q+(h,))[-t:]]+=w*(h-prev);prev=h
        d=nd;A.append(sum(d.values()))
    return A

def diagnostic(exe):
    tested=0
    for n in range(3,8):
        for t in range(1,n):
            with tempfile.NamedTemporaryFile(mode='w+') as f:
                subprocess.run([exe,str(n),str(t),'12'],stdout=f,check=True)
                nn,tt,ratios,counts,_=read(f.name)
            assert (nn,tt)==(n,t)
            A=exact_prefix(n,t,t+12)
            for k,(lo,hi) in counts.items(): assert lo<=A[k]<=hi
            q0={q:1 for q in permutations(range(1,n+1),t)}
            trans={}
            for q in q0:
                prev=0;z=[]
                for h in range(1,n+1):
                    if h not in q:z.append((q[1:]+(h,),h-prev));prev=h
                trans[q]=z
            for k in range(1,13):
                q1={q:sum(c*q0[r] for r,c in z) for q,z in trans.items()}
                lo,hi=ratios[t+k]
                for q,v in q1.items():assert lo*q0[q]<=v<=hi*q0[q]
                q0=q1;tested+=len(q1)
    A=exact_prefix(9,6,12)
    assert (A[11],A[12])==(8239598030,57658913094)
    assert 7*A[11]-A[12]==18273116>0
    print('PASS exact per-state ratio enclosures',tested,'and prefix counts, hazard obstruction')
if __name__=='__main__':
    if sys.argv[1]=='diagnostic': diagnostic(sys.argv[2])
    else:compare(*sys.argv[1:])
