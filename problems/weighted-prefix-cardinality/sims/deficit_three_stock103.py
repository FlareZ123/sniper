"""Exact first-deficit-three early-stock replay, standard library + g++17."""
from itertools import product, combinations
from functools import lru_cache
from collections import Counter
from math import comb
from pathlib import Path
import tempfile, subprocess

@lru_cache(None)
def suffix(u,v):
    if u.startswith(v): return u[len(v):]
    if v.startswith(u): return v[len(u):]
    return None

def ud(code):
    seen=set(); queue=[]
    def add(s):
        if s is not None and s not in seen:
            seen.add(s); queue.append(s)
    for u,v in combinations(code,2): add(suffix(u,v))
    for u in queue:
        if not u:return False
        for v in code: add(suffix(u,v))
    return True

def skeletons():
    for c in range(1,4):
        for L in range(c//2+1):
            M='a'*L+'b'+'a'*(c-L)
            groups=[['a'*l+'b'+'a'*g+'b'+'a'*r
                     for l in range(4-g) for r in range(4-g-l)]
                    for g in range(c)]
            for ws in product(*groups):
                C=('a',M,*ws)
                if ud(C):
                    k=sum(w.count('a') for w in ws)-comb(c,2)
                    yield c,L,k,C

@lru_cache(None)
def g(r,k):
    if k<0:return 0
    if r==0:return 3**k
    return g(r,k-1)+g(r-1,k)

def coeff(i,j,k):
    return g(j-i,k) if i<j else 2**(i-j)*g(0,k-(i-j))

def target(C,S,j):
    return g(j,S)-sum(coeff(w.count('a'),j,S-w.count('b')) for w in C)+1

def main():
    sk=list(skeletons())
    assert Counter((c,L) for c,L,k,C in sk)=={(1,0):10,(2,0):60,(2,1):50,(3,0):180,(3,1):30}
    sk=[(c,L,k,C) for c,L,k,C in sk if k>=1]
    assert len(sk)==327
    with tempfile.TemporaryDirectory() as tmp:
        exe=str(Path(tmp)/'stock')
        subprocess.run(['g++','-O3','-std=c++17',str(Path(__file__).with_name('deficit_three_stock103.cpp')),'-o',exe],check=True)
        for S,q in [(4,2),(5,1)]:
            inp=''.join(' '.join(map(str,(S,3,target(C,S,3)-q*k,k-1,q,len(C),*C)))+'\n' for c,L,k,C in sk)
            lines=subprocess.check_output([exe],input=inp,text=True).splitlines()
            assert len(lines)==len(sk)
            for i,line in enumerate(lines,1):
                fields=line.split()
                assert len(fields)==5 and fields[0]=='PASS' and int(fields[1])==i,line
            print('PASS',S,q,len(lines),'pair tests',sum(int(l.split()[3]) for l in lines),'DFS',sum(int(l.split()[4]) for l in lines))

if __name__=='__main__':main()
