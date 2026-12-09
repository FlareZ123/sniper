"""Exact certificate for universal 25/6-strong rectangle inequalities."""
from fractions import Fraction as F

def total(k,a,b):
    # q=b/a, E=sum i^2-sum i*pi(i); common denominator evaluation.
    w=[[a**(i*j)*b**(i*(k-1-j)) for j in range(k)] for i in range(k)]
    size=1<<k; full=size-1
    p=[0]*size; d=[0]*size;p[0]=d[0]=1
    for mask in range(full):
        i=mask.bit_count(); rem=full^mask
        while rem:
            bit=rem&-rem; rem-=bit;j=bit.bit_length()-1
            new=mask|bit;wij=w[i][j]
            p[new]+=p[mask]*wij
            d[new]+=(-1 if (mask>>(j+1)).bit_count()%2 else 1)*d[mask]*wij
    den=a**sum(i*i for i in range(k))*b**sum(i*(k-1-i) for i in range(k))
    return F(p[-1],den),F(d[-1],den)

def certify(a=25,b=6,N=15,alpha=F(1,2)):
    q=F(b,a); A=[F(1)]; B=[F(1)]; C=[F(0)]; S=[F(0)];neg=[]
    for k in range(1,N+1):
        p,d=total(k,a,b); A.append(p);B.append(d)
        C.append(p-sum(C[j]*A[k-j] for j in range(1,k)))
        S.append(d-sum(S[j]*B[k-j] for j in range(1,k)))
        cn=(C[k]-S[k])/2
        assert cn>=0
        if k>=2 and k!=3:neg.append(cn/alpha**(k-1))
        print(k,float(cn/alpha**(k-1)),flush=True)
    t=F(3,4)
    H=sum(t**(j*(j+1)//2) for j in range(5))+t**15/(1-t**6)
    assert H<F(5,2)
    ratio=q*q*F(5,2)/(t*t*alpha)
    tail=alpha*(t/q)**3*ratio**(N+1)/(1-ratio)
    partial=sum(neg); print('partial',float(partial),'tail',float(tail),'sum',float(partial+tail),flush=True)
    assert ratio<1 and partial+tail<=1-alpha
    assert partial < F(497,1000) and tail < F(1,1000)
    return partial,tail

if __name__=='__main__':certify()
