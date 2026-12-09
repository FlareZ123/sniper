#!/usr/bin/env python3
"""Exact certificate for 16 <= minimum irrational imaginary-root order <= 19.
Run from any directory with Python 3 and GNU C++17; requires the neighboring sources.
"""
from collections import Counter
from pathlib import Path
from tempfile import TemporaryDirectory
from subprocess import run, PIPE
from math import isqrt, comb
from minimum_imaginary import gcd_degree_Q

HERE = Path(__file__).resolve().parent


def replace_once(s, old, new):
    assert s.count(old) == 1, old
    return s.replace(old, new)


def make_sources(tmp):
    s = (HERE / 'classify_vectors.cpp').read_text()
    s = replace_once(s, 'for(int h=1;h<=max(1,c3/n);h++){',
                     'for(int h=2;h<=max((n-5)*(n-6)/42+1,c3/n);h++){\n'
                     '  if(int(sqrt(h))*int(sqrt(h))==h)continue;')
    (tmp / 'irr_vectors.cpp').write_text(s)
    s = (HERE / 'classify_large.cpp').read_text()
    for old,new in [('int n=13,r,m,degree','int n,r,m,degree'),
                    ('Search(int r):r(r),m(n-r){}','Search(int n,int r):n(n),r(r),m(n-r){}'),
                    ('if(e>66)','if(e>C[n][2]-(n-1))'),
                    ('int main(){','int main(int argc,char**argv){int N=atoi(argv[1]);if(N!=14&&N!=15)abort();'),
                    ('for(int r=9;r<=13;r++){Search s(r);','for(int r=N-4;r<=N;r++){Search s(N,r);')]:
        s=replace_once(s,old,new)
    (tmp / 'irr_large.cpp').write_text(s)
    for name in ['irr_vectors','irr_large','vector9','vector10','root_search']:
        src = tmp / (name+'.cpp') if name in ['irr_vectors','irr_large'] else HERE / (name+'.cpp')
        run(['g++','-std=c++17','-O3',str(src),'-o',str(tmp/name)],check=True)


def invoke(tmp, name, *args):
    p=run([str(tmp/name),*map(str,args)],check=True,stdout=PIPE,stderr=PIPE,text=True)
    return p.stdout,p.stderr


def no_root(tmp,n,r,h,file='-'):
    out,err=invoke(tmp,'root_search',n,r,h,file)
    lines=out.splitlines()
    assert len(lines)==1 and lines[0].startswith(f'RESULT {n} {r} {h} ') and lines[0].endswith('roots=0'),out
    print(lines[0],flush=True)


def witness():
    n,r=19,10
    rows=[577,24,695,272,36,959,522,384,320]
    adj=[154,9,296,71,449,196,440,113,84]
    A=[0]*n
    for i in range(r):
        A[i]=(1<<r)-1-(1<<i)
    for j,a in enumerate(rows):
        for i in range(r):
            if a>>i&1:
                A[i]|=1<<(r+j)
                A[r+j]|=1<<i
    for j,a in enumerate(adj):
        A[r+j]|=a<<r
    assert all(not A[i]>>i&1 for i in range(n))
    assert all((A[i]>>j&1)==(A[j]>>i&1) for i in range(n) for j in range(n))
    c=[0]*(n+1);cl=bytearray(1<<n);cl[0]=1;c[0]=1
    for t in range(1,1<<n):
        j=(t&-t).bit_length()-1;u=t&(t-1)
        cl[t]=cl[u] and (A[j]&u)==u
        if cl[t]:c[t.bit_count()]+=1
    p=[1,19,93,207,356,449,392,232,89,20,2]
    assert c==p+[0]*(n+1-len(p))
    q=[1,19,91,169,174,111,44,10,1]
    assert all(p[k]==(q[k] if k<len(q) else 0)+2*(q[k-2] if 2<=k<len(q)+2 else 0) for k in range(len(p)))
    print('19-vertex witness:',p,flush=True)


def main():
    witness()
    with TemporaryDirectory() as d:
        tmp=Path(d);make_sources(tmp)
        for n in (14,15):
            out,err=invoke(tmp,'irr_vectors',n)
            count=Counter(tuple(map(int,l.split()[:4])) for l in out.splitlines())
            assert count=={(8,1,2,0):{14:216,15:18323}[n]},count
            p=tmp/f'vectors{n}.txt';p.write_text(out)
            print('r<=8 candidates',n,count,flush=True)
            no_root(tmp,n,8,2,p)
            out,err=invoke(tmp,'vector9',n)
            count=Counter();lines=[]
            for l in out.splitlines():
                z=l.split();assert z[0]=='R' and z[1]=='9',l
                count[int(z[2])]+=1
                lines.append(' '.join(['9','1',z[2],'0','1',str(n)]+z[3:]))
            assert 'cubic=0' in err and 'quadratic=0' in err,err
            assert count==({2:1513} if n==14 else {2:51177,3:1316}),count
            p=tmp/f'vectors9-{n}.txt';p.write_text('\n'.join(lines)+'\n')
            print('r=9 projected candidates',n,count,flush=True)
            for h in count:no_root(tmp,n,9,h,p)
            if n==15:
                out,err=invoke(tmp,'vector10',15)
                assert not out and all(f'degree{j}=0' in err for j in (2,3,4)),(out,err)
                for h in range(2,27):
                    if isqrt(h)**2!=h:no_root(tmp,15,10,h)
            out,err=invoke(tmp,'irr_large',n)
            totals=[];mod=0
            for l in out.splitlines():
                if l.startswith('MOD'):
                    r,*v=map(int,l.split()[1:]);assert len(v)==r+1
                    assert gcd_degree_Q(v[::2],v[1::2])==0,l
                    mod+=1
                else:totals.append(l)
            assert mod=={14:13,15:18}[n]
            assert len(totals)==5
            print('large r:',n,'modular false positives',mod,*totals,sep='\n',flush=True)
    print('CERTIFICATE PASSED: 16 <= minimum irrational imaginary-root order <= 19')


if __name__=='__main__':main()
