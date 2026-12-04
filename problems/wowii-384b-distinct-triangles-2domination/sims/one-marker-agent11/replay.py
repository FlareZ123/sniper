#!/usr/bin/env python3
"""Replay/generate all three exact integer exclusion stages.

Run from this directory: python replay.py --search [--jobs 4]
Then: python replay.py --verify
Only the generator uses scipy/numpy/numba. Verification uses Python integers.
The predetermined retained indices are deliberately not searched again.
"""
import argparse, gzip, hashlib, json, os, sys
from pathlib import Path
from collections import Counter
import concurrent.futures as cf
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
import one_marker_relax_agent52 as prior
import strong_relax as A
import split_relax as B
import leaf_relax as C
MODULES=(A,B,C)
RETAIN=(
{0,2,3,5,6,7,11,12,13,14,15,16,17,18,19,20,21,22,26,28,29,30,31,32,33,34,35,36,58,60,61,64,65,67,68,69,71,72,105,106,107,108,109,110,111,112,134,138,139,141,143,144,145,146,148,149,150,151,153,154,155,158,159,177,179,180,181,182,183,184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200,201,202,203,204,219,222,225,228,237,251,254,255,257,259,262,263,265,267,269,271,274,277,280,283,284,289,290,291,292,293,294,295,296,297,298,299,300,301,302,307,308,309,310,311,312,313,314,315,316,317,342,343,347,349,350,351,353,354,355,389,390,391,392,393,416,417,419,422,426,427,429,431,432,436,437,458,463,464,466,467,468,469,470,471,472,473,474,475,476,477,478,479,480,481,482,483,484,485,486,487,488,489,490,491,492,493,494,509,518,544,549,552,555,559,561,564,567,591,592,593,594,595,596,597,598,599,600,601,609,610,611,612,613,614,615,616,617,618,619,620,647,649,650,651,653,654,655,686,687,714,720,724,756,758,759,761,762,764,765,766,767,768,769,770,771,772,773,774,775,776,777,778,779,780,781,782,783,785,788,789,791,792,850,859,862,892,895,896,898,899,907,909,910,911,912,913,914,915,916,917,918,919,920,939,941,943,944,1036,1038,1041,1042,1044,1045,1047,1048,1049,1050,1051,1052,1053,1054,1056,1059,1060,1062,1063,1176,1177,1178,1179,1180,1182,1183,1184,1185,1291},
{8,41,42,56,57,58,59,63,75,76,77,82,83,98,99,126,132,138,143,144,145,151,152,159,165,166,167,288,408,409,410,438,443,444,445,456,457,461,462,463,502,503,504,523,524,525,526,553,659,677,678,762,783,784,809,1040,1041,1102,1103,1104},
{0,5,11,12,17,18,19,24,25,26,31,32,38,39,45,50,51,52,53,58,59,60,64,65,66,72,78,79,80,85,86,87,92,93,98,99,104,105,111,112,113,118,119,120,126,127,128,132,133,134,139,140,141,146,147,148,153,154,155,159,160,161,162,166,167,168,171,172,173,174,177,178,183,185,186,188,192,194,195,197,201,203,204,206,212,213,219,222,224,228,230,231,233,237,239,240,242,248,249,255,258,264,269,270,273,275,276,278,279,282,284,285,287,291,293,294,299,301,302,304,309,310,312,317,318,321,323,325,326,328,329,331,333,334,336,339,341,342,344,349,350,353,355,359,366,372,373,379,380,385,386,393,394,399,400,401,406,414,415,417,421,423,424,430,432,433,435,439,441,442,450,451})
EXPECTED=(dict(struct=22,cap=1,cert=1032,remain=322),dict(struct=481,cap=192,cert=1439,remain=60),dict(cap=83,cert=197,remain=172))
def initial():
    src=HERE.parent/'one-marker-certs-agent52.json.gz'
    data=src.read_bytes()
    assert hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()=='fffaa988f236a7ac87713758fa0808905484b5b7'
    # The entire earlier theorem is a dependency; replay those certificates too.
    survivors=prior.verify(src)
    R=[(h,tuple(p),b) for h,p,bs in survivors if h>13 for b in bs]
    assert len(R)==1377 and len({(h,p) for h,p,b in R})==650
    return R
def stages():
    R=initial()
    for i in range(3):
        assert len(R)==(1377,2172,452)[i]
        yield i,R
        R=[r for j,r in enumerate(R) if j in RETAIN[i]]
        if i==0:R=[(*r,k) for r in R for k in range(r[1][4]+1)]
        if i==1:R=[(*r,a) for r in R for a in range(11) if B.shape(r[0],r[1],r[3])[0][a]]
def check(i,r,record):
    M=MODULES[i];h,p,b,*sub=r;status,cert=record
    if status=='remain':return
    slots,N,rows=M.options(*r)
    if status=='struct':assert rows is None
    elif status=='cap':assert rows is not None and not M.capok(h,slots,rows)
    else:
        assert status=='cert' and rows is not None and M.capok(h,slots,rows)
        assert M.exact_gap(h,p,b,slots,N,rows,cert,*([sub[-1]] if i==2 else []))<0,r
def job(arg):
    i,j,r=arg
    if j in RETAIN[i]:return j,('remain',None)
    from search import solve
    rec=solve(i,r)
    assert rec[0] in ('struct','cap','cert'),(i,j,r,rec[0])
    return j,rec
def main():
    ap=argparse.ArgumentParser()
    g=ap.add_mutually_exclusive_group(required=True);g.add_argument('--search',action='store_true');g.add_argument('--verify',action='store_true')
    ap.add_argument('--jobs',type=int,default=4);ap.add_argument('--directory',type=Path,default=HERE)
    args=ap.parse_args();args.directory.mkdir(parents=True,exist_ok=True)
    for i,R in stages():
        f=args.directory/('stage%d.json.gz'%(i+1))
        if args.search:
            with cf.ProcessPoolExecutor(max_workers=args.jobs) as ex:
                records=[None]*len(R)
                for j,rec in ex.map(job,((i,j,r) for j,r in enumerate(R)),chunksize=1):records[j]=rec
            with gzip.open(f,'wt',encoding='utf-8') as g:json.dump(records,g,separators=(',',':'))
        else:
            with gzip.open(f,'rt',encoding='utf-8') as g:records=json.load(g)
        assert len(records)==len(R)
        assert {j for j,rec in enumerate(records) if rec[0]=='remain'}==RETAIN[i]
        counts=Counter(rec[0] for rec in records);assert counts==EXPECTED[i],counts
        # Search already checks integer certificates in each worker. Verify from disk on request.
        if args.verify:
            for r,rec in zip(R,records):check(i,r,rec)
        rr=[r for j,r in enumerate(R) if j in RETAIN[i]]
        print('stage',i+1,dict(counts),'profiles',len({(r[0],r[1]) for r in rr}),'retained by h',dict(Counter(r[0] for r in rr)),flush=True)
        if i==2:
            (args.directory/'frontier.json').write_text(json.dumps(rr,indent=2)+'\n')
    print('PASS: all nonretained branches excluded by checked exact inequalities or structural/cap checks.')
if __name__=='__main__':main()
