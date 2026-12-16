// Agent 8: exact ordinary cross-palette spaces, including split 3+7.
// Compile from this directory. The pinned underlying core is shared with the
// previous odd13 certificate; renamed main is not executed.
#define main odd13_original_main
#include "cluster_four_odd13_agent8.cpp"
#undef main
int main(){
 S=12; set<M> all[14];
 for(A=3;A<=5;A++){
  B=10-A; for(auto& c:anchors)c.clear();
  extend(1,1,{{}},{{}},{{}},{});
  cerr<<"split="<<A<<"+"<<B<<"\n";
  for(int u=9;u<=S;u++){
   map<int,int> h; for(auto &P:anchors[u]){h[P[0].size()]++; all[u].insert(P);}
   cerr<<u<<":";for(auto [d,n]:h)cerr<<" "<<d<<"="<<n;cerr<<"\n";
   if(A>=4&&u<=11)for(auto &P:anchors[u])if(P[0].size()!=1)throw runtime_error("unexpected rank");
  }
 }
 cerr<<"calls="<<calls<<" finals="<<finals<<"\n";
 for(int u=9;u<=S;u++){
  map<int,int> h;for(auto &P:all[u])h[P[0].size()]++;
  cerr<<u<<":";for(auto [d,n]:h)cerr<<" "<<d<<"="<<n;cerr<<"\n";
  for(auto &P:all[u]){cout<<u<<" "<<P[0].size();for(auto&v:P)for(auto x:v)cout<<" "<<x;cout<<"\n";}
 }
 if(calls!=124087||finals!=1400||all[9].size()!=1||all[10].size()!=3||all[11].size()!=49||all[12].size()!=310)throw runtime_error("unexpected census");
}
