from beta_automaton56 import bfs
from pathlib import Path

def li(xs):return '['+','.join(xs)+']'
def tup(xs):return '('+','.join(xs)+')'
def angle(xs):return '⟨'+','.join(xs)+'⟩'
def fmt_state(s):return angle(map(str,s))
def fmt_vec(v):return li(tup([fmt_state(s),str(w)]) for s,w in v)
def fmt_target(t):
 dc,nz,small,tr=t
 return angle([str(dc),str(nz).lower(),str(small),li(tup(map(str,u)) for u in tr)])
def fmt_node(node):
 v,t,pos=node
 return angle([fmt_vec(v),fmt_target(t),str(pos)])

def generate(e):
 states,edges=bfs(e)
 rows=[angle([fmt_node(n),*map(str,ed)]) for n,ed in zip(states,edges)]
 path=Path(f'BetaDigitCert{e}Agent56.lean')
 chunks=[rows[i:i+32] for i in range(0,len(rows),32)]
 lines=['import BetaDigitCore56','namespace BetaDigit56','set_option maxRecDepth 100000','set_option maxHeartbeats 0']
 for i,ch in enumerate(chunks):
  lines.append(f'def cert{e}chunk{i} : Array Entry := #[\n'+',\n'.join(ch)+'\n]')
 lines.append(f'def cert{e} : Array Entry := '+' ++ '.join(f'cert{e}chunk{i}' for i in range(len(chunks))))
 lines.append(f'theorem cert{e}Checked : check {e} cert{e} = true := by native_decide')
 lines.append(f'theorem cert{e}AllDigits (bs : List Bool) : good {e} (run {e} root bs) = true := checkSound {e} cert{e} cert{e}Checked bs')
 lines.append(f'#print axioms cert{e}AllDigits')
 lines.append('end BetaDigit56')
 path.write_text('\n'.join(lines)+'\n')
 print(path, path.stat().st_size)
if __name__=='__main__':
 for e in [1,3,5,7]:generate(e)
