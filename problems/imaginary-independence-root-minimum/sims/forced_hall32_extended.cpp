// A32 extension: rigorous coarsened-column upper bounds and arbitrary mark profiles.
// Include the original tested exact checker, but use a different main and separator.
#define main forced_hall32_original_main
#include "forced_hall32_base5.hpp"
#undef main
#include <numeric>
struct ExtendedBase : Base {
 using Base::Base;
 // A partition into K-column groups. For each chosen count in a group, all actual
 // subsets have common-neighborhood count in the indicated exact cardinality interval.
 vector<int> groups_by_rows(int rows) const {
  map<int,int> gr;
  for(int j=0;j<r;j++){int m=0;for(int i=0;i<q;i++)if((rows>>i&1)&&(d[i]>>j&1))m|=1<<i;gr[m]|=1<<j;}
  vector<int> G;for(auto [k,v]:gr)G.push_back(v);return G;
 }
 // Upper bound M_t in any clique of t marks, allowing independent link choices.
 // If stop is supplied, a single count vector with bound >=stop may abandon this partition.
 // The result is used only to prove when a completed bound is below stop.
 pair<ll,bool> upper(V L,int t,const vector<int>&G,ll stop=numeric_limits<ll>::max()) const {
  ll scalar[16][16];for(int s=0;s<=q;s++)for(int k=0;k<=r;k++)scalar[s][k]=dot(L,T[s+t][k]);
  ll box[256][13][13]; // q<=8, r=12; entries used only for 0<=lo<=hi<=r.
  for(int S=0;S<n;S++)for(int lo=0;lo<=r;lo++){ll v=numeric_limits<ll>::min();for(int hi=lo;hi<=r;hi++){v=max(v,scalar[sz[S]][hi]);box[S][lo][hi]=v;}}
  int ng=G.size();vector<int> gs(ng),cnt(ng);vector<vector<int>> dm(ng,vector<int>(n));
  for(int j=0;j<ng;j++){gs[j]=pc(G[j]);for(int S=0;S<n;S++)dm[j][S]=pc(G[j]&dn[S]);}
  ll mx=numeric_limits<ll>::min();bool completed=true;int lo[256]{},hi[256]{};
  function<void(int,int)> rec=[&](int j,int total){
   if(!completed)return;
   if(j==ng){ll v[256];unsigned char bad[256];for(int S=0;S<n;S++){int u=min(hi[S],r-t-sz[S]);bad[S]=lo[S]>u;v[S]=bad[S]?0:box[S][lo[S]][u];}
    for(int b=1;b<n;b<<=1)for(int a=0;a<n;a+=2*b)for(int s=a;s<a+b;s++){v[s+b]+=v[s];bad[s+b]|=bad[s];}
    for(int A=0;A<n;A++)if(!bad[A]&&sz[A]<=q-t){mx=max(mx,v[A]);if(mx>=stop){completed=false;return;}}
    return;
   }
   for(int c=0;c<=gs[j]&&total+c<=r-t;c++){
    // Only chosen counts vary; incremental group contributions preserve all endpoints.
    for(int S=0;S<n;S++){lo[S]+=max(0,c-dm[j][S]);hi[S]+=min(c,gs[j]-dm[j][S]);}
    rec(j+1,total+c);
    for(int S=0;S<n;S++){lo[S]-=max(0,c-dm[j][S]);hi[S]-=min(c,gs[j]-dm[j][S]);}
    if(!completed)return;
   }
  };rec(0,0);assert(mx!=numeric_limits<ll>::min());return {mx,completed};
 }
 // Exact sharper per-base profile upper bound, using a common pass over actual links.
 vector<ll> exact_profile(V L) const {
  ll scalar[5][16][16];for(int t=1;t<=h;t++)for(int s=0;s<=q;s++)for(int k=0;k<=r;k++)scalar[t][s][k]=dot(L,T[s+t][k]);
  vector<ll> mx(h+1,numeric_limits<ll>::min());ll g[5][256];int ms[256];
  for(int U:reps()){
   if(pc(U)>r-1)continue;
   for(int S=0;S<n;S++){int k=pc(U&~dn[S]);ms[S]=sz[S]+k;for(int t=1;t<=h;t++)g[t][S]=scalar[t][sz[S]][k];}
   for(int b=1;b<n;b<<=1)for(int a=0;a<n;a+=2*b)for(int j=a;j<a+b;j++){ms[j+b]=max(ms[j+b],ms[j]);for(int t=1;t<=h;t++)g[t][j+b]+=g[t][j];}
   for(int A=0;A<n;A++)for(int t=1;t<=h;t++)if(ms[A]+t<=r&&sz[A]+t<=q)mx[t]=max(mx[t],g[t][A]);
  }
  return mx;
 }
 pair<int,ll> fast_separate(){
  residue();V L=direction(target,(sqrt(5.)-1)/2);ll goal=dot(L,target);
  // Integer ceiling goal/h; if an upper reaches it, that partition cannot prove separation.
  ll stop=goal/h;if(goal%h>0)stop++;
  auto [m,ok]=upper(L,1,{(1<<r)-1},stop);
  if(ok&&goal>h*m)return {1,goal-h*m};
  // Try a small number of progressively refined partitions of columns. The exact
  // twin partition is not required: the original exact representative method is faster there.
  int used=0;Rows order(q);iota(order.begin(),order.end(),0);
  sort(order.begin(),order.end(),[&](int a,int b){return abs(2*pc(d[a])-r)<abs(2*pc(d[b])-r);});
  for(int j=0;j<min(3,q);j++){used|=1<<order[j];auto G=groups_by_rows(used);if(G.size()>5)break;auto [m2,ok2]=upper(L,1,G,stop);if(ok2&&goal>h*m2)return {2+j,goal-h*m2};}
  // Original exact cap-only and coupled-cut certificate, resetting the target before its summation.
  target={};auto [typ,gapv]=Base::separate();if(typ)return {4+typ,gapv};return {0,0};
 }
};
int main(int argc,char**argv){assert(argc>=5);init();int q=atoi(argv[1]),f=atoi(argv[2]),mw=atoi(argv[3]),minw=atoi(argv[4]),r=12,p=r-q;assert((q==7||q==8)&&f>=1&&f<=4&&mw>=1&&mw<=5&&minw>=1&&minw<=mw);auto F=internal(f,f+p,true);int start=argc>5?atoi(argv[5]):0,end=argc>6?atoi(argv[6]):F.size();assert(start>=0&&end<=int(F.size())&&start<end);vector<Rows> library;vector<int> sizes;for(int w=1;w<=mw;w++){auto M=internal(w,w,false);cerr<<"free "<<w<<" types "<<M.size()<<"\n";for(auto R:M){library.push_back(R);sizes.push_back(w);}}int fid=library.size();library.push_back({});sizes.push_back(f);vector<Rows> multis;Rows W;function<void(int,int,bool)> parts=[&](int left,int lo,bool big){if(!left){if(big){W.push_back(fid);multis.push_back(W);W.pop_back();}return;}for(int i=lo;i<fid;i++)if(sizes[i]<=left){W.push_back(i);parts(left-sizes[i],i,big||sizes[i]>=minw);W.pop_back();}};parts(q-f,0,minw==1&&q==f);cout<<"q="<<q<<" f="<<f<<" mw="<<mw<<" minw="<<minw<<" forced-types="<<F.size()<<" multisets="<<multis.size()<<" range="<<start<<":"<<end<<endl;
 array<uint64_t,9> totals{};ll minGap=numeric_limits<ll>::max();for(int fi=start;fi<end;fi++){library[fid]=F[fi];unordered_set<Key,Hash> seen;array<uint64_t,9> cnt{};ll mg=numeric_limits<ll>::max();for(Rows types:multis){do{int k=types.size(),fs=find(types.begin(),types.end(),fid)-types.begin();Rows off(k+1);for(int i=0;i<k;i++)off[i+1]=off[i]+sizes[types[i]];assert(off[k]==q);for(const Shape &shape:shapes(k)){if(!shape.s){if(!is_sorted(types.begin(),types.end()))continue;}else if(!is_sorted(types.begin(),types.begin()+shape.b)||!is_sorted(types.begin()+shape.b+shape.s,types.begin()+shape.b+shape.s+shape.t)||!is_sorted(types.begin()+shape.b+shape.s+shape.t,types.end()))continue;bool incoming=false;for(auto [a,b]:shape.H)if(b==fs)incoming=true;if(incoming)continue;Rows D(q);for(int i=0;i<k;i++)for(int j=0;j<sizes[types[i]];j++){int m=library[types[i]][j],w=sizes[types[i]];D[off[i]+j]=((m&((1<<w)-1))<<off[i])|((m>>w)<<q);}
 vector<pair<int,int>> arcs=shape.H;arcs.insert(arcs.end(),shape.J.begin(),shape.J.end());vector<vector<Rows>> opts;for(int i=0;i<(int)arcs.size();i++){auto[a,b]=arcs[i];opts.push_back(options(sizes[types[a]],sizes[types[b]],off[b],i>=int(shape.H.size())));}
 function<void(int)> rec=[&](int i){if(i==(int)arcs.size()){ExtendedBase B(D,r);if(!B.admissible())return;if(!seen.insert(key(D,r)).second)return;auto [m,g]=B.fast_separate();cnt[m]++;if(m)mg=min(mg,g);else{cout<<"OPEN "<<fi<<" D";for(int v:D)cout<<" "<<v;cout<<endl;}return;}auto[a,b]=arcs[i];for(const Rows&v:opts[i]){for(int j=0;j<(int)v.size();j++)D[off[a]+j]|=v[j];rec(i+1);for(int j=0;j<(int)v.size();j++)D[off[a]+j]^=v[j];}};rec(0);
 }}while(next_permutation(types.begin(),types.end()));}for(int i=0;i<9;i++)totals[i]+=cnt[i];minGap=min(minGap,mg);cout<<"TYPE "<<fi<<" counts";for(auto c:cnt)cout<<" "<<c;cout<<" min="<<mg<<endl;}
 cout<<"DONE counts";for(auto c:totals)cout<<" "<<c;cout<<" min="<<minGap<<endl;
}
