#!/usr/bin/env python3
"""Independent integer-only verification of the complete Ferrers-95 cover.

No discovery code, floating-point operation, cosine, eigensolver or Cholesky
factorization is imported. The parser reconstructs the entire partition tree;
each pruned envelope has either a rational path bound or a literal positive
integer supersolution for its actual physical-neighbor matrix.
"""
from __future__ import annotations

import argparse
import base64
import collections
import gzip
import hashlib
import json
import lzma
from pathlib import Path
import time


SITE_COUNT=95
SCALE=1_000_000
if not __debug__:
    raise RuntimeError("Run this certificate verifier without Python optimization (-O).")


def zigzag(rank):
    # Written by pairing the positive and negative occurrences of each radius.
    if rank==0:return 0
    radius=(rank+1)//2
    return radius if rank%2 else -radius


class Reader:
    def __init__(self,data):
        assert data[:6]==b"F95V1\n", "incorrect format header"
        self.data=data
        self.cursor=6

    def byte(self):
        assert self.cursor<len(self.data), "truncated certificate"
        result=self.data[self.cursor]
        self.cursor+=1
        return result

    def unsigned(self):
        result=shift=0
        for _ in range(10):
            byte=self.byte()
            result|=(byte&127)<<shift
            if byte<128:return result
            shift+=7
        raise AssertionError("overlong unsigned LEB128 value")


def path_bounds(bounds):
    checks=0
    assert len(bounds)==SITE_COUNT+1
    for size in range(1,SITE_COUNT+1):
        value=bounds[size]
        assert 0<value<=2*SCALE+1
        previous_previous=1
        previous=value
        assert previous>0
        checks+=1
        for _ in range(2,size+1):
            current=value*previous-SCALE*SCALE*previous_previous
            assert current>0, ("path bound failed",size)
            previous_previous,previous=previous,current
            checks+=1
    return checks


def partition_counts():
    # table[n][m]: partitions of n with largest part at most m.
    table=[[0]*(SITE_COUNT+1) for _ in range(SITE_COUNT+1)]
    for largest in range(SITE_COUNT+1):table[0][largest]=1
    for largest in range(1,SITE_COUNT+1):
        for total in range(1,SITE_COUNT+1):
            table[total][largest]=table[total][largest-1]
            if total>=largest:table[total][largest]+=table[total-largest][largest]
    return table


def make_envelope(prefix,remaining,largest):
    rows=tuple(prefix)+tuple(min(largest,remaining//j) for j in range(1,remaining+1))
    assert rows and all(0<a<=SITE_COUNT for a in rows)
    assert len(rows)<=SITE_COUNT
    assert all(a>=b for a,b in zip(rows,rows[1:]))
    return rows


def verify_row_relaxation(rows,bounds,transpose):
    if transpose:
        rows=tuple(sum(length>j for length in rows) for j in range(rows[0]))
        within,between=10,15
    else:
        within,between=15,10
    physical_order=sorted(range(len(rows)),key=zigzag)
    previous=None
    smallest=None
    for rank in physical_order:
        diagonal=SCALE*48-within*bounds[rows[rank]]
        if previous is None:
            lower=diagonal
        else:
            # Full-matrix scaled LDL lower bound. If previous/SCALE bounds
            # the previous true pivot, monotonicity and a ceiling give a
            # certified lower bound for the next one.
            numerator=between*between*SCALE*SCALE
            lower=diagonal-(numerator+previous-1)//previous
        assert lower>0, ("nonpositive row-relaxation pivot",rows,transpose,rank)
        smallest=lower if smallest is None else min(smallest,lower)
        previous=lower
    return len(rows),smallest


def verify_supersolution(rows,reader):
    points=sorted((zigzag(r),zigzag(c)) for r,width in enumerate(rows) for c in range(width))
    values={}
    for point in points:
        value=reader.unsigned()
        assert value>0, ("nonpositive supersolution entry",point)
        values[point]=value
    minimum=None
    largest=0
    for (x,y),value in values.items():
        residual=(48*value
                  -10*values.get((x-1,y),0)-10*values.get((x+1,y),0)
                  -15*values.get((x,y-1),0)-15*values.get((x,y+1),0))
        assert residual>0, ("nonpositive supersolution residual",rows,(x,y),residual)
        minimum=residual if minimum is None else min(minimum,residual)
        largest=max(largest,value)
    return len(points),minimum,largest


def verify(path):
    started=time.monotonic()
    stored=path.read_bytes()
    manifest=None
    manifest_hash=None
    if path.suffix==".json":
        manifest=json.loads(stored)
        manifest_hash=hashlib.sha256(stored).hexdigest()
        assert manifest["format"]=="ferrers95-cover-parts-v1"
        assert manifest["encoding"]=="base64"
        assert manifest["compression"] in ("gzip","xz")
        assert manifest["parts"]
        pieces=[]
        seen=set()
        for part in manifest["parts"]:
            name=part["filename"]
            assert isinstance(name,str) and Path(name).name==name
            assert name not in seen
            seen.add(name)
            raw=(path.parent/name).read_bytes()
            assert len(raw)==part["characters"]<=manifest["part_char_limit"]
            assert hashlib.sha256(raw).hexdigest()==part["sha256"]
            raw.decode("ascii")
            pieces.append(raw)
        compressed=base64.b64decode(b"".join(pieces),validate=True)
        assert len(compressed)==manifest["payload_bytes"]
        assert hashlib.sha256(compressed).hexdigest()==manifest["payload_sha256"]
        storage_encoding="base64 chunks manifest"
    elif path.name.endswith(".b64"):
        compressed=base64.b64decode(b"".join(stored.split()),validate=True)
        storage_encoding="base64"
    else:
        compressed=stored
        storage_encoding="binary"
    if compressed.startswith(b"\x1f\x8b"):
        compression="gzip"
        data=gzip.decompress(compressed)
    else:
        assert compressed.startswith(b"\xfd7zXZ\x00"), "unknown compression format"
        compression="xz"
        data=lzma.decompress(compressed)
    if manifest is not None:
        assert compression==manifest["compression"]
        assert len(data)==manifest["raw_tree_bytes"]
        assert hashlib.sha256(data).hexdigest()==manifest["raw_tree_sha256"]
    reader=Reader(data)
    bounds=[0]+[reader.unsigned() for _ in range(SITE_COUNT)]
    determinant_checks=path_bounds(bounds)
    counts=partition_counts()
    stats=collections.Counter()
    minima={"supersolution_residual":None,"row_pivot_scaled":None}
    maxima={"envelope_sites":0,"supersolution_entry":0,"depth":0}
    prefix=[]

    def visit(remaining,largest):
        marker=reader.byte()
        stats["nodes"]+=1
        maxima["depth"]=max(maxima["depth"],len(prefix))
        if marker==0:
            assert remaining>0, "a completed shape cannot branch"
            stats["branches"]+=1
            # This exact child loop is the coverage proof: every permitted
            # next part appears once, with no supplied counts trusted.
            for next_part in range(min(remaining,largest),0,-1):
                prefix.append(next_part)
                visit(remaining-next_part,next_part)
                prefix.pop()
            return
        assert marker in (1,2,3), ("unknown marker",marker)
        rows=make_envelope(prefix,remaining,largest)
        maxima["envelope_sites"]=max(maxima["envelope_sites"],sum(rows))
        stats["pruned_nodes"]+=1
        stats["partitions_covered"]+=counts[remaining][largest]
        if marker in (1,2):
            checked,minimum=verify_row_relaxation(rows,bounds,marker==2)
            stats["column_relaxations" if marker==2 else "row_relaxations"]+=1
            stats["relaxation_pivots_checked"]+=checked
            old=minima["row_pivot_scaled"]
            minima["row_pivot_scaled"]=minimum if old is None else min(old,minimum)
        else:
            checked,minimum,largest_entry=verify_supersolution(rows,reader)
            stats["supersolutions"]+=1
            stats["supersolution_entries_checked"]+=checked
            old=minima["supersolution_residual"]
            minima["supersolution_residual"]=minimum if old is None else min(old,minimum)
            maxima["supersolution_entry"]=max(maxima["supersolution_entry"],largest_entry)

    visit(SITE_COUNT,SITE_COUNT)
    assert not prefix
    assert reader.cursor==len(data), "unconsumed trailing certificate data"
    assert stats["partitions_covered"]==counts[SITE_COUNT][SITE_COUNT]
    assert stats["nodes"]==stats["branches"]+stats["pruned_nodes"]
    return {
        "status":"PASS",
        "scope":"all Ferrers shapes of95 sites; analytic compression then covers all supports of at most95 sites within the fixed A19 kernel family",
        "matrix":"48I - 10 A_horizontal - 15 A_vertical",
        "site_count":SITE_COUNT,
        "path_bound_scale":SCALE,
        "path_determinants_checked":determinant_checks,
        "statistics":dict(sorted(stats.items())),
        "minimum_certified_values":minima,
        "maximum_values":maxima,
        "compressed_bytes":len(compressed),
        "storage_encoding":storage_encoding,
        "compression":compression,
        "manifest_sha256":manifest_hash,
        "uncompressed_bytes":len(data),
        "compressed_sha256":hashlib.sha256(compressed).hexdigest(),
        "uncompressed_sha256":hashlib.sha256(data).hexdigest(),
        "verification_seconds":round(time.monotonic()-started,3),
        "acceptance_arithmetic":"Python standard-library integers only",
    }


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("certificate",type=Path,nargs="?",default=Path(__file__).with_name("ferrers95-cover96.parts.json"))
    parser.add_argument("--output",type=Path)
    args=parser.parse_args()
    result=verify(args.certificate)
    if args.output:args.output.write_text(json.dumps(result,indent=2,sort_keys=True)+"\n")
    print(json.dumps(result,sort_keys=True))
