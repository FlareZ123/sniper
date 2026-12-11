from fractions import Fraction as F

def index(a,p,l):
    # clique root 0, a-1 other clique vertices, p path vertices, l leaves at path end
    assert a>=1 and p>=0 and l>=0 and (p>0 or l==0)
    n=a+p+l
    if n==1:return F(0)
    d=[a-1+(p>0)]+[a-1]*(a-1)+[2]*(max(0,p-1))+([1+l] if p else [])+[1]*l
    def R(u,v):
        if u<a and v<a:return F(2,a)
        if u<a:return F(2,a)*(u!=0)+(v-a+1 if v<a+p else p+1)
        if v<a+p:return F(v-u)
        if u<a+p:return F(p-(u-a+1)+1)
        return F(2)
    return sum(((F(d[u],d[v])+F(d[v],d[u]))*R(u,v) for u in range(n) for v in range(u+1,n)),F(0))

if __name__=='__main__':
    for k in range(1,11):
        n=6*k;v=index(3*k,2*k,k);m,s=max((index(a,n-a,0),a) for a in range(1,n+1))
        print(n,v,m,s,v-m,float(v/n**4))
        if k==3:
            assert v==F(851201,324) and m==F(195203,81) and s==9 and v-m==F(869,4)
