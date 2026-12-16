#!/usr/bin/env python3
"""Generate a strict Lean proof from 222 K3,3 models and a RUP-only LRAT trace.
The external solver only proposes clauses; every inference is checked by Lean.
"""
import argparse
import collections
import itertools
import pathlib
import subprocess


def mask(c):
    return (sum(1 << (x-1) for x in set(c) if x > 0),
            sum(1 << (-x-1) for x in set(c) if x < 0))


def pair(c):
    p, n = mask(c)
    return f'({p},{n})'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('witnesses', type=pathlib.Path)
    parser.add_argument('out', type=pathlib.Path)
    parser.add_argument('--cadical', default='cadical')
    parser.add_argument('--lrat', type=pathlib.Path,
                        help='Use a previously generated RUP-only LRAT file instead')
    args = parser.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    E = [(i, 12+(i+d)%12) for i in range(12) for d in (0,-1,3)]
    W = []
    for line in args.witnesses.read_text().splitlines():
        l = list(map(int, line))
        assert len(l)==24 and set(range(6)) <= set(l) <= set(range(7))
        roots = [l.index(k) for k in range(6)]
        par = list(range(24))
        for k,r in enumerate(roots):
            seen = {r}
            q = collections.deque([r])
            while q:
                v = q.popleft()
                for e in E:
                    if v in e:
                        u = e[1] if e[0]==v else e[0]
                        if l[u]==k and u not in seen:
                            seen.add(u)
                            par[u] = v
                            q.append(u)
            assert seen == {v for v in range(24) if l[v]==k}
        F = sum(1<<i for i,(u,v) in enumerate(E) if max(l[u],l[v])<6 and l[u]!=l[v])
        pack = lambda xs,b: sum(x<<(b*i) for i,x in enumerate(xs))
        W.append((pack(l,3),pack(par,5),pack(roots,5),F))
    base = [[-i-1,-j-1] for i,j in itertools.combinations(range(36),2) if set(E[i]) & set(E[j])]
    base += [[i+1 for i in range(36) if F>>i&1] for _,_,_,F in W]
    cnf = args.out/'haar80.cnf'
    cnf.write_text(f'p cnf 36 {len(base)}\n'+'\n'.join(' '.join(map(str,c))+' 0' for c in base)+'\n')
    lrat = args.lrat or args.out/'haar80.lrat'
    if not args.lrat:
        proc = subprocess.run([args.cadical,'--lrat','--no-binary',str(cnf),str(lrat)],capture_output=True,text=True)
        (args.out/'haar80.sat.log').write_text(proc.stdout+proc.stderr)
        if proc.returncode != 20:
            raise RuntimeError(f'Expected UNSAT (20), got {proc.returncode}')
    cs = {i+1:c for i,c in enumerate(base)}
    steps = []
    for line in lrat.read_text().splitlines():
        p = line.split()
        if p[1]=='d':
            continue  # retaining previously proved clauses is sound
        z = p.index('0')
        i = int(p[0]); c = list(map(int,p[1:z])); hs = list(map(int,p[z+1:-1]))
        assert p[-1]=='0' and all(0<abs(x)<=36 for x in c)
        assert i not in cs and all(j in cs for j in hs)  # RUP hints only, no RAT
        cs[i] = c
        steps.append((i,c,hs))
    assert steps[-1][1]==[]
    f = (args.out/'HaarG12380.lean').open('w')
    f.write('import HaarModel80\n\nnamespace HaarRup80\nset_option maxHeartbeats 0\nset_option maxRecDepth 10000\nset_option linter.unusedVariables false\n\n')
    masks = [mask(c)[0] for c in base if all(x>0 for x in c)]
    f.write('def masks : List Nat := ['+','.join(map(str,masks))+']\n')
    f.write('def meets (M : Nat → Bool) : Prop := ∀ f, f∈masks → hits M f\n\n')
    for i,c in enumerate(base,1):
        f.write(f'theorem c{i} (M : Nat → Bool) (hm : matching M) (hfs : meets M) : sat M {pair(c)} := by\n')
        if all(x<0 for x in c):
            a,b = (-x-1 for x in c)
            f.write(f'  exact sat_conflict M hm {a} {b} (by decide) (by decide) (by decide) (by decide)\n')
        else:
            assert all(x>0 for x in c)
            f.write(f'  exact sat_positive M {mask(c)[0]} (hfs _ (by decide))\n')
    for i,c,hs in steps:
        f.write(f'theorem c{i} (M : Nat → Bool) (hm : matching M) (hfs : meets M) : sat M {pair(c)} :=\n')
        f.write('  rup_sound M '+pair(c)+' ['+','.join(pair(cs[j]) for j in hs)+'] (by decide)\n    ')
        for j in hs:
            f.write(f'(.cons (c{j} M hm hfs) ')
        f.write('.nil'+')'*len(hs)+'\n')
    f.write(f'theorem cover_unsat (M : Nat → Bool) (hm : matching M) : ¬meets M := by\n  intro h; exact empty_unsat M (c{steps[-1][0]} M hm h)\n')
    f.write('theorem every_matching_avoids (M : Nat → Bool) (hm : matching M) : ∃ f, f∈masks ∧ ¬ hits M f := by\n  by_cases h : ∃ f, f∈masks ∧ ¬hits M f\n  · exact h\n  · exfalso; apply cover_unsat M hm; intro f hf; by_cases hh : hits M f\n    · exact hh\n    · exact False.elim (h ⟨f,hf,hh⟩)\n#print axioms cover_unsat\n#print axioms every_matching_avoids\n')
    for i,w in enumerate(W):
        f.write(f'def w{i} : Witness := ⟨{",".join(map(str,w))}⟩\n')
        f.write(f'theorem w{i}_ok : checkModel w{i}=true := by decide\n')
    f.write('def models : List Witness := ['+','.join('w'+str(i) for i in range(len(W)))+']\n')
    f.write('theorem all_models_ok : AllModels models :=\n  ')
    for i in range(len(W)):
        f.write(f'.cons w{i}_ok (')
    f.write('.nil'+')'*len(W)+'\n')
    f.write('theorem models_masks : models.map Witness.mask = masks := by decide\n')
    f.write('theorem g123_every_matching_K33 (M : Nat → Bool) (hm : matching M) : ∃ w, K33Model M w := by\n  obtain ⟨f,hf,ha⟩ := every_matching_avoids M hm\n  rw [←models_masks] at hf\n  obtain ⟨w,hw,he⟩ := List.mem_map.mp hf\n  refine ⟨w,surviving_K33 M hm w (allModel_sound models all_models_ok w hw) ?_⟩\n  simpa [he] using ha\n#print axioms g123_every_matching_K33\nend HaarRup80\n')
    f.close()
    print(f'{len(W)} models, {len(base)} base clauses, {len(steps)} RUP steps')


if __name__ == '__main__':
    main()
