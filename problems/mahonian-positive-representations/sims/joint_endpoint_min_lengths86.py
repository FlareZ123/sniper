#!/usr/bin/env python3
"""Exact minimum lengths for all 240 additive joint endpoint laws."""
import base64
import hashlib
import pathlib
import subprocess
import tempfile
import zlib
from two_endpoint_min_lengths86 import PAT, ALLOWED, WORDS, counts
from joint_affine_mak104 import CH, additive, census

HERE=pathlib.Path(__file__).resolve().parent
DIGEST="a0e435bccca76734331670653c8034e949e07e90b80697552703ca0dff1e4ce8"
EXCEPTION={68,69}

def packet():
    b=zlib.decompress(base64.b64decode(
        (HERE/"joint_endpoint_min_lengths86.b64").read_text().strip(),validate=True))
    assert hashlib.sha256(b).hexdigest()==DIGEST and b[:8]==b"JMAK86v1"
    v=[(x>>(2*j))&3 for x in b[8:1808] for j in range(4)]
    coeff=[tuple(v[i:i+30]) for i in range(0,len(v),30)]
    pos=1808
    def u():
        nonlocal pos
        shift=ans=0
        while True:
            x=b[pos];pos+=1
            ans|=(x&127)<<shift
            if x<128:return ans
            shift+=7
    groups=[]
    for _ in range(3):
        records={}
        for _ in range(u()):
            mode,k=u(),u()
            assert mode not in records and k>0
            pairs=[];j=0
            for _ in range(k):
                j+=u();z=u();c=z//2 if z%2==0 else -(z//2)-1
                assert c and (not pairs or j>pairs[-1][0])
                pairs.append((j,c))
            records[mode]=pairs
        groups.append(records)
    assert pos==len(b) and len(coeff)==240
    return coeff,*groups

def joint_value(w,v):
    n=len(w)
    if n<=1:return 0
    if n==2:return int(w[0]>w[1])
    vals=(w[0],w[1],w[-1])
    k=CH.index(tuple(sorted(range(3),key=lambda j:vals[j])))
    t=v[5*k]+sum(v[5*k+1+sum(x<y for x in vals)] for y in w[2:-1])
    mid=w[1:-1]
    return t+sum(1+sum(x<mid[i] for x in mid[i+2:])+sum(x<mid[i+1] for x in mid[:i])
        for i in range(len(mid)-1) if mid[i]>mid[i+1])

def duals(group,cols,targets,coeff):
    cover=set()
    for rows in group.values():
        a=[0]*len(PAT);f={m:0 for m in targets}
        for j,c in rows:
            assert 0<=j<len(WORDS)
            w=WORDS[j]
            for k,v in enumerate(counts(w)):a[k]+=c*v
            for m in targets:f[m]+=c*joint_value(w,coeff[m])
        assert all(a[k]>=0 for k in cols)
        cover.update(m for m in targets if f[m]<0)
    assert cover==targets, sorted(targets-cover)
    return len(group)*len(cols)

def main():
    coeff,p,d3,d4=packet()
    # Full exhaustive source census; identifies the exact family, not just 240 examples.
    maps=sorted(additive(census()))
    assert coeff==[tuple(x for j in range(6) for x in (cs[j],*S[j])) for S,cs in maps]
    assert set(p)==set(range(240))-EXCEPTION
    assert all(j in ALLOWED and c>0 for ls in p.values() for j,c in ls)
    assert len(d3)==11 and len(d4)==1
    a=duals(d3,range(116),set(range(240)),coeff)
    b=duals(d4,sorted(ALLOWED),EXCEPTION,coeff)
    assert a+b==2010
    print("PASS",a+b,"exact dual column inequalities; all 240 lower-4, both exceptions lower-5")
    payload=[" ".join(map(str,v)) for v in coeff]+[str(len(p))]
    for m,ls in sorted(p.items()):
        payload.append(f"{m} {len(ls)}")
        payload.extend(f"{j} {v}" for j,v in ls)
    with tempfile.TemporaryDirectory() as d:
        exe=pathlib.Path(d)/"check"
        subprocess.run(["g++","-O3","-std=c++17",
                        str(HERE/"joint_endpoint_min_lengths86.cpp"),"-o",str(exe)],check=True)
        subprocess.run([str(exe)],input="\n".join(payload)+"\n",text=True,check=True)
    print("PASS 238 minimum four, 2 minimum five, either order-two assignment")

if __name__=="__main__":main()
