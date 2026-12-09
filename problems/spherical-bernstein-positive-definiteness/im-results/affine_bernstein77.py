from math import comb, pi

def scaled_Q(d,n,a,l):
    # n**l (d-1)_l Q_l(a/n), exact integer
    if l == 0: return 1
    p,q=1,(d-1)*a
    for k in range(1,l):
        p,q=q,(2*k+d-1)*a*q-k*(k+d-2)*n*n*p
    return q

def witness_degree(n):
    # approximate pi*n/2 with l = n+2 mod 4; floating choice affects only
    # the proposed index, and the reported coefficient sign is exact.
    return n+2+4*round((pi*n/2-n-2)/4)

def alternating(d,n,l):
    return sum((-1)**(n-j)*comb(n,j)*scaled_Q(d,n,2*j-n,l) for j in range(n+1))

if __name__=='__main__':
    assert alternating(2,4,6)<0
    for d in range(2,13):
        bad=[]
        for n in range(4,101):
            l=witness_degree(n)
            if alternating(d,n,l)>=0: bad.append(n)
        print(f'd={d}: exact negative witnesses on {97-len(bad)}/97 degrees; nonnegative degrees={bad}')
