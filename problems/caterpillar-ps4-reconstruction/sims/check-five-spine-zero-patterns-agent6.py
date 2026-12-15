"""All-order zero-position separation and multiple-zero five-spine certificate.

Only coefficients through q^7 are used. Zero-colored spine positions have
bounded counts at this degree; all other leaf counts remain symbolic.
"""
import sympy as s
from functools import lru_cache
from itertools import product,combinations

V=s.symbols('a b c d e', nonnegative=True, integer=True)
M=7

def mul(p,q,m):
    return [s.expand(sum(p[i]*q[k-i] for i in range(k+1))) for k in range(m+1)]

@lru_cache(None)
def power(v,b,m):
    p=[s.Integer(0)]*(m+1);p[0]=s.Integer(1)
    for k in range(1,m+1):
        p[k]=s.expand(sum(((v+1)*j-k)*b[j]*p[k-j] for j in range(1,k+1) if j<len(b))/k)
    return tuple(p)

def contributions():
    ret={}
    for k in (2,3,4):
        for palette in combinations(range(4),k):
            if 0 not in palette:continue
            for colors in product(palette,repeat=5):
                if any(colors[i]==colors[i+1] for i in range(4)):continue
                Z=tuple(i for i in range(5) if colors[i]==0)
                sp=sum(colors)
                mins=[min(t for t in palette if t!=colors[i]) for i in Z]
                for vs in product(*(range(1 if i in (0,4) else 0,(M-sp)//m+1) for i,m in zip(Z,mins))):
                    degree=sp+sum(m*v for m,v in zip(mins,vs))
                    if degree>M:continue
                    z=dict(zip(Z,vs))
                    p=[s.Integer(1)]+[s.Integer(0)]*(M-degree)
                    for i in range(5):
                        t=min(j for j in palette if j!=colors[i])
                        base=tuple(int(j+t in palette and j+t!=colors[i]) for j in range(4-t))
                        p=mul(p,power(z.get(i,V[i]),base,M-degree),M-degree)
                    r=ret.setdefault((Z,vs),{j:[s.Integer(0)]*(M+1) for j in (2,3,4)})
                    for j,v in enumerate(p):r[k][degree+j]+=v
    return {key:tuple(map(s.expand,(r[3][3],r[3][5],r[3][6],r[4][7]-r[3][7]+r[2][7])))
            for key,r in ret.items()}

def main():
    ct=contributions()
    assert [max(max(vs,default=0) for (Z,vs),v in ct.items() if v[j]) for j in range(4)]==[0,2,3,1]
    sets={k:set() for k in ('central','inner','adjacent')}
    checked=0
    for a,e in product((1,2,3,None),repeat=2):
        for b,c,d in product((0,1,2,3,None),repeat=3):
            p=(a,b,c,d,e)
            if 0 not in (b,c,d):continue
            sub={V[i]:v for i,v in enumerate(p) if v is not None}
            out=[s.Integer(0)]*4
            for (Z,vs),v in ct.items():
                if all(p[i]==j for i,j in zip(Z,vs)):
                    out=[x+y for x,y in zip(out,v)]
            r3,r5,r6,f7=[s.expand(x.subs(sub)) for x in out]
            av,bv,cv,dv,ev=[V[i] if z is None else s.Integer(z) for i,z in enumerate(p)]
            S0=av+bv+cv+dv+ev
            if b==d==0:
                assert r3==2
                E1=int(a==1)+int(e==1);E2=int(a==2)+int(e==2)
                assert s.expand(f7-(10*S0+16+10*E1+int(c==0)*(8+10*E1+12*(E1==2))))==0
                if E1==0 and c!=0:
                    assert s.expand(r6-((av**2+cv**2+ev**2+11*S0)/2+8+2*E2))==0
            else:
                assert r3==0 and not f7.free_symbols and not r5.free_symbols
                if c==0 and (b==0 or d==0):kind='adjacent'
                elif c==0:kind='central'
                else:kind='inner'
                sets[kind].add((int(f7),int(r5)%2))
            checked+=1
    assert sets=={
      'central':{(8,0),(18,0),(40,0)},
      'inner':{(8,1),(18,1),(20,1),(30,1)},
      'adjacent':{(16,1),(26,1),(28,1),(36,1),(38,1),(48,1),(58,1),(70,1)}}
    assert not (sets['central']&sets['inner'] or sets['central']&sets['adjacent'] or sets['inner']&sets['adjacent'])
    # Different central-zero/positive-center values of f7-10S-16 for b=d=0.
    assert len({10*i+z*(8+10*i+12*(i==2)) for i in range(3) for z in range(2)})==6
    # In the only nonzero h case, a'+e'=9 and a',e'>=3, but a'e'=10.
    assert all(a*(9-a)!=10 for a in range(3,7))
    print('PASS',len(ct),'zero-position/count patterns;',checked,
          'exact flag regions; disjoint zero-position signatures and multiple-zero formulas')

if __name__=='__main__':main()
