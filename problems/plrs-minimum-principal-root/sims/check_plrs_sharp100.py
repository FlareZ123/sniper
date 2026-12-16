#!/usr/bin/env python3
"""Strict kernel replay, splitting exact source to bound peak RAM."""
import gzip
import os
import pathlib
import subprocess
import tempfile

here = pathlib.Path(__file__).parent
root = gzip.open(here/'PLRSRootCompleteness100.lean.gz', 'rt', encoding='utf-8').read()
src = gzip.open(here/'PLRSSharpGate100.lean.gz', 'rt', encoding='utf-8').read()
lean = os.environ.get('LEAN', 'lean')
ns = 'PLRSRootCompleteness100'
end = '\nend '+ns+'\n'
header = 'import PLRSSharpBase100\nset_option maxRecDepth 10000\nset_option maxHeartbeats 0\nnamespace '+ns+'\n'
with tempfile.TemporaryDirectory(prefix='plrs-sharp-100-') as tmp:
    directory = pathlib.Path(tmp)
    env = dict(os.environ)
    env['LEAN_PATH'] = tmp + (os.pathsep + env['LEAN_PATH'] if env.get('LEAN_PATH') else '')
    def run(name, contents):
        path = directory/(name+'.lean')
        path.write_text(contents, encoding='utf-8')
        subprocess.run([lean,'--error=hasSorry','-o',name+'.olean',path.name],cwd=tmp,env=env,check=True)
    run('PLRSRootBase100',root[:root.index('theorem small2_complete')]+end)
    order = [5,6,7,8,9,4]
    starts = [src.index('theorem sharp_small%d ' % i) for i in order]
    s23 = src.index('-- At L=2 and L=3')
    linear = src.index('-- Exact coefficientwise certificate')
    final = src.index('#print axioms sharp_rational_brackets',linear)
    run('PLRSSharpBase100',src[:starts[0]]+'\n#print axioms sharp_rational_brackets\n#print axioms complete_of_binary_low_mass\n'+end)
    for i,a,b in zip(order,starts,starts[1:]+[s23]):
        run('PLRSSharpSmall%d'%i,header+src[a:b]+'\n#print axioms sharp_small%d\n'%i+end)
    run('PLRSSharpSmall23',header+src[s23:linear]+end)
    run('PLRSSharpLinear100',header+src[linear:final]+end)
