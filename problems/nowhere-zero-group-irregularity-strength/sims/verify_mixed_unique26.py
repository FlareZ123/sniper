"""Exact replay of the finite certificate for mixed odd/even star forests.
Run without -O. No optimizer, random search, or third-party dependency is needed.
"""
from itertools import product
import base64, json, zlib
from pathlib import Path


def reference(kind, g, b):
    # 0 = C4 x C3; 2/3 = C4 x K union +/-x+K, K=C9/C3^2.
    mods = (4,3) if kind == 0 else ((4,9) if kind == 2 else (4,3,3))
    assert kind in (0,2,3) and g >= 0 and b >= 0
    t = len(mods)
    nvars = 2*g+b+(kind!=0)
    zero = (0,)*(t+nvars)
    def v(c,ks,vs=()):
        x = [0]*nvars
        for i,k in vs: x[i] += k
        return (c,*ks,*x)
    def add(a,b):
        return tuple((a[i]+b[i])%mods[i] if i<t else a[i]+b[i]
                     for i in range(len(a)))
    def neg(a):
        return tuple(-a[i]%mods[i] if i<t else -a[i] for i in range(len(a)))
    K = list(product(*map(range,mods[1:])))
    H = [(h,) if kind == 0 else ((3*h,) if kind == 2 else (h,0))
         for h in range(3)]
    atoms = [v(c,k) for c in range(4) for k in K]
    def coset(c,vs,K0=H):
        for k in K0:
            x=v(c,k,vs); atoms.extend([x,neg(x)])
    pos=0
    if kind!=0:
        coset(0,[(pos,1)],K); pos+=1
    for _ in range(g):
        coset(0,[(pos,1)]); coset(0,[(pos+1,1)])
        coset(0,[(pos,1),(pos+1,1)]); pos+=2
    for _ in range(b): coset(0,[(pos,1)]); pos+=1
    assert pos==nvars and len(atoms)==len(set(atoms))
    assert len(atoms)==(12 if kind==0 else 54)+18*g+6*b
    assert atoms[0]==zero
    return atoms,zero,add,neg


def check_cover(atoms,zero,add,neg,profile,packets):
    counts=[0,0,0]; used=[]
    for tag,inds in packets:
        assert tag in (0,1,2) and len(inds)==(4,3,2)[tag]
        assert all(type(i) is int and 0<=i<len(atoms) for i in inds)
        q=[atoms[i] for i in inds]; used+=inds; counts[tag]+=1
        if tag==2:
            assert q[0]!=zero and q[1]==neg(q[0])
        else:
            c,*leaves=q
            assert all(x!=zero for x in leaves)
            s=zero
            for x in leaves:s=add(s,x)
            assert s==c
    assert tuple(counts)==tuple(profile)
    assert sorted(used)==list(range(len(atoms)))


def profiles(m):
    for e in range(1,m//4+1):
        for a in range(0,(m-4*e)//3+1,2):
            if e+a>=2:
                yield e,a,(m-4*e-3*a)//2


def expected_r0():
    # The manuscript proves every irreducible state has g<=2, b<=2.
    for g in range(3):
        for b in range(3):
            m=12+18*g+6*b
            for e,a,p in profiles(m):
                if g and (p>=9 or (a>=6 and e+a>=8)):continue
                if 3*g+b>=4 and e>=7 and e+a>=8:continue
                yield (0,g,b,e,a,p)


def check_generic_e_tile():
    # Four completely arbitrary, distinct inverse H-coset pairs.
    atoms,zero,add,neg=reference(0,0,4)
    atoms=atoms[12:]
    def v(i,h):
        vs=[0]*4;vs[i]=1;return (0,h%3,*vs)
    ids={a:i for i,a in enumerate(atoms)}
    packets=[]
    for i in range(3):
        x=i+1
        q=(v(x,0),v(x,1),v(0,i),neg(v(0,i+1)))
        r=(neg(v(x,2)),neg(v(x,0)),neg(v(x,1)),v(x,2))
        packets.extend((0,[ids[a] for a in t]) for t in (q,r))
    check_cover(atoms,zero,add,neg,(6,0,0),packets)


def main():
    path=Path(__file__).with_name('mixed_unique26.json.zlib.b64')
    data=json.loads(zlib.decompress(base64.b64decode(path.read_bytes(),validate=True)))
    expected=set(expected_r0())
    for kind in (2,3):
        expected.update((kind,0,0,*p) for p in profiles(54))
        expected.update([(kind,0,1,15,0,0),(kind,1,0,18,0,0)])
    actual=set(); total=0; bykind={0:0,2:0,3:0}
    for kind,g,b,ps in data['regions']:
        atoms,zero,add,neg=reference(kind,g,b)
        for profile,packets in ps:
            key=(kind,g,b,*profile)
            assert key not in actual and key in expected
            check_cover(atoms,zero,add,neg,profile,packets)
            actual.add(key);total+=1;bykind[kind]+=1
    assert actual==expected, (expected-actual,actual-expected)
    # Two mixed 18-atom good-block reductions.
    atoms,zero,add,neg=reference(0,1,0); atoms=atoms[12:]
    assert {tuple(p) for p,_ in data['good_block']}=={(3,2,0),(4,0,1)}
    assert len(data['good_block'])==2
    for profile,packets in data['good_block']:
        check_cover(atoms,zero,add,neg,profile,packets)
    check_generic_e_tile()
    print('PASS exact cover of every terminal profile:',bykind,'total',total)
    print('PASS two mixed good-block tiles and generic six-E four-coset-pair tile')

if __name__=='__main__':main()
