from pathlib import Path
import re,sys
source=Path(sys.argv[1] if len(sys.argv)>1 else '/tmp/TwoFatSplit91.lean').read_text()
out=Path(sys.argv[2] if len(sys.argv)>2 else '/tmp/lean91chunks');out.mkdir(exist_ok=True)
# The generated file's static reflection namespace is imported once.
start=source.index('theorem addCongr')
body=source[start:].rsplit('end TwoFat91',1)[0]
# Split only between complete top-level declarations.
parts=re.split(r'(?m)(?=^(?:def |theorem |#print ))',body)
parts=[p for p in parts if p.strip()]
chunks=[];chunk=''
for p in parts:
 if len(chunk)+len(p)>180000 and chunk:
  chunks.append(chunk);chunk=''
 chunk+=p
if chunk:chunks.append(chunk)
for i,c in enumerate(chunks):
 header=f'import {"TwoFatReflect91" if i==0 else f"Cert91Part{i-1}"}\nopen Lean.Grind\nnamespace TwoFat91\nvariable {{F : Type}} [Field F] [IsCharP F 2]\nset_option maxHeartbeats 0\nset_option maxRecDepth 100000\nset_option linter.unusedSimpArgs false\nset_option linter.unusedSectionVars false\n'
 (out/f'Cert91Part{i}.lean').write_text(header+c+'\nend TwoFat91\n')
print('chunks',len(chunks),[len(c) for c in chunks])
