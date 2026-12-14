#!/usr/bin/env python3
"""Strengthen the mass/edge projector by exact local zero-slot enumeration.
Use after strengthen_pair_projection_agent3.py --edges (and optional F=0 forward-check transform).
Read C++ from stdin and write transformed C++ to stdout.
"""
import sys
s=sys.stdin.read()
s=s.replace('int lo[Z][N]{},hi[Z][N]{},must[Z][N]{},may[Z][N]{};int fixed[Z]{};', 'int lo[Z][N]{},hi[Z][N]{},must[Z][N]{},may[Z][N]{};int fixed[Z]{};int clo[Z][2][N]{},chi[Z][2][N]{},cmust[Z][2][N]{},cmay[Z][2][N]{};uint64_t count[Z][2]{};')
s=s.replace('struct LOpt {Local graph;array<int,N> u;int cost,restoreRank;};','''struct LOpt {Local graph;array<int,N> u;int cost,restoreRank;array<Local,2> tight;array<uint64_t,2> count{};};
bool exactlocal(LOpt& a,int z){
 // The three zero-weight proper edges form a matching. Enumerate them and
 // the rank-one loop, retaining exact monotone H and restoration status.
 const int rr=a.restoreRank;Local base=a.graph;bool any=false;
 for(int lp=0;lp<2;lp++){
  Local t=base;t.lo.fill(20);t.hi.fill(-1);t.must.fill((1<<N)-1);t.may.fill(0);
  for(int m=0;m<8;m++){
   auto d=base.lo;auto adj=base.must;int e=0;for(int r=0;r<N;r++)e+=d[r];e/=2;
   for(int r=0;r<3;r++)if(m>>r&1){int q=5-r;d[r]++;d[q]++;adj[r]|=1<<q;adj[q]|=1<<r;e++;}
   int prev=100;bool ok=true;
   for(int r=0;r<N;r++){
    int v=a.u[r]+d[r]+((base.fixed>>r)&1)+(lp&&r==1);
    if(v>prev||(z==0&&v>6)||(!a.u[r]&&((v>0)!=(r==rr)))){ok=false;break;}prev=v;
   }
   if(!ok)continue;
   a.count[lp]|=1ULL<<e;
   for(int r=0;r<N;r++){t.lo[r]=min(t.lo[r],d[r]);t.hi[r]=max(t.hi[r],d[r]);t.must[r]&=adj[r];t.may[r]|=adj[r];}
  }
  if(!a.count[lp])continue;a.tight[lp]=t;
  if(!any){a.graph=t;any=true;}else for(int r=0;r<N;r++){a.graph.lo[r]=min(a.graph.lo[r],t.lo[r]);a.graph.hi[r]=max(a.graph.hi[r],t.hi[r]);a.graph.must[r]&=t.must[r];a.graph.may[r]|=t.may[r];}
 }
 return any;
}''')
s=s.replace('if(!restored){if(!mandatoryZero)out.push_back({gg,base.u,A+B,-1});}', 'if(!restored){if(!mandatoryZero){LOpt a{gg,base.u,A+B,-1};if(exactlocal(a,z))out.push_back(a);}}')
s=s.replace('out.push_back({gg,base.u,A+B,r});','LOpt a{gg,base.u,A+B,r};if(exactlocal(a,z))out.push_back(a);')
s=s.replace('tailnodes++;makebounds(tight,sel);','''tailnodes++;uint64_t totals=1;for(int z=0;z<Z;z++){
   int lp=(sel>>z)&1;if(!g.count[z][lp])return;uint64_t next=0;for(uint64_t q=g.count[z][lp];q;q&=q-1)next|=totals<<__builtin_ctzll(q);totals=next;
   copy(g.clo[z][lp],g.clo[z][lp]+N,g.lo[z]);copy(g.chi[z][lp],g.chi[z][lp]+N,g.hi[z]);copy(g.cmust[z][lp],g.cmust[z][lp]+N,g.must[z]);copy(g.cmay[z][lp],g.cmay[z][lp]+N,g.may[z]);
  }if(!(totals>>55&1))return;makebounds(tight,sel);''')
s=s.replace('int avail=0,k=N-labels.size();for(int z=0;z<Z;z++)if(!pre[labels.size()+z].empty())avail|=1<<z;if(pc(avail)<k)return;', 'int avail=0,k=N-labels.size(),forcedLoop=0;for(int z=0;z<Z;z++){if(!pre[labels.size()+z].empty()&&g.count[z][1])avail|=1<<z;if(!g.count[z][0])forcedLoop|=1<<z;}if(pc(avail)<k||(forcedLoop&~avail)||pc(forcedLoop)>k)return;')
s=s.replace('if(pc(sel)==k)subset(sel);','if(pc(sel)==k&&!(forcedLoop&~sel))subset(sel);')
s=s.replace('copy(a.graph.may.begin(),a.graph.may.end(),gg.may[z]);if(z==rc)', '''copy(a.graph.may.begin(),a.graph.may.end(),gg.may[z]);for(int lp=0;lp<2;lp++){gg.count[z][lp]=a.count[lp];if(a.count[lp]){copy(a.tight[lp].lo.begin(),a.tight[lp].lo.end(),gg.clo[z][lp]);copy(a.tight[lp].hi.begin(),a.tight[lp].hi.end(),gg.chi[z][lp]);copy(a.tight[lp].must.begin(),a.tight[lp].must.end(),gg.cmust[z][lp]);copy(a.tight[lp].may.begin(),a.tight[lp].may.end(),gg.cmay[z][lp]);}}if(z==rc)''')
assert "bool exactlocal(" in s and "totals>>55" in s and "forcedLoop&~sel" in s
sys.stdout.write(s)
