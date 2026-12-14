"""Row-parallel exact verification; restart from completed row files."""
import json,time,sys
from concurrent.futures import ProcessPoolExecutor,as_completed
from tame_verify_disc91 import verify_row,all_ranges
from pathlib import Path

def run(row):
    h,p,W,Emin,cuts=row
    t=time.time()
    res=verify_row(2*h,p,W,Emin,cuts)
    return h,p,W,res,time.time()-t

if __name__=='__main__':
    lo,hi=map(int,sys.argv[1:3])
    path=Path(sys.argv[3] if len(sys.argv)>3 else 'tame-disc-results91')
    path.mkdir(exist_ok=True,parents=True)
    rows=[]
    for h in range(lo,hi+1):
        allr=list(all_ranges(2*h))
        print('h',h,'total rows',len(allr),flush=True)
        for p,W,Emin,cuts in allr:
            f=path/f'{h}-{p}-{W}.json'
            if not f.exists():rows.append((h,p,W,Emin,cuts))
    print('rows left',len(rows),flush=True)
    rows.sort(key=lambda t:(t[0],-(max(t[4].values())-t[3])))
    with ProcessPoolExecutor(max_workers=4) as pool:
        for i,fut in enumerate(as_completed([pool.submit(run,row) for row in rows]),1):
            h,p,W,res,secs=fut.result()
            f=path/f'{h}-{p}-{W}.json'
            tmp=f.with_suffix('.tmp')
            tmp.write_text(json.dumps(res));tmp.replace(f)
            if res['bad'] or secs>3 or i%20==0:print('done',i,h,p,W,res['count'],res['bad'],round(secs,2),flush=True)
