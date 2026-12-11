"""Check adjacent-residue full odd and even character contrasts exactly."""
from math import comb


def C(n,k):
    return comb(n,k) if 0<=k<=n else 0


def weighted(p,J,t):
    return sum(J-r+1 for r in range(t,J+1,p))


def unweighted(p,J,t):
    return len(range(t,J+1,p))


def main():
    cells=0
    for p in (3,5,7,11,13,17,19,23,29,31):
        for g in (p+2,p*p,81,101,151):
            if g%2==0:
                continue
            for k in range(4,min(p*g-2,20*p)+1,2):
                s=(k-1)//p
                j=k//2
                a=sum((-1)**h*C(2*g,h)*(weighted(p,k-p*h,1)-weighted(p,k-p*h,2)) for h in range(s+1))
                assert a==(-1)**s*C(2*g-2,s),(p,g,k,a)
                b=sum((-1)**h*C(g,h)*(unweighted(p,j-p*h,(p+1)//2)-unweighted(p,j-p*h,1)) for h in range((j-1)//p+1))
                i=(j-1)//p
                rem=(j-1)%p
                assert b==(-1)**(i+1)*C(g-1,i)*(rem<(p-1)//2),(p,g,k,b)
                assert weighted(p,k,1)-weighted(p,k,2)==s+1
                assert abs(unweighted(p,j,(p+1)//2)-unweighted(p,j,1))<=1
                cells+=1
    print('exact adjacent-residue and signed full contrasts',cells,'PASS')


if __name__=='__main__':
    main()
