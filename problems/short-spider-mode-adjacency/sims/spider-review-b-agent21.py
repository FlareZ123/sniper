from fractions import Fraction as Q
from math import comb

def families(limit):
    out=[]
    for hub in (0,1):
        a={(0,hub):[1]}
        fs=[]
        for l in range(1,limit+1):
            b={}
            for (p,q),f in a.items():
                for r in (0,1):
                    if p==q==r==1:continue
                    t=b.setdefault((q,r),[0]*(l+1))
                    for j,v in enumerate(f):t[j+r]+=v
            a=b
            u=[0]*(l+1)
            for (q,r),f in a.items():
                if q==r==1:continue
                for j,v in enumerate(f):u[j]+=v
            while len(u)>1 and u[-1]==0:u.pop()
            fs.append(u)
        out.append(fs)
    return out

def ex(z,terms=12):
    assert z>=0
    s=t=Q(1)
    for k in range(1,terms+1):
        t=t*z/k;s+=t
    return s

def ab(n,j):
    return 1-Q(n+1,(j+2)*(n-j)),1-Q(n+1,(j+3)*(n-j-1))

def bound(A,B,b,d):
    lam=1-(A+A*B)/2
    z=2+(lam-d)/b
    return 4*b*b*B/(A*(1-B)*ex(z))

def check():
    H,K=families(399)
    checks=0; maxima=[Q(0),Q(0)];where=[None,None]
    for typ,fs in enumerate((H,K)):
        for l,f in enumerate(fs,1):
            assert all(x>0 for x in f)
            for j in range(len(f)-1):
                e=Q((j+1)*f[j+1],f[j])-Q((j+2)*(f[j+2] if j+2<len(f) else 0),f[j+1])
                assert 0<=e<=Q(7,3),(typ,l,j,e)
                if e>maxima[typ]:maxima[typ]=e;where[typ]=l,j
                checks+=1
    assert checks==106267
    wc=(Q(0),None);nn=0
    for n in range(75,400):
        for j in range(max(2,3*(n+2)//11-1),(n-5)//2+1):
            A,B=ab(n,j);C=1+Q(7,3)*A*B
            b=2*C*(j+1)/((j-1)*(j+2));d=C/(j+2)
            x=bound(A,B,b,d);assert x<1,(n,j,x)
            if x>wc[0]:wc=(x,(n,j))
            nn+=1
    assert nn==17232
    print('Independent bit-DP local slope',checks,maxima,where,'scalar',nn,wc[1],float(wc[0]),flush=True)
    one=two=0;w1=w2=Q(0);cap=(0,49,45,41,38,34,30,27,23,23,19,16)
    for n in range(10,75):
        for j in range(max(2,3*(n+2)//11-1),(n-5)//2+1):
            A,B=ab(n,j);C=1+Q(7,3)*A*B;b=2*C/(j-1)
            F0=bound(A,B,b,Q(0))
            for h in range(1,n-j+1):
                if h<len(cap) and n<=cap[h]:continue
                v=F0*F0*Q(comb(n-h,j),comb(n,j));assert v<1,(n,j,h,v)
                w1=max(w1,v);one+=1
            for r in range(3,n//2+1):
                if n<=(60 if r==3 else 56):continue
                d=Q(1,2**r);v=bound(A,B,b*(1-d),d);assert v<1,(n,j,r,v)
                w2=max(w2,v);two+=1
    assert (one,two)==(17752,7722)
    print('Independent sparse inequalities',one,two,float(w1),float(w2),flush=True)
if __name__=='__main__':check()
