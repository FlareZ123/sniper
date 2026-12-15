"""Exact rational census via the pinned nine-core source and nested cap."""
import subprocess, tarfile, hashlib, os
from pathlib import Path
from collections import Counter,defaultdict
from math import gcd,comb
archive=Path("../ouyang-thirteen/models13-source.tar.gz")
data=archive.read_bytes()
assert hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()=="d5197c60c8ec3eaac51ecca6be11be48e62085f7"
with tarfile.open(archive) as t:t.extractall(filter="data")
os.chdir("models")
s=Path("core9.cpp").read_text();assert s.count("N=9,p=257,R=16")==1
Path("core9r15.cpp").write_text(s.replace("N=9,p=257,R=16","N=9,p=257,R=15"))
s=Path("extend.cpp").read_text();assert s.count("R=k+8")==2
Path("extend16.cpp").write_text(s.replace("R=k+8","R=k+7"))
def run(*a):subprocess.run(a,check=True)
for f in ("core9r15","classify","extend16"):
    run("g++","-O3","-march=native","-std=c++17",f+".cpp","-o",f)
run("./core9r15","core9r15.txt");run("./classify","core9r15.txt","model9.txt")
for k in range(9,16):run("./extend16",f"model{k}.txt",str(k),f"model{k+1}.txt")
def cls(v):return max(v,tuple(-x for x in v))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def M(s,k):a,b=divmod(s,k);return k*comb(a,2)+a*b
counts=Counter();span=defaultdict(int);planes=[]
for line in Path("model16.txt").read_text().splitlines():
    a=list(map(int,line.split()));d=a[0];B=[tuple(a[i:i+3]) for i in range(1,len(a),3)];assert len(B)==16
    D=Counter(cls(sub(v,u)) for i,v in enumerate(B) for u in B[:i])
    r=len(D);assert 15<=r<=22
    if d==1:
        bs=[v[0] for v in B];assert all(v[1:]==(0,0) for v in B) and bs[0]==0 and gcd(*bs)==1
        counts[r]+=1;span[r]=max(span[r],bs[-1]);assert bs[-1]<=30
    else:
        assert d==2 and r==22;planes.append(B)
        # Coordinate columns span the rational and modular kernels.
        assert any(abs((u[0]-B[0][0])*(v[1]-B[0][1])-(u[1]-B[0][1])*(v[0]-B[0][0]))==1 for u in B for v in B)
        G={}
        for d in D:
            S=[b for b in B if add(b,d) in B]
            assert len(S)==D[d]
            G[d]={cls(sub(v,u)) for i,v in enumerate(S) for u in S[:i]}
        match={}
        def aug(d,seen):
            for h in sorted(G[d]-seen):
                if h in seen:continue
                seen.add(h)
                if h not in match or aug(match[h],seen):
                    match[h]=d;return True
            return False
        mat=sum(aug(d,set()) for d in sorted(D));assert mat>=14
        w=sorted(D.values(),reverse=True)
        for m in range(16,25):
            x=m+12;KA=comb(m,2)-r*(m-14);KX=comb(x,2)-r*(m-2)
            U=[0]+[min(sum(max(0,m-j) for j in range(1,i+1)),comb(m,2)-(r-i)*(m-14),15*i) for i in range(1,r+1)]
            E=sum(w[i]*(U[i+1]-U[i]) for i in range(r))
            assert KA+KX<12*mat or E<M(16*(m-1),x),(m,mat,KA,KX,E)
assert dict(counts)==dict(enumerate([1,9,74,435,2120,8789,32244,106881],15))
assert dict(span)==dict(enumerate([15,17,19,21,23,25,27,30],15))
assert len(planes)==1
for g in range(2,30):
    k=(31+g)//(g+1);F=M(16,k);assert 448*g<=232*F
print("RATIONAL PASS",sum(counts.values()),len(planes),dict(span),flush=True)
