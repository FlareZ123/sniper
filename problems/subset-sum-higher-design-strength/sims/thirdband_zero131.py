"""Exact small-prime remainder for third-band zero complementary data."""
def run():
    profiles=mass=singular=0; survivors=[]
    for p in (7,11):
        for q in (5,7):
            if q>=p:continue
            for r in range(1,p):
                k=3*p+r; M=k//q
                S=M*(k+1)-q*M*(M+1)//2
                for T in range(p):
                    profiles+=1
                    if S%p:continue
                    mass+=1
                    z=[sum((T-s*y)%p<=r for s in (1,2,3)) for y in range(1,p)]
                    if len(set(z))!=1:continue
                    singular+=1
                    U=[sum(1 for i in range(q,k+1,q) for j in range(k-i+1)
                           if (i*x+j-T)%p==0) for x in range(p)]
                    print('singular survivor and exact vector:',p,q,r,T,U)
                    if len(set(U))==1:survivors.append((p,q,r,T))
    print('profiles:',profiles,'mass survivors:',mass,'singular survivors:',singular,'final:',survivors)
    assert not survivors
if __name__=='__main__':run()
