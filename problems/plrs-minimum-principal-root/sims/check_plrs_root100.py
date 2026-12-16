#!/usr/bin/env python3
"""Strict Lean replay of the exact source, using small modules to bound RAM."""
import gzip
import os
import pathlib
import subprocess
import tempfile

src = gzip.open(pathlib.Path(__file__).with_name('PLRSRootCompleteness100.lean.gz'), 'rt', encoding='utf-8').read()
lean = os.environ.get('LEAN', 'lean')
ns = 'PLRSRootCompleteness100'
end = '\nend ' + ns + '\n'
header = 'set_option maxRecDepth 10000\nset_option maxHeartbeats 0\nnamespace ' + ns + '\n'
with tempfile.TemporaryDirectory(prefix='plrs-root-100-') as tmp:
    directory = pathlib.Path(tmp)
    env = dict(os.environ)
    env['LEAN_PATH'] = tmp + (os.pathsep + env['LEAN_PATH'] if env.get('LEAN_PATH') else '')
    def run(name, contents):
        path = directory / (name + '.lean')
        path.write_text(contents, encoding='utf-8')
        subprocess.run([lean, '--error=hasSorry', '-o', name + '.olean', path.name], cwd=tmp, env=env, check=True)
    starts = [src.index('theorem small%d_complete' % i) for i in range(2, 9)]
    finish = src.index('-- Combined finite statement')
    run('PLRSRootBase100', src[:starts[0]] + end)
    for i, a, b in zip(range(2, 9), starts, starts[1:] + [finish]):
        run('PLRSRootSmall%d' % i, 'import PLRSRootBase100\n' + header + src[a:b] + end)
    run('PLRSRootAll100', ''.join('import PLRSRootSmall%d\n' % i for i in range(2, 9)) + header + src[finish:])
