#!/usr/bin/env python3
"""Exact special-word certificates, Agent 14. No search needed."""
CERT={
4:(19,[2,2,1,2],[3,2,0],[5,6,8,9,11]),
5:(37,[0,1,3,1,1],[2,3,1],[9,14,17]),
6:(67,[3,0,3,1,1,3],[0,1,2],[3,19,33]),
7:(131,[3,0,3,1,1,3,2],[2,1,0],[35,52,62]),
8:(285,[3,0,3,1,1,3,2,2],[1,0,2],[4,18,62]),
9:(529,[3,0,3,1,1,3,2,2,3],[3,1,0],[23,31,62]),
10:(1033,[3,0,3,1,1,3,2,2,3,2],[1,0,3],[16,41,49]),
11:(2053,[3,0,3,1,1,3,2,2,3,2,0],[0,1,2],[3,14,17]),
}
def powers(s,poly):
    q=1<<s; a=1; out=[]
    for _ in range(q-1):
        out.append(a); a <<= 1
        if a&q: a ^= poly
    assert a==1 and set(out)==set(range(1,q))
    return out
def ell(x,cols):
    v=0
    for i,c in enumerate(cols):
        if x>>i&1: v ^= c
    return v
def check_windows(m,L,B):
    Q=len(L)
    assert len(B)==Q and set(L)==set(range(m))
    for h in range(Q):
        vals=[(B[(h-j)%Q]&(m-1)) ^ (L[h] if B[(h-j)%Q]&m else 0) for j in range(m)]
        assert len(set(vals))==m,(h,vals)
def reconstruct(s,poly,cols,init,z1):
    pw=powers(s,poly); Q=len(pw); m=4
    L=[ell(x,cols) for x in pw]; B=list(init); z1=set(z1)
    for h in range(Q):
        used={(b&3)^(L[h] if b&4 else 0) for b in B[-3:]}
        assert len(used)==3
        miss,=set(range(4))-used
        B.append(4|(miss^L[h]) if h in z1 else miss)
    assert B[-3:]==init
    B=B[3:];check_windows(m,L,B)
    return pw,B
def direct_group(s,poly,cols,B,pw):
    q=1<<s; Q=q-1; m=4
    U=[x for x in range(q) if ell(x,cols)==0]
    lift=[next(x for x in range(q) if ell(x,cols)==j) for j in range(m)]
    seen=bytearray(2*q*Q)
    for h in range(Q):
        for j in range(m):
            b=B[(h-j)%Q]; z=b//m; x=lift[b%m]
            for u in U:
                for e in range(2):
                    y=u^x^(pw[h] if e else 0)
                    idx=((h*2+(z^e))*q)+y
                    assert not seen[idx]
                    seen[idx]=1
    assert all(seen)
    return len(seen)
def analytic_abstract(s,k):
    m=1<<k; Q=(1<<s)-1; assert s>=m*(m-1)
    L=[0]*Q; B=[0]*Q; starts=set(range(0,m*(m-1),m)); count=0
    for h in range(Q):
        if h in starts: B[h]=m; count+=1
        else: B[h]=(h-count)%m
    for j in range(m-1):
        for t in range(m): L[j*m+t]=(t-j)%m
    check_windows(m,L,B)
if __name__=='__main__':
    for s,record in CERT.items():
        p,c,i,z=record; pw,B=reconstruct(s,p,c,i,z)
        n=direct_group(s,p,c,B,pw) if s<=8 else None
        print('PASS',s,'windows',len(B),'direct products',n)
    analytic_abstract(2,1);analytic_abstract(5,1);analytic_abstract(12,2)
    print('PASS analytic window formulas')
