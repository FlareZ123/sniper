# Triggered after registering the workflow on the default branch; generated Lean certificate is checked in CI.
# Deterministic certificate extractor for the locally admissible p=17 profile.
from itertools import combinations
P=17
X=[
 (3,11),(11,11),(2,5),(6,1),(7,7),(9,13),(2,7),(16,3),(6,9),(4,5),
 (16,1),(14,5),(15,13),(12,1),(0,9),(9,3),(7,9),(15,3),(3,5),(8,7),(4,11),
]
assert len(X)==21 and len(set(X))==21 and (0,0) not in X

def directions():
    for d in range(17):
        yield d, lambda x,y,d=d:(x-d*y)%P
    yield 17, lambda x,y:y

def profile_stats():
    vals=[]
    for d,proj in directions():
        bins=[sum(proj(*z)==t for z in X) for t in range(P)]
        gains=[]
        for t,k in enumerate(bins):
            for _ in range(3):
                v=k if t==0 else k-1
                while v>0:
                    gains.append(v);v-=2
        energy=sum((k+(t==0))*(k+(t==0)-1)//2 for t,k in enumerate(bins))
        vals.append((d,max(bins),bins[0],sum(sorted(gains,reverse=True)[:6]),energy))
    maxima=tuple(max(z[i] for z in vals) for i in range(1,5))
    assert maxima[0] <= 4 and maxima[1] <= 3 and maxima[2] <= 16 and maxima[3] <= 23, maxima
    return maxima,vals

def restricted(h):
    return {
        (sum(X[i][0] for i in I)%P,sum(X[i][1] for i in I)%P)
        for I in combinations(range(21),h)
    }

patterns=[]
witness_count=[0]*21
for I in combinations(range(21),6):
    sx=sum(X[i][0] for i in I); sy=sum(X[i][1] for i in I)
    if sx%P==0 and sy%P==0:
        a=[int(i in I) for i in range(21)]
        patterns.append((a,(-sx//P)%P,(-sy//P)%P,I,sx,sy))
        for i in I: witness_count[i]+=1
assert len(patterns)>0
assert min(witness_count)>0
rigidity=[next(r[3] for r in patterns if i in r[3]) for i in range(21)]

def inconsistent(rows, rhs_index=1):
    M=[r[0][:]+[r[rhs_index]] for r in rows]
    pivot=0
    for c in range(21):
        k=next((k for k in range(pivot,len(M)) if M[k][c]%P),None)
        if k is None: continue
        M[pivot],M[k]=M[k],M[pivot]
        inv=pow(M[pivot][c],-1,P)
        M[pivot]=[v*inv%P for v in M[pivot]]
        for k in range(len(M)):
            if k!=pivot and M[k][c]:
                z=M[k][c]
                M[k]=[(x-z*y)%P for x,y in zip(M[k],M[pivot])]
        pivot+=1
    return any(not any(r[:21]) and r[21] for r in M)

def left_null_witness(rows, rhs_index=1):
    m=len(rows)
    M=[r[0][:]+[r[rhs_index]]+[int(i==j) for j in range(m)] for i,r in enumerate(rows)]
    pivot=0
    for c in range(21):
        k=next((k for k in range(pivot,m) if M[k][c]%P),None)
        if k is None: continue
        M[pivot],M[k]=M[k],M[pivot]
        inv=pow(M[pivot][c],-1,P)
        M[pivot]=[v*inv%P for v in M[pivot]]
        for k in range(m):
            if k!=pivot and M[k][c]:
                z=M[k][c]
                M[k]=[(x-z*y)%P for x,y in zip(M[k],M[pivot])]
        pivot+=1
    bad=next((r for r in M if not any(r[:21]) and r[21]),None)
    assert bad is not None
    return [z%P for z in bad[22:]],bad[21]%P,pivot

assert inconsistent(patterns,1)
y_inconsistent=inconsistent(patterns,2)
weights,residual,rank=left_null_witness(patterns,1)
selected=[r for w,r in zip(weights,patterns) if w]
changed=True
while changed:
    changed=False
    for i in range(len(selected)-1,-1,-1):
        trial=selected[:i]+selected[i+1:]
        if inconsistent(trial,1):
            selected=trial
            changed=True
witness_weights,residual,rank=left_null_witness(selected,1)
assert len(selected)<=22
assert all(witness_weights)
assert residual!=0
coeff=[sum(w*r[0][j] for w,r in zip(witness_weights,selected))%P for j in range(21)]
assert coeff==[0]*21
assert sum(w*r[1] for w,r in zip(witness_weights,selected))%P==residual

maxima,dstats=profile_stats()
S5=restricted(5);S6=restricted(6)
assert (0,0) not in S5
assert (0,0) in S6

from pathlib import Path
def _lean_list(xs):
    return "[" + ", ".join(str(x) for x in xs) + "]"
lean_rows = ",\n".join(
    "  ⟨" + _lean_list(list(r[3])) + f", {w}, {r[1]}, {r[4]}, {r[5]}" + "⟩"
    for w,r in zip(witness_weights,selected)
)
lean_rigidity = ",\n".join("  " + _lean_list(list(I)) for I in rigidity)
lean_X = ", ".join("(" + str(x) + "," + str(y) + ")" for x,y in X)
lean_source = f"""import Std
namespace P17AdmissibleProfile63Generated
def p : Nat := 17
def X : Array (Nat × Nat) := #[{lean_X}]
structure Row where
  indices : List Nat
  weight : Nat
  rhsX : Nat
  baseX : Nat
  baseY : Nat
  deriving Repr
def rows : List Row := [
{lean_rows}
]
def rigidityWitnesses : List (List Nat) := [
{lean_rigidity}
]
def sumX (ids : List Nat) : Nat := ids.foldl (fun s i => s + (X[i]!).1) 0
def sumY (ids : List Nat) : Nat := ids.foldl (fun s i => s + (X[i]!).2) 0
def witnessValid (ids : List Nat) : Bool :=
  ids.length == 6 && decide ids.Nodup && sumX ids % p == 0 && sumY ids % p == 0
def rigidityValid : Bool :=
  rigidityWitnesses.length == 21 &&
  rigidityWitnesses.all witnessValid &&
  (List.range 21).all (fun i => rigidityWitnesses.any (fun w => w.contains i))
def rowValid (r : Row) : Bool :=
  r.indices.length == 6 && decide r.indices.Nodup &&
  sumX r.indices == r.baseX && sumY r.indices == r.baseY &&
  sumX r.indices % p == 0 && sumY r.indices % p == 0 &&
  r.rhsX == (p - ((r.baseX / p) % p)) % p
def coeffSum (t : Nat) : Nat :=
  rows.foldl (fun s r => s + r.weight * r.indices.count t) 0 % p
def rhsSum : Nat := rows.foldl (fun s r => s + r.weight * r.rhsX) 0 % p
def certValid : Bool :=
  rows.length > 0 && rows.all rowValid &&
  (List.range 21).all (fun t => coeffSum t == 0) && rhsSum != 0
example : rigidityValid = true := by native_decide
example : certValid = true := by native_decide
#print axioms rigidityValid
#print axioms certValid
end P17AdmissibleProfile63Generated
"""
Path(__file__).with_name("P17AdmissibleProfile63Generated.lean").write_text(lean_source)

print("profile_stats",maxima)
print("restricted_sumsets",len(S5),len(S6),"zero5_absent",True,"zero6_present",True)
print("six_zero_patterns",len(patterns),"per_type_rigidity_min",min(witness_count))
print("x_carry_system", "INCONSISTENT", "rank",rank,"minimal_rows",len(selected),"residual",residual)
print("y_carry_system", "inconsistent" if y_inconsistent else "consistent")
print("certificate_rows (weight, indices, rhs_x, rhs_y, base_x, base_y):")
for w,r in zip(witness_weights,selected):
    print(w,r[3],r[1],r[2],r[4],r[5])
print("rigidity_witnesses (one per type):")
for i,I in enumerate(rigidity):
    print(i,I)
