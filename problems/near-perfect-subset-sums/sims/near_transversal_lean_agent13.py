"""Regenerate literal Lean certificates from the exact three-extra search.
No additional dependencies. Compile CollisionBase13.lean with Lean 4.36.0-rc2.
By default emit the kernel-tested small-prime range through 43; passing 257
emits all finite distinct-extra cases, which can be split by prime if needed.
"""
from pathlib import Path
import sys
import near_transversal_j3_agent13 as n
limit = int(sys.argv[1]) if len(sys.argv)>1 else 43
P,_=n.prime_sieve(limit)
lines=['\n-- Explicit witness lists for the finite distinct-extra cases.']
for p in P:
    if p<11: continue
    reps=sorted({n.canonical(p,(0,1,x)) for x in range(2,p)})
    ds=[]
    for E in reps:
        rows=[n.row(p,E,u) for u in range(p)]
        if (p,E) in n.SMALL:
            cs=list(enumerate(n.SMALL[p,E],1));d=p
        else:
            for u in range(1,p):
                for v in range(1,p):
                    cs=[(u,1),(v,1),((-u-v)%p,1)]
                    z=n.combination(rows,cs)
                    if z and max(map(abs,z.values()))==1: break
                else: continue
                break
            else: raise Exception(p,E)
            d=1
        n.check_relation(p,E,n.combination(rows,cs),d)
        ds.append((E,d,cs))
    trans=[]
    for x in range(2,p):
        E=(0,1,x);E0=n.canonical(p,E)
        for a in E:
            for b in E:
                if a==b:continue
                u=pow((b-a)%p,-1,p);v=(-a*u)%p
                if tuple(sorted((u*y+v)%p for y in E))==E0: break
            else:continue
            break
        trans.append((x,u,v,E0[2]))
    cs=[f'{{ p := {p}, e := {E[0]}, f := {E[1]}, g := {E[2]}, d := {d}, c := ['+', '.join(f'({u}, {a})' for u,a in c)+'] }' for E,d,c in ds]
    lines.append(f'def certs{p} : List Cert := [\n  '+',\n  '.join(cs)+'\n]')
    lines.append(f'def maps{p} : List (Nat × Nat × Nat × Nat) := [\n  '+',\n  '.join(f'({x}, {u}, {v}, {t})' for x,u,v,t in trans)+'\n]')
    lines.append(f'theorem valid{p} : certs{p}.all Cert.valid = true := by decide +kernel')
    lines.append(f'theorem covers{p} : mapCover {p} certs{p} maps{p} = true := by decide +kernel\n')
    a,b,_=n.double_witness(p)
    cs=[(u,(a*u+b)%p) for u in range(p)]
    cs=[(u,c) for u,c in cs if c]
    z=n.combination([n.row(p,(0,0,1),u) for u in range(p)],cs);n.check_relation(p,(0,0,1),z,p)
    if p<=43:
        lines.append(f'def double{p} : Cert := {{ p := {p}, e := 0, f := 0, g := 1, d := {p}, c := ['+', '.join(f'({u}, {c})' for u,c in cs)+'] }')
        lines.append(f'theorem doubleValid{p} : double{p}.valid = true := by decide +kernel\n')
base=Path(__file__).with_name('CollisionBase13.lean').read_text(encoding='utf-8')
base=base.removesuffix('end CollisionAgent13\n')
print(base+'\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\n'+'\n'.join(lines)+'\nend CollisionAgent13',end='\n')
