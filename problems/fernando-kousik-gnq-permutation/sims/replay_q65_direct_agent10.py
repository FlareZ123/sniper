"""Generate bounded-memory Lean chunks and kernel-check literal Q6.5 (4,5).
Run with LEAN=/path/to/lean python3 sims/replay_q65_direct_agent10.py.
The Python-generated numbers are checked by ordinary Lean decide, not trusted.
"""
from pathlib import Path
from tempfile import TemporaryDirectory
import os, shutil, subprocess
from q65_independent_fields_agent10 import fsource, power

SETTINGS='''namespace FK65Direct10
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 2048
'''
MERGE='''theorem chunk_merge (s m n a b : Nat) (h1 : chunk s m = a) (h2 : chunk (s+m) n = b) : chunk s (m+n) = a ||| b := by
  calc
    chunk s (m+n) = chunk s m ||| chunk (s+m) n := chunk_split s m n
    _ = a ||| b := by rw [h1,h2]
'''
FINAL='''theorem literal_image_surjective (y : Nat) (hy : y < 1024) : ∃ x < 1024, g x = y := by
  have h : (chunk 0 1024).testBit y = true := by
    rw [full_mask, Nat.testBit_two_pow_sub_one]
    exact decide_eq_true hy
  unfold chunk at h
  rw [mask_mem] at h
  obtain ⟨x, hx, hxy⟩ := List.mem_map.mp h
  exact ⟨x, by simpa [List.mem_range'] using hx, hxy⟩

theorem literal_image_range (x : Nat) (hx : x < 1024) : g x < 1024 := by
  have hmem : g x ∈ (List.range' 0 1024).map g := by
    apply List.mem_map.mpr
    exact ⟨x, by simpa [List.mem_range'] using hx, rfl⟩
  have h : (chunk 0 1024).testBit (g x) = true := (mask_mem _ _).mpr hmem
  rw [full_mask, Nat.testBit_two_pow_sub_one] at h
  exact of_decide_eq_true h

def literalMap (x : Fin 1024) : Fin 1024 := ⟨g x.val, literal_image_range x.val x.isLt⟩
theorem literalMap_surjective : ∀ y : Fin 1024, ∃ x : Fin 1024, literalMap x = y := by
  intro y
  obtain ⟨x, hx, hxy⟩ := literal_image_surjective y.val y.isLt
  exact ⟨⟨x,hx⟩, Fin.ext hxy⟩

#print axioms literal_image_range
#print axioms literalMap_surjective
#print axioms rabin10
#print axioms full_mask
#print axioms literal_image_surjective
end FK65Direct10
'''

def generate(path,core):
    shutil.copyfile(core,path/'FK65Direct10Core.lean')
    values=[];chunks=[]
    for i in range(32):
        start=i*32
        # inverse of fourth Frobenius on F_(2^10) is the 256th power.
        v=0
        for x in range(start,start+32):v|=1<<power(fsource(x,5,2,1033),256,1033)
        values.append(v);chunks.append(f'theorem c{i} : chunk {start} 32 = {hex(v)} := by decide\n')
    for j in range(8):
        s='import FK65Direct10Core\n'+SETTINGS+''.join(chunks[4*j:4*j+4])
        s+=''.join(f'#print axioms c{i}\n' for i in range(4*j,4*j+4))+'end FK65Direct10\n'
        (path/f'FK65Direct10Group{j}.lean').write_text(s)
    s=''.join(f'import FK65Direct10Group{j}\n' for j in range(8))+SETTINGS+MERGE
    names=[f'c{i}' for i in range(32)];width=32
    while len(values)>1:
        new=[];nn=[]
        for i in range(0,len(values),2):
            a,b=values[i:i+2];start=i*width;out=a|b;name=f'd{width}_{i//2}';nn.append(name);new.append(out)
            s+=f'theorem {name} : chunk {start} {2*width} = {hex(out)} :=\n  chunk_merge {start} {width} {width} {hex(a)} {hex(b)} {names[i]} {names[i+1]}\n'
        values,names=new,nn;width*=2
    assert values==[2**1024-1]
    s+=f'theorem full_mask : chunk 0 1024 = 2^1024-1 := {names[0]}\n\n'+FINAL
    (path/'FK65Direct10Final.lean').write_text(s)

if __name__=='__main__':
    here=Path(__file__).resolve().parent
    core=here.parent/'formal'/'FK65Direct10Core.lean'
    with TemporaryDirectory() as tmp:
        path=Path(tmp);generate(path,core)
        env=dict(os.environ,LEAN_PATH=str(path));lean=os.environ.get('LEAN','lean')
        for name in ['FK65Direct10Core']+[f'FK65Direct10Group{j}' for j in range(8)]:
            subprocess.run([lean,'-o',name+'.olean',name+'.lean'],cwd=path,env=env,check=True)
        subprocess.run([lean,'FK65Direct10Final.lean'],cwd=path,env=env,check=True)
        print('Lean literal map finite surjectivity PASS')
