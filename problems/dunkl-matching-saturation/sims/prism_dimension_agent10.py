#!/usr/bin/env python3
"""Exact modular prism ranks and disjoint-cut constraint ranks.
Requires Python 3; NumPy only for odd-prime rank tests.
No numerical tolerance. See ../im-results/prism-dimension-agent10.md.
"""
import argparse
import itertools
import math

def nc(v):
    if not v:
        yield ()
        return
    for j in range(1,len(v),2):
        for m1 in nc(v[1:j]):
            for m2 in nc(v[j+1:]):
                yield ((v[0],v[j]),)+m1+m2

def prism_nc(k):
    for s in range(0,k+1,2):
        for S in itertools.combinations(range(k),s):
            ss=set(S)
            vert=tuple((i,k+i) for i in range(k) if i not in ss)
            As=list(nc(S))
            Bs=[tuple((a+k,b+k) for a,b in m) for m in As]
            for a in As:
                for b in Bs:
                    yield vert+a+b

def ballot_masks(k):
    for s in itertools.combinations(range(2*k),k):
        if all(i<=2*j for j,i in enumerate(s)):
            yield sum(1<<j for j in s)

def support(m):
    masks=[0]
    for a,b in m:
        masks=[u|(1<<a) for u in masks]+[u|(1<<b) for u in masks]
    return masks

def signed_support(m):
    dic={0:1}
    for a,b in m:
        dic={**{u|(1<<a):v for u,v in dic.items()},**{u|(1<<b):-v for u,v in dic.items()}}
    return dic

def gf2_rank(rows):
    bas={}
    for x in rows:
        while x:
            t=x.bit_length()-1
            if t not in bas:
                bas[t]=x
                break
            x^=bas[t]
    return len(bas)

def rank_prism_nc2(k):
    idx={s:i for i,s in enumerate(ballot_masks(k))}
    return gf2_rank(sum(1<<idx[s] for s in support(m) if s in idx) for m in prism_nc(k))

def matrix_rank_mod(rows,p):
    import numpy as np
    bas={}
    for x in rows:
        x=np.array(x,dtype=np.int64)%p
        while np.any(x):
            j=int(np.flatnonzero(x)[0])
            if j not in bas:
                bas[j]=x*pow(int(x[j]),-1,p)%p
                break
            x=(x-x[j]*bas[j])%p
    return len(bas)

def rank_prism_ncp(k,p):
    import numpy as np
    idx={s:i for i,s in enumerate(ballot_masks(k))}
    def rows():
        for m in prism_nc(k):
            x=np.zeros(len(idx),dtype=np.int64)
            for mask,val in signed_support(m).items():
                if mask in idx:
                    x[idx[mask]]=val
            yield x
    return matrix_rank_mod(rows(),p)

def disjoint_rank2(k):
    full=(1<<k)-1
    rows={}
    pairs=[]
    for s in range(1,k//2+1):
        for S in itertools.combinations(range(k),2*s):
            for I in itertools.combinations(S,s):
                if S[0] not in I:
                    continue
                ii=sum(1<<j for j in I)
                jj=sum(1<<j for j in S if j not in I)
                t1=(full^jj)|(ii<<k)
                t2=(full^ii)|(jj<<k)
                rows[t1]=rows[t2]=0
                pairs.append((t1,t2))
    for j,m in enumerate(nc(tuple(range(2*k)))):
        bit=1<<j
        for t in support(m):
            if t in rows:
                rows[t]|=bit
    return gf2_rank(rows[x]^rows[y] for x,y in pairs)

def parts3(k):
    for c in range(k//3+1):
        for b in range(c,(k-c)//2+1):
            a=k-b-c
            if a>=b:
                yield (a,b,c)

def f3(l):
    a,b,c=l
    n=a+b+c
    return math.factorial(n)*(a-b+1)*(a-c+2)*(b-c+1)//(math.factorial(a+2)*math.factorial(b+1)*math.factorial(c))

def codim_formula(k):
    ans=0
    for a,b,c in parts3(k):
        n1=sum(i%2 for i in range(b,a+1))
        n2=sum(i%2 for i in range(c,b+1))
        n3=sum(i%2 for i in range(0,c+1))
        ans+=f3((a,b,c))*n1*n2*n3
    return ans

def catalan(k):
    return math.comb(2*k,k)//(k+1)

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--max-binary",type=int,default=10)
    parser.add_argument("--max-odd",type=int,default=8)
    parser.add_argument("--max-cuts",type=int,default=10)
    args=parser.parse_args()
    for k in range(2,max(args.max_binary,args.max_odd,args.max_cuts)+1):
        d=codim_formula(k)
        expected=catalan(k)-d
        print("k",k,"Catalan",catalan(k),"defect formula",d,"expected rank",expected,flush=True)
        if k<=args.max_binary:
            r=rank_prism_nc2(k)
            print("  F2 rank",r,flush=True)
            assert r==expected
        if k<=args.max_odd:
            for p in (3,5,101):
                r=rank_prism_ncp(k,p)
                print("  F%d rank"%p,r,flush=True)
                assert r==expected
        if k<=args.max_cuts:
            r=disjoint_rank2(k)
            print("  F2 disjoint-cut constraint rank",r,flush=True)
            assert r<=d
            if k in (9,10):
                assert r=={9:1180,10:3570}[k]
    print("All requested exact checks passed.")

if __name__=="__main__":
    main()
