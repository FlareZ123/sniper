#!/usr/bin/env python3
"""Independent exact verifier for hollow Hessenberg height certificates.
No optimization solver, floating point, or matrix enumeration is used.
The root polynomial is constructed by enumerating cut sets, not by the
recursive tiling generator used by certgen107.cpp.
"""
import argparse
import math
import subprocess
import json
from collections import defaultdict
from pathlib import Path


def iid(n, i, l):
    return (l-2)*(n-1)-(l-2)*(l-3)//2+i


def polynomials(n):
    """All coefficients after restriction to strict-upper entries 0 or 2."""
    ps=[defaultdict(int) for _ in range(n+1)]
    for cuts in range(1 << (n-1)):
        i=0; r=0; k=0; m=0
        for j in range(1,n+1):
            if j==n or (cuts >> (j-1)) & 1:
                l=j-i
                if l>=2:
                    r+=l; k+=1; m|=1 << iid(n,i,l)
                i=j
        ps[r][m]+=(-2)**k
    return [{m:c for m,c in p.items() if c} for p in ps]


def upper(p):
    return sum(c for m,c in p.items() if not m or c>0)


def lower(p):
    return sum(c for m,c in p.items() if not m or c<0)


def match_upper(p):
    """Cancel at most the available signed weights where N is a subset of P.
    For any 0/1 assignment the monomial of P is <= the monomial of N.
    Dropping each matched pair therefore gives an upper bound.
    """
    u=upper(p)
    neg={m:-c for m,c in p.items() if m and c<0}
    for m,c in sorted(((m,c) for m,c in p.items() if m and c>0),key=lambda t:(t[0].bit_count(),t[0])):
        z=(m-1)&m
        while z and c:
            if z in neg and neg[z]:
                d=min(c,neg[z]); u-=d; c-=d; neg[z]-=d
            z=(z-1)&m
    return u


def split(p,v):
    b=1<<v
    off={}; delta={}
    for m,c in p.items():
        if m&b:delta[m^b]=c
        else:off[m]=c
    return off,delta


def join(p,q):
    ans=p.copy()
    for m,c in q.items():
        t=ans.get(m,0)+c
        if t:ans[m]=t
        elif m in ans:del ans[m]
    return ans


def check(p,h,tokens,nv):
    it=iter(tokens)
    used=0
    def go(p):
        nonlocal used
        t=next(it); used+=1
        if t==0:
            assert upper(p)<=h,('bound',upper(p),h)
            return
        if t==1000:
            assert match_upper(p)<=h,('match',match_upper(p),h)
            return
        assert 1<=t<=3*nv
        v,b=divmod(t-1,3)
        off,delta=split(p,v)
        if b==0:
            go(off);go(join(off,delta))
        elif b==1:
            assert upper(delta)<=0,('mono-off',v,upper(delta))
            go(off)
        else:
            assert lower(delta)>=0,('mono-on',v,lower(delta))
            go(join(off,delta))
    go(p)
    assert next(it,None) is None
    assert used==len(tokens)
    return used


def witness(n,L,r,s):
    # Direct determinant recurrence, independent of cut-polynomial construction.
    dp=[[1]]
    for j in range(1,n+1):
        q=[0]+dp[j-1].copy()
        for l in L:
            if l<=j:
                for i,c in enumerate(dp[j-l]):q[i]-=2*c
        dp.append(q)
    return (-1)**s*dp[n][n-r],dp[n]

DATA={13:(4440,9,0,[2,3,6,7]),14:(8168,11,1,[2,3,6,7,11]),15:(18210,11,1,[2,3,6,7,11]),16:(36300,11,1,[2,3,6,7,11]),17:(66542,11,1,[2,3,6,7,11]),18:(156580,14,0,[2,3,7,8,11,12])}


def main():
    a=argparse.ArgumentParser();a.add_argument('--generator',default='./certgen107');a.add_argument('--min',type=int,default=13);a.add_argument('--max',type=int,default=18);a.add_argument('--certs',default=None);a.add_argument('--output',default=None);args=a.parse_args()
    saved=json.loads(Path(args.certs).read_text()) if args.certs else {}
    out={}; total=0
    for n in range(args.min,args.max+1):
        h,rw,sw,L=DATA[n]
        v,co=witness(n,L,rw,sw);assert v==h
        ps=polynomials(n);nv=n*(n-1)//2
        mask=sum(1<<iid(n,i,l) for l in L for i in range(n-l+1))
        assert sum(c for m,c in ps[rw].items() if m&mask==m)*(-1)**sw==h
        checked=0;count=0
        for r,q in enumerate(ps):
            for sg in range(2):
                p={m:(-1)**sg*c for m,c in q.items()}
                if upper(p)<=h:continue
                key=f'{n},{r},{sg}';tokens=saved.get(key)
                if tokens is None:
                    s=subprocess.check_output([args.generator,str(n),str(r),str(sg),str(h)],text=True)
                    tokens=list(map(int,s.split()))
                count+=check(p,h,tokens,nv);checked+=1;out[key]=tokens
        total+=count
        print(f'PASS n={n}: exact height {h}, nontrivial signed cases={checked}, certificate tokens={count}, witness={L}',flush=True)
    if args.output:Path(args.output).write_text(json.dumps(out,separators=(',',':'))+'\n')
    print(f'PASS {total} certificate tokens, every signed coefficient bounded',flush=True)

if __name__=='__main__':main()
