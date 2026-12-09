from math import factorial, comb, prod

def check(m,a):
    k=m+a
    F=factorial(k-1)
    ts=[]
    for j in range(min(m,a+1)+1):
        if a+j==0:
            T=0
        else:
            T=F//factorial(a+j-1)*prod((a+j-2*t)*(a+j-2*t-1)+1 for t in range(j))
        ts.append(T)
        if 1<=j<=a:
            B=F*(a+j)//factorial(a-j)
            E=j*F//factorial(a-j+1)
            assert T-B>=E,(m,a,j,T,B,E)
            if j>=2: assert T-B>E
        elif j==a+1:
            assert T>=j*F
            if a>=1: assert T>j*F
    low=sum(comb(m,j)*T for j,T in enumerate(ts))
    chrom=sum(comb(m,j)*factorial(k)//factorial(a-j) for j in range(min(m,a)+1))
    assert low>=chrom,(m,a,low,chrom)
    if m>=2 and a>=1: assert low>chrom

if __name__=='__main__':
    n=0
    for m in range(1,101):
        for a in range(101):
            check(m,a);n+=1
    print(f'{n} exact (m,a) certificates PASS')
