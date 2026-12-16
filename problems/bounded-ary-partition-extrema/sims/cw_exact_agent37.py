"""Exact coefficient and maximum-witness replay; proof is analytic."""
def coeff(l,k,N):
    b=[1]
    for n in range(1,N):
        m,d=divmod(n,l)
        b.append(sum(b[m-j] for j in range((k-d)//l+1) if m-j>=0))
    return b

def predicted(l,k,m):
    q,r=divmod(k+1,l)
    if r==0:return q**(m-1)
    if r>q:return (q+1)**(m-1)
    a,b=1,q+1
    for _ in range(m-2):a,b=b,q*b+r*a
    return 1 if m==1 else b

def bvec_step(l,k,n,v,d):
    q,r=divmod(k+1,l);out=[]
    for i in range(len(v)):
        t,e=divmod(d-i,l)
        j=-t;s=(k-e)//l+1
        assert j>=0 and j+s<=len(v),(l,k,d,i,j,s,len(v))
        out.append(sum(v[j:j+s]))
    return l*n+d,out

def max_witness(l,k,m):
    q,r=divmod(k+1,l)
    if r==0:
        n=q-1;v=[1]*q
        for _ in range(m-1):n,v=bvec_step(l,k,n,v,q-1)
        return n,v[0]
    n=q;v=[1]*(q+1)
    for t in range(m-2):
        d=q if r>q else r if r<q else q-1 if t%2==0 else q
        n,v=bvec_step(l,k,n,v,d)
    if m==1:return n,1
    return n*l,sum(v)

def lower_witness(l,k,m):
    q,r=divmod(k+1,l);s=l-r
    P=R=1
    for _ in range(m-1):
        a=max(0,q-s);b=max(0,q+1-s)
        P,R=(q-a)*P+a*R,(q+1-b)*P+b*R
    return P

if __name__=='__main__':
    cnt=0;maxi=0;cases=0
    for l in range(2,17):
        for k in range(l-1,l*l):
            m=1
            while l**(m+1)<=10000:m+=1
            b=coeff(l,k,l**m)
            for a in range(1,m+1):
                p=predicted(l,k,a);n,w=max_witness(l,k,a)
                assert 0<=n<l**a and b[n]==w==p==max(b[:l**a])
                assert b[l**a-1]==lower_witness(l,k,a)
                cases+=1
            cnt+=len(b)
            for a in range(1,31):
                n,w=max_witness(l,k,a);assert w==predicted(l,k,a)
                maxi+=1
    print('PASS',cnt,'coefficients,',cases,'finite maxima and lower witnesses,',maxi,'witness recurrences through 30 digits')
