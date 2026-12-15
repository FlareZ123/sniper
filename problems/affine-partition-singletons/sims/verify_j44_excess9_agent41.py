"""Exact exceptional-normal terminal through J44, conditional on local interface.
Integer separators compressed as zlib(JSON). No optimizer used.
"""
from math import comb
from itertools import combinations
import base64,zlib,json
DATA="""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"""
CUTS={tuple(k):v for k,v in json.loads(zlib.decompress(base64.b64decode(DATA)))}
WTS=(1,2,3,4,5,6,9)
JMAX=44

def dot(a,b):
    assert len(a)==len(b)
    return sum(x*y for x,y in zip(a,b))

def hist(F,h6,V):
    W=369-9*F; E=489-17*V+27*F
    R=W-6*h6; D=5*R-E
    if not 0<=D<=4*R: return
    for h5 in range(min(R//5,D//20)+1):
        for h4 in range(min((R-5*h5)//4,(D-20*h5)//12)+1):
            for h3 in range(min((R-5*h5-4*h4)//3,(D-20*h5-12*h4)//6)+1):
                q=D-20*h5-12*h4-6*h3
                if q%2: continue
                h2=q//2; h1=R-5*h5-4*h4-3*h3-2*h2
                if h1<0: continue
                h=(h1,h2,h3,h4,h5,h6,F)
                assert sum(w*x for w,x in zip(WTS,h))==369
                assert sum(w*(6-w)*x for w,x in zip(WTS,h))==489-17*V
                if sum(h[:5])<27: continue
                if 120-17*V+6*h6+36*F<27+3*F-3*h6: continue
                yield h

def pats(total,cap=18,k=6):
    if total<0 or cap<0: return
    if k==1:
        if total<=cap: yield (total,)
        return
    for n in range(min(total//k,cap)+1):
        for h in pats(total-n*k,cap-n,k-1): yield h+(n,)

def feat(p):
    return (1,*p,*(comb(x,2) for x in p),*(p[i]*p[j] for i,j in combinations(range(7),2)))

def rhs(h,ts):
    return (307,*(18*x for x in h),*(comb(x,2) for x in h),*(h[i]*h[j] for i,j in combinations(range(7),2)),*ts,*((9+w)*h[i] for i,w in enumerate(WTS)))

def columns(ts):
    for t,n in enumerate(ts):
        if not n: continue
        for n9 in (range(4) if t==1 else [0]):
            for p in pats(12+17*t-9*n9,cap=18-n9):
                if (t==0 and (sum(p)<3 or p[5]>1)) or not sum(p[:5]): continue
                p=p+(n9,)
                yield p,feat(p)+tuple(int(t==j) for j in range(len(ts)))+tuple(t*x for x in p)

def cases():
    for F in range(12,15):
        for V in range(28,73,2):
            S=JMAX+V-72
            if S<0 or 34*JMAX<2262-66*F: continue
            for h6 in range(S//2+1):
                if 34*JMAX<2262-66*F+25*(2*h6): continue
                if not any(72-j+2*h6<=V and 34*j>=2262-66*F+25*(j+V-72) for j in range(0,JMAX+1,2)): continue
                assert h6<=3
                maxM=174-(18*F-comb(F,2))
                for n4 in range(V//12+1):
                    for n3 in range((V-12*n4)//6+1):
                        n2=(V-12*n4-6*n3)//2
                        M=2*n2+3*n3+4*n4
                        if M>maxM: continue
                        n1=174-M; n0=307-n1-n2-n3-n4
                        ts=(n0,n1,n2,n3,n4)
                        H=list(hist(F,h6,V))
                        if H: yield F,h6,V,ts,H

def le(p,cap):
    return all(x<=y for x,y in zip(p,cap))

def main():
    # F=15 => M<=9. The only possible heavy weights at V>=28 are 4,5.
    hv=[]
    for n2 in range(5):
        for n3 in range(4):
            for n4 in range(3):
                for n5 in range(2):
                    if 2*n2+3*n3+4*n4+5*n5<=9 and 2*n2+6*n3+12*n4+20*n5>=28:
                        hv.append((n2,n3,n4,n5))
    assert hv==[(0,0,1,1)]
    assert 90+2<12+17*5
    assert min(18*f-comb(f,2) for f in range(16,20))==168
    assert 34*44<2262-66*11
    assert (34*44-2262+66*14)//25==6
    seen=set(); nh=ncuts=ng=0
    for F,h6,V,ts,H in cases():
        key=(F,h6,V,*ts)
        if key==(14,0,28,141,162,2,0,2):
            # Union of 14 exceptional direction lines has at most one unit-point
            # excess over pair-subtraction. Every nonexceptional normal therefore
            # sees at least ceil((14-1)/2)=7 unit directions joining it to them.
            # Two distinct weight-4 direction lines must intersect, requiring w>=6.
            assert len(H)==458 and ts[4]==2
            K=ts[1]-(18*F-comb(F,2))
            assert K==1 and (F-K+1)//2+2*4>9+5
            ng+=len(H)
            continue
        assert key in CUTS and key not in seen; seen.add(key)
        C=list(columns(ts)); remaining=set(H); nh+=len(H)
        for cap,y in CUTS[key]:
            vals=[dot(y,c) for p,c in C if le(p,cap)]
            assert vals and min(vals)>=0,(key,cap)
            remaining={h for h in remaining if not (le(h,cap) and dot(y,rhs(h,ts))<0)}
            ncuts+=1
        assert not remaining,(key,len(remaining),sorted(remaining)[:5])
    assert seen==set(CUTS) and (len(seen),nh,ncuts,ng)==(30,3670,57,458)
    print("PASS e=9 J<=44: 30 systems, 3670 histograms, 57 exact capped cuts; 458 geometric exclusions")
if __name__=="__main__": main()
