"""Complete minimal-degree and radical census, following mesh_resultants_agent15.py.
Run `python mesh_degrees_agent15.py compute`, then `... report` after the 95
multi-orbit certificates have been computed. The exceptional SCCs are eliminated
by aggregate equations; the reported degrees are irreducible degrees over Q(x,t).
"""
from mesh_resultants_agent15 import *
L,M=sp.symbols('L M')
P26=z**5+(t*x-2)*z**4+(-2*t*x+2*x+1)*z**3+(t*x-x)*z**2+(x*x-x)*z+x*x

def special(m):
    out,eq,blocks=reduce(m)
    yy={str(s):s for s in eq}
    a,b,c,d,e,f=[yy['y'+str(i)] for i in [0,1,2,3,8,9]]
    assert out==a+b+d+yy['y12']
    assert set(blocks[-1])=={a,b,c,d,e,f}
    X,Y=yy['y12'],yy['y13']
    Z0=a+b+X+d;W0=c+e+Y+f
    assert eq[X]==x and eq[Y]==t*x
    expected={a:b*(a+b)+(X+d)*e,c:b*(c+e)+(Y+f)*e,d:X*(a+b)+Y*(X+d),f:X*(c+e)+Y*(Y+f)}
    if m==26:
        expected[b]=(Z0-b)*Z0
        expected[e]=(W0-e)*W0
    else:
        u,v,w,h,i,j=[yy['y'+str(k)] for k in [4,5,7,10,11,6]]
        L0=X+u+w;S0=L0+v;M0=Y+i+j;T0=M0+h
        expected.update({b:L0*Z0,e:M0*W0,u:v*S0,v:L0*S0,w:X*S0,h:M0*T0,i:X*T0,j:v*T0})
    for q,R in expected.items():assert sp.expand(eq[q]-R)==0,(m,q)
    D=1+(1-t)*x
    A=x*(1+z)/D
    F=z**2/(1+z) if m==26 else L*z
    G=canc(((1-F)*(z-A)-F)/A)
    N=(1-F)*t*x+(1+x)*G
    H=(1-F)*(1-t*x)-x*G
    R=G*H*(H+N)-N**2 if m==26 else G*H-M*N
    P=sp.fraction(canc(R))[0]
    if m==26:assert canc(P/P26).free_symbols.isdisjoint({z})
    else:
        assert sp.degree(P,z)==3
        P=sp.resultant(P,M**2+(L-t*x-1)*M+t*x,M)
        assert sp.degree(P,z)==6
        P=sp.resultant(P,2*L**2-(1+x)*L+x,L)
        assert sp.degree(P,z)==12
    assert P!=0
    return P

def special_cert(m,h):
    P=special(m)
    K=sp.QQ.frac_field(x,t);factors=sp.factor_list(sp.Poly(P,z,domain=K))[1]
    factors=[f.monic().as_expr() for f,k in factors]
    assert len(factors)==1
    f=factors[0];primitive=sp.fraction(canc(f))[0]
    assert val(primitive,h) is None
    assert sp.degree(f,z)=={26:5,30:12}[m]
    return dict(mask=m,degree=int(sp.degree(f,z)),d=val(sp.diff(primitive,z),h),poly=str(f),nf=len(factors))

def galois_certificate():
    f=sp.Poly(P26.subs({x:1,t:2}),z,domain=sp.ZZ)
    assert f.as_expr()==z**5-z**3+z**2+1 and f.discriminant()==7684
    f3=sp.Poly(f,z,modulus=3)
    for k in (1,2):assert sp.gcd(f3,sp.Poly(z**(3**k)-z,z,modulus=3)).degree()==0
    a=sp.Poly(z*z+z-3,z,modulus=7);b=sp.Poly(z**3-z*z+3*z+2,z,modulus=7)
    assert a*b==sp.Poly(f,z,modulus=7)
    assert all(sp.gcd(q,sp.Poly(z**7-z,z,modulus=7)).degree()==0 for q in (a,b))
    assert int(f.discriminant())%3 and int(f.discriminant())%7
    # Irreducible quintic mod 3; factor pattern 2+3 mod 7 supplies a transposition.
    # See manuscript for the prime-degree and specialization arguments.

def run():
    groups,h=brute();singles=[min(g) for g in groups if len(set(map(orb,g)))==1 and any(flags(g[0])[2:4])]
    assert len(singles)==27
    if sys.argv[1]=='compute':
        with open('mesh-singleton-degrees-agent15.jsonl','w') as f:
            for m in singles:
                c=special_cert(m,h[m]) if m in (26,30) else cert(m,h[m])
                assert c['nf']==1
                print(m,c['degree'],flush=True)
                f.write(json.dumps(c)+'\n');f.flush()
    else:
        data={}
        for path in ('mesh-resultants-agent15.jsonl','mesh-singleton-degrees-agent15.jsonl'):
            for line in open(path):
                c=json.loads(line);data[c['mask']]=c
        A=[g for g in groups if any(flags(g[0])[2:4])]
        dc=Counter();dm=Counter();dr=Counter();same=Counter();by=defaultdict(list)
        for g in A:
            reps=sorted(set(map(orb,g)));deg=data[reps[0]]['degree']
            assert all(data[i]['degree']==deg and data[i]['nf']==1 for i in reps)
            dc[deg]+=1;dm[deg]+=len(g);dr[deg]+=len(reps);by[deg].append(reps[0])
            if any(h[m]==h[transform(m,lambda a,b:(a,2-b))] for m in g):same[deg]+=1
        assert dc=={2:28,3:1,4:22,5:1,6:1,8:5,12:1}
        assert dm=={2:200,3:4,4:156,5:2,6:2,8:28,12:4}
        assert dr=={2:65,3:2,4:44,5:1,6:1,8:8,12:1}
        assert same=={2:14,3:1,4:5}
        assert set(data)=={orb(m) for g in A for m in g}
        print('degree census',dict(sorted(dc.items())),dict(sorted(dm.items())),dict(sorted(dr.items())),dict(sorted(same.items())))
        print('class representatives',dict(sorted(by.items())))
        galois_certificate();print('quintic S5 modular certificate passed')

if __name__=='__main__':run()
