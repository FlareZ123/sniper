#!/usr/bin/env python3
"""Exact rational checker for packed and ordinary streaming logs."""
from fractions import Fraction as Q
from pathlib import Path
from math import perm
from itertools import permutations
import sys, subprocess, tempfile
from check_dense_stream28 import exact_prefix

def read(path):
    lines=Path(path).read_text().splitlines(); packed=lines[0].startswith('# packed')
    cap=(1<<50)-1 if packed else (1<<30)-1
    start=1<<49 if packed else 1<<29
    rows=[list(map(int,l.split())) for l in lines if l.strip() and not l.startswith('#')]
    n,t,N,C=rows[0]; assert N==perm(n,t) and C==(n+1-t)*(n+1)**(t-1)
    ratio={}; count={}; E=Q(1)
    for m in range(t): count[m]=(Q(1),Q(1)) if m==0 else (Q((n+1-m)*(n+1)**(m-1)),)*2
    for expected,(k,e,mn,mx,ln,ld,hn,hd,dot) in enumerate(rows[1:]):
        assert k==expected and 0<mn<=mx<=cap and ld>0 and hd>0 and dot>0
        if packed: assert mn<1<<18
        if k:
            shift=0
            while (n*prevmax >> shift)>cap: shift+=1
            assert e==preve+shift
            if ln or hn:
                assert ln>0 and hn>0 and Q(ln,ld)<=Q(hn,hd)
                ratio[t+k]=(Q(ln,ld)/E,Q(hn,hd)*E)
            else: assert packed
            E*=1+Q(1,mn)
        else:
            assert e==-(start.bit_length()-1) and mx==start and dot==C*start
            assert mn==(1<<17 if packed else start)
        count[t+k]=(dot*Q(2)**e,dot*Q(2)**e*E)
        preve,prevmax=e,mx
    return n,t,ratio,count,E

def compare(a,b):
    n,t,rt,ct,Et=read(a);nn,s,rs,cs,Es=read(b)
    assert n==nn and s==t+1
    lt=(Q(0),0);us=(Q(n+1),0);last=min(max(ct),max(cs))
    for m in range(s+1,last+1):
        if m in rt: lt=max(lt,(rt[m][0],m))
        if m in rs: us=min(us,(rs[m][1],m))
        if lt[0]>us[0]:
            M=max(lt[1],us[1]);short=s+2+max(t,s-t)
            assert M-1<=last
            for k in range(short+1,M):assert ct[k][0]>cs[k][1],(k,ct[k],cs[k])
            print('PASS n,t,s,M',n,t,s,M,'last prefix checked',max(short,M-1))
            print('exact rounded margins',int(lt[0]*10**6),(us[0]*10**6).__ceil__(),'at',lt[1],us[1])
            print('max relative uncertainty in logs',float(Et-1),float(Es-1))
            return True
    print('Not yet separated. Best:',float(lt[0]),float(us[0]),'at',lt[1],us[1]);return False

def diagnostic(exe):
    tested=0
    for n in range(3,8):
        for t in range(2,n):
            with tempfile.NamedTemporaryFile(mode='w+') as f:
                subprocess.run([exe,str(n),str(t),'12','1','1'],stdout=f,check=True)
                nn,tt,ratios,counts,_=read(f.name)
            assert (nn,tt)==(n,t)
            A=exact_prefix(n,t,t+12)
            for k,(lo,hi) in counts.items():assert lo<=A[k]<=hi,(n,t,k,lo,A[k],hi)
            q0={q:1 for q in permutations(range(1,n+1),t)};trans={}
            for q in q0:
                prev=0;z=[]
                for h in range(1,n+1):
                    if h not in q:z.append((q[1:]+(h,),h-prev));prev=h
                trans[q]=z
            for k in range(1,13):
                q1={q:sum(c*q0[r] for r,c in z) for q,z in trans.items()}
                lo,hi=ratios[t+k]
                for q,v in q1.items():assert lo*q0[q]<=v<=hi*q0[q],(n,t,k,q)
                q0=q1;tested+=len(q1)
    print('PASS packed exact per-state ratio enclosures',tested,'and prefix counts')
if __name__=='__main__':
    if sys.argv[1]=='diagnostic':diagnostic(sys.argv[2])
    else:compare(*sys.argv[1:])
