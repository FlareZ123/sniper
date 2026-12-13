#!/usr/bin/env python3
"""Generate seven standalone kernel-checkable Lean witness files."""
import argparse,json,pathlib
HERE=pathlib.Path(__file__).resolve().parent
p=argparse.ArgumentParser();p.add_argument('out',type=pathlib.Path);a=p.parse_args();a.out.mkdir(parents=True,exist_ok=True)
base=(HERE/'DepthFiveBaseAgent35.lean').read_text().rsplit('end DepthFiveAgent35',1)[0].rstrip()+'\n'
for w in json.loads((HERE/'witnesses.json').read_text()):
 name=f"_{w['s']}_{w['r']}";c=w['code'];r=w['residuals'];to=lambda ws:'['+',\n  '.join('['+','.join(x)+']' for x in ws)+']'
 s=base+f'\ndef c{name} : List Word := {to(c)}\n\ndef r{name} : List Word := {to(r)}\n\n'
 s+=f'theorem check{name} : closedCheck c{name} r{name} = true := by decide\n'
 s+=f'theorem ud{name} : UD (fun w => w ∈ c{name}) := closed_ud _ _ (closedCheck_sound _ _ check{name})\n'
 s+=f'theorem score{name} : score c{name} = {w["score"]} := by decide\n'
 s+=f'theorem distinct{name} : c{name}.Nodup ∧ injectiveWords c{name} = true := by decide\n'
 s+=f'#print axioms ud{name}\n#print axioms score{name}\n#print axioms distinct{name}\n\nend DepthFiveAgent35\n'
 (a.out/f'DepthFive{name}.lean').write_text(s)
