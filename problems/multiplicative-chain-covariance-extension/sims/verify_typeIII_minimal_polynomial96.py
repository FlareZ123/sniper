"""Standard-library exact verification of the degree-49 type-III endpoint.

Finite-field evaluation grids, together with explicit coefficient bounds,
certify two integer resultant identities. No probabilistic equality test,
external CAS, or numerical root approximation is used.
"""
from fractions import Fraction as R
from pathlib import Path
from hashlib import sha256
from math import gcd,isqrt
import contextlib,io,json
import verify_typeIII_algebraic96 as base

def trim(a):
    while a and not a[-1]:a.pop()
    return a
def umul(a,b):
    out=[0]*(len(a)+len(b)-1)
    for i,c in enumerate(a):
        for j,d in enumerate(b):out[i+j]+=c*d
    return trim(out)
def ueval(a,t):
    out=0
    for c in reversed(a):out=out*t+c
    return out
def derivative(a):return [i*a[i]for i in range(1,len(a))]
def prime(p):
    return p>=2 and (p==2 or p%2 and all(p%d for d in range(3,isqrt(p)+1,2)))

class FF:
    def __init__(self,p):assert prime(p);self.p=p
    def ev(self,a,t):
        out=0
        for c in reversed(a):out=(out*t+c)%self.p
        return out
    def divmod(self,a,b):
        p=self.p;a=trim([v%p for v in a]);b=trim([v%p for v in b]);assert b
        q=[0]*max(0,len(a)-len(b)+1);ib=pow(b[-1],-1,p)
        for k in range(len(a)-len(b),-1,-1):
            c=a[k+len(b)-1]*ib%p;q[k]=c
            if c:
                for j,v in enumerate(b):a[k+j]=(a[k+j]-c*v)%p
        return trim(q),trim(a[:len(b)-1])
    def monic(self,a):
        a=trim([v%self.p for v in a]);assert a
        inv=pow(a[-1],-1,self.p);return [v*inv%self.p for v in a]
    def gcd(self,a,b):
        a=trim([v%self.p for v in a]);b=trim([v%self.p for v in b])
        while b:a,b=b,self.divmod(a,b)[1]
        return self.monic(a)
    def mul(self,a,b):return [v%self.p for v in umul(a,b)]
    def powmod(self,a,n,f):
        a=self.divmod(a,f)[1];out=[1]
        while n:
            if n&1:out=self.divmod(self.mul(out,a),f)[1]
            n//=2
            if n:a=self.divmod(self.mul(a,a),f)[1]
        return trim(out)
    def resultant(self,a,b):
        p=self.p;a=trim([v%p for v in a]);b=trim([v%p for v in b]);out=1
        while len(b)>1:
            m=len(a)-1;n=len(b)-1;r=self.divmod(a,b)[1]
            if not r:return 0
            out=out*((-1)if m*n%2 else 1)*pow(b[-1],m-(len(r)-1),p)%p
            a,b=b,r
        return out*pow(b[0],len(a)-1,p)%p if b else 0
    def irreducible(self,f):
        f=self.monic(f);n=len(f)-1;assert n>=1
        divisors=[q for q in range(2,n+1)if n%q==0 and prime(q)]
        X=self.divmod([0,1],f)[1];v=X
        for k in range(1,n+1):
            v=self.powmod(v,self.p,f)
            if k in [n//q for q in divisors]:
                diff=list(v)+[0]*max(0,len(X)-len(v))
                for i,c in enumerate(X):diff[i]=(diff[i]-c)%self.p
                assert self.gcd(f,trim(diff))==[1]
        assert v==X
        return True

def taylor_interval(coeff,m,r):
    shifted=[]
    for c in reversed(coeff):
        new=[R(0)]*(len(shifted)+1)
        for i,v in enumerate(shifted):new[i]+=m*v;new[i+1]+=v
        new[0]+=c;shifted=new
    error=sum((abs(v)*r**i for i,v in enumerate(shifted)if i),R(0))
    return base.I(shifted[0]-error,shifted[0]+error)

def main():
    root=Path(__file__).parent
    raw=(root/'typeIII-minimal-polynomial-agent96.json').read_bytes();data=json.loads(raw)
    assert data['format']=='typeIII-minimal-polynomial-v1'
    assert sha256((root/'verify_typeIII_algebraic96.py').read_bytes()).hexdigest()==data['base_checker_sha256']
    captured=io.StringIO()
    with contextlib.redirect_stdout(captured):base.main()
    assert json.loads(captured.getvalue())['accepted']
    F=base.polynomial();Fw=base.diff(F,2)
    Htable=data['H_coefficients_by_z_then_x']
    assert len(Htable)==14 and all(len(row)==25 for row in Htable)
    H={(j,i,0):c for i,row in enumerate(Htable)for j,c in enumerate(row)if c}
    assert max(i+j for i,j,k in H)==26 and max(i for i,j,k in H)==24 and max(j for i,j,k in H)==13
    X,Z=base.var(0),base.var(1);one=base.const(1)
    q=[{}for _ in range(5)]
    for (i,j,k),c in F.items():q[k][(i,j,0)]=c
    assert q[4]=={(2,0,0):-4,(1,0,0):10,(0,0,0):-3}
    # Disc_w(F)=4096*x^4*z^4*(x-1)*(2*x-z)*(2*x+z-2)^6*H.
    pref=base.const(data['discriminant_constant']);assert data['discriminant_constant']==4096
    for f in [q[4],base.power(X,4),base.power(Z,4),base.add(X,base.const(-1)),
              base.add(base.scale(X,2),base.scale(Z,-1)),
              base.power(base.add(base.scale(X,2),Z,base.const(-2)),6),H]:pref=base.mul(pref,f)
    bound_F=sum(abs(c)for c in F.values())**3*sum(abs(c)for c in Fw.values())**4+sum(abs(c)for c in pref.values())
    # Coordinate degree bounds for Res_w(F,Fw) are 3*10+4*8=62,
    # 3*8+4*6=48. The candidate RHS has no larger degrees.
    assert max(i for i,j,k in pref)<=62 and max(j for i,j,k in pref)<=48
    prime_list=data['resultant_primes'];assert len(prime_list)==len(set(prime_list))
    modulus_F=1;primes_F=[]
    for p in prime_list:
        field=FF(p);assert p>100
        xs=[];tx=0
        while len(xs)<63:
            if (-4*tx*tx+10*tx-3)%p:xs.append(tx)
            tx+=1
        for tx in xs:
            coeff_by_w=[]
            for qi in q:
                cz=[0]*9
                for (i,j,k),c in qi.items():cz[j]=(cz[j]+c*pow(tx,i,p))%p
                coeff_by_w.append(cz)
            hh=[field.ev(row,tx)for row in Htable]
            lc=(-4*tx*tx+10*tx-3)%p
            for tz in range(49):
                ff=[field.ev(cz,tz)for cz in coeff_by_w]
                assert ff[-1]==lc and lc
                value=field.resultant(ff,[i*ff[i]%p for i in range(1,5)])
                candidate=(4096*lc*pow(tx,4,p)*pow(tz,4,p)*(tx-1)*(2*tx-tz)*pow(2*tx+tz-2,6,p)*field.ev(hh,tz))%p
                assert value==candidate
        modulus_F*=p;primes_F.append(p)
        if modulus_F>2*bound_F:break
    assert modulus_F>2*bound_F

    # The quartic has exactly one double root at the endpoint. Verify the
    # pseudo-remainder identities and a nonzero linear remainder coefficient.
    add,mul,sc,powp=base.add,base.mul,base.scale,base.power
    R2=add(sc(mul(q[4],q[2]),8),sc(powp(q[3],2),-3))
    R1=add(sc(mul(q[4],q[1]),12),sc(mul(q[3],q[2]),-2))
    R0=add(sc(mul(q[4],q[0]),16),sc(mul(q[3],q[1]),-1))
    L1=add(sc(mul(q[2],powp(R2,2)),2),sc(mul(mul(q[4],R0),R2),-4),
           sc(mul(mul(q[3],R1),R2),-3),sc(mul(q[4],powp(R1,2)),4))
    L0=add(mul(q[1],powp(R2,2)),sc(mul(mul(q[3],R0),R2),-3),sc(mul(mul(q[4],R1),R0),4))
    W=base.var(2);RR=add(mul(R2,powp(W,2)),mul(R1,W),R0)
    assert add(RR,sc(mul(q[4],F),-16),mul(add(sc(mul(q[4],W),4),q[3]),Fw))=={}
    assert add(mul(L1,W),L0,sc(mul(powp(R2,2),Fw),-1),
               mul(add(sc(mul(mul(q[4],R2),W),4),sc(mul(q[3],R2),3),sc(mul(q[4],R1),-4)),RR))=={}
    m=[R(242899695966112672,10**18),R(1003578123281482549,10**18),R(128527101408113496,10**18)]
    radius=R(1,10**15);box=[base.I(v-radius,v+radius)for v in m]
    def nonzero(a):return a.a>0 or a.b<0
    assert nonzero(base.interval_at(q[4],box))
    # A translated polynomial bound avoids cancellation in the large L1.
    # Direct interval evaluation of its explicit coefficient formula suffices.
    iv=[base.interval_at(qi,box)for qi in q]
    r2=8*iv[4]*iv[2]-3*iv[3]**2;r1=12*iv[4]*iv[1]-2*iv[3]*iv[2];r0=16*iv[4]*iv[0]-iv[3]*iv[1]
    l1=2*iv[2]*r2**2-4*iv[4]*r0*r2-3*iv[3]*r1*r2+4*iv[4]*r1**2
    assert nonzero(l1)
    xx,zz,_=box
    assert all(nonzero(v)for v in [xx,zz,xx-1,2*xx-zz,2*xx+zz-2])

    P=data['P49_coefficients_ascending'];E=data['E12_coefficients_ascending']
    D=data['D22_coefficients_ascending'];C=data['C57_coefficients_ascending']
    assert [len(v)-1 for v in [P,E,D,C]]==[49,12,22,57]
    assert gcd(*P)==1 and P[-1]>0
    factors=[([0,1],124),([-1,1],44),([-1,2],8),([1,-3,1],11),([-3,7],5),(E,1),(P,1),(D,2),(C,3)]
    candidate=[data['resultant_constant']];assert candidate==[-2**36]
    for f,n in factors:
        for _ in range(n):candidate=umul(candidate,f)
    assert len(candidate)-1==479
    normH=sum(abs(v)for row in Htable for v in row)
    normHz=sum(i*abs(v)for i,row in enumerate(Htable)for v in row)
    bound_H=normH**12*normHz**13+sum(abs(c)for c in candidate)
    # Isobaric resultant degree bound: 12*26+13*25-13*12=481.
    modulus_H=1;primes_H=[]
    for p in prime_list:
        field=FF(p);accepted=0;tx=0
        while accepted<482:
            hh=[field.ev(row,tx)for row in Htable]
            if hh[-1]:
                value=field.resultant(hh,[i*hh[i]%p for i in range(1,14)])
                rhs=data['resultant_constant']%p
                for f,n in factors:rhs=rhs*pow(field.ev(f,tx),n,p)%p
                assert value==rhs
                accepted+=1
            tx+=1
        modulus_H*=p;primes_H.append(p)
        if modulus_H>2*bound_H:break
    assert modulus_H>2*bound_H

    # Exclude every factor other than P on the same squared-threshold box.
    for f in [[0,1],[-1,1],[-1,2],[1,-3,1],[-3,7],E,D,C]:
        assert nonzero(taylor_interval(f,m[0],radius))
    low,high=m[0]-radius,m[0]+radius
    assert ueval(P,low)*ueval(P,high)<0
    assert nonzero(taylor_interval(derivative(P),m[0],radius))

    # The factor-degree patterns at 7 and 19 rule out every rational factor.
    possible=set(range(1,25));patterns={}
    certs=data['irreducibility_certificates'];assert sorted(c['prime']for c in certs)==[7,19]
    for cert in certs:
        p=cert['prime'];field=FF(p);assert P[-1]%p
        prod=[1];degrees=[]
        for f in cert['factors']:
            assert field.irreducible(f);prod=field.mul(prod,field.monic(f));degrees.append(len(f)-1)
        assert field.monic(prod)==field.monic(P)
        assert sum(degrees)==49
        sums={0}
        for n in degrees:sums|={a+n for a in list(sums)}
        possible&=sums;patterns[str(p)]=degrees
    assert not possible
    assert P[0]==-3**16 and P[-1]==860689826115656
    assert P[-1]%8==0 and P[-1]%16!=0
    report={'accepted':True,'squared_threshold_algebraic_degree':49,'threshold_algebraic_degree':98,
            'discriminant_identity_degree_bounds':[62,48],'discriminant_identity_primes':primes_F,
            'resultant_identity_degree_bound':481,'resultant_identity_primes':len(primes_H),
            'resultant_coefficient_bound_bits':bound_H.bit_length(),'resultant_modulus_bits':modulus_H.bit_length(),
            'unique_double_quartic_root_certified':True,'all_extraneous_factors_excluded':True,
            'univariate_root_unique_in_inherited_box':True,'irreducibility_factor_degrees':patterns,
            'squared_threshold_norm':str(R(-P[0],P[-1])),'norm_2_adic_valuation':-3,
            'data_sha256':sha256(raw).hexdigest(),'checker_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
            'independent_persistent_review':False}
    print(json.dumps(report,indent=2))

if __name__=='__main__':main()
