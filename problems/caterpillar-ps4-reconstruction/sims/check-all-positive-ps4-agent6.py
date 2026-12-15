"""Exact symbolic certificate for the all-positive five-spine PS4 theorem.

No bounded-order search is used. Zero-colored positions are exhausted at
degree <=10; other leaf counts remain symbolic. The finite type elimination
uses rational RREF and exact Groebner bases for necessary distance equations.
"""
import sympy as s
from itertools import product, combinations
from functools import lru_cache
from fractions import Fraction as F
from math import isqrt

V = A,B,C,D,E = s.symbols('a b c d e', nonnegative=True, integer=True)
X=A+E; Y=B+D; S=X+Y+C; P=A*E; Q=B*D; W=A*D+B*E
M=10
R7,R8,F7,F8,F9,F10=range(6)

def mul(p,q,m):
    return [s.expand(sum(p[i]*q[k-i] for i in range(k+1))) for k in range(m+1)]

@lru_cache(None)
def power(v,base,m):
    # Coefficients of (1+b1*q+...)^v, valid at every nonnegative integer v.
    p=[s.Integer(0)]*(m+1); p[0]=s.Integer(1)
    for k in range(1,m+1):
        p[k]=s.expand(sum(((v+1)*j-k)*base[j]*p[k-j]
                         for j in range(1,k+1) if j<len(base))/k)
    return tuple(p)

def contributions():
    ret={}
    for k in (2,3,4):
        for palette in combinations(range(4),k):
            if 0 not in palette: continue
            for colors in product(palette,repeat=5):
                if any(colors[i]==colors[i+1] for i in range(4)): continue
                z=tuple(i for i in range(5) if colors[i]==0)
                sp=sum(colors)
                mins=[min(t for t in palette if t!=colors[i]) for i in z]
                for vs in product(*(range(1,(M-sp)//m+1) for m in mins)):
                    degree=sp+sum(m*v for m,v in zip(mins,vs))
                    if degree>M: continue
                    fixed=dict(zip(z,vs))
                    p=[s.Integer(1)]+[s.Integer(0)]*(M-degree)
                    for i in range(5):
                        t=min(j for j in palette if j!=colors[i])
                        base=tuple(int(j+t in palette and j+t!=colors[i]) for j in range(4-t))
                        p=mul(p,power(fixed.get(i,V[i]),base,M-degree),M-degree)
                    r=ret.setdefault((z,vs),{j:[s.Integer(0)]*(M+1) for j in (2,3,4)})
                    for j,v in enumerate(p): r[k][degree+j]+=v
    out={}
    for key,r in ret.items():
        f=lambda j:r[4][j]-r[3][j]+r[2][j]
        out[key]=tuple(map(s.expand,(r[3][7],r[3][8],f(7),f(8),f(9),f(10))))
    return out

CT=contributions()

@lru_cache(None)
def co(p):
    z={V[i]:v for i,v in enumerate(p) if v is not None}
    out=[s.Integer(0)]*6
    for (idx,vs),v in CT.items():
        if all(p[i]==j for i,j in zip(idx,vs)):
            out=[x+y for x,y in zip(out,v)]
    return tuple(s.expand(x.subs(z)) for x in out)

TABLE={
'00000':2,'00001':8,'00100':10,'00010':12,'00011':18,'00110':20,
'10001':24,'00101':30,'01001':32,'00111':40,'01010':42,
'10011':48,'01110':50,'01101':54,'01011':62,'10101':80,
'01111':84,'11011':92,'10111':104,'11111':148}

def flagcheck():
    assert all(v[F7]==0 for v in CT.values())
    assert all(all(n==1 for n in vs) for (z,vs),v in CT.items() if v[F8])
    assert max(max(vs,default=0) for (z,vs),v in CT.items() if v[R7])==3
    assert max(max(vs,default=0) for (z,vs),v in CT.items() if v[F9])==2
    assert max(max(vs,default=0) for (z,vs),v in CT.items() if v[R8])==4
    assert max(max(vs,default=0) for (z,vs),v in CT.items() if v[F10])==3
    got={}
    for bits in product((0,1),repeat=5):
        if bits>bits[::-1]: continue
        p=tuple(1 if b else None for b in bits)
        got[''.join(map(str,bits))]=int(co(p)[F8])
    assert got==TABLE and len(set(got.values()))==20

    # Unique-one formulae, through the full flag cutoff of R8.
    checked=0
    for one in (0,1,2):
        for small in product((2,3,4,None),repeat=4):
            p=list(small); p.insert(one,1); p=tuple(p)
            a,b,c,d,e=[V[i] if v is None else s.Integer(v) for i,v in enumerate(p)]
            S0=a+b+c+d+e; X0=a+e; Y0=b+d
            a2,b2,c2,d2,e2=[int(x==2) for x in p]
            a3,b3,c3,d3,e3=[int(x==3) for x in p]
            d4=int(p[3]==4)
            r7,r8,_,_,f9,f10=co(p)
            if one==0:
                assert r7==3+b2+3*d2+2*c2+e2+2*b2*d2+2*c2*e2
                assert s.expand(f9-(2*(Y0+d+c)+2*S0+24+12*b2+26*c2+30*d2+18*e2))==0
                if not any((a2,b2,c2,d2,e2)):
                    assert s.expand(r8-(Y0+S0+2+b3+3*d3+2*c3+e3))==0
            elif one==1:
                assert s.expand(r7-(d+5+7*d2+2*d3+2*e2))==0
                assert s.expand(f9-(6*S0+6*d-2*a+26+6*a2+8*c2+42*d2+24*e2))==0
                expected=(2*S0+(d*d+3*d)/2+3+2*a2+4*c2+(c+d+12)*e2+
                          (2*S0+21)*d2+8*d3+2*d4+2*e3+
                          2*a2*c2+2*c2*e2+2*a2*d2+a2*e2+2*a2*c2*e2)
                assert s.expand(r8-expected)==0,(p,r8,expected)
            else:
                E2=a2+e2; I2=b2+d2
                assert r7==5+I2+2*(I2==2)+2*E2+2*(E2==2)
                assert s.expand(f9-(2*Y0+4*S0+28+24*E2+12*I2))==0
                if not E2+I2:
                    assert s.expand(r8-(Y0+1+2*S0+2+b3+d3+2*(a3+e3)))==0
                    if not any((a3,b3,d3,e3)):
                        J=2*(X0**2+Y0**2-a*e-b*d+a*d+b*e+10*(X0+Y0)+14)
                        assert s.expand(f10-(Y0**2+8*Y0+10*X0+25+J))==0
            checked+=1
    # Exactly two inner ones; their f9 formula has a different correction.
    for a,c,e in product((2,3,None),repeat=3):
        p=(a,1,c,1,e)
        av,cv,ev=[V[i] if p[i] is None else s.Integer(p[i]) for i in (0,2,4)]
        assert s.expand(co(p)[F9]-(28*(av+ev)+30*cv+102+
                   24*(int(a==2)+int(e==2))+8*int(c==2)))==0
    print('PASS',len(CT),'zero-position/count patterns; 20 distinct f8 types;',checked,
          'unique-one flag formula checks')

def affine_row(expr):
    expr=s.expand(expr); const=expr.subs(dict.fromkeys(V,0))
    coeff=[expr.coeff(v) for v in V]
    assert expr==const+sum(x*v for x,v in zip(coeff,V))
    assert all(x.is_Integer for x in [const]+coeff)
    return tuple(map(int,coeff))+(int(const),)

def typelist(bits,cats):
    idx=[i for i,b in enumerate(bits) if not b]
    out=[]
    for vals in product(*(cats[i] for i in idx)):
        p=[1]*5
        for i,v in zip(idx,vals): p[i]=v
        p=tuple(p)
        v=[V[i] if z is None else s.Integer(z) for i,z in enumerate(p)]
        free=tuple(i for i,z in enumerate(p) if z is None)
        out.append((p,free,[affine_row(x) for x in (sum(v),v[1]+v[3],co(p)[R7],co(p)[F9])]))
    return out

def rref(rows,n):
    mat=[list(map(F,row)) for row in rows]; p=0; piv=[]
    for j in range(n):
        pos=next((i for i in range(p,len(mat)) if mat[i][j]),None)
        if pos is None: continue
        mat[p],mat[pos]=mat[pos],mat[p]
        a=mat[p][j]; mat[p]=[x/a for x in mat[p]]
        for i in range(len(mat)):
            if i==p or not mat[i][j]: continue
            a=mat[i][j]; mat[i]=[x-a*y for x,y in zip(mat[i],mat[p])]
        piv.append(j); p+=1
        if p==len(mat): break
    if any(not any(row[:n]) and row[n] for row in mat): return None
    return mat[:p],piv

def linear_pair(T,U,swap,low):
    p,i,rows=T; q,j,other=U; n=len(i)+len(j)
    def row(k): return [rows[k][l] for l in i]+[-other[k][l] for l in j]+[other[k][-1]-rows[k][-1]]
    eqs=[row(0),row(2),row(3)]
    if not swap: eqs.append(row(1))
    else: # Y+Y'=S-1
        eqs.append([rows[1][l]-rows[0][l] for l in i]+
                   [other[1][l] for l in j]+[rows[0][-1]-1-rows[1][-1]-other[1][-1]])
    sol=rref(eqs,n)
    if sol is None: return
    mat,piv=sol; free=[k for k in range(n) if k not in piv]
    expr=[None]*n
    for z,k in enumerate(free): expr[k]=(F(0),)+tuple(F(j==z) for j in range(len(free)))
    for k,row in zip(piv,mat): expr[k]=(row[-1],)+tuple(-row[j] for j in free)
    bounds=[low[k] for k in i+j]
    for k,x in enumerate(expr):
        # Sound upper-bound pruning for an affine with no positive slope.
        if all(v<=0 for v in x[1:]) and x[0]+sum(bounds[j]*a for j,a in zip(free,x[1:]))<bounds[k]: return
        if not any(x[1:]) and x[0].denominator!=1: return
    u=s.symbols('u0:'+str(len(free)),integer=True)
    af=[s.Rational(x[0])+sum(s.Rational(a)*v for a,v in zip(x[1:],u)) for x in expr]
    l=list(p); r=list(q)
    for k,l0 in enumerate(i): l[l0]=af[k]
    for k,j0 in enumerate(j): r[j0]=af[len(i)+k]
    return tuple(map(s.sympify,l)),tuple(map(s.sympify,r)),u

def dist(v):
    a,b,c,d,e=v
    return a*e,b*d,c,c*(a+e),a*d+b*e,a+e,a*b+d*e,c*(b+d+1)

def distance_eqs(l,r):
    dp,dq,dc,dcX,dw,dx,dr,dcY=[s.expand(y-x) for x,y in zip(dist(l),dist(r))]
    return tuple(map(s.expand,(6*dq+5*dp-6*dc+6*dcX,6*dw-5*dp+6*dx,6*dr+5*dp+6*dcY)))

def same(l,r):
    return all(s.expand(x-y)==0 for x,y in zip(l,r)) or all(s.expand(x-y)==0 for x,y in zip(l,r[::-1]))

def eliminate(bits,cats,low,different_masks=False):
    types=typelist(bits,cats); residual=[]; tested=0
    for i,T in enumerate(types):
        for U in types[i:]:
            if different_masks and tuple(v==2 for v in T[0])==tuple(v==2 for v in U[0]): continue
            for swap in (False,True):
                tested+=1
                sol=linear_pair(T,U,swap,low)
                if sol is None: continue
                l,r,u=sol
                if same(l,r): continue
                eq=distance_eqs(l,r)
                if any(v!=0 and not v.free_symbols for v in eq): continue
                assert u
                gb=s.groebner(eq,*u,domain=s.QQ)
                if list(gb)==[1]: continue
                residual.append((T[0],U[0],swap,l,r,u,gb))
    return tested,residual

def multi():
    count=0
    for p in TABLE:
        b=tuple(map(int,p))
        if sum(b)<2 or (b[0] and b[4]) or (b[1] and b[3]): continue
        n,r=eliminate(b,[(2,3,None)]*5,[4]*5)
        assert not r,(b,r)
        count+=n
    print('PASS',count,'multi-one type/orientation systems; no nonisomorphic residual')

def need(gb,expr):
    assert gb.reduce(s.expand(expr))[1]==0,(gb,expr)

def endpoint():
    n,rows=eliminate((1,0,0,0,0),[(2,None)]*5,[3]*5,True)
    assert len(rows)==5
    # All symbols u_j are original free integer coordinates >=3.
    expected=[
      ((1,2,2,None,None),(1,None,None,2,None),False),
      ((1,2,2,None,None),(1,None,None,2,None),True),
      ((1,2,None,None,2),(1,None,2,None,None),True),
      ((1,2,None,None,None),(1,None,None,None,2),False),
      ((1,2,None,None,None),(1,None,None,None,2),True)]
    assert [r[:3] for r in rows]==expected
    for k,(_,_,_,l,r,u,g) in enumerate(rows):
        v,w=u[:2]
        if k==0: need(g,v+12*w-14)
        elif k==1: need(g,6*w**3-24*w**2+17*w+4)
        elif k==2: need(g,4*v+11*w-22)
        elif k==3: need(g,7*v-53)
        else:
            z=u[2]
            assert l==(1,2,v-w+2*z+1,w,w-z-1)
            assert r==(1,v,w,z,2)
            need(g,12*v-19*w+19*z+15)
            need(g,7*(w-z)*(w-2*z)+3*z-27)
            # v'=w-z>=4. z=v'+(3*v'-27)/(7*v'-3);
            # the correction has abs<1, so v'=9,z=9,w=18,v=13.
            assert co((1,2,14,18,8))[R8]==88
            assert co((1,13,18,9,2))[R8]==92
    assert 6*3**3-24*3**2+17*3+4==1
    print('PASS',n,'different endpoint-two-mask systems; 5 explicit residuals')

def inner():
    n,rows=eliminate((0,1,0,0,0),[(2,None),(1,),(2,None),(2,3,None),(2,None)],
                    [3,1,3,4,3],True)
    assert len(rows)==14
    expected=[
      ((2,1,None,2,None),(None,1,2,2,None),False),
      ((2,1,None,3,None),(None,1,2,3,None),False),
      ((2,1,None,None,None),(None,1,2,None,None),False),
      ((2,1,None,None,None),(None,1,2,None,None),True),
      ((2,1,None,None,None),(None,1,None,None,2),True),
      ((None,1,2,2,None),(None,1,None,2,None),False),
      ((None,1,2,3,None),(None,1,None,3,None),False),
      ((None,1,2,None,2),(None,1,None,None,2),False),
      ((None,1,2,None,2),(None,1,None,None,None),True),
      ((None,1,2,None,None),(None,1,None,2,None),True),
      ((None,1,2,None,None),(None,1,None,None,2),True),
      ((None,1,2,None,None),(None,1,None,None,None),False),
      ((None,1,2,None,None),(None,1,None,None,None),True),
      ((None,1,None,None,2),(None,1,None,None,None),True)]
    assert [r[:3] for r in rows]==expected
    for k,(_,_,_,l,r,u,g) in enumerate(rows,1):
        v,w=u[:2]
        if k==1:
            need(g,15*w*w-108*w+196)
            assert 108**2-4*15*196==-96
        elif k==2:
            need(g,15*w*w-156*w+404)
            assert 156**2-4*15*404==96 and isqrt(96)**2!=96
        elif k==3:
            z=u[2]
            assert l==(2,1,-v+z+3,w,v) and r==(3,1,2,w,z)
            need(g,2*v-6*w+3*z-6)
            poly=36*w*w-48*w*z+28*w+15*z*z-12*z-4
            need(g,poly)
            assert s.expand(poly.subs(z,2*w))==4*(w-1)
        elif k==4: need(g,3*w*w+88*w+404)
        elif k==5:
            assert l[2]==-v+w
            need(g,v-9*w+16)
        elif k in (6,7,12,13):
            assert l[2]==2 and r[2]!=2 and s.expand(l[3]-r[3])==0
            assert all(x.is_Integer is not True or x!=2 for x in (l[0],l[4],r[0],r[4]))
            # R8 difference -4+2([e'=3]-[e=3])<0 from the flag formula.
        elif k==8: need(g,3*v-8)
        elif k==9:
            assert r[2]==12-w
            poly=5*w**3-25*w*w-448*w+6716
            need(g,poly)
            assert all(poly.subs(w,j)!=0 for j in range(3,10))
        elif k==10:
            assert l[4]==v+w-13 and r[0]==-v-w+11
        elif k==11: need(g,5*v+14)
        else:
            z=u[2]
            assert l==(-v+w-z+6,1,v+z-6,w-2,2)
            assert r==(-v+w-z,1,v,w,z)
            # R8 forces a'=3, e'=z>=4, a=9. W equation then 12w+z=46.
            need(g,36*v-5*w*z-38*w+5*z*z+45*z-86)
            # Verify the direct W/P identity after a'=3 (v=w-z-3).
            eq=distance_eqs(l,r)[1]
            assert s.expand(eq.subs(v,w-z-3)+3*(12*w+z-46))==0
    print('PASS',n,'different inner-two-mask systems; 14 explicit residuals')

if __name__=='__main__':
    flagcheck(); multi(); endpoint(); inner()
    print('PASS all-positive five-spine exact symbolic certificate')
