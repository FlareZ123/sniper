"""Generate Lean path certificates from check_ternary_four39.py and template."""
import sys
from check_ternary_four39 import cover,paths

def gen(template):
 src=open(template).read().split('-- minimal case')[0].replace('CommonSwap39','TernaryFour39').replace('(parts k N 2)','(parts k N 0)')
 stats,positive,_=cover()
 for i,mat in enumerate(positive):
  ws=[(a,b) for a,b,c in mat for _ in range(c)];N=sum(a for a,b in ws)
  src+=f'def ws{i} : List (Nat × Nat) := {ws}\n'
  src+=f'def cert{i} : List (List Nat) := {paths(mat)}\n'
  src+=f'theorem checked{i} : verify 3 {N} ws{i} (reps 3 {N}) cert{i} = true := by decide\n'
 src+='\n#print axioms checked0\n#print axioms checked142\nend TernaryFour39\n'
 return src
if __name__=='__main__':
 open(sys.argv[2],'w').write(gen(sys.argv[1]))
