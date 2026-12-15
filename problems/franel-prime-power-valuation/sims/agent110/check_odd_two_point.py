from math import comb
count=0
for p in (3,5,7,11,13):
    for q in (1,2,3):
        row=[(-1)**k*comb(p**q-1,k) for k in range(p**q)]
        def phi(r):
            if p>3:
                return -(r-1)*(1+r*p+r*r*p*p) if q==1 else -(r-1)*(1+r*p*p) if q==2 else -(r-1)
            return -(r-1)+3*r*(r-1)*((3 if q==1 else 5)-r)//2
        for T in (0,1,2,3,7):
            for h in (1,2,p,p*p,p+1,2*p):
                m=0;z=h
                while z%p==0:z//=p;m+=1
                R=T+h;mod=p**(m+q+(3 if p>3 else 2))
                r=sum(pow(b,R,mod)-pow(b,T,mod) for b in row)%mod
                e=(p**q*(phi(R)-phi(T)))%mod
                assert r==e,(p,q,R,T,r,e)
                count+=1
print('higher two-point cases',count)
