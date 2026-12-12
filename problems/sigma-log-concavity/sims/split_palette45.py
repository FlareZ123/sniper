"""Split generated proof into separately compiled modules to bound Lean memory."""
from pathlib import Path
import sys
p=Path(sys.argv[1]) if len(sys.argv)>1 else Path('SigmaPalette45.lean')
s=p.read_text();i=s.index('theorem node4_');j=s.index('theorem counterexample65',i)
blocks=s[i:j].split('\n\ntheorem ')
Path('SigmaPaletteBase45.lean').write_text(s[:i]+'end SigmaPalette45\n')
for i in range(0,len(blocks),40):
 no=i//40
 body='\n\ntheorem '.join(blocks[i:i+40]);body=body if i==0 else 'theorem '+body
 Path(f'PaletteChunk{no:02}.lean').write_text(f'import '+('SigmaPaletteBase45' if no==0 else f'PaletteChunk{no-1:02}')+'\nset_option maxHeartbeats 0\nset_option Elab.async false\nset_option maxRecDepth 10000\nnamespace SigmaPalette45\nopen SimplicialStirling45 SigmaGraph45\n'+body+'\nend SigmaPalette45\n')
Path('SigmaPaletteFinal45.lean').write_text(f'import PaletteChunk{(len(blocks)-1)//40:02}\nset_option maxHeartbeats 0\nnamespace SigmaPalette45\n'+s[j:])
