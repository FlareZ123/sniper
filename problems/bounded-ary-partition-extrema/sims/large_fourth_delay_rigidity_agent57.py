"""Exact endpoint witnesses for arbitrary-delay large fourth-start rigidity."""
from functools import lru_cache

def coefficient(L,U,n):
    @lru_cache(None)
    def b(m):
        if m<0:return 0
        if m==0:return 1
        return sum(s*b((m-t)//L) for t,s in U if t<=m and (m-t)%L==0)
    return b(n)

def endpoint_witness(L,h,a,b):
    E=L**h;q=E//L;m=q+1
    if h==2:
        if a<=L-3:
            eta=1 if b>1 else (2 if a==1 else a+2)
        elif a==L-2:
            eta=1 if b>1 else a+1
        elif b>2:eta=2
        else:eta=0;m=q+2
        w=L*eta
    else:
        if a<=L-3:eta=0
        elif a==L-2:eta=1 if b>1 else a
        else:eta=2 if b>2 else a
        w=L+eta*q
    return w+E*m

def main():
    count=0
    for L in range(7,19):
        for h in range(2,6):
            E=L**h
            for a in range(1,L):
                for b in range(1,a+1):
                    for d in range(1,b+1):
                        U=[(0,1),(L,1),(2*L,1),(E+L,-1),(E+2*L,-1),
                           (2*E+L,1),(2*E+2*L,1),(E+a,1),(E+L+b,1),(E+2*L+d,1)]
                        n=endpoint_witness(L,h,a,b)
                        assert coefficient(L,U,n)==-1,(L,h,a,b,d,n)
                        count+=1
    assert count==19100
    print("PASS",count,"exact endpoint negative witnesses")
if __name__=="__main__":main()
