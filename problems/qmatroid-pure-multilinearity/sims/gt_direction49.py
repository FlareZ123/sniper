#!/usr/bin/env python3
"""Exact direction-congruence exclusions for binary square AU twisted pencils."""
from math import gcd
from sys import argv

def primitive(k):
    n=2*k; Q=1<<n
    for p in range(Q+1,2*Q,2):
        x=1; exp=[]
        for i in range(Q-1):
            exp.append(x)
            x <<= 1
            if x&Q:x^=p
            if x==1:break
        if len(exp)==Q-1 and x==1 and len(set(exp))==Q-1:
            return p,exp
    raise AssertionError('no primitive polynomial')

def check(k):
    Q=4**k; N=Q-1
    p,ex=primitive(k); log=[-1]*Q
    for i,x in enumerate(ex):log[x]=i
    def mul(a,b):return ex[(log[a]+log[b])%N] if a and b else 0
    def power(a,e):return ex[log[a]*e%N] if a else int(e==0)
    def tr(a):
        r=0
        for i in range(k):r^=power(a,4**i)
        return r
    omega=ex[N//3]; omega2=ex[2*N//3]
    def rep(a):return min(a,mul(a,omega),mul(a,omega2))
    R=sorted({rep(a) for a in range(1,Q)})
    W=[z for z in R if tr(z)==0]
    assert len(R)==N//3 and len(W)==(4**(k-1)-1)//3
    tracezero=[tr(a)==0 for a in range(Q)]
    tested=invalid=0; max_h=0; survivors=[]
    for i in range(1,k):
      for j in range(1,k):
        if i==j:continue
        g=gcd(j,k); d=4**g-1; r=k//g; aexp=4**i-1; fexp=4**j
        for a in range(d):
          eta=ex[a]; tested+=1; S=[]
          for z in W:
            aa=mul(eta,power(z,aexp)); norm=power(aa,N//d)
            if norm==1:
                invalid+=1;break
            u=power(z,N-1); v=u
            for _ in range(1,r):
                u=mul(aa,power(u,fexp));v^=u
            t=mul(v,power(norm^1,N-1))
            assert t and (mul(z,t)^mul(mul(eta,power(z,4**i)),power(t,fexp)))==1
            S.append(rep(t))
          else:
            assert len(set(S))==len(W)
            for hi,h in enumerate(R):
                c=sum(tracezero[mul(h,t)] for t in S)
                if c%4>=2:
                    max_h=max(max_h,hi);break
            else:survivors.append((i,j,a))
    print(f'k={k} modulus={p:#x} projective={len(R)} W={len(W)} candidates={tested} singular={invalid} residue_excluded={tested-invalid-len(survivors)} max_h_index={max_h} survivors={survivors}',flush=True)
    return survivors
if __name__=='__main__':
 for k in map(int,argv[1:] or [4,5,6]):check(k)
