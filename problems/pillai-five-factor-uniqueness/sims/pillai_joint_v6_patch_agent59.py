from pathlib import Path
s=Path('joint5.cpp').read_text()
def replace(a,b,n=1):
 global s
 assert s.count(a)==n,(a,s.count(a),n)
 s=s.replace(a,b)
# On the ordered positive hyperbola, xy is strictly decreasing in x.
# Intersect the interval directly with its lower product cutoff as well.
needle='if(!le(high))return;if(!le(low)){V l=low,h=high;while(l<h){V m=l+(h-l)/2;if(le(m))h=m;else l=m+1;}low=l;}'
replace(needle,needle+'''
 auto ge=[&](V x){auto[n,z]=rat(x);return U(x)*n>=qlo*z;};
 if(!ge(low))return;if(!ge(high)){V l=low,h=high;while(l<h){V m=l+(h-l+1)/2;if(ge(m))l=m;else h=m-1;}high=l;}
''')
# Deterministic half-open interval of sorted three-prime tasks.
# This changes only execution selection, never the task collection.
replace('argc>=4&&argc<=14','argc>=4&&argc<=16')
replace('assert(Nmin>0&&Nmin<=N);','assert(Nmin>0&&Nmin<=N);size_t begin_task=0,end_task=SIZE_MAX;if(argc>=15)begin_task=stoull(argv[14]);if(argc>=16)end_task=stoull(argv[15]);assert(begin_task<=end_task);assert((argc<15)||shard==0);')
needle='return a.ps[2]>b.ps[2];});V done=0;'
replace(needle,'return a.ps[2]>b.ps[2];});end_task=min(end_task,tasks.size());assert(begin_task<=end_task);size_t selected=end_task-begin_task;cerr<<"SELECT TASKS ["<<begin_task<<","<<end_task<<") of "<<tasks.size()<<endl;V done=0;')
replace('if(shard&&i%100!=shard-1)continue;', 'if(i<begin_task||i>=end_task||(shard&&i%100!=shard-1))continue;',2)
Path('joint6.cpp').write_text(s)
