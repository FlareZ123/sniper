#!/usr/bin/env python3
"""Independent finite review of Director degree-ten signed mask theorem."""
from itertools import product
from collections import Counter

def main():
    counts=[];survivors=[];failures=[]
    for d in range(1,11):
        c=0
        for inside in product((0,1),repeat=d-1):
            p=(1,)+inside+(1,)
            if sum(p[::2])!=sum(p[1::2]): continue
            q=[]
            for v in p: q.append(v-(q[-1] if q else 0))
            assert q[-1]==0
            q=q[:-1]
            if min(q)>=0: continue
            c+=1
            rows=[[(j//2,v) for j,v in enumerate(q) if j%2==r and v] for r in (0,1)]
            b=[1];nfail=None
            for n in range(1,2279):
                b.append(sum(v*b[n//2-j] for j,v in rows[n%2] if n//2>=j))
                if b[-1]<0:
                    nfail=n;break
            D=tuple(i for i,v in enumerate(p) if v)
            if nfail is None: survivors.append(D)
            else: failures.append((nfail,b[-1],D))
        counts.append(c)
    assert counts==[0,0,1,0,4,2,15,13,57,63]
    assert survivors==[(0,1,2,3,4,5,7,10)]
    assert len(failures)==154
    assert max(failures)==(2278,-3,(0,1,2,3,5,6,7,10))
    print("PASS 155 signed balanced masks, 154 exact negative witnesses, one analytic survivor")
    H=Counter({0:1,-1:1,-2:1,-4:-1})
    def shift(c,k):return Counter({j+k:v for j,v in c.items()})
    def norm(c):return {j:v for j,v in c.items() if v}
    def pull(r):
        c=Counter()
        for j,v in H.items():
            n=r+j;k,s=divmod(n,2)
            row=shift(H,k) if s==0 else Counter({k-3:1,k-4:1})
            for i,t in row.items():c[i]+=v*t
        return norm(c)
    r0=H.copy();r0[-1]+=1;r0[-6]+=1
    r1=shift(H,-2);r1[0]+=1;r1[-1]+=1
    assert pull(0)==norm(r0) and pull(1)==norm(r1)
    print("PASS exact symbolic two-form pullbacks")
if __name__=="__main__":main()
