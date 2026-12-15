"""Replay residual masks from the accelerated exact C++ fan model.
Every positive acceptance is an exact witness; any leftover is retained.
"""
from collections import Counter
from cubic_lift66 import section_components,certificate as split_certificate
from cubic_trace66 import second_trace,geometric_no_cubic
from random import Random
import json,sys


def parse(l):
    a=list(map(int,l.split()));fi,n,m=a[:3];ss=tuple(a[3:3+m]);mask,cnt,d=a[3+m:6+m];v=a[6+m:]
    assert len(v)==cnt*(d+1)
    fs={tuple(v[j+1:j+d+1]):v[j] for j in range(0,len(v),d+1)}
    assert len(fs)==cnt and all(fs.values())
    return fi,n,ss,mask,fs


def certify(fi,n,ss,mask,fs):
    d=len(next(iter(fs)));rng=Random(6613+n*1009+fi*1000003+mask*65537+sum((j+1)*s for j,s in enumerate(ss)))
    good=[]
    for p in (101,103,107):
        for _ in range(2):
            v=[[rng.randrange(p) for _ in range(d)] for i in range(3)]
            H=section_components(fs,*v,n,p);c=second_trace(H,p)
            if c:return 'trace2'
            if c is False:good.append((p,H))
    for p,H in good:
        if geometric_no_cubic(H,p):return 'trace_full'
    # The independent split-infinity witness is a last exact fallback.
    if split_certificate(fs,n,tries=16):return 'split_lift'
    return None


def replay(path,out,offset=0,limit=None):
    counts=Counter();fans={}
    with open(path) as src,open(out,'w') as dst:
        for i,l in enumerate(src):
            if i<offset:continue
            if limit is not None and i>=offset+limit:break
            fi,n,ss,mask,fs=parse(l);c=certify(fi,n,ss,mask,fs)
            counts[c or 'unresolved']+=1
            fans.setdefault(fi,Counter())[c or 'unresolved']+=1
            if not c:dst.write(l)
    print(json.dumps({'file':path,'offset':offset,'limit':limit,'total':sum(counts.values()),'counts':counts,'fans':fans},sort_keys=True),flush=True)
    return counts
if __name__=='__main__':replay(sys.argv[1],sys.argv[2],int(sys.argv[3]) if len(sys.argv)>3 else 0,int(sys.argv[4]) if len(sys.argv)>4 else None)
