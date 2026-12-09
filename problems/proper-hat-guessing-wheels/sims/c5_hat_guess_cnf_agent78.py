#!/usr/bin/env python3
"""Exact DIMACS CNF for the five-color, single-guess proper-hat game on C5."""
import argparse, hashlib, itertools, json
from pathlib import Path
Q=range(5); N=5
def colorings():
    return [c for c in itertools.product(Q, repeat=N)
            if all(c[i] != c[(i+1)%N] for i in range(N))]
def build():
    v={}
    for i in range(N):
        for a in Q:
            for d in Q:
                for g in Q:
                    if g != a and g != d: v[i,a,d,g]=len(v)+1
    clauses=[]
    for i in range(N):
        for a in Q:
            for d in Q:
                xs=[v[i,a,d,g] for g in Q if g != a and g != d]
                clauses.append(xs)
                clauses += [[-xs[u],-xs[w]] for u in range(len(xs)) for w in range(u+1,len(xs))]
    cs=colorings()
    for c in cs: clauses.append([v[i,c[(i-1)%N],c[(i+1)%N],c[i]] for i in range(N)])
    assert len(v)==400 and len(cs)==1020 and len(clauses)==1595
    return v,clauses,cs
def emit(path):
    v,clauses,cs=build()
    data="\n".join([f"p cnf {len(v)} {len(clauses)}"]+
                   [" ".join(map(str,c))+" 0" for c in clauses])+"\n"
    path.write_text(data,encoding="ascii")
    meta={"graph":"C5","colors":5,"variables":len(v),"local_views":125,
          "proper_colorings":len(cs),"clauses":len(clauses),
          "sha256":hashlib.sha256(data.encode("ascii")).hexdigest(),
          "semantics":"exactly one effective guess per ordered local view; every proper coloring has a winner"}
    path.with_suffix(path.suffix+".json").write_text(json.dumps(meta,indent=2)+"\n")
    print(json.dumps(meta,sort_keys=True))
def write_lean(rule,path):
    entries=[str(rule[i,a,d]) for i in range(N) for a in Q for d in Q]
    table=", ".join(entries)
    code=f'''import Std

abbrev C5Q5Color := Fin 5
abbrev C5Q5Vertex := Fin 5

def c5Q5Table : List C5Q5Color := [{table}]

def c5Q5Next (i : C5Q5Vertex) : C5Q5Vertex :=
  ⟨(i.val + 1) % 5, Nat.mod_lt _ (by decide)⟩

def c5Q5Prev (i : C5Q5Vertex) : C5Q5Vertex :=
  ⟨(i.val + 4) % 5, Nat.mod_lt _ (by decide)⟩

def c5Q5Guess (i : C5Q5Vertex) (left right : C5Q5Color) : C5Q5Color :=
  c5Q5Table.getD (i.val * 25 + left.val * 5 + right.val) 0

def c5Q5Proper (c : C5Q5Vertex → C5Q5Color) : Prop :=
  ∀ i, c i ≠ c (c5Q5Next i)

theorem c5Q5Table_length : c5Q5Table.length = 125 := by decide

theorem c5Q5Guess_effective :
    ∀ i left right, c5Q5Guess i left right ≠ left ∧ c5Q5Guess i left right ≠ right := by
  decide

/-- A concrete five-color single-guess strategy, if the exact CNF is SAT. -/
theorem c5Q5_strategy_wins :
    ∀ c : C5Q5Vertex → C5Q5Color, c5Q5Proper c →
      ∃ i, c5Q5Guess i (c (c5Q5Prev i)) (c (c5Q5Next i)) = c i := by
  decide
'''
    path.write_text(code,encoding="utf-8")
def check(log,path,strategy_lean=None):
    v,clauses,cs=build(); ass=[False]*(len(v)+1)
    for line in log.read_text(errors="replace").splitlines():
        if line.startswith("v "):
            for token in line[2:].split():
                z=int(token)
                if z: ass[abs(z)]=z>0
    for j,c in enumerate(clauses):
        if not any(ass[abs(z)] == (z>0) for z in c): raise SystemExit(f"model violates CNF clause {j+1}")
    rule={}
    for i in range(N):
        for a in Q:
            for d in Q:
                xs=[g for g in Q if g!=a and g!=d and ass[v[i,a,d,g]]]
                if len(xs)!=1: raise SystemExit(f"view {(i,a,d)} has {len(xs)} selected guesses")
                rule[i,a,d]=xs[0]
    bad=[c for c in cs if not any(rule[i,c[(i-1)%N],c[(i+1)%N]]==c[i] for i in range(N))]
    if bad: raise SystemExit(f"decoded strategy loses on {len(bad)} proper colorings")
    out={"graph":"C5","colors":5,"proper_colorings_checked":len(cs),"uncovered_colorings":0,
         "strategy":[{"vertex":i,"left":a,"right":d,"guess":rule[i,a,d]}
                     for i in range(N) for a in Q for d in Q]}
    path.write_text(json.dumps(out,indent=2)+"\n")
    if strategy_lean: write_lean(rule,strategy_lean)
    print(f"verified winning strategy on all {len(cs)} proper colorings; wrote {path}")
if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--write-cnf",type=Path); p.add_argument("--check-model",type=Path)
    p.add_argument("--write-strategy",type=Path,default=Path("c5_strategy.json"))
    p.add_argument("--write-lean",type=Path)
    a=p.parse_args()
    if a.write_cnf: emit(a.write_cnf)
    if a.check_model: check(a.check_model,a.write_strategy,a.write_lean)
    if not a.write_cnf and not a.check_model: p.error("choose --write-cnf and/or --check-model")
