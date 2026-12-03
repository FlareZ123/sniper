#!/usr/bin/env python3
"""Exact Gaussian-integer certificates for the orthogonal-basis cutoff."""
def add(a,b): return (a[0]+b[0],a[1]+b[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def cj(a): return (a[0],-a[1])
def gs(xs):
    s=(0,0)
    for x in xs: s=add(s,x)
    return s
def gram(V):
    return [[gs(mul(cj(x),y) for x,y in zip(v,w)) for w in V] for v in V]
def rooted_exact(K,root,others):
    d=len(others); L=1<<d; DP=[None]*L; C=[0]*L
    DP[0]=[None]*d; C[0]=K[root][root][0]
    for m in range(1,L):
        ar=[None]*d; s=(0,0); rem=m
        while rem:
            bit=rem&-rem; rem^=bit; j=bit.bit_length()-1
            if m==bit: a=K[root][others[j]]
            else:
                mm=m^bit; rr=mm; a=(0,0)
                while rr:
                    bb=rr&-rr; rr^=bb; k=bb.bit_length()-1
                    a=add(a,mul(DP[mm][k],K[others[k]][others[j]]))
            ar[j]=a; s=add(s,mul(a,K[others[j]][root]))
        assert s[1]==0
        DP[m]=ar; C[m]=s[0]
    return C
ws={
3:[(2,1),(2,-1),(1,0)],
4:[(10,0),(19,17),(26,0),(1,0)],
5:[(10,0),(5,-10),(-2,-2),(-26,-1),(0,1)],
6:[(50,0),(-4,9),(-3,-8),(11,-6),(1,9),(-43,-24)],
}
expected={3:(35,20,15,-76),4:(135,72,63,-327484999872),
          5:(527,272,255,-892901498408),6:(2079,1056,1023,-159948119255593676712)}
def main():
    V=[[(1,0),(0,0)],[(0,0),(1,0)],[(1,0),(1,0)],[(1,0),(-1,0)]]
    K=gram(V)
    for a in range(4):
        C=rooted_exact(K,a,[i for i in range(4) if i!=a])
        assert all(x>=0 for x in C[:-1]) and C[-1]==-2
    print("r 2 full -2; all proper nonnegative")
    for r,w in ws.items():
        V=[[(int(i==j),0) for j in range(r)] for i in range(r)]
        V += [w[-i:]+w[:-i] for i in range(r)]
        K=gram(V)
        assert all(K[i][j]==K[(i+1)%r if i<r else r+(i-r+1)%r][(j+1)%r if j<r else r+(j-r+1)%r] for i in range(2*r) for j in range(2*r))
        A=rooted_exact(K,0,list(range(1,2*r)))
        B=rooted_exact(K,r,list(range(r+1,2*r)))
        proper=A[:-1]+B
        assert min(proper)>=0 and A[-1]<0
        result=(len(proper),sum(x>0 for x in proper),sum(x==0 for x in proper),A[-1])
        assert result==expected[r],(r,result)
        print("r",r,"proper",result[0],"positive",result[1],"zero",result[2],"full",result[3])
if __name__=="__main__": main()
