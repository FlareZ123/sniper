"""Independent exact C22 reflection census. No third-party libraries."""
from itertools import product
from collections import Counter
from math import comb, factorial
P=11; R=39; N=comb(78,39)

def coeffs(B):
    F=[sum((-1)**i*comb(B,i)*comb(78-B,k-i) for i in range(max(0,k-(78-B)),min(B,k)+1))%P for k in range(R+1)]
    H={l:[(-2*pow(a,l-1,P)*pow(factorial(l),-1,P))%P if a%2 else 0 for a in range(R+1)] for l in range(1,10)}
    def mul(a,b):
        c=[0]*(R+1)
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b[:R+1-i]):
                    if y:c[i+j]=(c[i+j]+x*y)%P
        return c
    def part(k,lo=1):
        if k==0:yield ()
        for j in range(lo,k+1):
            for v in part(k-j,j):yield (j,)+v
    J={}
    for k in range(1,10,2):
        J[k]=[]
        for v in part(k):
            f=F[:]
            for l in v:f=mul(f,H[l])
            den=1
            for a in Counter(v).values():den=den*factorial(a)%P
            c=f[R]*factorial(k)*pow(den,-1,P)%P
            if c:J[k].append((c,v))
    return J

def ev(J,M,k):
    s=0
    for c,v in J[k]:
        for l in v:c=c*M[l]%P
        s+=c
    return s%P

def solve(J,M,k,l):
    M[l]=0;c=ev(J,M,k);M[l]=1;a=(ev(J,M,k)-c)%P
    assert a
    M[l]=-c*pow(a,-1,P)%P
    assert ev(J,M,k)==0

def inv_matrix(A):
    n=len(A);A=[list(a)+[int(i==j) for j in range(n)] for i,a in enumerate(A)]
    for j in range(n):
        k=next(k for k in range(j,n) if A[k][j]%P);A[k],A[j]=A[j],A[k]
        a=pow(A[j][j],-1,P);A[j]=[a*x%P for x in A[j]]
        for k in range(n):
            if k!=j:
                a=A[k][j];A[k]=[(x-a*y)%P for x,y in zip(A[k],A[j])]
    return [a[n:] for a in A]

C=[[2*pow(x,2*h,P)%P for x in range(1,6)] for h in range(1,6)]
Inv={h:inv_matrix([a[:h] for a in C[:h]]) for h in range(1,5)}

def normal(d):
    def val(i):return d[i-1] if i<=5 else -d[10-i]
    return all(d<=tuple(val(u*i%P) for i in range(1,6)) for u in range(2,P))

def roots(B):
    J=coeffs(B);count=Counter();out=set()
    assert dict((v,c) for c,v in J[1])==({(1,):4} if B==31 else {})
    for d in product(range(-3,4),repeat=5):
        if not any(d) or sum(map(abs,d))>(B-1)//2 or not normal(d):continue
        count['differences']+=1
        M=[0]*10
        for k in range(1,10,2):M[k]=2*sum(di*pow(i,k,P) for i,di in enumerate(d,1))%P
        jobs=[]
        if B==15:
            if M[1]:
                count['first odd 1']+=1
                for v in range(P):
                    T=M[:];T[2]=v
                    solve(J,T,5,4);solve(J,T,7,6);solve(J,T,9,8);jobs.append((4,T))
            elif M[3]:
                count['first odd 3']+=1
                T=M[:];solve(J,T,5,2);solve(J,T,7,4);solve(J,T,9,6);jobs.append((3,T))
            else:
                # With M1=M3=0, J5,J7,J9 force M5=M7=M9=0, impossible for d !=0.
                continue
        else:
            if M[1]:continue
            if M[3]:
                count['first odd 3']+=1
                T=M[:];solve(J,T,5,2);solve(J,T,7,4);solve(J,T,9,6);jobs.append((3,T))
            elif M[5]:continue
            elif M[7]:
                count['first odd 7']+=1
                T=M[:];solve(J,T,9,2);jobs.append((1,T))
            else:continue
        for h,T in jobs:
            count['linear systems']+=1
            for tail in product(*(range(abs(di),8-abs(di)) for di in d[h:])):
                rhs=[(T[2*i+2]-sum(C[i][j+h]*v for j,v in enumerate(tail)))%P for i in range(h)]
                k=tuple(sum(a*b for a,b in zip(row,rhs))%P for row in Inv[h])+tail
                if any(not abs(di)<=ki<=7-abs(di) for di,ki in zip(d,k)):continue
                b0=B-2*sum(k)
                if not 1<=b0<=7:continue
                b=(b0,)+tuple(ki+di for ki,di in zip(k,d))+tuple(ki-di for ki,di in zip(k[::-1],d[::-1]))
                assert sum(b)==B and all(0<=v<=7 for v in b[1:])
                actual=[sum(v*pow(x,i,P) for x,v in enumerate(b))%P for i in range(10)]
                assert all(ev(J,actual,k)==0 for k in range(1,10,2))
                out.add(b)
    count['survivors']=len(out)
    return sorted(out),count

def root_eval(b,q,w):
    assert pow(w,P,q)==1 and sum(pow(w,x,q) for x in range(P))%q==0
    f=[1]+[0]*R;used=0
    for x in range(P):
        for i in range(7+(x==0)):
            a=pow(w,x,q)*(-1 if i<b[x] else 1)%q
            used+=1
            for k in range(min(R,used),0,-1):f[k]=(f[k]+a*f[k-1])%q
    return f[R]

def canonical(b):
    return min(tuple(b[u*x%P] for x in range(P)) for u in range(1,P))

if __name__=='__main__':
    for B in (15,31):
        out,count=roots(B);can={canonical(b) for b in out}
        print(B,dict(count),'canonical',len(can))
        fs=[]
        for q in (23,67,89):
            w=next(w for w in range(2,q) if pow(w,P,q)==1 and sum(pow(w,x,q) for x in range(P))%q==0)
            out=[b for b in out if root_eval(b,q,w)==0];fs.append(len(out))
        print('roots pass',fs)
        assert not out
