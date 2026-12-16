#!/usr/bin/env python3
"""Generate literal moment polynomials and independently kernel-check every recurrence cell.
No numerical claims rely on Python's computation: each generated literal is checked in Lean.
"""
from math import comb
from pathlib import Path

def add(p,q):
    p=p[:]
    for c,m in q:
        for i,(d,n) in enumerate(p):
            if m==n:
                p[i]=((c+d)%11,n);break
        else:p.append((c%11,m))
    return p

def scale(c,p):return [(c*d%11,m) for d,m in p]
def var(v,p):return [(d,tuple(sorted((v,)+m))) for d,m in p]
def full(k,h,j):
    p=[]
    for t in range(h+1):p=add(p,scale(comb(h,t)*j**t,var(t+1,rows[h-t][k])))
    return p

def alt(h,k):
    p=[]
    for j in range(k,0,-1):p=add(full(k-j,h,j),scale(10,p))
    return p
rows=[ [[(comb(78,k)%11,())] for k in range(40)] ]
for h in range(1,11):rows.append([alt(h-1,k) for k in range(40)])
def pp(p):return '['+','.join('('+str(c)+',['+','.join(map(str,m))+'])' for c,m in p)+']'
for h,row in enumerate(rows):
    s=f'import Scalar39'+('Polynomials' if h==0 else f'MomentRow{h-1}')+'\n\nnamespace Scalar39Agent50\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\nset_option exponentiation.threshold 10000\n'
    s+=f'def row{h} : Array MomentPoly := #[\n'+',\n'.join(map(pp,row))+'\n]\n'
    s+=f'def table{h} : PolyTable := #['+','.join(f'row{i}' for i in range(h+1))+']\n'
    expr='basePolyRow[k]!' if h==0 else f'altMarkPoly table{h-1} {h-1} 1 k'
    if h==0:
        s+=f"theorem pascal78_literal : pascalRow 78 = #[{",".join(str(p[0][0]) for p in row)}] := by decide +kernel\n"
    for k in range(40):
        e='basePolyRow['+str(k)+']!' if h==0 else f'altMarkPoly table{h-1} {h-1} 1 {k}'
        s+=f'theorem row{h}cell{k} : {e} = row{h}[{k}]! := by ' + (f'simp [basePolyRow,pascal78_literal,row0]\n' if h==0 else 'decide +kernel\n')
    s+=f'theorem row{h}check (k:Nat) (hk:k<40) : {expr} = row{h}[k]! := by\n'
    s+='  have hc : '+' ∨ '.join(f'k={k}' for k in range(40))+' := by omega\n'
    s+='  rcases hc with '+'|'.join(['rfl']*40)+'\n'
    s+=''.join(f'  · exact row{h}cell{k}\n' for k in range(40))
    s+=f'theorem row{h}correct (xs:List Nat) (hm:xs.length=78) (k:Nat) (hk:k<40) : evalPoly (labelMoment xs) row{h}[k]!%11=jet xs k {h} 0%11 := by\n'
    s+=f'  rw [← row{h}check k hk]\n'
    if h==0:s+='  exact basePoly_correct xs hm k hk\n'
    else:
        s+=f'  apply jetPoly_next xs table{h-1} {h-1} (by decide) _ k hk\n  intro t ht j hj\n'
        if h==1:s+='  have he:t=0 := by omega\n  subst t\n  exact row0correct xs hm j hj\n'
        else:
            s+='  have he : '+' ∨ '.join(f't={i}' for i in range(h))+' := by omega\n  rcases he with '+'|'.join(['rfl']*h)+'\n'
            s+=''.join(f'  · exact row{i}correct xs hm j hj\n' for i in range(h))
    s+=f'#print axioms row{h}correct\nend Scalar39Agent50\n'
    Path(f'Scalar39MomentRow{h}.lean').write_text(s)
    print(h,len(s),[(c,m) for c,m in row[39] if c])
