#!/usr/bin/env python3
# Exact ramified block equation lift, e=3, d<=8. Arithmetic over Z/3^n.
from itertools import product

# Complete Gaussian elimination over F_3.
def solve_all(cols,rhs):
    n=len(cols)
    mat=[[col[i]%3 for col in cols]+[v%3] for i,v in enumerate(rhs)]
    piv=[];k=0
    for j in range(n):
        rows=[i for i in range(k,len(mat)) if mat[i][j]]
        if not rows:continue
        i=rows[0];mat[k],mat[i]=mat[i],mat[k]
        mat[k]=[(x*mat[k][j])%3 for x in mat[k]]
        for i in range(len(mat)):
            if i==k:continue
            v=mat[i][j]
            mat[i]=[(a-v*b)%3 for a,b in zip(mat[i],mat[k])]
        piv.append(j);k+=1
    if any(not any(row[:-1]) and row[-1] for row in mat):return
    free=[j for j in range(n) if j not in piv]
    for vs in product(range(3),repeat=len(free)):
        x=[0]*n
        for j,v in zip(free,vs):x[j]=v
        for j,row in zip(piv,mat):x[j]=(row[-1]-sum(row[l]*x[l] for l in free))%3
        yield x

def solve_linear(cols,rhs):
    n=len(cols)
    mat=[[col[i]%3 for col in cols]+[v%3] for i,v in enumerate(rhs)]
    piv=[];k=0
    for j in range(n):
        rows=[i for i in range(k,len(mat)) if mat[i][j]]
        if not rows:continue
        i=rows[0];mat[k],mat[i]=mat[i],mat[k]
        mat[k]=[(x*mat[k][j])%3 for x in mat[k]]
        for i in range(len(mat)):
            if i==k:continue
            v=mat[i][j]
            mat[i]=[(a-v*b)%3 for a,b in zip(mat[i],mat[k])]
        piv.append(j);k+=1
    if any(not any(row[:-1]) and row[-1] for row in mat):return None
    x=[0]*n
    for j,row in zip(piv,mat):x[j]=row[-1]
    return x,n-len(piv)



# Integer polynomials, trailing zeros permitted.
def add(*ps):
    z=[0]*max(map(len,ps),default=1)
    for p in ps:
        for i,v in enumerate(p):z[i]+=v
    return z

def mul(*ps):
    z=[1]
    for p in ps:
        c=[0]*(len(z)+len(p)-1)
        for i,x in enumerate(z):
            for j,y in enumerate(p):c[i+j]+=x*y
        z=c
    return z

def sc(p,x):return [v*x for v in p]
def shift(p,k):return [0]*k+list(p)
def at(p,i):return p[i] if i<len(p) else 0

def equations(B,D,E,w,k):
    # F0: cubic exponent residue zero. Fk,Fj: divide by 3*pi and 3*pi^2.
    F0=[];Fk=[];Fj=[];G0=[];Gk=[];Gj=[]
    for b,d,e,wt in zip(B,D,E,w):
        F0=add(F0,mul(b,b,b),sc(shift(mul(d,d,d),k),3),sc(shift(mul(e,e,e),3-k),9),sc(shift(mul(b,d,e),1),18))
        Fk=add(Fk,mul(b,b,d),sc(shift(mul(b,e,e),2-k),3),sc(shift(mul(d,d,e),1),3))
        Fj=add(Fj,mul(b,b,e),shift(mul(b,d,d),k-1),sc(shift(mul(d,e,e),1),3))
        G0=add(G0,sc(add(mul(b,b),sc(shift(mul(d,e),1),6)),wt))
        Gk=add(Gk,sc(add(sc(mul(b,d),2),sc(shift(mul(e,e),2-k),3)),wt))
        Gj=add(Gj,sc(add(sc(mul(b,e),2),shift(mul(d,d),k-1)),wt))
    return [F0,Fk,Fj,G0,Gk,Gj]

def reqs(k,degree):
    # Include every potentially nonzero coefficient, beyond maximal degrees.
    # First equation divisible by 9 at residue stage, by 27 after lift.
    # Others divisible by 3 at residue stage, by 9 after lift.
    return [(e,j,9 if e==0 else 3) for e in range(6) for j in range(0,3*degree+7) if not (j==0 and (e==0 or e==1 and k==1 or e==2 and k==2))]

def vector(eq,req):return [at(eq[e],j) for e,j,_ in req]

def pack(B,D,E,w):return [v for group in (B,D,E) for p in group for v in p]+list(w[1:])
def unpack(x,db,dd,de):
    out=[];p=0
    for n in (db+1,dd+1,de+1):
        out.append([x[p+i*n:p+(i+1)*n] for i in range(4)]);p+=4*n
    out.append([1]+x[p:]);return out

def lift_test(B,D,E,w,k,d):
    db=d//3;dd=(d-k)//3;de=(d-(3-k))//3
    B=[list(p)+[0]*(db+1-len(p)) for p in B];D=[list(p)+[0]*(dd+1-len(p)) for p in D];E=[list(p)+[0]*(de+1-len(p)) for p in E]
    x=pack(B,D,E,w);req=reqs(k,db+1)
    base=vector(equations(B,D,E,w,k),req)
    if any(v%div for v,(_,_,div) in zip(base,req)):
        raise ValueError('bad residue',[(r,v) for r,v in zip(req,base) if v%r[2]])
    rhs=[(-v//div)%3 for v,(_,_,div) in zip(base,req)]
    cols=[]
    for i in range(len(x)):
        y=x[:];y[i]+=3
        vals=vector(equations(*unpack(y,db,dd,de),k),req)
        diff=[v-u for v,u in zip(vals,base)]
        assert all(v%div==0 for v,(_,_,div) in zip(diff,req))
        cols.append([(v//div)%3 for v,(_,_,div) in zip(diff,req)])
    sol=solve_linear(cols,rhs)
    return sol

def canonical(k,d):
    if k==1:
        B=[[1,2,1],[1,2,1],[1,2,2],[1,0,2]]
        ds=[[[ (s+1)%3,(s+1)%3,(1-s)%3],[(s+1)%3,(s+1)%3,(1-s)%3],[s,2*s%3,s],[1,(2-s)%3,(1+s)%3]] for s in range(3)]
    else:
        B=[[1,2,0],[1,2,0],[1,2,1],[1,0,2]]
        ds=[[[0,0,0],[0,0,0],[2,2,2],[1,2,1]]]
    for D in ds:
        # B1 and B2 equal. Solve for E=(p,p,q,r), each degree <=de.
        de=(d-(3-k))//3
        # G_j=0 implies E1=E2, since D1=D2. F_j can have constant if k=2.
        cols=[];N=3*d+3
        for i in range(3):
            for j in range(de+1):
                b=B[[0,2,3][i]];p=sc(shift(mul(b,b),j),2 if i==0 else 1);cols.append([at(p,l)%3 for l in range(N)])
        rhs=sc(shift(add(*(mul(b,h,h) for b,h in zip(B,D))),k-1),-1)
        for a in range(3) if k==2 else (0,):
            rr=add(rhs,[a]);rr=[at(rr,l)%3 for l in range(N)]
            for sol in solve_all(cols,rr):
                P,Q,R=[sol[i*(de+1):(i+1)*(de+1)] for i in range(3)];E=[P,P,Q,R]
                yield B,D,E,[1,2,0,0]

if __name__ == '__main__':
    expected={1:(27,0),2:(27,9)}
    for k in (1,2):
        n=surv=0
        for B,D,E,w in canonical(k,8):
            n+=1
            ans=lift_test(B,D,E,w,k,8)
            if ans is not None:
                surv+=1
                assert k==2 and E[0][2]==E[1][2]==1
                # Explicitly verify the reconstructed lift at the required precision.
                delta,free=ans
                X=pack(B,D,E,w)
                lifted=unpack([a+3*b for a,b in zip(X,delta)],2,2,2)
                req=reqs(k,3)
                assert all(v%(3*q)==0 for v,(_,_,q) in zip(vector(equations(*lifted,k),req),req))
        print(f'k={k}: {n} second-correction residues, {surv} next-digit survivors')
        assert (n,surv)==expected[k]
    print('All degree-eight next-digit assertions verified.')
