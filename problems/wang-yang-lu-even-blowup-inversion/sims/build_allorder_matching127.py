#!/usr/bin/env python3
"""Lazy exact matching constraints at every collected metabolic order.

Uses the pinned A142 solver plus the mixed diagonal unary cover by default.
No conclusions about an actual tournament are drawn from a surviving SAT model.
"""
import argparse
from pathlib import Path
from build_mixed_diagonal_cover127 import patch as mixed_patch, replace1, gitsha, PIN

CODE = r'''
// A127: Matching on each actual metabolic order, using lazy forbidden
// coefficient-pair equalities. q(pair)=0 has constant membership.
struct MatchingLazy {
 Cover&c;vector<U> supports;vector<unsigned char>bad;long long clauses=0;
 MatchingLazy(Cover&c):c(c),supports(c.sz),bad(c.sz){
  for(int i=0;i<c.n;i++)for(int j=i+1;j<c.n;j++){
   U p=(1u<<i)|(1u<<j);int q=c.qmap[p];
   if(supports[q]&p)bad[q]=1;supports[q]|=p;
  }
  sort(c.matchShifts.begin(),c.matchShifts.end(),[](const auto&a,const auto&b){return a.shift<b.shift;});
  c.matchShifts.erase(unique(c.matchShifts.begin(),c.matchShifts.end(),[](const auto&a,const auto&b){return a.shift==b.shift;}),c.matchShifts.end());
 }
 // A pair of labels l,m is forbidden when both of the currently assigned
 // quotient values appear after one order shift and their edges overlap.
 // If m=0, the second edge belongs to L, or the same label already has
 // two overlapping edges. The zero label is never a SAT variable.
 int cut(SAT&s,int Y[16][17],const int val[16],int limit,ostream*trace){
  if(bad[0]){s.clause({});if(trace)*trace<<"constant\n";clauses++;return 1;}
  bool emitted[16][16]={};int total=0;
  auto emit=[&](int l,int m,const MatchState&state){
   if(l>m)swap(l,m);if(emitted[l][m])return;
   emitted[l][m]=true;vector<int> v;
   for(int a:{l,m})if(a)for(int j=0;j<c.D;j++)v.push_back((val[a]>>j&1)?-Y[a][j]:Y[a][j]);
   s.clause(v);if(trace){*trace<<l<<" "<<m<<" "<<val[l]<<" "<<val[m]<<" "<<state.diag;for(int i=0;i<c.n;i++)*trace<<" "<<int(state.order[i]);*trace<<"\n";}clauses++;total++;
  };
  for(const auto&state:c.matchShifts){
   uint64_t shift=state.shift;
   int y[16]={};for(int l=1;l<16;l<<=1){y[l]=val[l]^int(shift&(c.sz-1));shift>>=c.D;}
   for(int l=1;l<16;l++)if(l&(l-1))y[l]=y[l&-l]^y[l^(l&-l)];
   U used=supports[0];int active[16],nact=1;active[0]=0;
   for(int l=1;l<16;l++){
    int q=y[l];if(!supports[q])continue;
    if(bad[q])emit(l,0,state);
    if(used&supports[q])for(int i=0;i<nact;i++)if(supports[y[active[i]]]&supports[q])emit(l,active[i],state);
    used|=supports[q];active[nact++]=l;
    if(total>=limit)return total;
   }
  }
  return total;
 }
};
'''

def patch(data, mixed=True):
    assert gitsha(data)==PIN
    s=mixed_patch(data) if mixed else data.decode()
    s=replace1(s,'struct Cover {','struct MatchState{uint64_t shift;P order;U diag;};\nstruct Cover {')
    s=replace1(s,'vector<int> qmap;','vector<MatchState> matchShifts;vector<int> qmap;')
    anchor=' int hit=0,nv=0;int vals[154];'
    s=replace1(s,anchor,' uint64_t msh=0;for(int k=3;k>=0;k--)msh=(msh<<D)|x[1<<k];matchShifts.push_back({msh,p,diag});\n'+anchor)
    s=replace1(s,'int avoid(Cover&c,int seconds,vector<int>& U,const string& cnf="")',CODE+'\nint avoid(Cover&c,int seconds,vector<int>& U,const string& cnf="")')
    old=s.index(' auto t=chrono::steady_clock::now()+chrono::seconds(seconds);')
    end=s.index('\nint main(',old)
    s=s[:old]+r'''
 MatchingLazy match(c);ofstream trace;if(s.save)trace.open(cnf+".matching");auto t=chrono::steady_clock::now()+chrono::seconds(seconds);
 ccadical_set_terminate(s.s,&t,terminate);int r=0,iterations=0;
 while(true){
  if(chrono::steady_clock::now()>=t){r=0;break;}
  r=ccadical_solve(s.s);if(r!=10)break;iterations++;
  int val[16]={};for(int l=1;l<16;l++)for(int j=0;j<c.D;j++)if(ccadical_val(s.s,Y[l][j])>0)val[l]|=1<<j;
  int d=0;for(int l=1;l<16;l<<=1)if(ccadical_val(s.s,dg[l])>0)d|=l;
  // At most 120 label-pair constraints can be added per model. The cut
  // checks all collected shifts unless the explicit cut batch limit hits.
  int ncut=match.cut(s,Y,val,120,s.save?&trace:nullptr);
  if(!ncut){for(int l=1;l<16;l<<=1)U.push_back(val[l]);U.push_back(d);break;}
 }
 cerr<<"allorder-matching shifts="<<c.matchShifts.size()<<" iterations="<<iterations<<" clauses="<<match.clauses<<" result="<<r<<"\n";
 if(s.save){ofstream f(cnf);f<<"p cnf "<<s.N<<" "<<s.saved.size()<<"\n";for(auto&v:s.saved){for(int x:v)f<<x<<" ";f<<"0\n";}}
 return r;}
'''+s[end:]
    return s

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('base',type=Path);p.add_argument('output',type=Path);p.add_argument('--no-mixed',action='store_true')
    a=p.parse_args();a.output.write_text(patch(a.base.read_bytes(),not a.no_mixed))
