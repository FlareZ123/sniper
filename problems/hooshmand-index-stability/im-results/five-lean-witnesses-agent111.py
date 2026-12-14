#!/usr/bin/env python3
"""Generate kernel-checkable Lean files from five-stable-census-agent111.py --witness-json.

Usage: python3 five-lean-witnesses-agent111.py witnesses.json output-directory
Then run lean --trust=0 -DwarningAsError=true on each generated .lean file.
No native_decide, external solver, or admitted theorem is used.
"""
import json, pathlib, sys

def lean_list(xs):
    return '['+','.join(map(str,xs))+']'

def compact_expr(T,name):
    n=len(T)
    if n%2==0 and n>=4 and all(T[2*i][1]==2*i+1 and T[1][2*i]==2*i+1 for i in range(n//2)):
        P=[[T[2*i][2*j]//2 for j in range(n//2)] for i in range(n//2)]
        rows=[sum((T[2*i][2*j]%2)<<j for j in range(n//2)) for i in range(n//2)]
        if all(T[a][b]==2*P[a//2][b//2]+((a+b+((rows[a//2]>>(b//2))&1))%2) for a in range(n) for b in range(n)):
            return f"extMul ({compact_expr(P,name)}) {lean_list(rows)}"
    if all(T[a][b]==(a+b)%n for a in range(n) for b in range(n)):
        return f"cyclic {n}"
    if name.startswith('C') and '^' in name and name.split('^')[0][1:].isdigit():
        p=int(name.split('^')[0][1:])
        if n==p*p and all(T[a][b]==((a//p+b//p)%p)*p+(a+b)%p for a in range(n) for b in range(n)):
            return f"direct {p} (cyclic {p}) (cyclic {p})"
        if n==p**4:
            def adddig(a,b):
                return sum(((a//p**j+b//p**j)%p)*p**j for j in range(4))
            if all(T[a][b]==adddig(a,b) for a in range(n) for b in range(n)):
                return f"direct {p*p} (direct {p} (cyclic {p}) (cyclic {p})) (direct {p} (cyclic {p}) (cyclic {p}))"
    return "tableMul ["+",".join(lean_list(row) for row in T)+"]"

def generate_five_lean(ws,base):
    out=base.replace("end FiveStable111\n","")
    for j,item in enumerate(ws):
        T=item['table']; n=len(T); name=item['name']
        a,b,c=(lean_list(item[k]) for k in ('A','B','C'))
        expr=compact_expr(T,name)
        out+=f'\n-- {name}, order {n}\ndef mul{j} : Mul := {expr}\n'
        out+=f'theorem witness{j} : unstableCheck {n} mul{j} {a} {b} {c} = true := by decide\n'
        out+=f'#print axioms witness{j}\n'
    return out+"#print axioms packCheck_iff\n#print axioms unstableCheck_sound\nend FiveStable111\n"

def main():
    if len(sys.argv)!=3:
        raise SystemExit(__doc__)
    ws=json.loads(pathlib.Path(sys.argv[1]).read_text())
    assert len(ws)==154
    base=pathlib.Path(__file__).with_name("FivePackingBridge111.lean").read_text()
    dest=pathlib.Path(sys.argv[2]); dest.mkdir(parents=True,exist_ok=True)
    for i in range(0,len(ws),20):
        (dest/f"FiveWitness{i//20:02}.lean").write_text(generate_five_lean(ws[i:i+20],base))
    print("generated",len(ws),"literal instability certificates")
if __name__=="__main__":main()
