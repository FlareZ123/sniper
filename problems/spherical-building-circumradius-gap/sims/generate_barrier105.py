"""Untrusted certificate generator; the Lean checker independently verifies every
coefficient equation, positivity, actual orbit membership and all 96 cases in
each of 400 representative pairs. Needs the pinned A15 ray data file beside it.
Run: python3 generate_barrier105.py OUTPUT_DIR
Then: lean -o BarrierWitness105.olean BarrierWitness105.lean
and LEAN_PATH=. lean OUTPUT_DIR/BarrierRow0.lean (etc.); see review for full command.
"""
from itertools import permutations, combinations
from math import gcd
from pathlib import Path
import sys
from FourStarApexBarrier15 import REPS

PS=tuple(permutations(range(4)))

def act(ray,p):
    b,v=ray
    return tuple((p[b[p.index(i)]] if b[p.index(i)]<4 else 4) for i in range(4)),tuple(v[p.index(i)] for i in range(4))

orbit={}
for i,r in enumerate(REPS):
    for j,p in enumerate(PS): orbit.setdefault(act(r,p),(i,j))


def cross(x,y,k):
    b,v=x; c,w=y
    out=[]
    for i in range(4):
        a,d=v[i]*w[k],w[i]*v[k]
        if b[i]==c[i]: out.append((b[i] if a+d else 4,a+d))
        elif a>d: out.append((b[i],a-d))
        elif d>a: out.append((c[i],d-a))
        else: out.append((4,0))
    return tuple(a for a,d in out),tuple(d for a,d in out)


def det(cols,ix):
    if len(cols)==1: return cols[0][ix[0]]
    return sum((-1)**j*cols[j][ix[0]]*det(cols[:j]+cols[j+1:],ix[1:]) for j in range(len(cols)))

cache={}
def witness(q):
    if q in cache: return cache[q]
    b,v=q; I=tuple(i for i in range(4) if v[i]); assert 1<=len(I)<=3
    vs=[a for a in orbit if all(r==0 or c==d for c,d,r in zip(a[0],b,a[1]))]
    for n in range(1,len(I)+1):
        for aa in combinations(vs,n):
            cc=tuple(a[1] for a in aa)
            for ix in combinations(I,n):
                d=det(cc,ix)
                if not d: continue
                us=[det(cc[:j]+(v,)+cc[j+1:],ix) for j in range(n)]
                if any(d*u<0 for u in us) or any(d*v[k]!=sum(u*a[k] for u,a in zip(us,cc)) for k in range(4)): continue
                g=gcd(d,*us); d=abs(d)//g; us=[abs(u)//g for u in us]
                ans=(d,[(u,*orbit[a]) for u,a in zip(us,aa) if u])
                cache[q]=ans; return ans
    raise ValueError(f'No witness for {q}')


def leanCert(c):
    d,ts=c
    return f'({d},['+','.join(f'({a},{b},{c})' for a,b,c in ts)+'])'


def generate(out):
    out.mkdir(parents=True,exist_ok=True)
    count=0
    for i,r in enumerate(REPS):
        lines=['import BarrierWitness105','namespace Barrier105','set_option maxRecDepth 100000','set_option maxHeartbeats 0','']
        for j,s in enumerate(REPS):
            cs=[]
            for p in PS:
                y=act(s,p)
                for k in range(4):
                    if r[0][k]==y[0][k] or not r[1][k] or not y[1][k]: cs.append((0,[])); continue
                    cs.append(witness(cross(r,y,k))); count+=1
            lines += [f'def cert_{i}_{j} : List Cert := [', ',\n '.join(leanCert(c) for c in cs), ']',
             f'theorem ok_{i}_{j} : checkCases (reps.getD {i} []) (reps.getD {j} []) cases cert_{i}_{j} = true := by decide',
             f'theorem group_{i}_{j} : GroupSpec (reps.getD {i} []) (reps.getD {j} []) := group_sound ok_{i}_{j}', '']
        lines+= [f'theorem row_{i} (s : Ray) (hs : s ∈ reps) : GroupSpec (reps.getD {i} []) s := by',
                 ' simp only [reps, List.mem_cons, List.not_mem_nil, or_false] at hs',
                 ' rcases hs with '+' | '.join(['rfl']*len(REPS)),
                 *[f' · exact group_{i}_{j}' for j in range(len(REPS))],f'#print axioms row_{i}','end Barrier105','']
        (out/f'BarrierRow{i}.lean').write_text('\n'.join(lines))
    lines=[*[f'import BarrierRow{i}' for i in range(len(REPS))], 'namespace Barrier105',
           'theorem all_representative_crossings (r s : Ray) (hr : r ∈ reps) (hs : s ∈ reps) : GroupSpec r s := by',
           ' simp only [reps, List.mem_cons, List.not_mem_nil, or_false] at hr',
           ' rcases hr with '+' | '.join(['rfl']*len(REPS)),
           *[f' · exact row_{i} s hs' for i in range(len(REPS))],
           '#print axioms all_representative_crossings','end Barrier105','']
    (out/'BarrierAll105.lean').write_text('\n'.join(lines))
    print(f'Generated {count} crossing witnesses ({len(orbit)} distinct rays, {len(cache)} distinct crossings)')

if __name__=='__main__': generate(Path(sys.argv[1]))
