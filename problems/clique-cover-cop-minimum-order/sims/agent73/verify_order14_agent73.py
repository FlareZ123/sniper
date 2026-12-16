"""Complete finite residual verification for f_conn(3)>=15.

Read the manuscript's core reduction and normal-form completeness proof.
Only exact graph masks, dominating pairs and direct two-turn certificates
are used. No optimization, unbounded search, external package or SAT solver.
"""
import hashlib,json
from pathlib import Path
import check_core12_plus2 as c12
import check_core445_plus1 as c13
import check_core455 as c455

def require(ok,message):
    if not ok:raise ValueError(message)

def main():
    output={};total=0
    expect={
      'zero_different':(512,414,32,66),
      'one_same_endpoint':(65536,52992,9789,2755),
      'one_two_endpoints':(131072,105984,17463,7625),
      'one_endpoint_opposite':(8192,0,7059,1133),
    }
    for name,e in expect.items():
        r=c12.run(name);c=r['counts']
        actual=tuple(c.get(k,0) for k in ('extensions','core_dominating_pair','other_dominating_pair','two_turn'))
        require(actual==e,('core12 count mismatch',name,actual));require(not r['examples'],'unexpected exception')
        output[name]=c;total+=e[0]
    r=c13.run();c=r['counts']
    require(c=={'cores':212,'extensions':271360,'dominating_pair':259544,'two_turn':11816},('core445 count mismatch',c))
    require(r['core_counts']=={'column_multisets':15560,'degree_pass':1724,'intersection_pass':212},'core enumeration mismatch')
    require(not r['examples'],'unexpected exception');output['core445_plus1']=c;total+=c['extensions']
    r=c455.run();c=r['counts']
    require(r['allowed_columns']==[12,13,14,17,18,19],'allowed column mismatch')
    require(c=={'templates':168,'admissible':60,'dominating_pair':54,'two_turn':6},('core455 mismatch',c))
    require(not r['examples'],'unexpected exception');output['core455']=c;total+=c['admissible']
    require(total==476732,'total mismatch')
    files=['verify_order14_agent73.py','check_core12_plus2.py','check_core445_plus1.py','check_core455.py','check_core_small.py','cop_solver.py']
    hashes={p:hashlib.sha256(Path(__file__).with_name(p).read_bytes()).hexdigest() for p in files}
    return {'verdict':'PASS','finite_cases':total,'residuals':output,'source_sha256':hashes,
            'scope':'all finite order14 residuals after the analytic core reductions; every case has a dominating pair or independently set-checked capture-by-second-move certificate'}

if __name__=='__main__':print(json.dumps(main(),sort_keys=True,indent=2))
