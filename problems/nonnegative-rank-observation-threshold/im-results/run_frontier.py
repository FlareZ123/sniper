#!/usr/bin/env python3
"""Run each missing m27 tuple once, using two workers and exact completion records."""
import argparse
import concurrent.futures
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import queue
import subprocess
import threading
import time

BASE = Path(__file__).resolve().parent
SOURCE = BASE / 'rank6_enumerate_frontier.cpp'
EXEC = BASE / 'rank6_enumerate_frontier'
PIN = '38d52b6d0e24aa11acaa25711c348f38f95145df'
ap = argparse.ArgumentParser()
ap.add_argument('--deadline-utc', help='ISO8601 UTC stop time; default is budget seconds from now')
ap.add_argument('--budget-seconds', type=float, default=1800)
ap.add_argument('--include-interrupted', action='store_true', help='Include the two old jobs whose session disappeared')
args = ap.parse_args()
DEADLINE = (datetime.fromisoformat(args.deadline_utc).timestamp()
            if args.deadline_utc else time.time()+args.budget_seconds)
AGGREGATE = BASE / 'm27-leaf-complete.out'
MANIFEST = BASE / 'm27-leaf-manifest.jsonl'
JOBS = BASE / 'm27-leaf-jobs'
JOBS.mkdir(exist_ok=True)
STOP = BASE / 'STOP-FRONTIER'
lock = threading.Lock()
failed = threading.Event()

def now():
    return datetime.now(timezone.utc).isoformat(timespec='milliseconds')

def record(item):
    with lock:
        with MANIFEST.open('a') as f:
            f.write(json.dumps(item, sort_keys=True) + '\n')
        print(json.dumps(item, sort_keys=True), flush=True)

def completed_in(path):
    result = set()
    if path.exists():
        for line in path.read_text().splitlines():
            fields = line.split()
            if fields and fields[0] == 'COUNT':
                assert len(fields) in (17, 18, 20)
                key = tuple(map(int, fields[1:5]))
                assert key not in result
                result.add(key)
    return result

raw = SOURCE.read_bytes()
actual_pin = hashlib.sha1(b'blob ' + str(len(raw)).encode() + b'\0' + raw).hexdigest()
assert actual_pin == PIN, (actual_pin, PIN)
expected = {(p,q,27,d) for p in range(8,22) for q in range(7,29-p) for d in range(4,7)}
done = set()
for path in [BASE/'m27-p8.out', BASE/'m27-p9.out', AGGREGATE]:
    keys = completed_in(path)
    assert not (done & keys), ('duplicated earlier tuple', done & keys)
    done |= keys
assert done <= expected
remaining = expected - done
held={(9,10,27,6),(9,11,27,5)} if not args.include_interrupted else set()
ordered=sorted(remaining-held, key=lambda k:(-k[0],k[1],k[3]))
work = queue.Queue()
for key in ordered:
    work.put(key)

record({'event':'start','utc':now(),'source_blob':PIN,'binary_sha256':hashlib.sha256(EXEC.read_bytes()).hexdigest(),
        'preserved_completed':len(done),'missing':len(remaining),'workers':2,
        'deadline_utc':datetime.fromtimestamp(DEADLINE,timezone.utc).isoformat(),
        'scope':'Missing nontrivial frontier, highest p first; completed tuples and prior p7 never rerun', 'selected':len(ordered), 'held_interrupted':sorted(remaining&held)})

def worker(worker_id):
    while not failed.is_set() and not STOP.exists() and time.time() < DEADLINE:
        try:
            key = work.get_nowait()
        except queue.Empty:
            return
        if key in completed_in(AGGREGATE):
            work.task_done()
            continue
        p,q,m,d = key
        stem = f'p{p}-q{q}-m{m}-d{d}'
        out = JOBS/(stem+'.partial')
        err = JOBS/(stem+'.err')
        final = JOBS/(stem+'.out')
        assert not final.exists(), ('completed output already exists', key)
        assert not out.exists(), ('partial exists; explicit review required', key)
        cmd = [str(EXEC), str(p), str(m), str(q), str(d)]
        started = now()
        start = time.monotonic()
        record({'event':'tuple_start','tuple':key,'utc':started,'worker':worker_id,'command':cmd})
        try:
            proc = subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                                  timeout=max(1, DEADLINE-time.time()))
            output = proc.stdout
            out.write_bytes(output)
            err.write_bytes(proc.stderr)
            if proc.returncode != 0:
                raise RuntimeError(f'exit status {proc.returncode}')
            assert output.endswith(b'\n'), 'incomplete output'
            counts = []
            bad = 0
            for line in output.decode().splitlines():
                fields = line.split()
                if fields[0] == 'COUNT':
                    assert len(fields) == 20, line
                    nums = tuple(map(int, fields[1:]))
                    assert nums[:4] == key, (key,line)
                    assert all(x >= 0 for x in nums[4:])
                    counts.append(nums)
                else:
                    assert fields[0] == 'BAD', line
                    assert tuple(map(int, fields[1:4])) == (p,q,m), line
                    rows = list(map(int, fields[4:]))
                    assert len(rows)==p and sum(r.bit_count() for r in rows)==27
                    assert max(r.bit_count() for r in rows)==d
                    bad += 1
            assert len(counts)==1 and counts[0][11]==bad, (key,counts,bad)
            assert not err.read_bytes(), ('unexpected stderr',key)
            out.rename(final)
            with lock:
                with AGGREGATE.open('ab') as f:
                    f.write(output)
            record({'event':'tuple_complete','tuple':key,'started_utc':started,'ended_utc':now(),
                    'seconds':round(time.monotonic()-start,3),'source_blob':PIN,
                    'path':str(final.relative_to(BASE)), 'bytes':len(output),
                    'sha256':hashlib.sha256(output).hexdigest(), 'nodes':counts[0][4],
                    'connected':counts[0][9], 'bad':bad, 'leaf_prunes':counts[0][16],
                    'connectivity_prunes':counts[0][17], 'forced_leaf_prunes':counts[0][18],
                    'exit':0,'worker':worker_id})
        except Exception as exc:
            if isinstance(exc, subprocess.TimeoutExpired):
                out.write_bytes(exc.stdout or b'')
                err.write_bytes(exc.stderr or b'')
            failed.set()
            record({'event':'tuple_incomplete','tuple':key,'started_utc':started,'ended_utc':now(),
                    'seconds':round(time.monotonic()-start,3),'error':str(exc),
                    'partial_path':str(out.relative_to(BASE)),'worker':worker_id})
        finally:
            work.task_done()

with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
    futures = [pool.submit(worker,i) for i in range(2)]
    for future in futures:
        future.result()
record({'event':'finish','utc':now(),'new_completed':len(completed_in(AGGREGATE)),
        'queued_remaining':work.qsize(),'failed_or_timeout':failed.is_set(),'stop_file':STOP.exists()})


