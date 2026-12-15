#!/usr/bin/env python3
"""Independent exact regression for A69's pinned matching-cut injection.
Usage: python3 verify_matching_polarity127.py PINNED_PATCH.py
The harness compiles the actual injection with fixed quotient variables and
uses exact unit propagation, not a heuristic solver. No shape census.
"""
import ast
import hashlib
from itertools import combinations
from pathlib import Path
import subprocess
import sys
import tempfile

OLD = 'int match = ((target>>bit)&1) ? -Y[l][bit] : Y[l][bit];'
NEW = 'int match = ((target>>bit)&1) ? Y[l][bit] : -Y[l][bit];'
PIN = '136906458aff2b557972df6c3ac6320e07d429a8'
Z = [0x000f, 0x00f0, 0x0f00, 0xf000]
U = [0x7774, 0x7772, 0x0555, 0x1443]
QU = [0xffc, 0xffa, 0x16d, 0x323]


def span(vs):
    s = {0}
    for v in vs:
        s |= {x ^ v for x in s}
    return s


def q(x):
    out = 0
    for k in range(4):
        block = (x >> (4*k)) & 15
        out |= ((block & 7) ^ (7 if block & 8 else 0)) << (3*k)
    return out


def independent_witness():
    assert [q(u) for u in U] == QU
    assert span(Z) == {x for x in range(1 << 16) if q(x) == 0}
    # B=ZU^t+UZ^t, row masks. Check actual column space, not only quotient.
    rows = [0]*16
    for z,u in zip(Z,U):
        for i in range(16):
            if (z >> i) & 1: rows[i] ^= u
            if (u >> i) & 1: rows[i] ^= z
    assert all(((rows[i] >> j) & 1) == ((rows[j] >> i) & 1)
               for i in range(16) for j in range(16))
    s = span(rows)
    assert len(s) == 256 and s == span(Z+U)
    qs = span(QU)
    assert not any((1 << i) in s for i in range(16))
    true = [(i,j) for i,j in combinations(range(16),2) if ((1 << i) ^ (1 << j)) in s]
    corrected = [(i,j) for i,j in combinations(range(16),2) if q((1 << i) ^ (1 << j)) in qs]
    wrong = [(i,j) for i,j in combinations(range(16),2)
             if (t := q((1 << i) ^ (1 << j))) == 0 or (t ^ 0xfff) in qs]
    assert true == corrected == [(0,3),(1,2)]
    assert wrong == [(0,1),(0,2),(1,3),(2,3)]
    print('rank=8; true matching:', true, '; pinned graph:', wrong)


HARNESS = r'''
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
struct SAT {
    int N=0; vector<vector<int>> saved;
    int var(){return ++N;}
    void clause(vector<int> a){saved.push_back(a);}
};
struct Cover {int n=16,D=12; vector<int> qmap;};
int main(){
  Cover c; c.qmap.resize(1<<16);
  for(int x=0;x<(1<<16);++x) for(int k=0;k<4;++k){
    int b=(x>>(4*k))&15;
    c.qmap[x]|=((b&7)^((b&8)?7:0))<<(3*k);
  }
  SAT s; int Y[16][17]={}; int u[4]={0xffc,0xffa,0x16d,0x323};
  for(int l=1;l<16;++l){
    int v=0; for(int k=0;k<4;++k) if((l>>k)&1) v^=u[k];
    for(int j=0;j<c.D;++j){ Y[l][j]=s.var(); s.clause({((v>>j)&1)?Y[l][j]:-Y[l][j]}); }
  }
  // INJECTION HERE
  cout<<"p cnf "<<s.N<<" "<<s.saved.size()<<"\n";
  for(auto &cl:s.saved){for(int v:cl) cout<<v<<" ";cout<<"0\n";}
}
'''


def unit_propagate(dimacs):
    lines=dimacs.splitlines(); _,_,n,m=lines[0].split()
    n,m=int(n),int(m)
    clauses=[list(map(int,l.split()))[:-1] for l in lines[1:]]
    assert len(clauses)==m
    assigned={}
    while True:
        progress=False
        for clause in clauses:
            if any(assigned.get(abs(l)) == (l>0) for l in clause): continue
            free=[l for l in clause if abs(l) not in assigned]
            if not free: return 'UNSAT', n, m
            if len(free)==1:
                l=free[0]; assigned[abs(l)]=l>0; progress=True
        if not progress:
            assert len(assigned)==n, 'unit propagation did not determine all variables'
            assert all(any(assigned[abs(l)]==(l>0) for l in c) for c in clauses)
            return 'SAT', n, m


def replay(injection):
    with tempfile.TemporaryDirectory() as d:
        p=Path(d)/'harness.cpp'; exe=Path(d)/'harness'
        p.write_text(HARNESS.replace('// INJECTION HERE', injection))
        subprocess.run(['g++','-std=c++20','-O2',str(p),'-o',str(exe)],check=True)
        return unit_propagate(subprocess.check_output([str(exe)],text=True))


def main():
    raw=Path(sys.argv[1]).read_bytes()
    sha=hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()
    assert sha==PIN, (sha,PIN)
    node=next(n for n in ast.parse(raw).body if isinstance(n,ast.Assign)
              and any(isinstance(t,ast.Name) and t.id=='INJECTION' for t in n.targets))
    injection=ast.literal_eval(node.value)
    assert injection.count(OLD)==1 and NEW not in injection
    independent_witness()
    old=replay(injection); corrected=replay(injection.replace(OLD,NEW))
    assert old[0]=='UNSAT' and corrected[0]=='SAT', (old,corrected)
    print('actual pinned clauses:',old,'; one-line corrected clauses:',corrected)

if __name__=='__main__': main()
