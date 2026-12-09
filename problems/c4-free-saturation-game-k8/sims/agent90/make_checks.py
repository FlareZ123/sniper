from pathlib import Path
import json
N=len(json.loads(Path('cert8.json').read_text()));size=8; chunks=(N+size-1)//size
header='import GameData\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nnamespace C4Game\n'
def tree(lo,hi,indent,leaf):
 if hi-lo==1:return leaf(lo,indent)
 mid=(lo+hi)//2
 return f'{indent}by_cases h_{lo}_{hi} : i < {mid}\n{indent}· '+tree(lo,mid,indent+'  ',leaf).lstrip()+'\n'+f'{indent}· '+tree(mid,hi,indent+'  ',leaf).lstrip()
def leaf(k,indent):return f'{indent}have he : i = {k} := by omega\n{indent}subst i\n{indent}exact row_{k}'
for j in range(chunks):
 lo=j*size;hi=min(N,lo+size)
 s=header
 for i in range(lo,hi):s+=f'theorem row_{i} : RowOK cert {i} := by decide +kernel\n'
 s+=f'\ntheorem group_{j} (i : Nat) (hl : {lo} ≤ i) (hh : i < {hi}) : RowOK cert i := by\n'+tree(lo,hi,'  ',leaf)+'\nend C4Game\n'
 Path(f'GameCheck{j}.lean').write_text(s)
s='\n'.join(f'import GameCheck{j}' for j in range(chunks))+'\nnamespace C4Game\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\ntheorem all_rows (i : Nat) (hi : i < cert.size) : RowOK cert i := by\n  have hN : i < '+str(N)+' := hi\n'
# binary split by chunks
def chunk_tree(lo,hi,indent):
 if hi-lo==1:return f'{indent}exact group_{lo} i (by omega) (by omega)'
 mid=(lo+hi)//2
 return f'{indent}by_cases h_{lo}_{hi} : i < {mid*size}\n{indent}· '+chunk_tree(lo,mid,indent+'  ').lstrip()+'\n'+f'{indent}· '+chunk_tree(mid,hi,indent+'  ').lstrip()
s+=chunk_tree(0,chunks,'  ')+'\nend C4Game\n'
Path('GameAll.lean').write_text(s)
print('chunks',chunks)
