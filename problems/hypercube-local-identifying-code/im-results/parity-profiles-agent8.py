"""Exact integer enumeration of necessary LIC profiles; no optimizer."""
from itertools import combinations

def M(s):
    if s <= 1: return 0
    if s == 4: return 8
    return 1+s*(s-1)//2

def O(n,s):
    if not s: return 0
    lo=max((n*s+1)//2, n*s-M(s))
    if n%2==0 and s<n: lo=max(lo,(n*(s+1)+1)//2)
    return lo

def profiles(n,k,K):
    N=2**(n-1)
    D3=(3*n-2)*k-6*N
    out=[]
    for i in range(k+1):
        if 2*D3<(3*n-10)*i: continue
        for t in range((k-i)//3+1):
            l=k-i-3*t
            if 2*D3<8*l+(3*n-10)*i: continue
            for ip in range(i+1):
                iq=i-ip
                for a in range(ip,k-iq+1):
                    b=k-a
                    if a<b: continue
                    ap=a-ip; bp=b-iq
                    if ap<t or bp<t: continue
                    if a+iq<K or b+ip<K: continue
                    if n%2 and ((n-1)*b+2*ip<N or (n-1)*a+2*iq<N): continue
                    P=(n-2)*bp+2*t+ip+n*iq-N
                    Q=(n-2)*ap+2*t+iq+n*ip-N
                    op,oq=O(n,iq),O(n,ip)
                    if P<op or Q<oq: continue
                    if 3*(op+oq)+4*l-5*i>D3: continue
                    out.append((i,t,l,ip,iq,a,b,P,Q,op,oq))
    return out

def check_lic(n,C):
    C=set(C)
    I=[C & ({v}|{v^(1<<j) for j in range(n)}) for v in range(1<<n)]
    return all(I) and all(I[v]!=I[v^(1<<j)] for v in range(1<<n) for j in range(n))

if __name__=="__main__":
    for n,K,ks in [(7,12,range(21,24)),(9,32,range(62,64)),(10,62,range(110,117))]:
        for k in ks:
            rows=profiles(n,k,K)
            print(n,k,len(rows))
            if n==7: print(rows)
            if n==7:
                assert all((b<=11 and ip<=2) or (b<=10 and ip<=4)
                           for i,t,l,ip,iq,a,b,P,Q,op,oq in rows)
            elif k<116:
                assert not rows
    C=[11,14,15,21,23,26,27,32,33,34,55,60,64,68,72,80,87,98,99,109,121,124,125,126]
    assert len(set(C))==24 and check_lic(7,C)
    print("Q7 witness: passed")
