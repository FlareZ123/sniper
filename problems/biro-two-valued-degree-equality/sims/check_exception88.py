from math import isqrt

def prime(p):
    return p>1 and all(p%d for d in range(2,isqrt(p)+1))

def trial(e):
    p=9*e+5
    n=e+1
    inv=lambda a:pow(a%p,-1,p)
    s=[1]
    for j in range(1,n+5):
        s.append(s[-1]*(inv(2)-(j-1))*inv(j)%p)
    C=s[n]
    z=(C-inv(2*n))%p
    d=[-inv(2*n)]+[-s[n+j] for j in range(1,5)]
    SD=[sum(s[i]*d[j-i] for i in range(j+1))%p for j in range(5)]
    E=[(-2*(n*SD[j]+(n-1)*(SD[j-1] if j else 0))+2*s[j]
        -(3 if j in [0,1] else 0)-2*(2*n-1)*z*(s[j-1] if j else 0))%p
        for j in range(5)]
    assert E[0]==0
    assert E[3]==(-3836*C+39897)*inv(106392)%p
    assert E[4]==(2716*C-27621)*inv(130944)%p
    assert E[3] or E[4]
    return E[3],E[4]

count=0
for e in range(4,2000,2):
    if prime(9*e+5):
        trial(e)
        count+=1
assert count==343
print(count,"actual characteristic recurrence tests PASS")
