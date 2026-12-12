#!/usr/bin/env python3
"""Exact diagnostic for the ratio-drop cone; proof is in ratio-cone-agent72.md."""
from fractions import Fraction as Q
from math import comb
import sys

def K(u,r):
    return comb(u,r-u) if 0<=r-u<=u else 0

def kernels(n,s,r):
    """All central interval sums L_s^r(i), indexed i=0..floor(s/2)."""
    out=[0]*(s//2+1); acc=0
    for u in range(s//2,-1,-1):
        v=s-u
        x=2*K(u,r)*K(v,r)-K(u,r-1)*K(v,r+1)-K(v,r-1)*K(u,r+1)
        acc+=x if u<v else x//2
        out[u]=acc
    return out

def replay(N):
    total=0; signs=0
    for n in range(2,N+1):
        c=Q(2,n*(n+1))
        lam=lambda s: Q(0) if s==n+1 else Q(n,n+1) if s<=2*n else Q(1)
        L={s:kernels(n,s,n+1) for s in range(n+1,2*n+4)}
        for s in range(n+1,2*n+3):
            assert all(x==(-1)**s for x in L[s]) if s==n+1 else all(x>=0 for x in L[s])
            if s>n+1: assert L[s][0]==0
            R=0;G=Q(0);J=Q(0);group=[]
            for i in range(s//2,0,-1):
                v=s-i;p=K(i,n)*K(v,n+1);q=K(v,n)*K(i,n+1)
                R+=p+q if i<v else p
                if i<v:
                    assert p>=q
                    if s>=n+2: assert L[s+1][i+1]>=p-q
                    J+= (Q(1,i)-Q(1,v))*(p-q)
                    G+=2*(Q(1,i)-Q(1,v))*L[s+1][i+1]
                coeff=(1-lam(s))*L[s][i]-c*R+lam(s+1)*G
                assert coeff>=0,(n,s,i,coeff)
                if n+2<=s<=2*n-1:
                    T=Q(n,2)*L[s][i]+n*n*J-R
                    assert T>=0,(n,s,i,T)
                    group.append(T)
                    signs+=1
                total+=1
            if group:
                terms=[group[0]]+[b-a for a,b in zip(group,group[1:])]
                sg=[x>0 for x in reversed(terms) if x]
                assert sg==sorted(sg),(n,s,sg)
    print(f'Exact kernel allocation: {total} coefficients; {signs} middle suffixes through n={N} PASS',flush=True)

def pack_step(p):
    width=(2*sum(p).bit_length()+8)//8
    z=int.from_bytes(b''.join(v.to_bytes(width,'little') for v in p),'little')
    raw=(z*(z+1)).to_bytes(width*(2*len(p)-1),'little')
    return [int.from_bytes(raw[i:i+width],'little') for i in range(0,len(raw),width)]

def iterates(T):
    a=[0,1];total=0;strong=0
    for t in range(T+1):
        d=1<<t;assert len(a)==d+1 and min(a[1:])>0
        a.append(0)
        for n in range(1,d):
            D=a[n+1]**2-a[n]*a[n+2];R=a[n]*a[n+1]
            assert n*(n+1)*D>=2*R,(t,n)
            # Stronger numerical conjecture, not used in theorem.
            assert n*D>=R and n*D<=2*R,(t,n)
            total+=1
        a.pop()
        if t<T: a=pack_step(a)
    print(f'{total} exact iterate ratio-drop comparisons through t={T} PASS; also 1 <= n*drop <= 2 on these rows',flush=True)

if __name__=='__main__':
    replay(int(sys.argv[1]) if len(sys.argv)>1 else 80)
    iterates(int(sys.argv[2]) if len(sys.argv)>2 else 13)
