#!/usr/bin/env python3
"""Build Agent27's cut-history / neutral-exchange / residual-search variant
of Agent138's integer layered transport. Existing certificate checks retained.
Usage: python neutral_transport27.py transactional_layered_agent138.cpp out.cpp
"""
from pathlib import Path
import sys
src=Path(sys.argv[1]).read_text()
def replace(a,b):
    global src
    assert src.count(a)==1, a[:80]
    src=src.replace(a,b)
replace(' auto add=[&](int arc,int v){if(f.augmentLayer(v)){f.change(arc^1,1);value++;}else f.change(arc,1);};', '''
 // The old shortest-path DAG is only a warm start. Removal can open a new
 // augmenting path not represented by its frozen labels. Bounded exact BFS
 // is a search improvement, never a feasibility assumption.
 vector<int> visited(T+1),par(T+1),localq;int stamp=0;
 long long local_success=0,local_calls=0;
 int local_limit=argc>7?atoi(argv[7]):1500;
 auto augmentLocal=[&](int start){
   if(f.augmentLayer(start))return true;
   if(local_limit<=0)return false;
   local_calls++;++stamp;localq.clear();localq.push_back(start);visited[start]=stamp;
   for(size_t h=0;h<localq.size() && localq.size()<size_t(local_limit);h++){
     int u=localq[h];
     for(int k=f.head[u];k>=0;k=f.a[k].next){int v=f.a[k].v;
       if(!f.a[k].c||v==S||visited[v]==stamp)continue;
       visited[v]=stamp;par[v]=k;
       if(v==T){while(v!=start){int p=par[v];f.change(p,-1);f.change(p^1,1);v=f.a[p^1].v;}local_success++;return true;}
       localq.push_back(v);
     }
   }
   return false;
 };
 auto add=[&](int arc,int v){if(augmentLocal(v)){f.change(arc^1,1);value++;}else f.change(arc,1);};''')
replace('int budget=max(2000,min(250000,3*oldgap));', '''int budget=max(2000,min(250000,4*oldgap));
   int neutral=0,rotated=0;
   long long local_before=local_success;
   // Revert a routed, uncharged matching to an equally uncharged group
   // when it is safe: frees one unit of total demand and may unblock
   // other choices. Old code forbade all equal-charge reversions.
   int neutral_budget=min(30000,max(2000,2*oldgap));
   if(round%3!=0 || stagnant){
     for(int gi:order){if(neutral>=neutral_budget)break;auto&g=G[gi];
       if(f.level[gs+gi]>=0)continue;
       int len=g.hi-g.lo,offset=rng()%len;
       for(int t=0;t<len&&neutral<neutral_budget;t++){int j=g.lo+(offset+t)%len;auto&it=items[j];
         if(it.b<0||f.level[it.b]>=0||f.level[it.c]>=0)continue;
         if(f.dist[gs+gi]<0 && !stagnant)continue;
         if(replace(j,-1,-1,true)){neutral++;reverted++;changes++;}
         if(neutral && neutral%refresh==0)f.labels();
       }
     }
     f.labels();
   }''')
replace('if(charge>=oldcharge)continue;int rx=route(x),ry=route(y);if(require_route&&rx+ry==0)continue;int score=100000*charge+10000*(2-rx-ry)+cutWeight[x]+cutWeight[y]+(rx?min(1000,f.dist[x]):0)+(ry?min(1000,f.dist[y]):0);', '''if(charge>oldcharge)continue;
       int rx=route(x),ry=route(y);
       auto &it=items[j];
       if(charge==oldcharge){
         if(it.b<0 || (x==it.b&&y==it.c))continue;
         if(!stagnant && round%3!=2)continue;
         if(cutWeight[x]+cutWeight[y]>=cutWeight[it.b]+cutWeight[it.c])continue;
       }
       if(require_route&&rx+ry==0)continue;int score=100000*charge+10000*(2-rx-ry)+cutWeight[x]+cutWeight[y]+(rx?min(1000,f.dist[x]):0)+(ry?min(1000,f.dist[y]):0);''')
replace('auto [b,c]=choose(j,oldcharge,tries,true);','auto [b,c]=choose(j,oldcharge,((pass==0||pass==1)&&oldgap<30000)?max(tries,1024):tries,true);')
replace('else mutated++;changes++;','else {mutated++;if((f.level[b]>=0)+(f.level[c]>=0)==oldcharge)rotated++;}changes++;')
replace('<<" extra "<<extra<<" M "','<<" neutral "<<neutral<<" rotations "<<rotated<<" local_success "<<local_success-local_before<<" extra "<<extra<<" M "')
Path(sys.argv[2]).write_text(src)
