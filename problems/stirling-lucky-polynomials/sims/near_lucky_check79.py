from collections import Counter
from itertools import combinations
from math import comb
import subprocess, sys

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def near(w):
    n=len(w)//2
    return (len(w)==2*n and w.count('L')==n-1 and w.startswith('L') and not w.startswith('LXXL') and all(2+2*w[:i].count('L')-i>=0 for i in range(len(w)+1)))

def formula(n):
    return C(2*n-1,n-2)-C(2*n-1,n-3)-C(2*n-4,n-3)+C(2*n-4,n-4)

def all_a_first(w):
    if not w:return True
    if not w.startswith('L'):return False
    a=[len(s) for s in w[1:].split('L')]
    k=len(a)
    j=next((i for i,x in enumerate(a) if x),None)
    if j is None:return False
    d=[x%2 for x in a]
    if d[j]==0:d[j]=2
    if any(x>y for x,y in zip(d,a)):return False
    need=k-sum(d)
    if need<0 or need%2:return False
    for i in range(k-1,-1,-1):
        x=min(need,a[i]-d[i]);d[i]+=x;need-=x
    return need==0 and all(sum(d[:i+1])<=i+1 for i in range(k))

def color_step(C):
    D=set()
    for w in C:
        h=w.find('H');h=len(w) if h==-1 else h
        for i in range(len(w)+1):
            if i<=h:z=w[:i]+'LH'+w[i:]
            else:z=w[:h]+'U'+w[h+1:i]+'HH'+w[i:]
            D.add(z)
    return D

def mask(w):return w.replace('U','X').replace('H','X')

def stirling(n):
    if n==0:yield ()
    else:
        for p in stirling(n-1):
            for i in range(len(p)+1):yield p[:i]+(n,n)+p[i:]

def parking(p):
    n=len(p)//2; used=set(); colors=[]
    for a in p:
        x=a
        while x in used:x+=1
        assert x<=2*n
        colors.append('L' if x==a else 'U' if x<=n else 'H');used.add(x)
    return ''.join(colors)

def main():
    states={''}; restricted={''}
    for n in range(1,11):
        states=color_step(states)
        M={mask(w) for w in states}
        E=set()
        for w in restricted:
            h=w.find('H');h=len(w) if h==-1 else h
            for i in range(len(w)+1):
                if i<=h:
                    if 'U' not in w:E.add(w[:i]+'LH'+w[i:])
                else:E.add(w[:h]+'U'+w[h+1:i]+'HH'+w[i:])
        restricted=E
        R={mask(w) for w in E}
        assert R=={w for w in M if all_a_first(w)}
        if n<=7:assert states=={parking(p) for p in stirling(n)}
        if n>=2:
            expected=set()
            for L in combinations(range(2*n),n-1):
                S=set(L);w=''.join('L' if i in S else 'X' for i in range(2*n))
                if near(w):expected.add(w)
            observed={w for w in M if w.count('L')==n-1}
            assert observed==expected and len(observed)==formula(n)
            assert observed<=R
            print(n,len(states),len(M),len(R),len(observed),flush=True)
        else:print(n,len(states),len(M),len(R),flush=True)
    print('PASS: literal parking (n<=7); exact colored rewrites, near-max formula and all-A-first subclass (n<=10)')
if __name__=='__main__':main()
