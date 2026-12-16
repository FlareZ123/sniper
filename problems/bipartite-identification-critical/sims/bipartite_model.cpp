#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;using U=uint64_t;using M=uint32_t;
int pc(U x){return __builtin_popcountll(x);}int first(U x){return __builtin_ctzll(x);}U bit(int i){return U(1)<<i;}
// Exact clique model for a bipartite graph with small A shore and B<=63.
// A vertices are partitioned into groups; B vertices choose one adjacent
// group (or one B singleton). Cover all cross links and internal tree edges.
struct BiModel{
 int a,b,t;vector<U>N;vector<U>groups;vector<int>answerAssign;vector<U>answerGroups;int answerSingleton=-2;uint64_t nodes=0;bool timed=false;chrono::steady_clock::time_point end;
 BiModel(int a,vector<U>n,int t,int ms):a(a),b(n.size()),t(t),N(move(n)),end(chrono::steady_clock::now()+chrono::milliseconds(ms)){}
 bool expired(){return chrono::steady_clock::now()>end;}
 struct Cover{
  vector<vector<pair<M,int>>>opts;vector<vector<pair<int,int>>>by;vector<int>chosen;int bits;uint64_t nodes=0;bool timed=false;chrono::steady_clock::time_point end;unordered_set<U>memo; // only small b for packed key; disable otherwise
  Cover(int b,int bits,chrono::steady_clock::time_point end):opts(b),by(bits),chosen(b,-1),bits(bits),end(end){}
  void prepare(){for(int j=0;j<(int)opts.size();j++){
   auto&o=opts[j];vector<pair<M,int>>v;for(int i=0;i<(int)o.size();i++){if(!o[i].first)continue;bool dom=false;for(int l=0;l<(int)o.size();l++)if(i!=l&&(o[i].first&o[l].first)==o[i].first&&(o[i].first!=o[l].first||l<i)){dom=true;break;}if(!dom)v.push_back(o[i]);}o.swap(v);
   for(int i=0;i<(int)o.size();i++)for(M s=o[i].first;s;s&=s-1)by[first(s)].push_back({j,i});
  }}
  bool rec(M need,U used){if(!need)return true;if((++nodes&2047)==0&&chrono::steady_clock::now()>end){timed=true;return false;}
   U key=0;bool pack=(int)opts.size()+bits<=64;if(pack){key=(used<<bits)|need;if(memo.count(key))return false;}
   // Necessary union of the unused vertices' possible contributions.
   M reach=0;for(int j=0;j<(int)opts.size();j++)if(!(used&bit(j)))for(auto[m,g]:opts[j])reach|=m;if(need&~reach){if(pack)memo.insert(key);return false;}
   int best=-1,nBest=INT32_MAX;for(M s=need;s;s&=s-1){int r=first(s),count=0;for(auto[j,i]:by[r])if(!(used&bit(j)))count++;if(count<nBest){best=r;nBest=count;if(count==0)break;}}
   vector<pair<int,int>> choices;for(auto[j,i]:by[best])if(!(used&bit(j)))choices.push_back({j,i});
   sort(choices.begin(),choices.end(),[&](auto x,auto y){return pc(opts[x.first][x.second].first&need)>pc(opts[y.first][y.second].first&need);});
   for(auto[j,i]:choices){auto[m,g]=opts[j][i];chosen[j]=g;if(rec(need&~m,used|bit(j)))return true;chosen[j]=-1;if(timed)return false;}
   if(pack)memo.insert(key);return false;
  }
 };
 // Enumerate all spanning trees on each group, encoding internal connectivity
 // as specified pair edges. For a<=7,t>=6, groups have size at most three.
 bool solve_groups(int singleton){int p=groups.size();if(singleton>=0){for(U g:groups)if(!(N[singleton]&g))return false;}
  vector<pair<int,int>>cross;for(int i=0;i<p;i++)for(int j=i+1;j<p;j++)cross.emplace_back(i,j);
  vector<vector<vector<pair<int,int>>>>trees;
  for(U g:groups){vector<int>v;for(U s=g;s;s&=s-1)v.push_back(first(s));vector<vector<pair<int,int>>>ts;
   if(v.size()==1)ts.push_back({});else if(v.size()==2)ts.push_back({{v[0],v[1]}});else if(v.size()==3){for(int i=0;i<3;i++)ts.push_back({{v[i],v[(i+1)%3]},{v[i],v[(i+2)%3]}});}else { // enumerate all trees by Prüfer sequence, for generic small a
    int q=v.size();uint64_t count=1;for(int i=0;i<q-2;i++)count*=q;
    for(uint64_t z=0;z<count;z++){auto w=z;vector<int>deg(q,1),seq(q-2);for(int&i:seq){i=w%q;w/=q;deg[i]++;}vector<pair<int,int>>tree;for(int i:seq){int l=find(deg.begin(),deg.end(),1)-deg.begin();tree.push_back({v[l],v[i]});deg[l]--;deg[i]--;}int x=-1,y=-1;for(int i=0;i<q;i++)if(deg[i]==1){if(x<0)x=i;else y=i;}tree.push_back({v[x],v[y]});ts.push_back(move(tree));}
   }trees.push_back(move(ts));
  }
  vector<pair<int,pair<int,int>>>internal;
  auto go=[&](auto&&self,int i)->bool{if(i<p){for(auto&tr:trees[i]){for(auto e:tr)internal.push_back({i,e});if(self(self,i+1))return true;internal.resize(internal.size()-tr.size());if(timed)return false;}return false;}
   int bits=cross.size()+internal.size();assert(bits<32);Cover c(b,bits,end);
   for(int j=0;j<b;j++)if(j!=singleton){for(int g=0;g<p;g++)if(N[j]&groups[g]){M m=0;for(int e=0;e<(int)cross.size();e++){auto[x,y]=cross[e];if((g==x&&(N[j]&groups[y]))||(g==y&&(N[j]&groups[x])))m|=M(1)<<e;}
     for(int e=0;e<(int)internal.size();e++){auto[h,xy]=internal[e];auto[x,y]=xy;if(g==h&&(N[j]&bit(x))&&(N[j]&bit(y)))m|=M(1)<<(cross.size()+e);}c.opts[j].push_back({m,g});}}
   c.prepare();bool yes=c.rec((M(1)<<bits)-1,singleton<0?0:bit(singleton));nodes+=c.nodes;if(c.timed)timed=true;
   if(yes){answerAssign=c.chosen;answerGroups=groups;answerSingleton=singleton;return true;}return false;
  };return go(go,0);
 }
 bool partitions(U remain,int p,int singleton){if(p==0)return !remain&&solve_groups(singleton);if(pc(remain)<p)return false;
  // Unordered partition via group containing least remaining A vertex.
  U x=remain&-remain,rest=remain^x;for(U s=rest;;s=(s-1)&rest){if(pc(rest^s)>=p-1){groups.push_back(x|s);if(partitions(rest^s,p-1,singleton))return true;groups.pop_back();if(timed)return false;}if(!s)break;}return false;
 }
 bool verify(){int p=answerGroups.size();vector<U>bs(p);U allA=0;for(int i=0;i<p;i++){if(!answerGroups[i]||(allA&answerGroups[i]))return false;allA|=answerGroups[i];}
  for(int j=0;j<b;j++)if(answerAssign[j]>=0){int i=answerAssign[j];if(j==answerSingleton||i>=p||!(N[j]&answerGroups[i]))return false;bs[i]|=bit(j);}
  for(int i=0;i<p;i++){U seen=answerGroups[i]&-answerGroups[i];while(true){U q=seen;for(U s=bs[i];s;s&=s-1)if(N[first(s)]&seen)q|=N[first(s)]&answerGroups[i];if(q==seen)break;seen=q;}if(seen!=answerGroups[i])return false;
   if(answerSingleton>=0&&!(N[answerSingleton]&answerGroups[i]))return false;
   for(int j=0;j<i;j++){bool ok=false;for(U s=bs[i];s;s&=s-1)if(N[first(s)]&answerGroups[j])ok=true;for(U s=bs[j];s;s&=s-1)if(N[first(s)]&answerGroups[i])ok=true;if(!ok)return false;}}
  return p+(answerSingleton>=0)==t;
 }
 int run(){if(t<3||a>12||b>63)return -1;U all=0;for(U n:N)all|=n;if(pc(all)<t-1)return 0;
  // Each component with a potential model has at least t-1 A vertices.
  // Partition only a connected component's A vertices (all nonisolated).
  while(all){U C=all&-all;while(true){U q=C;for(U n:N)if(n&C)q|=n;if(q==C)break;C=q;}all&=~C;if(pc(C)<t-1)continue;
   if(pc(C)>=t&&partitions(C,t,-1)){assert(verify());return 1;}if(timed)return -1;
   for(int j=0;j<b;j++)if(pc(N[j]&C)>=t-1){if(partitions(C,t-1,j)){assert(verify());return 1;}if(timed)return -1;}
  }return 0;
 }
};
int main(){int a,b,t,ms;while(cin>>a>>b>>t>>ms){vector<U>n(b);for(U&x:n)cin>>x;BiModel m(a,n,t,ms);int r=m.run();cout<<r<<" "<<m.nodes; if(r==1){cout<<" "<<m.answerSingleton;for(U g:m.answerGroups)cout<<" "<<g;cout<<" |";for(int x:m.answerAssign)cout<<" "<<x;}cout<<endl;}return 0;}
