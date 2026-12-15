#!/usr/bin/env python3
"""Exact finite obstruction encoding; no solver-specific Python dependencies."""
import argparse
import itertools as it
import pathlib
import subprocess
import hashlib

def make_cnf(a, counts=None):
    n = 2*a+2
    pairs = list(it.combinations(range(n),2))
    ids = {}
    clauses = []
    def var(key):
        if key not in ids: ids[key] = len(ids)+1
        return ids[key]
    def e(i,j,c): return var(('e',min(i,j),max(i,j),c))
    def h(i,c): return var(('h',i,c))
    def w(i,j,k,c): return var(('w',i,j,k,c))
    for i,j in pairs:
        v = [e(i,j,c) for c in range(3)]
        clauses.append(v)
        clauses.extend([-x,-y] for x,y in it.combinations(v,2))
    for i in range(n):
        for c in range(3):
            v = [e(i,j,c) for j in range(n) if i!=j]
            # h implies degree >= a+1.
            clauses.extend([-h(i,c),*s] for s in it.combinations(v,n-1-a))
    for i,j in pairs:
        for c in range(3):
            ws=[]
            for k in range(n):
                if k in (i,j): continue
                z=w(i,j,k,c);ws.append(z)
                clauses += [[-z,e(i,k,c)],[-z,e(j,k,c)]]
            clauses.append([e(i,j,c),h(i,c),h(j,c),*ws])
    # Vertex 0: colors in consecutive blocks, sizes nonincreasing.
    for i in range(1,n-1):
        for c in range(3):
            for d in range(c): clauses.append([-e(0,i,c),-e(0,i+1,d)])
    for x in range(n):
        for y in range(n-x):
            z=n-1-x-y
            if x>=y>=z: continue
            pattern=[0]*x+[1]*y+[2]*z
            clauses.append([-e(0,j,c) for j,c in enumerate(pattern,1)])
    if counts is not None:
        assert len(counts)==3 and sum(counts)==n-1 and counts[0]>=counts[1]>=counts[2]>=0
        # Choose vertex 0 incident to a globally maximum color degree.
        pattern=[0]*counts[0]+[1]*counts[1]+[2]*counts[2]
        clauses.extend([e(0,j,c)] for j,c in enumerate(pattern,1))
        cap=counts[0]
        for i in range(n):
            hs=[h(i,c) for c in range(3)]
            clauses.extend([-x,-y] for x,y in it.combinations(hs,2))
            for c in range(3):
                v=[e(i,j,c) for j in range(n) if i!=j]
                clauses.extend([-x for x in s] for s in it.combinations(v,cap+1))
                if cap<=a:
                    clauses.append([-h(i,c)])
                    dmin=(n-2+cap)//cap
                    clauses.extend(list(s) for s in it.combinations(v,n-dmin))
        # Lex-minimal coloring under permutations fixing 0 satisfies row
        # lex comparisons for every transposition i,j>=1.
        for i,j in it.combinations(range(1,n),2):
            prev=None
            for k in range(n):
                if k in (i,j): continue
                for c in range(3):
                    for d in range(c):
                        clauses.append(([-prev] if prev else [])+[-e(i,k,c),-e(j,k,d)])
                nxt=var(('p',i,j,k))
                for c in range(3):
                    clauses.append(([-prev] if prev else [])+[-e(i,k,c),-e(j,k,c),nxt])
                prev=nxt
    return len(ids),clauses,ids

def violations(a, colors):
    n=2*a+2
    assert len(colors)==n*(n-1)//2
    neighbors=[[set() for i in range(n)] for c in range(3)]
    for (i,j),c in colors.items():
        neighbors[c][i].add(j); neighbors[c][j].add(i)
    return [(i,j,c) for (i,j),ec in colors.items() for c in range(3)
            if ec!=c and len(neighbors[c][i])<=a and len(neighbors[c][j])<=a
            and not neighbors[c][i]&neighbors[c][j]]

def triples(a, cap):
    return [(cap,y,2*a+1-cap-y) for y in range(cap+1)
            if 0<=2*a+1-cap-y<=y]

def solve(a, counts, out, seconds, checker):
    nv,cls,ids=make_cnf(a,counts)
    tag='a'+str(a)+(''.join(map(str,counts)) if counts is not None else '')
    out.mkdir(parents=True,exist_ok=True)
    cnf=out/(tag+'.cnf'); proof=out/(tag+'.lrat')
    cnf.write_text(f'p cnf {nv} {len(cls)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in cls))
    print(tag, 'vars',nv,'clauses',len(cls), 'CNF SHA256',hashlib.sha256(cnf.read_bytes()).hexdigest(),flush=True)
    with (out/(tag+'.solver.txt')).open('w+') as f:
        try:
            r=subprocess.run(['cadical','-q','--lrat','--no-binary',str(cnf),str(proof)],
                             stdout=f,stderr=subprocess.STDOUT,timeout=seconds)
        except subprocess.TimeoutExpired:
            proof.unlink(missing_ok=True)
            print(tag,'TIMEOUT (no conclusion)',flush=True)
            return 2
        f.seek(0);log=f.read()
    print(log,flush=True)
    if r.returncode==20:
        subprocess.run([checker,str(cnf),str(proof)],check=True)
        with proof.open('rb') as f: digest=hashlib.file_digest(f,'sha256').hexdigest()
        print(tag,'LRAT SHA256',digest,'bytes',proof.stat().st_size,flush=True)
        # Keep small exact certificates; larger traces remain reproducible
        # from this generator, solver version, and digest.
        if proof.stat().st_size>100_000_000: proof.unlink()
        return 0
    if r.returncode==10:
        model={int(x) for line in log.splitlines() if line.startswith('v ')
               for x in line.split()[1:] if int(x)>0}
        assert all(any((lit>0)==(abs(lit) in model) for lit in c) for c in cls)
        colors={(i,j):c for (typ,*ks),v in ids.items() if typ=='e' and v in model for i,j,c in [ks]}
        assert not violations(a,colors)
        n=2*a+2
        word=''.join(str(colors[i,j]) for i in range(n) for j in range(i+1,n))
        (out/(tag+'.witness.txt')).write_text(word+'\n')
        print(tag,'VERIFIED SAT WITNESS',word,flush=True)
        proof.unlink(missing_ok=True)
        return 0
    raise RuntimeError(f'unexpected solver exit {r.returncode}')

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--base',action='store_true')
    p.add_argument('--cap',type=int)
    p.add_argument('--seconds',type=int,default=300)
    p.add_argument('--out',type=pathlib.Path,required=True)
    p.add_argument('--checker',required=True)
    a=p.parse_args()
    cases=[(j,None) for j in (2,3,4)] if a.base else [(5,t) for t in triples(5,a.cap)]
    assert cases
    status=0
    for j,t in cases: status=max(status,solve(j,t,a.out,a.seconds,a.checker))
    raise SystemExit(status)
if __name__=='__main__': main()
