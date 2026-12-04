import hashlib
import json
import pathlib
import platform
import subprocess
import time

base = pathlib.Path(__file__).resolve().parent
source = base / 'minimum_order13.cpp'
adapter = base / 'gmp_adapter/boost/multiprecision/cpp_int.hpp'

def hashes(path):
    data = path.read_bytes()
    return {'path': str(path), 'bytes': len(data),
            'sha256': hashlib.sha256(data).hexdigest(),
            'git_blob': hashlib.sha1(b'blob ' + str(len(data)).encode() + b'\0' + data).hexdigest()}

metadata = {
    'checker': hashes(source),
    'adapter': hashes(adapter),
    'backend': 'GMP mpz_class via local include alias; not a Boost compilation',
    'compiler': subprocess.check_output(['g++', '--version'], text=True).splitlines()[0],
    'compile_flags': '-O3 -std=c++17 -Wall -Wextra -Iagent8_review/gmp_adapter -lgmpxx -lgmp; assertions enabled',
    'platform': platform.platform(),
    'runs': [],
}
assert metadata['checker']['git_blob'] == 'c72f4807c0e805a60d5e5799d5262a9a66278975'
log = base / 'minimum_order13_replay.log'
record = base / 'minimum_order13_replay.json'
with log.open('w') as stream:
    stream.write(json.dumps({k:v for k,v in metadata.items() if k != 'runs'}, indent=2) + '\n')
    stream.flush()
    for degree in range(4, 13):
        started = time.monotonic()
        completed = subprocess.run([str(base / 'minimum_order13_certify'), str(degree)], capture_output=True, text=True)
        result = {'degree': degree, 'returncode': completed.returncode,
                  'seconds': time.monotonic() - started,
                  'stdout': completed.stdout, 'stderr': completed.stderr}
        metadata['runs'].append(result)
        record.write_text(json.dumps(metadata, indent=2) + '\n')
        block = 'DEGREE %s: exit=%s elapsed=%.6fs\n%s%s' % (degree, completed.returncode, result['seconds'], completed.stdout, completed.stderr)
        stream.write(block)
        stream.flush()
        print(block, end='', flush=True)
        if completed.returncode:
            raise SystemExit(completed.returncode)
print('ALL DEGREES 4..12 COMPLETED', flush=True)
