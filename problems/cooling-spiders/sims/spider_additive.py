"""Polynomial additive-one approximation for cooling spiders."""
from itertools import combinations_with_replacement

def states(lengths,c):
    S={(0,0)}
    for L in sorted(lengths):
        Q=set(S)
        for x,y in S:
            Q.add((max(x,(L+x+c)//2),y))
            Q.add((x,max(y,(L+y+c)//2)))
        S=Q
    return S

def bounds(L):
    P=B=0
    for c in (0,1):
        head=1-c
        P=max(P,head+max(x+y for x,y in states(L,c)))
        for i,k in enumerate(L):
            for x,y in states(L[:i]+L[i+1:],c):
                z=(k+y+c+1)//2
                if z>y and z>=1+c:
                    B=max(B,head+x+z)
    return P,max(P,B)

if __name__=='__main__':
    import argparse
    from spider_reduction import cooling
    ap=argparse.ArgumentParser()
    ap.add_argument('--max-length',type=int,default=6)
    ap.add_argument('--max-legs',type=int,default=6)
    a=ap.parse_args()
    count=manualgap=roundgap=0
    for m in range(2,a.max_legs+1):
        for L in combinations_with_replacement(range(1,a.max_length+1),m):
            P,B=bounds(L)
            C,M=cooling(L)
            assert P<=M<=P+1 and M<=B<=C<=B+1,(L,P,B,C,M)
            manualgap+=M>P;roundgap+=C>B;count+=1
        print(m,count,manualgap,roundgap,flush=True)
    print('PASS',count,manualgap,roundgap)
