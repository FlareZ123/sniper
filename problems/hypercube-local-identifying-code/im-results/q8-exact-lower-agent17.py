"""Reproduce the exact Q8 size-36 and size-37 refutations.
Usage: python q8-exact-lower-agent17.py /tmp/q8 [cadical lean]
Uses the companion Q7 generator's exact CNF totalizer and lex encoding.
"""
import pathlib
import runpy
import subprocess
import sys
import hashlib

HERE=pathlib.Path(__file__).parent
CNF=runpy.run_path(str(HERE/'q7-partial-cover-lrat-agent17.py'))['CNF']

def profiles(k):
    n=8;N=128;K=16;D3=(3*n-2)*k-6*N
    def F(s):
        return 0 if s<=1 else 8 if s==4 else 1+s*(s-1)//2
    def O(s):
        if not s:return 0
        return max((n*s+1)//2,n*s-F(s),(n*(s+1)+1)//2 if s<n else 0)
    out=[]
    for a in range((k+1)//2,k+1):
        b=k-a
        for ip in range(a+1):
            for iq in range(b+1):
                if a+iq<K or b+ip<K:continue
                i=ip+iq;ap=a-ip;bp=b-iq
                for t in range(min(ap,bp,(k-i)//3)+1):
                    l=k-i-3*t;op,oq=O(iq),O(ip)
                    if 4*l-5*i+3*(op+oq)>D3:continue
                    P=(n-2)*bp+2*t+ip+n*iq-N
                    Q=(n-2)*ap+2*t+iq+n*ip-N
                    if P<op or Q<oq:continue
                    out.append((a,b,ip,iq,t,l,P,Q))
    return out

def lic(n,k,path,mode,ap,bp,iso):
    N=1<<n;f=CNF(N)
    ne=[[v^(1<<i) for i in range(n)] for v in range(N)]
    for x in range(N):
        f.add(x+1,*[z+1 for z in ne[x]])
        for y in ne[x]:
            if x<y:
                f.add(*[z+1 for z in ne[x] if z!=y],*[z+1 for z in ne[y] if z!=x])
    f.eq(list(range(1,N+1)),k)
    f.eq([x+1 for x in range(N) if x.bit_count()%2==0],ap)
    f.eq([x+1 for x in range(N) if x.bit_count()%2==1],bp)
    iv=[]
    for x in range(N):
        v=f.new();iv.append(v);f.add(-v,x+1)
        for y in ne[x]:f.add(-v,-(y+1))
        f.add(-(x+1),*[y+1 for y in ne[x]],v)
    f.eq(iv,iso)
    if mode=='iso':f.add(iv[0])
    if mode=='p3':
        for x in (0,1,2):f.add(x+1)
        swaps=[(0,1)]+[(i,i+1) for i in range(2,n-1)]
    else:
        f.add(1)
        for y in ne[0]:f.add(-(y+1))
        swaps=[(i,i+1) for i in range(n-1)]
    for i,j in swaps:
        perm=[1+(v^((1<<i)|(1<<j)) if ((v>>i)^(v>>j))&1 else v) for v in range(N)]
        f.lex(perm)
    f.write(path)

def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()

if __name__=='__main__':
    root=pathlib.Path(sys.argv[1]);root.mkdir(parents=True,exist_ok=True)
    for k in (35,36,37):
        rows=profiles(k)
        print(k,rows)
        expect={35:set(),36:{(18,18,0,0)},37:{(19,18,0,0),(19,18,1,0)}}[k]
        assert {r[:4] for r in rows}==expect
    for k,mode,a,b,i in [(36,'p3',18,18,0),(37,'p3',19,18,0),(37,'iso',19,18,1)]:
        path=root/f'lic-8-{k}-{mode}-{a}-{b}-{i}.cnf'
        lic(8,k,path,mode,a,b,i)
        print(path.name,sha(path),flush=True)
        if len(sys.argv)==4:
            proof=path.with_suffix('.cnf.lratb')
            r=subprocess.run([sys.argv[2],'--lrat',str(path),str(proof)])
            assert r.returncode==20,r.returncode
            print(proof.name,sha(proof),flush=True)
            subprocess.run([sys.argv[3],'--run',str(HERE/'q7-lrat-check-agent17.lean'),str(path),str(proof)],check=True)
