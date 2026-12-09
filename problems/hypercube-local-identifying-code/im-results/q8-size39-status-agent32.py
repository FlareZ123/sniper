#!/usr/bin/env python3
"""Report conservative complete-family exclusions for the size-39 Q8 frontier."""
import json
from pathlib import Path
root=Path(__file__).parent
plan=json.loads((root/'q8-size39-status-agent32.json').read_text())
data=json.loads((root/'q8-size39-certificates-agent32.json').read_text())
records=data['cases']
assert len({r['case'] for r in records})==len(records)
checked={r['case'] for r in records if r['status']=='LRAT_checked' and r.get('lean_exit')==0 and r.get('solver_exit')==20}
for r in records:
    assert r['parameters']==plan['cases'][r['case']]
    if r['case'] in checked:
        assert all(len(r[k])==64 for k in ('cnf_sha256','lrat_sha256','source_sha256','helper_sha256','checker_sha256'))
groups=plan['groups']
assert len(groups)==plan['group_count']==36
assert sum(g['profiles'] for g in groups)==plan['profile_count']==75
excluded=[g for g in groups if any(set(family)<=checked for family in g['sufficient_refutation_families'])]
remaining=[g for g in groups if g not in excluded]
assert all(g['parameters'][2]+g['parameters'][3]>0 for g in remaining)
assert all(g['group'] in ('20-19-0-1','20-19-0-2','20-19-2-0') for g in remaining if sum(g['parameters'][2:])<=2)
print(json.dumps({
    'checked_refutations':len(checked),
    'timeouts':sum(r['status']=='timeout' for r in records),
    'excluded_groups':len(excluded),
    'excluded_profiles':sum(g['profiles'] for g in excluded),
    'remaining_groups':len(remaining),
    'remaining_profiles':sum(g['profiles'] for g in remaining),
    'remaining':{g['group']:g['profiles'] for g in remaining},
},indent=2))
