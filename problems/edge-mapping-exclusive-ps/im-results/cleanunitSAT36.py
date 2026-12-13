#!/usr/bin/env python3
"""Finite necessary odd clean K4 one-path word lemma; all ordinary cross
targets arbitrary, anomalies target interior nonresidual site positions."""
import argparse,itertools,json,os,pathlib,subprocess,hashlib
from frontier127 import CNF

def build(n):
    assert 2<=n<=16 and n%2==0
    c=CNF(); A,O,G,L,Q,X=c.AND,c.OR,c.GE,c.LE,c.EQ,c.XOR
    add,imp,atom=c.add,c.imp,c.atom
    lab={(j,a):atom(('label',j,a)) for j in range(n) for a in range(5)}
    for j in range(n):add(Q(1,[lab[j,a] for a in range(5)]))
    for j in range(n-1):
        for a in range(5):add(-lab[j,a],-lab[j+1,a])
    rem={}
    for a in range(5):
        cap=4 if a==0 else 5
        xs=[lab[j,a] for j in range(n)]
        for r in (0,3,4,5):rem[a,r]=Q(cap-r,xs) if r<=cap else -1
        add(O(rem[a,r] for r in (0,3,4,5)))
    for r in (3,4):add(c.even([rem[a,r] for a in range(5)]))
    add(-c.even([rem[a,0] for a in range(5)]))
    # First-appearance canonical positive labels, optional symmetry only.
    for j in range(n):
        for a in range(2,5):imp(lab[j,a],O(lab[k,a-1] for k in range(j)))
    fw=[atom(('forward',j)) for j in range(n-2)]
    am=[atom(('anomaly',j)) for j in range(n-2)]
    for j in range(n-3):add(fw[j],-fw[j+1])
    crosses=[]
    for j in range(n-2):
        for a,b,di in ((j,j+2,fw[j]),(j+2,j,-fw[j])):
            ordinary=A([di,-am[j]]); anomalous=A([di,am[j]])
            same=O(A([lab[a,k],lab[b,k]]) for k in range(5))
            cross=A([lab[a,0],-lab[b,0]])
            imp(ordinary,O([same,cross]));crosses.append(A([ordinary,cross]))
            if a not in (0,n-1) or b in (0,n-1):add(-anomalous)
            else:imp(anomalous,A([-same,-lab[b,0]]))
    add(L(2,crosses))
    # Negation of the claimed necessary conclusion.
    desired=A([Q(2,crosses),rem[0,0],fw[0] if fw else -1,-fw[-1] if fw else -1])
    add(-desired)
    return c

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()

def main():
    p=argparse.ArgumentParser();p.add_argument('--root',default='cleanunit36sat');a=p.parse_args();root=pathlib.Path(a.root);root.mkdir(exist_ok=True)
    cad=os.environ.get('CADICAL','cadical');check=os.environ.get('CHECK','./Check127')
    for n in range(4,17,2):
        c=build(n);d=root/str(n);d.mkdir(exist_ok=True);cnf=d/'f.cnf';lrat=d/'f.lrat'
        dg=c.write(cnf)
        z=subprocess.run([cad,'--lrat',str(cnf),str(lrat)],capture_output=True,text=True)
        if z.returncode!=20:raise RuntimeError((n,z.returncode,z.stdout[-2000:]))
        ck=subprocess.run([check,str(cnf),str(lrat)],capture_output=True,text=True,check=True)
        assert 'LRAT=true' in ck.stdout
        print(json.dumps(dict(n=n,variables=c.n,clauses=len(c.cl),cnf_sha256=dg,proof_sha256=sha(lrat),checker=ck.stdout.strip(),verified=True),sort_keys=True),flush=True)
if __name__=='__main__':main()
