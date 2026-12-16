// Exhaustive ridge gluing using a conservative catalogue of 4D boundaries.
// Inspired by A112 poly4bound112.cpp; vertex/facet incidence masks, no numerics.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;constexpr int MAXN=20;
int pc(Mask m){return __builtin_popcount(m);}int first(Mask m){return __builtin_ctz(m);}
struct Poly{int n;vector<Mask> facets;vector<pair<Mask,int>> faces;vector<int> dim;array<Mask,MAXN> adj{};};
vector<Poly>T[MAXN];
struct Facet{Mask U;vector<Mask> ridges;map<Mask,int> dim;array<Mask,MAXN> adj{};};
int N,K;Mask FULL;vector<Facet> st;vector<int> rc;Mask seenV;array<Mask,MAXN> known,edge;long long nodes,leaves,dead,limit;bool halted;ofstream out;
Poly makePoly(int n,vector<Mask> F){Poly p;p.n=n;p.facets=F;set<Mask> fs{(1u<<n)-1,0};for(Mask m:F){vector<Mask> ns;for(Mask v:fs)ns.push_back(v&m);fs.insert(ns.begin(),ns.end());}vector<Mask> order(fs.begin(),fs.end());sort(order.begin(),order.end(),[](Mask a,Mask b){return pc(a)<pc(b);});p.dim.assign(1<<n,-2);p.dim[0]=-1;for(Mask m:order)if(m){int d=-1;for(Mask s:order)if(s!=m&&(s&m)==s)d=max(d,p.dim[s]);p.dim[m]=d+1;}assert(p.dim[(1u<<n)-1]==4);for(Mask m:F)assert(p.dim[m]==3);for(Mask m:fs){int d=p.dim[m];p.faces.push_back({m,d});if(d==1){assert(pc(m)==2);int a=first(m),b=first(m^(1u<<a));p.adj[a]|=1u<<b;p.adj[b]|=1u<<a;}}return p;}
Mask transform(Mask m,const vector<int>&lab){Mask r=0;for(;m;m&=m-1)r|=1u<<lab[first(m)];return r;}
Facet transform(const Poly&p,const vector<int>&lab){Facet f;f.U=transform((1u<<p.n)-1,lab);for(Mask m:p.facets)f.ridges.push_back(transform(m,lab));sort(f.ridges.begin(),f.ridges.end());for(auto [m,d]:p.faces)f.dim[transform(m,lab)]=d;for(int i=0;i<p.n;i++)f.adj[lab[i]]=transform(p.adj[i],lab);return f;}
void push(Facet f){for(Mask m:f.ridges)rc[m]++;st.push_back(move(f));}void pop(){for(Mask m:st.back().ridges)rc[m]--;st.pop_back();}
void rebuild(){known.fill(0);edge.fill(0);seenV=0;for(auto&f:st){seenV|=f.U;for(Mask s=f.U;s;s&=s-1){int v=first(s);known[v]|=f.U^(1u<<v);edge[v]|=f.adj[v];}}}
bool compatible(Mask U){for(auto&f:st){Mask I=U&f.U;if(I==U||I==f.U)return false;auto it=f.dim.find(I);if(it==f.dim.end())return false;if(it->second==3&&rc[I]>=2)return false;}return true;}
vector<Mask> vertexMasks(int idx,Mask R,Mask seen){vector<Mask>ans;Mask O=FULL^st[idx].U,unused=FULL^seen;for(Mask S=O;;S=(S-1)&O){Mask U=S|R;int n=pc(U);if(n<=K&&!T[n].empty()){
  Mask novel=U&unused,want=0,x=unused;for(int j=0;j<pc(novel);j++){want|=x&-x;x&=x-1;}
  if(novel==want&&compatible(U))ans.push_back(U);
 }if(!S)break;}return ans;}
void report(){rebuild();if(seenV!=FULL)return;for(int i=0;i<N;i++)if(pc(edge[i])<5)return;map<Mask,int> faces;for(auto&f:st)for(auto [m,d]:f.dim){auto [it,newv]=faces.emplace(m,d);if(!newv&&it->second!=d)return;}int euler=0;int counts[5]={};for(auto [m,d]:faces)if(d>=0){counts[d]++;euler+=(d%2?-1:1);}if(euler!=2)return;for(int i=1;i<=FULL;i++)if(rc[i]&&rc[i]!=2)return;
 leaves++;out<<N<<" "<<st.size();for(int d:counts)out<<" "<<d;out<<"\n";for(auto&f:st)out<<f.U<<" ";out<<"\n";out.flush();
}
void dfs(){if(halted)return;nodes++;if(limit&&nodes>limit){halted=true;return;}if(nodes%100000==0)cerr<<"progress "<<N<<" "<<K<<" "<<nodes<<" leaves "<<leaves<<" depth "<<st.size()<<"\n";
 rebuild();Mask seen=seenV;int best=-1;Mask R=0;vector<Mask> BU;size_t bs=1000000;
 for(int i=0;i<(int)st.size();i++)for(Mask r:st[i].ridges)if(rc[r]==1){auto U=vertexMasks(i,r,seen);if(U.empty()){dead++;return;}if(U.size()<bs){bs=U.size();best=i;R=r;BU=move(U);}}
 if(best<0){report();return;}auto kn=known,ed=edge;
 for(Mask U:BU){if(halted)return;int n=pc(U);map<Mask,int> needs;bool valid=true;for(auto&f:st){Mask I=U&f.U;int d=f.dim.at(I);auto [it,b]=needs.emplace(I,d);if(!b&&it->second!=d){valid=false;break;}}if(!valid)continue;
  vector<pair<Mask,int>> need(needs.begin(),needs.end());sort(need.begin(),need.end(),[](auto a,auto b){return a.second>b.second;});set<vector<Mask>> dedup;
  for(const Poly&p:T[n]){
   vector<vector<Mask>> opts;bool ok=true;for(auto [m,d]:need){vector<Mask> v;for(auto [q,e]:p.faces)if(d==e&&pc(m)==pc(q))v.push_back(q);if(v.empty()){ok=false;break;}opts.push_back(move(v));}if(!ok)continue;
   // Each possible source ridge for R, then all incidence-compatible bijections.
   for(Mask Q:p.facets)if(pc(Q)==pc(R)){
    vector<int> lab(n,-1);vector<Mask> domain(n);for(int a=0;a<n;a++)domain[a]=(Q>>a&1)?R:(U^R);
    // Distinct ridge graph degrees are preserved in an isomorphism of R.
    for(int a=0;a<n;a++)if(Q>>a&1){int d=pc(p.adj[a]&Q);for(Mask s=domain[a];s;s&=s-1){int b=first(s);if(pc(ed[b]&R)!=d)domain[a]^=1u<<b;}}
    function<void(Mask,Mask)> rec=[&](Mask assigned,Mask used){if(halted)return;if(used==U){Facet q=transform(p,lab);if(!dedup.insert(q.ridges).second)return;for(auto [m,d]:need){auto it=q.dim.find(m);if(it==q.dim.end()||it->second!=d)return;}push(move(q));dfs();pop();return;}
     int a=-1,score=MAXN+1;Mask options=0;
     for(int i=0;i<n;i++)if(lab[i]<0){Mask s=domain[i]&~used;for(Mask t=s;t;t&=t-1){int b=first(t);for(int j=0;j<n;j++)if(lab[j]>=0&&(kn[b]>>lab[j]&1)&&bool(ed[b]>>lab[j]&1)!=bool(p.adj[i]>>j&1)){s^=1u<<b;break;}}int k=pc(s);if(k<score){score=k;a=i;options=s;}if(k==0)return;}
     assert(a>=0);for(Mask s=options;s;s&=s-1){int b=first(s);lab[a]=b;Mask aa=assigned|(1u<<a);bool ok=true;
      for(int z=0;z<(int)need.size();z++){
       Mask target=need[z].first;bool match=false;Mask pre=0;for(Mask t=aa;t;t&=t-1){int j=first(t);if(target>>lab[j]&1)pre|=1u<<j;}
       for(Mask q:opts[z])if((q&aa)==pre){match=true;break;}if(!match){ok=false;break;}
      }
      if(ok)rec(aa,used|(1u<<b));lab[a]=-1;if(halted)return;
     }
    };rec(0,0);
   }
  }
 }
}
int main(int argc,char**argv){assert(argc>=3);ifstream in("templates4.dat");assert(in);int n,k;while(in>>n>>k){vector<Mask>F(k);for(Mask&m:F)in>>m;T[n].push_back(makePoly(n,F));}N=atoi(argv[1]);K=atoi(argv[2]);assert(N<MAXN&&K<N);FULL=(1u<<N)-1;rc.resize(1u<<N);int lo=argc>3?atoi(argv[3]):0,hi=argc>4?atoi(argv[4]):T[K].size();limit=argc>5?atoll(argv[5]):0;out.open("poly5-"+to_string(N)+"-"+to_string(K)+"-"+to_string(lo)+".dat");assert(out);long long total=0,L=0;for(int i=lo;i<hi;i++){nodes=leaves=dead=0;halted=false;vector<int>lab(K);iota(lab.begin(),lab.end(),0);push(transform(T[K][i],lab));dfs();pop();total+=nodes;L+=leaves;cout<<"anchor "<<i<<" nodes "<<nodes<<" leaves "<<leaves<<"\n"<<flush;if(halted){cerr<<"HALTED "<<N<<" "<<K<<" "<<i<<"\n";return 2;}}cout<<"DONE "<<N<<" "<<K<<" anchors "<<hi-lo<<" nodes "<<total<<" leaves "<<L<<"\n";}
