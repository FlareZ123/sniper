"""Generate bounded-size Lean files from the exact quaternary certificate JSON.
Usage: gen_quaternary_four39.py CommonSwap39.lean cert.json output_dir
"""
import sys,json,pathlib

def gen(template,cert,directory):
 src=open(template).read().split('-- minimal case')[0].replace('CommonSwap39','QuaternaryFour39').replace('(parts k N 2)','(parts k N 0)').replace('maxRecDepth 10000','maxRecDepth 30000')
 C=json.load(open(cert));p=pathlib.Path(directory);p.mkdir(parents=True,exist_ok=True)
 # Batches share the same literal path-soundness theorem; no imported axiom.
 for j in range(0,len(C),10):
  out=src
  for i,(mat,paths) in enumerate(C[j:j+10],j):
   ws=[(a,b) for a,b,c in mat for _ in range(c)];N=sum(a for a,b in ws)
   out+=f'def ws{i} : List (Nat × Nat) := {ws}\n'
   out+=f'def cert{i} : List (List Nat) := {paths}\n'
   out+=f'theorem checked{i} : verify 4 {N} ws{i} (reps 4 {N}) cert{i} = true := by decide\n'
  out+=f'\n#print axioms checked{j}\n#print axioms checked{min(j+9,len(C)-1)}\nend QuaternaryFour39\n'
  (p/f'QuaternaryFour{j:03}.lean').write_text(out)
if __name__=='__main__':gen(*sys.argv[1:])
