"""Run precisely the recorded degree-4 residual obligations, in disjoint shards."""
import base64, json, hashlib, sys, concurrent.futures as cf
from base_census import bases,enc
from prepare import g
from branch import safe
MASK="AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgCIgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACAAAAAAAAKAAAkABAAAAEAQAQDAAAAIAAABCwEAIAAAAcAwAMAAAAAAAAAwAAAAAgIIAAAwA3H+/9Dw8AAAAAAAAAAAAAAAAAAAAAAAAAkAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAIAAAAAAoIAAIAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAEAAAAAAgAAAAAAAAQAAAAAAAAAQAAAAAAAAAAAAgAAEIAgAAAAIAAAAAAAAAgIIAAAgAIAAgAAAAAAAACyAAC9QC0AjQAAAgAAAAAAAAAKT6/6P6/qDiviAgAAAAADAMIEMQCADAAABAACAAAAyAIAwSAABc1wAAAAAQAADCAMcITMMgAA2DAACAAAgCAEAAREUFFQCLBiAgGAAB//7/vv8/+P8/LDwDCAAAAAAAAHABAAAAAAADAAAAAACiAAAAAAgmHgAAIApgAAAAAIAACCAAAgS4AACAABA4ciHXwAUQIAAAAACADAAAAwS8/vqvv/6oP/6gC0SUrQbdRYtCTEZERBOwRiX9Wq5lPLpIWdJWCLNq/eaoVBsA6yTRaw/1WCPNqqO+D+9IcPdp3btQLLyOsizDBL3+f++114w91yCNIL2uu777Li7rLswEQXf/9f/3/D88Ag=="
if __name__=="__main__":
    shard,nshards,seconds,nodes=map(int,sys.argv[1:])
    C=bases(3);ids=[list(map(enc,F)) for F in C]
    assert len(C)==3662
    assert hashlib.sha256(json.dumps(ids,separators=(",",":")).encode()).hexdigest()=="b84846ef1a5f0ab65d0d2725640e9189cb74ee2d1ce39e5698a7ef86817ad4f6"
    mask=base64.b64decode(MASK);ks=[i for i in range(2*len(C)) if mask[i//8]>>(i%8)&1]
    assert len(ks)==836 and sum(x.bit_count() for x in mask)==836
    ks=ks[shard::nshards];jobs=[]
    for k in ks:
        r,o=divmod(k,2);B=g(5,4)-sum(g(5-w.count("a"),4-w.count("b")) for w in C[r])
        jobs.append(((r,ids[r],4,B,"column" if o else "row"),seconds,nodes))
    out=[]
    with cf.ProcessPoolExecutor(max_workers=2) as ex,open("ci-results.jsonl","w",buffering=1) as f:
        for i,z in enumerate(ex.map(safe,jobs,chunksize=1)):
            out.append(z);f.write(json.dumps(z)+"\n")
            if z["status"]!="EXACT_CLOSED":print("UNRESOLVED",json.dumps(z),flush=True)
            elif (i+1)%10==0:print("PROGRESS",i+1,len(ks),flush=True)
    print("RESULT_JSON",json.dumps([[2*z["root"]+(z["orientation"]=="column"),z["status"],z.get("stats",{}).get("nodes",0)] for z in out],separators=(",",":")),flush=True)
    print("END",len(out),len(ks),flush=True)
