#define main original_main
#include "rank5_t1_agent26.cpp"
#undef main
#include <cmath>
#include <sstream>
#include <cstdint>
#include <random>
#include <set>
using U=uint64_t;
struct Bits{
 vector<U> b;
 Bits(int n=0):b((n+63)/64){}
 void set(int i){b[i/64]|=U(1)<<(i%64);}
 bool get(int i)const{return (b[i/64]>>(i%64))&1;}
 bool inter(const Bits& x)const{for(size_t i=0;i<b.size();++i)if(b[i]&x.b[i])return true;return false;}
};
W reversew(W w){W v=1;for(int i=0;i<len(w);++i)v=2*v+((w>>i)&1);return v;}
long long nb=0;
void emit_all(const vector<W>&R){
 vector<W> V=base,U;for(W v:V)U.push_back(reversew(v));sort(V.begin(),V.end());sort(U.begin(),U.end());if(U<V)return;++nb;
 map<W,int> groups;for(W w:high)if(sp.add(base,R,w))groups[trim(w)]|=1<<bc(w);
 for(W w:V)cout<<w<<' ';cout<<'0';for(auto [c,mask]:groups)cout<<' '<<c<<':'<<mask;cout<<'\n';
}
void dfs_all(int i,const vector<W>&R){emit_all(R);for(int k=i;k<(int)low.size();++k){vector<W>S;if(sp.add(base,R,low[k],&S)){base.push_back(low[k]);dfs_all(k+1,S);base.pop_back();}}}
int main(int argc,char** argv){
 if(argc==2){assert(string(argv[1])=="bases");for(int a=1;a<=5;++a)for(int i=0;i<=a;++i)low.push_back(word(i,a-i));pool(7);base={3};dfs_all(0,{});cerr<<"bases="<<nb<<" high="<<high.size()<<"\n";return 0;}
 assert(argc==1);
 // read a batch of cases: j S marker-exponent base-length followed by base words
 int j,s,m,k;while(cin>>j>>s>>m>>k){
 bool sparse=m==-1;if(sparse)m=1;vector<W>C,R;high.clear();for(int i=0;i<k;++i){W w;cin>>w;vector<W>S;assert(sp.add(C,R,w,&S));C.push_back(w);R=S;}
 int ne;cin>>ne;set<W> excluded;for(int z=0;z<ne;++z){W w;cin>>w;excluded.insert(w);}
 pool(s);vector<W>V;set<pair<int,int>> fixedtypes;for(W w:C)if(ac(w)==2||ac(w)==3){assert(!sparse||!fixedtypes.count({ac(w),bc(w)}));fixedtypes.insert({ac(w),bc(w)});}
 for(W w:high)if(!excluded.count(w)&&cost(ac(w),j,s-bc(w))>0&&(!sparse||(!(ac(w)==1&&bc(w)==2)&&!fixedtypes.count({ac(w),bc(w)})))&&sp.add(C,R,w))V.push_back(w);
 int N=V.size();vector<Bits> E(N,Bits(N));vector<int> scores(N),types(N),degree(N),a(N),b(N),ids(N);iota(ids.begin(),ids.end(),0);
 for(int u=0;u<N;++u){a[u]=ac(V[u]);b[u]=bc(V[u]);types[u]=(a[u]-1)*7+b[u]-1;scores[u]=cost(a[u],j,s-b[u]);vector<W>S;assert(sp.add(C,R,V[u],&S));C.push_back(V[u]);for(int v=0;v<u;++v)if((m!=1||trim(V[u])!=trim(V[v]))&&(!sparse||!((a[u]==2||a[u]==3)&&ac(V[v])==a[u]&&bc(V[v])==b[u]))&&sp.add(C,S,V[v])){E[u].set(v);E[v].set(u);++degree[u];++degree[v];}C.pop_back();}
 int modes=18;cout<<N<<' '<<modes<<'\n';
 for(W w:V)cout<<w<<' ';cout<<'\n';
 for(int u=0;u<N;++u){for(U z:E[u].b)cout<<z<<' ';cout<<'\n';}
 for(int mode=0;mode<modes;++mode){
  vector<double> key(N);for(int u=0;u<N;++u){
   double mass=pow(0.65+0.03*(mode%5),a[u])*pow(0.35-0.02*(mode%5),b[u]);
   switch(mode){
    case 0:key[u]=scores[u]*1e6;break;
    case 1:key[u]=scores[u]*1e6+degree[u];break;
    case 2:key[u]=scores[u]*1e6-degree[u];break;
    case 3:key[u]=degree[u]*1e6+scores[u];break;
    case 4:key[u]=-degree[u]*1e6+scores[u];break;
    case 5:key[u]=a[u]*1e6+scores[u];break;
    case 6:key[u]=-a[u]*1e6+scores[u];break;
    case 7:key[u]=-b[u]*1e6+degree[u];break;
    case 8:key[u]=-b[u]*1e6-degree[u];break;
    case 9:key[u]=scores[u]/mass;break;
    case 10:key[u]=scores[u]/mass;break;
    case 11:key[u]=scores[u]/mass;break;
    case 12:key[u]=scores[u]/mass;break;
    case 13:key[u]=scores[u]/mass;break;
    default:key[u]=scores[u]*1e5/(degree[u]+1.0);break;
   }
  }
  iota(ids.begin(),ids.end(),0);
  if(mode>=15){mt19937 rng(mode*100000+j*100+s);shuffle(ids.begin(),ids.end(),rng);stable_sort(ids.begin(),ids.end(),[&](int u,int v){return scores[u]>scores[v];});}
  else stable_sort(ids.begin(),ids.end(),[&](int u,int v){return key[u]>key[v];});
  vector<Bits> colors;vector<vector<int>> opts;
  for(int v:ids){size_t i=0;for(;i<colors.size();++i)if(!E[v].inter(colors[i]))break;if(i==colors.size()){colors.emplace_back(N);opts.emplace_back();}colors[i].set(v);opts[i].push_back(v);}
  cout<<opts.size()<<'\n';for(auto& xs:opts){for(int v:xs)cout<<v<<' ';cout<<'\n';}
 }
 cout.flush();
 }
 return 0;
}
