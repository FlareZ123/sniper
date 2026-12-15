"""Exact dual generation and replay for R6 actual-label purity.
Requires numpy and sympy. Modular elimination only chooses a candidate
row basis; the subsequent rational solve and every integer contraction
are checked exactly. --json PATH writes the ten sparse integer duals.
"""
import argparse
import itertools as I
import json
import math
import numpy as np
import sympy as S

E=(4,5,6,8); U=tuple(t for t in range(4,16) if t not in E)
Q=(7,9); NS=(1,1,1,2,1,2,1,2); TS=(4,4,5,5,6,6,8,8)
dot=lambda a,b:(a&b).bit_count()%2
D=tuple(3-sum(dot(w,t)*(1-2*(t in Q)) for t in U) for w in range(16))
TARGETS=[
 ('AAB',10,(0,0,0,2,1,0,0,0),-1),
 ('ABB',10,(0,0,1,0,0,2,0,0),-1),
 ('AAC',10,(0,0,0,2,0,0,1,0),-1),
 ('ABC',10,(0,0,1,0,1,0,1,0),0),
 ('ACC',10,(0,0,1,0,0,0,0,2),0),
 ('GAB',10,(1,0,1,0,1,0,0,0),0),
 ('GAC',10,(1,0,1,0,0,0,1,0),0),
 ('GAA',10,(1,0,0,2,0,0,0,0),0),
 ('M12_BCC',12,(0,0,0,0,1,0,0,2),-1),
 ('M12_ABC',12,(0,0,1,0,1,0,1,0),0),
]

def rref_mod(A,p):
    A=A.copy()%p; n,m=A.shape; k=0; piv=[]
    for j in range(m):
        ys=np.flatnonzero(A[k:,j])
        if len(ys)==0:continue
        i=k+ys[0]; A[[i,k]]=A[[k,i]]
        A[k]=A[k]*pow(int(A[k,j]),-1,p)%p
        ys=np.flatnonzero(A[:,j]); ys=ys[ys!=k]
        A[ys]=(A[ys]-A[ys,j,None]*A[k])%p
        piv.append(j); k+=1
        if k==n:break
    return A[:k],piv

def valid(k,x):
    s=x[0]+x[1]; c=x[2]+x[3]; d=x[4]+x[5]; e=x[6]+x[7]; j=d-c-2*e
    if j%2:return not (j==-9 and s==2 and k==1 or j==3 and s==0 and k==0)
    h=j//2
    return h>=s or h<=s-5 or k==(h+1)%2

def matrix():
    assert D==(3,2,0,1,0,1,-1,2,-2,1,3,0,3,0,2,1)
    xs=list(I.product(*(range(n+1) for n in NS)))
    rows=[]; rhs=[]
    for x in xs:
        for k in (0,1):
            if valid(k,x):
                rows.append((k,*x))
                rhs.append(int(k==0 and sum(x)==0)-int(k==1 and x==NS))
    cols=[(w,z) for w,n in enumerate(D) for z in xs if sum(z)<=n]
    A=np.array([[(-1)**(dot(w,4)*r[0]+sum(dot(w,t)*v for t,v in zip(TS[2:],r[3:])))*
                 math.prod(math.comb(a,h) for a,h in zip(r[1:],z))
                 for w,z in cols] for r in rows],dtype=np.int64)
    assert A.shape==(1354,511)
    return rows,rhs,cols,A

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--json')
    args=parser.parse_args()
    rows,b,cols,A=matrix()
    V=np.array([[8*int(w==m and z==q) for w,z in cols]
                for _,m,q,_ in TARGETS],dtype=np.int64).T
    _,P=rref_mod(np.column_stack([A.T,V]),101)
    assert max(P)<len(rows) and len(P)==453
    M=S.Matrix(np.column_stack([A.T[:,P],V]).tolist())
    RR,PP=M.rref()
    assert PP==tuple(range(len(P)))
    certs=[]
    for j,(name,m,z,rhs0) in enumerate(TARGETS):
        cc=[RR[i,len(P)+j] for i in range(len(P))]
        den=math.lcm(*(int(x.q) for x in cc))
        coef=[int(x*den) for x in cc]
        g=math.gcd(den,*coef); den//=g; coef=[x//g for x in coef]
        rhs=sum(a*b[i] for i,a in zip(P,coef))
        assert den in (1,2)
        assert all(sum(a*int(A[i,k]) for i,a in zip(P,coef))==den*int(V[k,j]) for k in range(len(cols)))
        assert rhs==den*rhs0
        terms=[[list(rows[i]),a] for i,a in zip(P,coef) if a]
        print(name,'PASS',len(terms),'integer terms; denominator',den,'rhs',rhs,flush=True)
        certs.append({'name':name,'mode':m,'target':list(z),'rhs':rhs,'den':den,'terms':terms})
    assert len(set(tuple(r) for c in certs for r,_ in c['terms']))==289
    if args.json:
        with open(args.json,'w') as f:
            json.dump({'ns':NS,'ts':TS,'degrees':D,'certificates':certs},f,separators=(',',':'))
    print('PASS-R6-ACTUAL-PURITY: 10 exact duals, 511 columns, 289 indexed support rows',flush=True)

if __name__=='__main__':main()
