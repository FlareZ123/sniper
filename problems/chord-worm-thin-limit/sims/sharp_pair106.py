from fractions import Fraction as F

def R2(r,s):
    """Sharp square of max(f(x)/r+f(y)/s), x>=r, y<=1-s."""
    a,b=1/r,1/s
    candidates=[]
    def val(x,y):
        return a*a*x+b*b*y+2*a*b*min(x,y)-(a*x+b*y)**2
    def edge(p,q):
        x,y=p;u,v=q
        z=a*(u-x)+b*(v-y)
        z2=z*z
        e0=val(*p);e1=val(*q)
        best=max(e0,e1)
        if z2:
            lam=(e1-e0+z2)/(2*z2)
            if 0<lam<1:best=max(best,val(x+lam*(u-x),y+lam*(v-y)))
        candidates.append(best)
    def split(p,q):
        d=p[0]-p[1];e=q[0]-q[1]
        if d*e<0:
            t=d/(d-e);m=tuple(x+t*(y-x) for x,y in zip(p,q));edge(p,m);edge(m,q)
        else:edge(p,q)
    v=[(r,F(0)),(F(1),F(0)),(F(1),1-s),(r,1-s)]
    for i in range(4):split(v[i],v[(i+1)%4])
    if r<=1-s:edge((r,r),(1-s,1-s))
    return max(candidates)

if __name__=='__main__':
    assert R2(F(4,5),F(1,10))==F(445,16)>F(45,4)
    assert R2(F(1,2),F(1,2))==4
