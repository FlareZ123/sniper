from math import gcd

for q in range(6,500):
    phi=sum(gcd(j,q)==1 for j in range(1,q))
    m=sum(5*j<q and gcd(j,q)==1 for j in range(1,q))
    assert 8*m>=phi,(q,phi,m)
print("494 finite reduced-residue bounds PASS")
for t,h,p,expected in [(9,2,19,(18,18)),(14,3,29,(28,28)),(18,4,19,(54,36))]:
    g=next(g for g in range(2,p) if pow(g,t,p)==1 and all(pow(g,j,p)!=1 for j in range(1,t)))
    w=[[pow(g,i*j,p) for j in range(1,h+1)] for i in range(t)]
    n=pr=0
    for M in range(1<<t):
        S=[sum(w[i][j] for i in range(t) if M>>i&1)%p for j in range(h)]
        if any(S[:-1]) or not S[-1]: continue
        n+=1
        if any(t%d==0 and all((M>>i&1)==(M>>((i+d)%t)&1) for i in range(t)) for d in range(1,t)): continue
        pr+=1
    assert (n,pr)==expected,(t,h,p,n,pr)
    print(t,h,p,g,n,pr)
