"""Exact replay of the cluster-pressure rank-six (factor-32) theorem.
Python 3 standard library; companion cluster_cap24.cpp (C++17, GNU/Clang int128).
Run: python3 cluster_cap24.py [--full]
The proof's independent mathematical review and A57 geometric-inequality
review are still pending. No claim that bounded-rank greedy is optimal.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import ceil
from pathlib import Path
import subprocess, tempfile, sys


def slack(p,M):
    q=1-p
    m=max(3,M)
    opts=[q**3/(1+q*q*p**max(1,M)),
          q**3*(1-p**(m-1))/(1+q*q*p**m)]
    if M==0:opts.append(q*q/(1+q))
    return min(opts)


def bounds(M,H):
    ps=sorted({Q(a,b) for b in range(2,17) for a in range(1,b)
               if Q(1,2)<=Q(a,b)<=Q(9,10)})
    return str(len(ps))+'\n'+''.join(f'{p.numerator} {p.denominator} '
                  f'{ceil(slack(p,M)*p.denominator**H)}\n' for p in ps)


def avoidance(pattern,p,N):
    q=1-p;L=len(pattern);top=max(max(s) for s in pattern)
    probs=[q*p**i for i in range(top+1)]+[p**(top+1)]
    dp={0:Q(1)};Z=[Q(1)]
    for _ in range(N):
        nd={}
        for mask,v in dp.items():
            for x,mu in enumerate(probs):
                b=int(x in pattern[0])<<1
                for i in range(1,L):
                    if (mask>>i)&1 and x in pattern[i]:b|=1<<(i+1)
                if b>>L&1:continue
                nd[b]=nd.get(b,Q(0))+v*mu
        dp=nd;Z.append(sum(dp.values(),Q(0)))
    return Z


def cluster_checks():
    count=0
    pats=[({0},{0})]
    pats += [({0},{m},{0}) for m in range(1,16)]
    pats += [(set(range(b)),{a},{b},set(range(a)))
             for a in range(1,9) for b in range(1,9) if a!=b]
    for p in [Q(1,2),Q(2,3),Q(7,10),Q(4,5),Q(5,6)]:
        mu=lambda S:sum(((1-p)*p**x for x in S),Q(0))
        for P in pats:
            L=len(P);w=Q(1)
            for S in P:w*=mu(S)
            rho=mu(P[0]&P[-1])/(mu(P[0])*mu(P[-1]))
            for d in range(1,L-1):
                assert any(not(P[i]&P[i-d]) for i in range(d,L))
            Z=avoidance(P,p,12)
            z=lambda i:Z[i] if i>=0 else Q(0)
            for n in range(13):
                assert z(n)-z(n-1)+w*rho*z(n-L+1)+w*(1-rho)*z(n-L)==(n==0)+w*rho*(n==L-1)
                count+=1
    return count


def compatible(x,y,mask):
    if x==y:return False
    dx=abs(x[0]-y[0]);dy=abs(x[1]-y[1])
    return (dx>0 and not (mask>>dx&1)) or (dy>0 and bool(mask>>dy&1))


def literal(c,m):
    n=[1]*m+list(c); K=len(n);calls=0
    for mask in range(0,1<<K,4): # transpose/complement permits bit1=0
        A=[0];B=[0];low=[];bad=False
        if m:
            for s in range(1,m):
                k=sum(i+j==s for i in A for j in B)
                if k>1:bad=True;break
                if k==0:(B if mask>>s&1 else A).append(s)
            if bad:continue
            low=[(i,j) for i in A for j in B if i+j<m]
            if len(low)!=m or any(not compatible(x,y,mask) for x,y in combinations(low,2)):continue
        groups=[]
        for s in range(m,K):
            if not n[s]:continue
            vs=[(i,s-i) for i in range(s+1)
                if all(compatible((i,s-i),y,mask) for y in low)]
            groups.append((n[s],vs))
        def rec(gs,chosen):
            nonlocal calls;calls+=1
            if not gs:return low+chosen
            if any(len(vs)<a for a,vs in gs):return None
            idx=min(range(len(gs)),key=lambda i:len(gs[i][1])-gs[i][0])
            a,vs=gs[idx];rest=gs[:idx]+gs[idx+1:]
            for comb in combinations(vs,a):
                if any(not compatible(x,y,mask) for x,y in combinations(comb,2)):continue
                nxt=[(b,[x for x in xs if all(compatible(x,y,mask) for y in comb)]) for b,xs in rest]
                w=rec(nxt,chosen+list(comb))
                if w:return w
            return None
        w=rec(groups,[])
        if w:return w,mask,calls
    return None,None,calls


def main():
    print('cluster identities',cluster_checks())
    c=(0,2,1,2,0,1,3,2)
    for m in range(5):
        w,mask,calls=literal(c,m)
        assert w is None,(m,w,mask)
        print('literal excluded',m,calls)
    if '--full' not in sys.argv:return
    here=Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as td:
        exe=Path(td)/'cap'
        subprocess.run(['g++','-O3','-std=c++17',str(here/'cluster_cap24.cpp'),'-o',str(exe)],check=True)
        for M in (0,5):
            f=Path(td)/f'b{M}';f.write_text(bounds(M,25))
            p=subprocess.run([str(exe),'6','25',str(f)],capture_output=True,text=True)
            print('M',M,p.stderr,sep='\n')
            expected='F 8 0 2 1 2 0 1 3 2\n' if M==0 else ''
            assert p.stdout==expected,(M,p.stdout)
            assert p.returncode==(1 if M==0 else 0)
            assert 'unclosed=0' in p.stderr
    print('COMPLETE factor-32 certificate PASS (A57 geometric theorem dependency)')

if __name__=='__main__':main()
