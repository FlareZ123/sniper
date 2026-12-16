"""Independent constructive audit of signed (3,2) local extensions.
Palettes are edges of the Boolean 3-cube. No palette-CSP or graph catalog.
All constructions follow the geometric lemmas in the companion manuscript.
"""
from itertools import product, permutations, combinations

V=tuple(range(8)); D=(1,2,4)
def edge(x,d): return tuple(sorted((x,x^d)))
E=tuple(edge(x,d) for d in D for x in V if not x&d)
def anti(e): return tuple(sorted(x^7 for x in e))
def orient(e,s): return e if s==1 else anti(e)
def meet(e,f): return bool(set(e)&set(f))
def direction(e): return e[0]^e[1]
def coord(e,d): return {x&d for x in e}
def dist(x,y): return (x^y).bit_count()
def distances(e,f): return {dist(x,y) for x in e for y in f}
def incident(x,e):
    return next(f for d in D if meet((f:=edge(x,d)),e))
def bridge(e,f):
    return next(b for b in E if meet(b,e) and meet(b,f))
def pathmeet(x,y):
    return next((e,f) for d in D for h in D if meet((e:=edge(x,d)),(f:=edge(y,h))))

def check_glue():
    pairs=tuple(product(E,repeat=2)); nbad=0
    for p,q in pairs:
        I=distances(p,q)
        for r,s in pairs:
            ok=bool(I&distances(r,s))
            forbidden=(p==q and s==anti(r)) or (q==anti(p) and s==r)
            assert ok != forbidden
            if not ok: nbad+=1
            else:
                x,y,a,b=next((x,y,a,b) for x in p for y in q for a in r for b in s if dist(x,y)==dist(a,b))
                perm=next(pm for pm in permutations(D) if sum(pm[i] for i,d in enumerate(D) if (a^b)&d)==x^y)
                def linear(z): return sum(perm[i] for i,d in enumerate(D) if z&d)
                shift=x^linear(a)
                def g(f): return tuple(sorted(linear(z)^shift for z in f))
                assert meet(p,g(r)) and meet(q,g(s))
    assert nbad==288
    return len(pairs)**2,nbad

def k23(ext,sgn):
    # Choose the sign majority positive by switching the second core.
    flip=1 if sum(sgn)>0 else -1
    S=tuple(flip*s for s in sgn)
    if all(s==1 for s in S):
        x=next(e for e in E if all(e!=anti(f) for f in ext)); y=x
        ports=tuple(bridge(x,f) for f in ext)
    else:
        a,b=[i for i,s in enumerate(S) if s==1]; c=S.index(-1)
        f=next(d for d in D if coord(ext[a],d)&coord(ext[b],d))
        e=next(d for d in D if d!=f); d=7^e^f
        bits=min(coord(ext[a],f)&coord(ext[b],f))|min(coord(ext[c],e))
        x=edge(bits,d); y=edge(bits^e,d)
        ports=[]
        for i,s in enumerate(S):
            fixed=f if s==1 else e; moving=e if s==1 else f
            v=next(v for v in ext[i] if v&fixed==bits&fixed)
            ports.append(edge(v,moving))
    y=orient(y,flip)
    assert all(meet(b,x) and meet(b,orient(y,s)) and meet(b,f) for b,s,f in zip(ports,sgn,ext))
    return x,y,tuple(ports)

def neg_bridge(x,a,b):
    assert a!=b
    return tuple(sorted((x^a,(x^7)^b)))

def cube_minus(ext,sgn):
    # Arms indexed i, ports i joining arm i (+) to arm i+1 (sign sgn[i]).
    negatives=[i for i in range(3) if sgn[i]==-1]
    if not negatives:
        x=next(v for v in V if all(v not in anti(f) for f in ext)); dirs=(1,1,1)
    elif len(negatives)==1:
        i=negatives[0]; j=(i+1)%3
        x=next(v for v in V if all(v not in anti(ext[k]) for k in range(3) if k!=i))
        a,b=next((a,b) for a,b in permutations(D,2) if meet(neg_bridge(x,a,b),ext[i]))
        dirs=[1]*3; dirs[i]=a; dirs[j]=b
    elif len(negatives)==2:
        i=next(i for i in negatives if (i+1)%3 in negatives); j=(i+1)%3; k=(i+2)%3
        f,g,h=ext[i],ext[j],ext[k]; a,b=direction(f),direction(g)
        if a==b:
            if f==g:
                d=a; x=next(v for v in V if v not in f and v not in anti(g) and v not in anti(h))
            else:
                d=next(c for c in D if c!=a and coord(f,c)!=coord(g,c))
                x=next(v for v in V if v&d in coord(f,d) and v not in anti(h))
        else:
            d=a
            x=next(v for v in V if v&d in coord(anti(g),d) and v not in f and v not in anti(h))
        dirs=[0]*3; dirs[j]=d
        dirs[i]=next(c for c in D if c!=d and ((x^c)&c) in coord(f,c))
        dirs[k]=next(c for c in D if c!=d and (x&c) in coord(g,c))
    else:
        if ext[0]==ext[1]==ext[2]: return None
        allowed=[]
        for i in range(3):
            f,g=ext[(i-1)%3],ext[i]
            allowed.append({d for d in D if not (len(coord(f,d))==len(coord(g,d))==1 and coord(f,d)==coord(g,d))})
        dirs=next((pm for pm in permutations(D) if all(d in L for d,L in zip(pm,allowed))),None)
        if dirs is None:
            c=next(d for d in D if all(len(coord(f,d))==1 and coord(f,d)==coord(ext[0],d) for f in ext))
            layer=min(coord(ext[0],c)); mask=7^c
            i=next(i for i in range(3) if ext[i]!=ext[(i+1)%3]); j=(i+1)%3; k=(i+2)%3
            a=next(v for v in ext[i] if v^mask in ext[j]); b=a^mask
            d=next(d for d in D if d!=c); e=mask^d; u=a^d
            assert u&c==layer and u^e==b
            center=edge(u,c); arms=[None]*3; ports=[None]*3
            arms[i]=edge(u^c,d); arms[j]=edge(u,e); arms[k]=edge(u,d)
            ports[i]=edge(a,c); ports[j]=edge(b,c); ports[k]=edge(ext[k][0],e)
            return verify_cube(center,arms,ports,ext,sgn)
        x=0
        for i,d in enumerate(dirs):
            f,g=ext[(i-1)%3],ext[i]
            vals=coord(f,d)&coord(anti(g),d)
            assert vals
            x|=min(vals)
    center=edge(x,1); arms=[edge(x,d) for d in dirs]
    ports=[]
    for i,s in enumerate(sgn):
        j=(i+1)%3
        ports.append(incident(x,ext[i]) if s==1 else neg_bridge(x,dirs[i],dirs[j]))
    return verify_cube(center,arms,ports,ext,sgn)

def verify_cube(center,arms,ports,ext,sgn):
    assert all(meet(center,a) for a in arms)
    assert all(meet(ports[i],arms[i]) and meet(ports[i],orient(arms[(i+1)%3],sgn[i])) and meet(ports[i],ext[i]) for i in range(3))
    return center,tuple(arms),tuple(ports)

def square(ext,s):
    x=min(set(ext[0])&set(ext[1])); y=min(set(ext[2])&set(ext[3])); d=dist(x,y)
    if s==1:
        if d<=2:
            a,b=pathmeet(x,y); out=(a,a,b,b)
        else:
            h=next(h for h in D if h not in (direction(ext[2]),direction(ext[3])))
            z=x^h; out=tuple(incident(z,f) for f in ext)
    elif d in (1,2):
        a,b=pathmeet(x,y); c,e=pathmeet(x,y^7); out=(c,a,b,anti(e))
    elif d==0:
        i=direction(ext[0]); j=next(j for j in D if j!=i); k=7^i^j
        out=(edge(x^i,j),edge(x,i),edge(x,k),edge(x,k))
    else:
        # Switch vertices 2,3 then relabel 1,0,3,2.
        a,b,c,e=square((ext[1],ext[0],anti(ext[3]),anti(ext[2])),-1)
        out=(b,a,anti(e),anti(c))
    assert all(meet(a,b) for a,b in zip(out,ext))
    assert all(meet(out[i],out[i+1]) for i in range(3)) and meet(out[3],orient(out[0],s))
    return out

def main():
    print('two-edge gluing',check_glue())
    total=0
    for sgn in product((1,-1),repeat=3):
        for ext in product(E,repeat=3): k23(ext,sgn);total+=1
    print('K2,3 direct constructions',total)
    total=bad=0
    for sgn in product((1,-1),repeat=3):
        for ext in product(E,repeat=3):
            ans=cube_minus(ext,sgn);total+=1
            assert (ans is None)==(sgn==(-1,-1,-1) and ext[0]==ext[1]==ext[2])
            bad+=ans is None
    assert bad==12
    print('cube-minus-vertex constructions',total-bad,'exceptions',bad)
    total=0
    compatible=[(a,b) for a,b in product(E,repeat=2) if meet(a,b)]
    for s in (1,-1):
        for p,q in product(compatible,repeat=2): square(p+q,s);total+=1
    print('square direct constructions',total)

if __name__=='__main__': main()
