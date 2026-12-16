"""Reproduce the surviving Q8 size-38 profiles using only checked certificates."""
import json,pathlib,runpy
HERE=pathlib.Path(__file__).parent
profiles=runpy.run_path(str(HERE/'q8-exact-lower-agent17.py'))['profiles']
record=json.loads((HERE/'q8-frontier-certificates-agent32.json').read_text())
checked={r['case']for r in record['cases']if r['status']=='LRAT_checked'and r.get('lean_exit')==0}
def available(*names):return all(n in checked for n in names)
def excluded(row):
    a,b,ip,iq,t,l,P,Q=row
    if a==21:
        return available({2:'21-17-i2',4:'21-17-i4-clean',5:'21-17-i5'}[ip])
    if a==20:
        if ip==2 and t==9:return available('20-18-i2-exception')
        return available(f'20-18-i{ip}-ends',f'20-18-i{ip}-center')
    assert(a,b)==(19,19)
    if ip==iq==0:
        if available('19-19-i0-p3-two','19-19-i0-atmost1'):return True
        if t>=10 and available('19-19-i0-p3-two'):return True
        return t>=11 and available('19-19-i0-p3')
    if sorted((ip,iq))==[0,2]:return available('19-19-i2-center','19-19-i2-ends')
    if ip==iq==2:return available('19-19-i22-center','19-19-i22-ends')
    if ip==iq==1:
        return available('19-19-i11-p3')or(t>=11 and available('19-19-i11-center','19-19-i11-ends'))
    assert sorted((ip,iq))==[0,1]
    return available('19-19-i1-p3-even','19-19-i1-p3-odd')or(t>=11 and available('19-19-i1-center','19-19-i1-ends'))
rows=profiles(38)
assert len(rows)==32
remaining=[r for r in rows if not excluded(r)]
print(json.dumps({'initial_profiles':len(rows),'checked_cases':len(checked),'excluded_profiles':len(rows)-len(remaining),'remaining_profiles':remaining},indent=2))
