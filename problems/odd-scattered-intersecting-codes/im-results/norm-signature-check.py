from itertools import product

def verify(q):
    # Prime fields only. The proof covers all prime powers.
    d = 4
    def D(v,w):
        x,y=v[-2:]; a,b=w[-2:]
        return ((pow(x,q-1,q)-pow(y,q-1,q))*a-pow(y,q-1,q)*b)%q
    def g(v,w):
        j=next(i for i,x in enumerate(v) if x)
        assert v[j]==1
        return (D(v,w)-w[j]*D(v,v)+(w[0] if j>0 else 0))%q
    n=0
    for i in range(d):
      for j in range(i+1,d):
        ui=[k for k in range(i+1,d) if k!=j]
        vi=list(range(j+1,d))
        for a in product(range(q),repeat=len(ui)):
          u=[0]*d;u[i]=1
          for k,vv in zip(ui,a):u[k]=vv
          for b in product(range(q),repeat=len(vi)):
            v=[0]*d;v[j]=1
            for k,vv in zip(vi,b):v[k]=vv
            P=[[(a+t*b)%q for a,b in zip(u,v)] for t in range(q)]+[v]
            gu=sum(g(z,u) for z in P)%q
            gv=sum(g(z,v) for z in P)%q
            assert gv==(-D(v,v))%q
            assert gu or gv, (q,u,v,gu,gv)
            n+=1
    assert n==(q*q+1)*(q*q+q+1)
    print(q,n,'PASS')
if __name__ == '__main__':
    for q in (2,3,5,7,11,13,17):verify(q)
