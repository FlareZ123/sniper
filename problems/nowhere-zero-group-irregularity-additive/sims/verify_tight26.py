#!/usr/bin/env python3
"""Exact standard-library verification of Agent26's balanced-core packing lemma.
The compressed JSON contains only explicit packet witnesses. No optimizer,
randomness, floating arithmetic, or reliance on an infeasibility result.
"""
from collections import Counter, defaultdict
from itertools import product
from pathlib import Path
import base64, json, zlib, sys
if not __debug__:
    raise RuntimeError('Run without -O: assertions are proof obligations')
SPECIAL = {'none':(0,0,0), 'X':(4,0,2), 'Y':(5,1,1), 'V':(6,2,0), 'U2':(2,0,1), 'T':(3,1,0)}
SHAPES = {'E':4,'A':3,'Z':3,'P':2,'X':4,'Y':5,'V':6,'U2':2,'T':3,'W':1}

def symbolic(k,b,local=None):
    if local is not None:
        bases=[(1,0),(0,1),(1,1)][:3 if local<2 else local-2]
        xs=[(u,v,h) for x,y in bases for u,v,h in [(x,y,0),(x,y,1),(x,y,2),(-x,-y,0),(-x,-y,2),(-x,-y,1)]]
        if local:xs += [(0,0,0),(0,0,1),(0,0,2)]
        return xs,(0,0,3)
    dim=2*k+b
    def unit(i):return tuple(int(i==j) for j in range(dim))
    bases=[]
    for i in range(k):
        u,v=unit(2*i),unit(2*i+1);bases += [u,v,tuple(x+y for x,y in zip(u,v))]
    bases += [unit(2*k+i) for i in range(b)]
    xs=[(*u,h) for x in bases for u,h in [(x,0),(x,1),(x,2),(tuple(-i for i in x),0),(tuple(-i for i in x),2),(tuple(-i for i in x),1)]]
    xs += [(0,)*dim+(i,) for i in range(3)]
    return xs,(0,)*dim+(3,)

class Checker:
    def __init__(self,xs,mods,symbolic=True):
        assert len(set(xs))==len(xs)
        self.xs=xs; self.mods=mods; self.zero=(0,)*len(mods); self.symbolic=symbolic
        self.used=set();self.counts=Counter()
        if symbolic:
            refs=set(xs)|{self.zero};D={self.total([u], [v]) for u in refs for v in refs if u!=v}
            assert self.zero not in D
            self.guaranteed=D|{self.total([u,u]) for u in D}
            assert self.zero not in self.guaranteed
    def total(self,plus,minus=()):
        plus=list(plus);minus=list(minus)
        val=[sum(x[j] for x in plus)-sum(x[j] for x in minus) for j in range(len(self.mods))]
        return tuple(v%d if d else v for v,d in zip(val,self.mods))
    def packet(self,t,ids,mode):
        assert t in SHAPES and len(ids)==SHAPES[t]
        assert all(type(i) is int and 0<=i<len(self.xs) for i in ids)
        assert len(set(ids))==len(ids) and self.used.isdisjoint(ids)
        self.used.update(ids);self.counts[t]+=1
        v=[self.xs[i] for i in ids];z=self.zero
        if t in ('A','E'):
            assert z not in v[1:] and self.total(v[1:])==v[0]
        elif t=='P':
            assert z not in v and self.total(v)==z
        elif t=='Z' and mode==0:
            assert self.total(v)==z
        elif t in ('T','Z'):
            ds=[self.total([v[i]],v[:i]+v[i+1:]) for i in range(3)]
            assert all(d in self.guaranteed for d in ds) if self.symbolic else z not in ds
        elif t in ('X','Y','V'):
            u=3 if t=='V' else 2
            assert self.total(v[:u])==self.total(v[u:])
        elif t in ('W','U2'):
            pass
        else: raise AssertionError(t)

def check_local(profiles, special=False):
    out=defaultdict(list)
    for line in profiles:
        S=line[0] if special else None
        kind,md,r,e,a,z,p,*data=line[1:] if special else line
        assert 0<=kind<=4 and md in (0,1) and min(r,e,a,z,p)>=0
        xs,mods=symbolic(0,0,kind);ck=Checker(xs,mods)
        i=0
        while i<len(data):
            t=('E','A','Z','P',S)[data[i]];q=SHAPES[t];ck.packet(t,data[i+1:i+1+q],md);i+=q+1
        assert i==len(data)
        assert tuple(ck.counts[t] for t in ('E','A','Z','P'))==(e,a,z,p)
        nc=3 if kind<2 else kind-2
        assert r<=sum(not (ck.used&set(range(6*j,6*j+6))) for j in range(nc))
        if special:assert ck.counts[S]==1
        out[kind,md].append((e,a,z,r,p))
    return out

def combine(states,profiles):
    # Reachability DP: keys demand counts and whole reserves; values a
    # witnessed lower bound on usable inverse pairs. Max keeps a witness.
    out={}
    for (e,a,z,r),p in states.items():
        for ee,aa,zz,rr,pp in profiles:
            key=e+ee,a+aa,z+zz,r+rr
            # These truncations only discard witnesses, never add one.
            if key[0]>18 or key[1]>13 or key[2]>13:continue
            v=p+pp
            if v>out.get(key,-1):out[key]=v
    return out

def tables(local):
    g={}
    for md in (0,1):
        g[md]=[{(0,0,0,0):0}]
        for i in range(5):g[md].append(combine(g[md][-1],local[0,md]))
    return g

def states_for(md,k,b,g,local):
    out={}
    if k:
        for (e,a,z,r),p in combine(g[md][k-1],local[1,md]).items():out[e,a,z,r+b]=p
    for (e,a,z,r),p in g[md][k].items():
        r+=b
        for j in range(min(r,2)+1):
            for ee,aa,zz,rr,pp in local[2+j,md]:
                key=e+ee,a+aa,z+zz,r-j+rr
                if key[0]>18 or key[1]>13 or key[2]>13:continue
                v=p+pp
                if v>out.get(key,-1):out[key]=v
    return out

def R(e):return 4*(e//6)+(0,1,2,3,3,4)[e%6]
def ordinary_ok(states,e,a,z,p):
    for (ee,aa,zz,r),pp in states.items():
        if ee>e or aa!=a or zz!=z:continue
        f=e-ee
        if r>=R(f) and pp+(6*r-4*f-2*(f%2))//2>=p:return True
    return False

def demands(m,s):
    for S,(size,z0,p0) in SPECIAL.items():
        for e in range(1,(m-s-size)//4+1):
            for a in range((m-s-size-4*e)//3+1):
                for z in range((m-s-size-4*e-3*a)//3+1):
                    rest=m-s-size-4*e-3*(a+z)
                    if rest<0 or rest%2:continue
                    p=rest//2
                    if S=='none' and (z or e+a<3):continue
                    for md in (range(2) if z and S in ('Y','V') else [1]):yield S,md,e,a,z,p

def terminal(m,S,e,a,z,p):
    if m>=39 and (z>=6 or p>=9 or (a>=6 and (S!='none' or e+a>=9))):return False
    if m>=45 and e>=7 and (S!='none' or e+a>=9):return False
    return True

def domain(s):
    for m in range(21,100,6):
        k,b=divmod((m-3)//6,3)
        for S,md,e,a,z,p in demands(m,s):
            if terminal(m,S,e,a,z,p):yield S,md,e,a,z,p,k,b

def check_global(row,s,small=False):
    if small:
        S,md,e,a,z,p,mods,packets=row;mods=tuple(mods)
        xs=list(product(*(range(d) for d in mods)))
    else:
        S,md,e,a,z,p,k,b,packets=row;xs,mods=symbolic(k,b)
    ck=Checker(xs,mods,not small)
    for t,ids in packets:ck.packet(t,ids,md)
    want=Counter({t:v for t,v in zip(('E','A','Z','P','W'),(e,a,z,p,s)) if v})
    if S!='none':want[S]=1
    assert ck.counts==want and len(ck.used)==len(xs)
    return tuple(row[:-2])+(mods,) if small else tuple(row[:-1])

def check_recipe(row, profiles, specials):
    S,md,e,a,z,p,k,b,recipe=row
    allp=[];sc=[]
    for i in recipe:
        if i>=0:
            assert i<len(profiles);allp.append(profiles[i][:7])
        else:
            j=-i-1;assert j<len(specials);sc.append(specials[j][0]);allp.append(specials[j][1:8])
    assert sc==[S] and all(q[1]==md for q in allp)
    assert sum(q[0]<2 for q in allp)==k and sum(q[0]>0 for q in allp)==1
    j=sum(max(0,q[0]-2) for q in allp)
    assert j<=b+sum(q[2] for q in allp if q[0]==0)
    r=b-j+sum(q[2] for q in allp)
    E,A,Z,P=(sum(q[t] for q in allp) for t in (3,4,5,6))
    f=e-E
    assert f>=0 and a==A and z==Z and r>=R(f)
    assert P+(6*r-4*f-2*(f%2))//2>=p
    return tuple(row[:-1])

def check_tiles():
    # The four generic tilings used to justify R and the pair count.
    tiles={1:(1,[(0,1,2,3)]),2:(2,[(0,1,6,10),(3,4,9,7)]),
           4:(3,[(6,7,0,4),(12,14,1,3),(11,9,10,8),(16,15,17,13)]),
           6:(4,[(6+6*i,7+6*i,i,[4,5,3][i]) for i in range(3)]+[(11+6*i,9+6*i,10+6*i,8+6*i) for i in range(3)])}
    for f,(r,packets) in tiles.items():
        xs,mods=symbolic(0,r);ck=Checker(xs[:-3],mods)
        for ids in packets:ck.packet('E',ids,1)
        avail=set(range(6*r))-ck.used
        pairs=0
        for i in avail:
            for j in avail:
                if i<j and ck.total([xs[i],xs[j]])==ck.zero:pairs+=1
        assert pairs==(6*r-4*f-2*(f%2))//2
    print('Four generic star tiles: exact symbolic checks passed')

def main():
    path=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).with_name('tight_certificate26.json.zlib.b64')
    D=json.loads(zlib.decompress(base64.b64decode(path.read_bytes())))
    check_tiles();local=check_local(D['profiles']);check_local(D['specialprofiles'],True);g=tables(local);cache={}
    print('Ordinary and special local profiles:',len(D['profiles']),len(D['specialprofiles']))
    for s in (1,0):
        glob={}
        for row in D['global'][str(s)]:
            key=check_global(row,s);assert key not in glob;glob[key]=True
        recipes={}
        for row in D['recipes'][str(s)]:
            key=check_recipe(row,D['profiles'],D['specialprofiles']);assert key not in recipes;recipes[key]=True
        dom=set(domain(s));assert set(glob)|set(recipes)<=dom and not(set(glob)&set(recipes))
        ordinary=0;direct=0;special=0;unresolved=[]
        for row in sorted(dom):
            S,md,e,a,z,p,k,b=row
            if row in glob:direct+=1;continue
            if row in recipes:special+=1;continue
            _,z0,p0=SPECIAL[S];om=0 if S in ('Y','V') else md
            key=om,k,b
            if key not in cache:cache[key]=states_for(om,k,b,g,local)
            if ordinary_ok(cache[key],e,a,z+z0,p+p0):ordinary+=1
            else:unresolved.append(row)
        print('slack',s,'terminal',len(dom),'ordinary',ordinary,'balanced local',special,'direct',direct,'unresolved',unresolved)
        assert not unresolved
        sm={}
        for row in D['small'][str(s)]:
            key=check_global(row,s,True);assert key not in sm;sm[key]=True
        expected={(*row,mods) for m,mods in [(3,(3,)),(9,(9,)),(9,(3,3)),(15,(15,))] for row in demands(m,s)}
        print('slack',s,'small-group cases',len(expected),'verified',len(sm))
        assert set(sm)==expected
    print('PASS: exact witness transport, every terminal profile, every small Abelian group.')

if __name__=='__main__':main()
