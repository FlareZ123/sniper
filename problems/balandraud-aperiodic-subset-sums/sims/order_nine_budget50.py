from math import isqrt


def F(m):
    return 1+(m+1)**2//4


def Q(c,b):
    t,r=divmod(c,b)
    return 1+(b-r)*(F(t)-1)+r*(F(t+1)-1)


def oddceil(n):
    return n if n%2 else n+1


def check(t):
    cases=[]
    for m in range(47,4*t):
        upper=2*F(m)-2
        for h in range(9,upper//3+1,18):
            q0=oddceil(max(3,(1127+h-1)//h,F(m-1)//h+1))
            for a in range(isqrt(4*(h-1)-1)):
                c=max(0,m-a-t)
                e=min(1,c)
                z=max(Q(c,h//3+1),Q(c-e,h//3)+e)
                q=oddceil(max(q0,z+1))
                hi=min(upper//h,(F(m)-1)//F(a))
                if q<=hi:
                    margin=q*F(a)+(h-F(a))*z-F(m)
                    cases.append((margin,m,h,a,q,z))
    return cases


if __name__=='__main__':
    rows=check(23)
    print(len(rows), min(rows),sum(r[0]<0 for r in rows))
    assert len(rows)==844 and min(r[0] for r in rows)==14
    bad=[r for r in check(24) if r[0]<0]
    print('24-term relaxation failures:',bad)
    assert len(bad)==3
