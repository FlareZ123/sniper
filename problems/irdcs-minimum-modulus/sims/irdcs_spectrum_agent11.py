"""Independent CRT/count verifier and exact spectra. Requires C++ compiler, no packages."""
from pathlib import Path
from itertools import combinations, permutations
from math import gcd
import base64,zlib,hashlib,subprocess,tempfile,sys


def first(a,m,b,k):
    g=gcd(m,k)
    if (b-a)%g:return None
    u=k//g
    t=((b-a)//g*pow(m//g,-1,u))%u if u>1 else 0
    return (a+m*t-1)%(m*u)+1


def verify(n,classes,minimum=2,avoid3=False,all3=False,must=()):
    mod=[m for m,a in classes]
    assert len(mod)==len(set(mod)) and min(mod)>=minimum
    assert set(must)<=set(mod)
    assert not avoid3 or all(m%3 for m in mod)
    assert not all3 or all(m%3==0 for m in mod)
    for m,a in classes:assert 1<=a<=m and a+m<=n
    for (m,a),(k,b) in combinations(classes,2):
        x=first(a,m,b,k);assert x is None or x>n,(n,m,a,k,b,x)
    assert sum(1+(n-a)//m for m,a in classes)==n


def decode(n,word,**kw):
    out=[]
    for m in word:
        a=next(x for x in range(1,n+1) if all((x-b)%k for k,b in out))
        out.append((m,a))
    verify(n,out,**kw)
    return out


def seeds(path):
    blob=Path(path).read_bytes()
    assert hashlib.sha1(b'blob '+str(len(blob)).encode()+b'\0'+blob).hexdigest()=='8f151c8aeb0a1d8a33b73cd21cc7a3600c998946'
    data=zlib.decompress(base64.b64decode(blob));assert len(data)==5134 and data[-1]==0
    it=iter(data[:-1].split(b'\0'))
    A={n:decode(n,next(it),avoid3=True) for n in range(41,82)}
    P={}
    for n in range(43,129):
        a=decode(n,next(it),must=(2,)); b=decode(n,next(it),must=(3,));assert disjoint(a,b);P[n]=(a,b)
    S={n:decode(n,next(it),minimum=3,must=(3,6,9) if n>=25 else ()) for n in range(17,129)}
    assert next(it,None) is None
    return A,P,S


def disjoint(a,b):return set(m for m,r in a).isdisjoint(m for m,r in b)
def lift(C,k,r):return [(k*m,r+k*(a-1)) for m,a in C]


def reflect(n,c):return [(m,(n-a)%m+1) for m,a in c]
def labels(n,c):return [next(m for m,a in c if (x-a)%m==0) for x in range(1,n+1)]
def orient963(n,c):
    s=labels(n,c)
    if not any(s[i:i+3]==[9,6,3] for i in range(n-2)):c=reflect(n,c)
    s=labels(n,c);assert any(s[i:i+3]==[9,6,3] for i in range(n-2));return c


def shifted(n,c,shift):
    x=[(m,(a-shift-1)%m+1) for m,a in c]
    try:verify(n,x);return x
    except AssertionError:return None


def main(seedfile,cppfile):
    A,P,S=seeds(seedfile);print('325 exact seed covers PASS')
    for n in range(25,129):orient963(n,S[n])
    def avoid3(n):
        if n<=81:return A[n]
        return [(2,1)]+lift(avoid3(n//2),2,2)
    def all3(n):
        sizes=[(n-r)//3+1 for r in (1,2,3)]
        i,j=next((i,j) for i,j in combinations(range(3),2) if sizes[i]==sizes[j]);m=sizes[i]
        a,b=P[m] if m<=128 else (avoid3(m),all3(m))
        assert disjoint(a,b)
        return [(3,6-(i+1)-(j+1))]+lift(a,3,i+1)+lift(b,3,j+1)
    for n in range(129,1001):
        c=all3(n);verify(n,c,minimum=3,all3=True,must=(3,6,9));orient963(n,c)
    pairs={}
    for m in range(43,129):pairs[m,m]=P[m]
    for m in range(43,128):
        cand=[]
        for a,b in (P[m],P[m][::-1]):
            for k in (-1,0):
                x=shifted(m+1,b,k)
                if x is not None:cand.append((a,x))
        for a,b in (P[m+1],P[m+1][::-1]):
            for k in (0,1):
                x=shifted(m,a,k)
                if x is not None:cand.append((x,b))
        assert cand,m;pairs[m,m+1]=cand[0]
    for (n,m),(a,b) in pairs.items():
        verify(n,a);verify(m,b);assert disjoint(a,b)
    print('86 equal and 85 neighboring archival pairs PASS')
    with tempfile.TemporaryDirectory() as d:
        exe=str(Path(d)/'pair');subprocess.run(['g++','-O3','-std=c++17',str(cppfile),'-o',exe],check=True)
        cache={};nodes=[0,0];calls=[0,0]
        def pair(n,m,req=False):
            if min(n,m)<2:return None
            k=(n,m,req)
            if k in cache:return cache[k]
            lines=subprocess.check_output([exe,str(n),str(m)]+(['req'] if req else []),text=True).splitlines()
            status,count=lines[0].split();nodes[req]+=int(count);calls[req]+=1
            ans=None
            if status=='SAT':
                cs=[[],[]]
                for x in lines[1].split():
                    br,mod,r=map(int,x.split(','));cs[br].append((mod,r))
                verify(n,cs[0],must=(2,) if req else ());verify(m,cs[1],must=(3,) if req else ());assert disjoint(*cs);ans=tuple(cs)
            else:assert status=='UNSAT' and len(lines)==1
            cache[k]=ans;return ans
        pos=[]
        for n in range(2,86):
            a,b=n//2,(n+1)//2
            x=pair(a,b)
            if x:
                c=lift(x[0],2,2)+lift(x[1],2,1);verify(n,c,minimum=4);assert all(m%2==0 for m,r in c);pos.append(n)
        assert pos==list(range(66,72))+list(range(73,86)),pos
        for n in range(86,1001):
            a,b=n//2,(n+1)//2
            x=pairs[a,b] if n<=256 else (avoid3(a),all3(b))
            c=lift(x[0],2,2)+lift(x[1],2,1);verify(n,c,minimum=4);assert all(m%2==0 for m,r in c)
        print('all-even exact finite spectrum',pos,'calls/nodes',calls[0],nodes[0])
        pos=[]
        for n in range(3,129):
            sizes=[(n-r)//3+1 for r in (1,2,3)];found=False
            for i,j in permutations(range(3),2):
                k=3-i-j
                if sizes[k]<2:continue
                x=pair(sizes[i],sizes[j],True)
                if x:
                    c=[(3,k+1)]+lift(x[0],3,i+1)+lift(x[1],3,j+1)
                    verify(n,c,minimum=3,all3=True,must=(3,6,9));orient963(n,c);found=True;break
            if found:pos.append(n)
        assert pos==[118,119,127,128],pos
        print('all3+963 exact finite spectrum',pos,'calls/nodes',calls[1],nodes[1]);print('PASS')

if __name__=='__main__':
    main(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('seeds.b64'),Path(__file__).with_name('irdcs_pair_agent11.cpp'))
