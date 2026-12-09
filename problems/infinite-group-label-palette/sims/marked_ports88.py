#!/usr/bin/env python3
"""Generate and verify finite marked-stub lower-table certificates.
Run in a scratch directory with the repository sims directory on PYTHONPATH:
  python /path/to/sims/marked_ports88.py /path/to/bounded_width2_d5.json
C++17 with GCC/Clang __uint128_t required; do not disable assertions.
No bound on graph order. The optional JSON is the Agent14 low certificate.
"""
from collections import defaultdict
from itertools import product
from pathlib import Path
import argparse, subprocess
import bounded_width2 as low
from three_hub_spines88 import good, O

ONE = (12,13,15,16,18,21,22,23)
PAIRS = ((12,12),(12,13),(15,15),(15,16),(18,18),(18,22),(18,23),(21,21),(21,22))

def minimize(H,key,f,sub):
    L=H[key]
    if any(sub(g,f) for g in L):return
    L[:]=[g for g in L if not sub(f,g)]+[f]

def export(M,cert,path):
    R,_,N,P=cert
    R0=defaultdict(list)
    for (h,s),L in R.items():
        for f in L:minimize(R0,h,f,lambda a,b:not(a&~b))
    roots=sorted((h,f) for h,L in R0.items() for f in L)
    nn=sorted((h,k,f) for (h,k),L in N.items() for f in L)
    pp=sorted((h,k,f) for (h,k),L in P.items() for f in L)
    C0=defaultdict(list)
    for (h,k,a),(d,f) in product([M.D]+nn+pp,roots):
        for l in range(1,6-k-d):
            minimize(C0,(h,l),M.comp(a,M.junction((d,f),k,l)),low.sub)
    cc=sorted((h,k,f) for (h,k),L in C0.items() for f in L)
    Ts=O+[('E',t,m) for t,m in product((2,8),range(3))]
    def stub(T):
        m=T[-1]
        cs=tuple(c for c in range(3) if c!=m) if T[0]=='O' else (m,(m+2)%3)
        return sum(1<<i for i,(p,r) in enumerate(M.S[1]) if good(T,M.T[p]) and any(r[c]==1 for c in cs))
    stubs=[stub(T) for T in Ts]
    stubs.extend(stub(('O',-2,p,m))&stub(('O',4,p,m)) for p,m in product((0,1),range(3)))
    with open(path,'w') as f:
        def pr(*a):print(*a,file=f)
        pr(M.Dmax,len(M.T))
        for p in M.T:pr(*p)
        for S in M.S:
            pr(len(S))
            for i,p in S:pr(i,*p)
        pr(len(roots))
        for h,b in roots:pr(h,format(b,'x'))
        for H in (nn,pp,cc):
            pr(len(H))
            for h,k,a in H:pr(h,k,*[format(b,'x') for b in a])
        pr(len(stubs))
        for i,b in enumerate(stubs):pr(i,format(b,'x'))
    print('unmarked R/N/P/C',len(roots),len(nn),len(pp),len(cc),flush=True)
    return stubs

def root_rows(path):
    with open(path) as f:
        return [(int(h),int(b,16)) for h,b in (f.readline().split() for _ in range(int(f.readline())))]

def check_acceptance(M,cert,stubs,one,two):
    count=0
    def terminal(R,j):
        nonlocal count
        for h,f in R:
            if h+1<=5:
                count+=1
                assert M.finish((h,f),1)&stubs[j],(h,hex(f),j)
    # Normalize first marker to zero. For mixed parity use odd first.
    for t in (12,15):
        for j in range(t,t+3):terminal(one[t],j)
    for t in (18,21):
        for j in (t,13,14,16,17,19,20,22,23):terminal(one[t],j)
    # Repeated physical hub or even absent-pair markers; same odd type
    # triple is handled by the separator certificate below.
    for t in (12,15,18,21):
        for j in range(12,24):
            if t==j and t>=18:continue
            if t<18 and j<18 and (t-12)//3!=(j-12)//3:continue
            if j!=t and j%3==t%3:continue
            terminal(two[t,t],j)
    for t,u in ((12,13),(15,16)):
        for j in (20,23):terminal(two[t,u],j)
    for t,u in ((18,22),(18,23),(21,22)):
        for j in range(12,24):
            if j%3 not in (t%3,u%3):terminal(two[t,u],j)
    print('PASS permitted terminal obligations',count,flush=True)
    R0=[(h,f) for (h,s),L in cert[0].items() for f in L]
    n=0
    for t in (18,21):
        for a,b,c,z in product(one[t],one[t],one[t],R0):
            if sum(x[0] for x in (a,b,c,z))>5:continue
            assert M.accept(M.combine(M.combine(M.combine(a,b),c),z)),(t,a,b,c,z)
            n+=1
    print('PASS same-odd-hub separator obligations',n,flush=True)

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('low_cert',nargs='?',default='bounded_width2_d5.json')
    args=ap.parse_args()
    M=low.Model(5);p=Path(args.low_cert)
    if not p.exists():low.save(low.Search(M).run(),str(p))
    cert=low.load(str(p));low.verify(M,cert)
    stubs=export(M,cert,'marked88_model.txt')
    src=Path(__file__).resolve().parent
    for name in ('marked88','marked88_two'):
        subprocess.run(['g++','-std=c++17','-O3',str(src/(name+'.cpp')),'-o',name],check=True)
    one={};two={}
    for t in ONE:
        path=f'marked88_t{t}.cert'
        subprocess.run(['./marked88','marked88_model.txt',str(t),path],check=True)
        one[t]=root_rows(path)
    for t,u in PAIRS:
        path=f'marked88_{t}_{u}.cert'
        subprocess.run(['./marked88_two','marked88_model.txt',str(t),str(u),f'marked88_t{t}.cert',f'marked88_t{u}.cert',path,'full'],check=True)
        two[t,u]=root_rows(path)
    check_acceptance(M,cert,stubs,one,two)

if __name__=='__main__':main()
