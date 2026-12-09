#!/usr/bin/env python3
"""Exact integer checks for A38's Kneser threshold and even-deficit theorems."""
from math import comb
from collections import Counter

def weights(t,s,m):
    return [comb(m,i)*comb(s+t,t-i) for i in range(min(t,m)+1)]

def hall(w,a,r,H):
    """Independent all-tail cut scan, including the empty tail."""
    if r<a: return 0
    return max(0, *(sum(w[i:r+1])-sum(w[a:min(r,H-i)+1])
                    for i in range(a,r+1)))

def split(w,a,r,H):
    L=sum(w[i] for i in range(a,r+1) if 2*i<H)
    R=sum(w[i] for i in range(a,r+1) if 2*i>H)
    C=sum(w[i] for i in range(a,r+1) if 2*i==H)
    return L,R,C

def even_formula(w,r,H):
    if 2*r<=H:return 0
    E=sum(w[:H-r])
    ds=[w[i]-w[H-i] for i in range(H//2+1,r+1)]
    assert all(not (d>0 and any(x<0 for x in ds[j+1:]))
               for j,d in enumerate(ds))
    return max(0,sum(max(0,d) for d in ds)-E)

def odd_threshold(t,p,e):
    N=(p+1)*t;s=p*t-e;a=e+1;H=t+e
    if t-e<=2:return None
    def D(m):
        L,R,C=split(weights(t,s,m),a,t-1,H)
        return R-L
    lo=N;hi=N+(e*(N-a))//2+2
    assert D(lo)<=0<D(hi)
    while hi-lo>1:
        mid=(lo+hi)//2
        if D(mid)<=0:lo=mid
        else:hi=mid
    assert D(lo)<=0<D(lo+1)
    assert N+e*(N-t+2)//(t-e-1)<=lo<=N+e*(N-e-1)//2
    if H%2:assert lo>=N+e*(2*N-t-e+1)//(t-e+1)
    if e==0:assert lo==N
    if t-e==3:assert lo==t-2+((t-1)*(s+t-1))//2
    if t-e==4:
        K=(t-2)*(t-1)*(s+t-2)*(s+t-1)
        assert 6*(lo-t+3)*(lo-t+2)<=K<6*(lo-t+4)*(lo-t+3)
    return lo

def main():
    cnt=Counter();witness=None
    for t in range(1,31):
        for p in range(0,12):
            for e in range(t):
                if p==0 and e!=0:continue
                s=p*t-e;N=(p+1)*t
                # Entire delta=1 boundary band; all must be tame.
                for m in range(p*t+1,N+1):
                    w=weights(t,s,m);a=e+1;r=min(t-1,len(w)-1,m-p*t-1)
                    assert hall(w,a,r,t+e)==0
                    cnt['boundary']+=1
                threshold=odd_threshold(t,p,e)
                cnt['threshold']+=1
                # Entire delta=2 band. Ratio tests and optimal cut phases.
                prev=None;seen_phase=0
                for m in range(N+1,N+t+1):
                    w=weights(t,s,m);a=e+1;r=t-1;H=t+e
                    L,R,C=split(w,a,r,H)
                    assert hall(w,a,r,H)==max(0,R-L)
                    assert (R<=L)==(threshold is None or m<=threshold)
                    R0=sum(w[i] for i in range(a,r+1) if 2*i>H and i<m-N)
                    vals=(2*(L+R),3*L+R,4*L+R-R0)
                    phase=0 if R<=L else 1 if R0<=L else 2
                    assert vals[phase]==min(vals) and phase>=seen_phase
                    if prev is not None and L and R:
                        pl,pr,pr0=prev
                        assert R*pl>pr*L
                        assert R0*pl>=pr0*L
                    prev=L,R,R0;seen_phase=phase
                    cnt['delta2']+=1
                # Even delta=0, exact cut formula and monotone tameness.
                if p==0:continue
                bad=False
                for B in range(1,t+1):
                    m=(p-1)*t+B;w=weights(t,s,m);r=min(e,B-1,len(w)-1)
                    d=hall(w,0,r,e);new=even_formula(w,r,e)
                    assert d==new
                    assert not (bad and d==0)
                    bad=bad or d>0
                    if p==1:assert (d==0)==(e==0 or m<=e)
                    if 2*r>e:
                        L,R,C=split(w,0,r,e)
                        if d>0 and R<=L and witness is None:
                            witness=(t,p,e,B,s,m,r,R-L,d)
                    cnt['even']+=1
    assert witness==(19,2,18,16,20,35,15,-1595484798131840,7075758580800),witness
    print(dict(cnt))
    print('strict interior witness',witness)
    print('PASS')
if __name__=='__main__':main()
