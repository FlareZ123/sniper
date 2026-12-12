from collections import defaultdict
from math import comb

def mul_add(dst, A, B):
    for (i,j), v in A.items():
        for (u,w), q in B.items():
            dst[i+u,j+w] += v*q

def formula(k,l,N):
    b=k+l
    C=[{}]
    for m in range(1,N+1):
        c={(0,0):comb(b*m,k*m)}
        c.update({(0,r):comb(b*m,k*m-r) for r in range(1,k*m+1)})
        c.update({(s,0):comb(b*m,l*m-s) for s in range(1,l*m+1)})
        C.append(c)
    W=[{(0,0):1}]
    for n in range(1,N+1):
        d=defaultdict(int)
        for m in range(1,n+1):mul_add(d,C[m],W[n-m])
        assert all(v%n==0 for v in d.values())
        W.append({ij:v//n for ij,v in d.items()})
    return W

def dp(k,l,n):
    q=([0]*k+[1]*l)*n
    qn=0
    d={(0,0,0):1}
    for t,b in enumerate(q):
        qn+=b
        e=defaultdict(int)
        for (h,i,j),v in d.items():
            if t-h<k*n:
                e[h,i,j+(h==0)] += v
            if h<qn and h<l*n:
                e[h+1,i+(b==1 and h==qn-1),j] += v
        d=e
    assert all(h==l*n for h,i,j in d)
    return {(i,j):v for (h,i,j),v in d.items()}

def shifted(T,k,l):
    d=defaultdict(int)
    for (i,j),v in T.items():
        assert i>=l and j>=k
        for a in range(i-l+1):
            for b in range(j-k+1):
                d[a,b]+=v*comb(i-l,a)*comb(j-k,b)
    return dict(d)

def rank_subset(k,l,n):
    q=([0]*k+[1]*l)*n
    cap=[]; t=0
    for b in q:
        t+=b;cap.append(t)
    D=defaultdict(int)
    for mask in range(1<<len(q)):
        rank=0
        for i,c in enumerate(cap):
            if (mask>>i)&1 and rank<c:rank+=1
        D[l*n-rank,mask.bit_count()-rank]+=1
    return dict(D)

def main():
    cases=0; rankcases=0
    for k in range(1,6):
        for l in range(1,6):
            W=formula(k,l,6)
            for n in range(1,8):
                T=dp(k,l,n)
                assert W[n-1]==shifted(T,k,l),(k,l,n)
                cases+=1
                if (k+l)*n<=16:
                    S=defaultdict(int)
                    for (i,j),v in T.items():
                        for a in range(i+1):
                            for b in range(j+1): S[a,b]+=v*comb(i,a)*comb(j,b)
                    assert dict(S)==rank_subset(k,l,n),(k,l,n)
                    rankcases+=1
    print('Exact bivariate DP comparisons:',cases)
    print('Independent exhaustive rank-subset comparisons:',rankcases)
    print('k=l=2 base counts:',[W[0,0] for W in formula(2,2,6)])
if __name__=='__main__':main()
