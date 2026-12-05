"""Exact scalar certificate for the natural affine mixed quadratic root band.
Only bounded omitted-index patterns, not bounded moment-index Hankel tests.
The manuscript proves the large-rank estimates and the maximal-minor formulas.
"""
from fractions import Fraction as F
from math import lcm
from functools import lru_cache

N=80
u=[F(1)]
for j in range(1,N+1):u.append(u[-1]*F(2*j+1,2*j))
t=[v-1 for v in u]; d=[j-t[j] for j in range(N+1)]
w=[1/v for v in u]; de=[t[j+1]-t[j] for j in range(N)]
u2=[u[j]*(F(2*j,3)-t[j]) for j in range(N+1)]
S=[sum(w[:j+1]) for j in range(N+1)]
K=[sum(w[i]*t[i] for i in range(j+1)) for j in range(N+1)]
K2=[sum(w[i]*t[i]**2 for i in range(j+1)) for j in range(N+1)]
D=[sum(w[i]*d[i] for i in range(j+1)) for j in range(N+1)]
KD=[sum(w[i]*t[i]*d[i] for i in range(j+1)) for j in range(N+1)]
US=[sum(w[i]*u2[i] for i in range(j+1)) for j in range(N+1)]
for j in range(N+1):
    assert S[j]==2*(j+1)*w[j]-1 and K[j]==j+1-S[j]
    assert u2[j]==sum(w[i]*(t[j]-t[i])**2 for i in range(j))
    assert 0<=u2[j] and (j==0 or u2[j]>=u2[j-1])
for j in range(N):assert de[j]*S[j]==1-de[j]

# Three groups of formal variables: fixed scalars, left and right summation nodes.
# Degree <=3 before multiplying by the one or two delta weights.
class P(dict):
    @staticmethod
    def cast(x):return x if isinstance(x,P) else P({((),(),()):x}) if x else P()
    def __add__(a,b):
        c=P(a)
        for k,v in P.cast(b).items():
            c[k]=c.get(k,0)+v
            if not c[k]:del c[k]
        return c
    __radd__=__add__
    def __neg__(a):return P({k:-v for k,v in a.items()})
    def __sub__(a,b):return a+-P.cast(b)
    def __rsub__(a,b):return P.cast(b)+-a
    def __mul__(a,b):
        c=P()
        for k,v in a.items():
            for k2,v2 in P.cast(b).items():
                k3=tuple(tuple(sorted(x+y)) for x,y in zip(k,k2))
                c[k3]=c.get(k3,0)+v*v2
        return P({k:v for k,v in c.items() if v})
    __rmul__=__mul__

def sym(group,name):
    a=[(),(),()];a[group]=(name,);return P({tuple(a):1})

H0,Z0,U0,TH,HH=[sym(0,n) for n in ('H0','Z0','U0','TH','HH')]
arr={'T':[t[k]+t[k+1] for k in range(N)],
     'Z':[d[k]+d[k+1] for k in range(N)],
     'U':[u2[k]+u2[k+1] for k in range(N)],
     'S':S[:N],'K':K[:N],'K2':K2[:N],'D':D[:N],'KD':KD[:N],'US':US[:N]}
left={n:sym(1,n) for n in arr};right={n:sym(2,n) for n in arr}

def corner(pair):
    H=H0-left['T'];Z=Z0+left['Z'];U=U0-left['U']
    if pair:
        H-=right['T'];Z+=right['Z'];U-=right['U']
        s,k,k2,dd,kd,us=[right[n]-left[n] for n in ('S','K','K2','D','KD','US')]
        A=left['S']*right['K']-left['K']*right['S']
        A2=left['S']*right['K2']-left['K2']*right['S']
        B=left['S']*right['D']-left['D']*right['S']
    else:
        s,k,k2,dd,kd,us=[left[n] for n in ('S','K','K2','D','KD','US')]
        A=A2=B=0
    X=H*s+2*k
    Y=2*(1-H)*k-2*k2-3*(dd+A)+3*Z*s
    W=(H-1)*(dd+A)+2*kd+8*us+2*(H-1)*Z*s-5*Z*k+2*U*s+A2+6*B
    return (X,Y,W,s,-2*k,dd+A+2*Z*s,
            H*s+2*k,-2*H*k+2*k-2*k2+3*(Z*s-dd-A),s,-2*k)

def normalized(boundary):
    H=H0-left['T'];Z=Z0+left['Z'];U=U0-left['U'];s,k,k2,dd=[left[n] for n in ('S','K','K2','D')]
    X=3*H
    Y=H-6*H*s+6*k+18*Z
    W=2*H*s+8*H*(k+Z)+14*k+8*k2+(10-18*s)*Z+8*U-6*dd
    if boundary:W-=24*(TH*(s+1)-HH)
    return X,Y,W,P.cast(3),1-6*s,2*s+8*(k+Z),H,-H*s+k+3*Z

polys=[corner(False),corner(True),normalized(False),normalized(True)]
# All input rationals have denominators dividing L. Homogenize every term
# to total degree three (before weights); exact integer evaluation avoids gcds.
L=lcm(*(x.denominator for a in list(arr.values())+[de,t,d,u2] for x in a))
Lp=[L**j for j in range(4)]
def scale(x):
    y=x*L;assert y.denominator==1;return y.numerator
Iarr={k:[scale(x) for x in a] for k,a in arr.items()}; Ide=[scale(x) for x in de]
keys=sorted({k[i] for pp in polys for p in pp for k in p for i in (1,2)})
ki={k:i for i,k in enumerate(keys)}
pref=[]
for key in keys:
    a=[0]
    for i in range(N):
        v=Ide[i]
        for n in key:v*=Iarr[n][i]
        a.append(a[-1]+v)
    pref.append(a)

@lru_cache(None)
def moments(a,b):return tuple(p[b]-p[a] for p in pref)

def compilep(p):
    return [(v*Lp[3-sum(map(len,k))],k[0],ki[k[1]],ki[k[2]]) for k,v in p.items()]
compiled=[[compilep(p) for p in pp] for pp in polys]

def evaluate(which,miss):
    h,l=miss[:2];pair=which==1
    H0v=sum(miss)-(len(miss)-1)+sum(t[m] for m in miss)
    const={'H0':scale(H0v),'Z0':scale(-sum(d[m] for m in miss)),
           'U0':scale(sum(u2[m] for m in miss)), 'TH':scale(t[h]),'HH':h*L}
    a=moments(h,l);b=moments(l,miss[2]) if pair else None
    out=[]
    for p in compiled[which]:
        val=0
        for coeff,f,ii,jj in p:
            x=coeff*a[ii]
            if pair:x*=b[jj]
            else:assert keys[jj]==()
            for z in f:x*=const[z]
            val+=x
        out.append(val)
    return out

def verify():
    npos=0
    # Positive normalized columns: direct maximal-minor bound for r>=9,
    # exact exceptions checked here, including the output scaling budget, for r>=3.
    for r in range(3,9):
        C=F(r,6)+F(r*(r-1),8)
        for h in range(r+1):
            val=(C-d[h]/3)*(r*r+t[h])+(d[h]+u2[h])/3-F(3*(r+1),4)*d[h]
            assert val>=0,(r,h,val)
            npos+=1
    print('positive-column small-rank scalar cases',npos,flush=True)
    cnt=[0,0,0,0]
    for l in range(1,64):
        for h in range(l):
            r=max(l,3)
            for which in (2,3) if h else (2,):
                X,Y,W,Xg,Yg,Wg,X1,Y1=evaluate(which,(h,l))
                assert X1>=0 and X1*r+Y1>=0
                assert Xg>=0 and Xg*r*r+Yg*r+Wg>=0 and 2*Xg*r+Yg>=0
                assert X>=0 and X*r*r+Y*r+W>=0 and 2*X*r+Y>=0,(which,h,l,r)
                cnt[which]+=1
    print('normalized boundary polynomial cases',cnt[2:],flush=True)
    for l in range(1,N+1):
        for h in range(l):
            R=max(l-1,2)
            X,Y,W,Xg,Yg,Wg,X1,Y1,Xg1,Yg1=evaluate(0,(h,l))
            assert X1>=0 and X1*R+Y1>=0 and Xg1>=0 and Xg1*R+Yg1>=0
            assert Xg>=0 and (3*R*R+R)*Xg+6*(R+1)*Yg+4*Wg>=0 and (6*R+1)*Xg+6*Yg>=0
            assert X>=0 and (3*R*R+R)*X+6*(R+1)*Y+4*W>=0 and (6*R+1)*X+6*Y>=0,(0,h,l,R)
            cnt[0]+=1
    print('corner one-column polynomial cases',cnt[0],flush=True)
    for m in range(2,N+1):
        for l in range(1,m):
            for h in range(l):
                R=max(m-1,2)
                X,Y,W,Xg,Yg,Wg,X1,Y1,Xg1,Yg1=evaluate(1,(h,l,m))
                assert X1>=0 and X1*R+Y1>=0 and Xg1>=0 and Xg1*R+Yg1>=0
                assert Xg>=0 and (3*R*R+R)*Xg+6*(R+1)*Yg+4*Wg>=0 and (6*R+1)*Xg+6*Yg>=0
                assert X>=0 and (3*R*R+R)*X+6*(R+1)*Y+4*W>=0 and (6*R+1)*X+6*Y>=0,(1,h,l,m,R)
                cnt[1]+=1
        if m%20==0:print('corner two-column maximum omitted index',m,'cases',cnt[1],flush=True)
    print('PASS all polynomial certificates',cnt,flush=True)

if __name__=='__main__':verify()
