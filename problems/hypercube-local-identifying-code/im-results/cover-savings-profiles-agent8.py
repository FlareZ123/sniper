"""Exact profile sieve for LICs, including isolate covering savings."""
def F(s):
    if s<=1: return 0
    if s==4: return 8
    return 1+s*(s-1)//2

def O(n,s,r):
    if not s: return 0
    assert r>=0
    lo=max((n*s+1)//2, n*s-min(F(s),n*r))
    if n%2==0 and s<n: lo=max(lo,(n*(s+1)+1)//2)
    return lo

def profiles(n,k,K):
    N=2**(n-1); D3=(3*n-2)*k-6*N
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
                    rp=ip-max(0,K-b); rq=iq-max(0,K-a)
                    op=O(n,iq,rq); oq=O(n,ip,rp)
                    if P<op or Q<oq: continue
                    if 3*(op+oq)+4*l-5*i>D3: continue
                    delta=2*min(Q,(D3-4*l+5*i)//3-op)-n*ip
                    out.append((i,t,l,ip,iq,a,b,P,Q,op,oq,rp,rq,delta))
    return out

if __name__=="__main__":
    for k in range(110,117):
        p=profiles(10,k,62)
        print(k,len(p))
        if k<116: assert not p
        else:
            assert len(p)==7
            for row in p: print(row)
            assert sorted((x[3],x[11],x[-1]) for x in p)==sorted([
                (12,6,4),(13,6,12),(14,6,20),(14,7,2),
                (15,7,10),(16,8,0),(16,8,4)])
