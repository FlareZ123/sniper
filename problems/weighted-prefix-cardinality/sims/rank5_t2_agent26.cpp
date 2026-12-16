#define main rank5_t1_main
#include "rank5_t1_agent26.cpp"
#undef main
#include <cmath>
#include <cstdint>
#include <random>
using U=uint64_t;
struct Bits{
 vector<U> b;
 Bits(int n=0):b((n+63)/64){}
 void set(int i){b[i/64]|=U(1)<<(i%64);}
 bool inter(const Bits& x)const{for(size_t i=0;i<b.size();++i)if(b[i]&x.b[i])return true;return false;}
};
int main(int argc,char** argv){
 if(argc==2){W marker=atoi(argv[1]);assert(marker==11||marker==13);for(int a=1;a<=5;++a)for(int i=0;i<=a;++i)low.push_back(word(i,a-i));pool(7);base={3};vector<W> R;assert(sp.add(base,{},marker,&R));base.push_back(marker);dfs(0,R);cerr<<"bases="<<bases<<" candidates="<<high.size()<<"\n";return 0;}
 assert(argc==1);
 int j,s,k;while(cin>>j>>s>>k){
 vector<W>C,R;high.clear();for(int i=0;i<k;++i){W w;cin>>w;vector<W>S;assert(sp.add(C,R,w,&S));C.push_back(w);R=S;}
 pool(s);vector<W>V;for(W w:high)if(cost(ac(w),j,s-bc(w))>0&&sp.add(C,R,w))V.push_back(w);
 int N=V.size();vector<Bits> E(N,Bits(N));vector<int> scores(N),types(N),degree(N),a(N),b(N),ids(N);iota(ids.begin(),ids.end(),0);
 for(int u=0;u<N;++u){a[u]=ac(V[u]);b[u]=bc(V[u]);types[u]=(a[u]-1)*7+b[u]-1;scores[u]=cost(a[u],j,s-b[u]);vector<W>S;assert(sp.add(C,R,V[u],&S));C.push_back(V[u]);for(int v=0;v<u;++v)if(trim(V[u])!=trim(V[v])&&sp.add(C,S,V[v])){E[u].set(v);E[v].set(u);++degree[u];++degree[v];}C.pop_back();}
 int modes=18;cout<<N<<' '<<modes<<'\n';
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
    case 9:case 10:case 11:case 12:case 13:key[u]=scores[u]/mass;break;
    default:key[u]=scores[u]*1e5/(degree[u]+1.0);break;
   }
  }
  iota(ids.begin(),ids.end(),0);
  if(mode>=15){mt19937 rng(mode*100000+j*100+s);shuffle(ids.begin(),ids.end(),rng);stable_sort(ids.begin(),ids.end(),[&](int u,int v){return scores[u]>scores[v];});}
  else stable_sort(ids.begin(),ids.end(),[&](int u,int v){return key[u]>key[v];});
  vector<Bits> colors;vector<U> opts;
  for(int v:ids){size_t i=0;for(;i<colors.size();++i)if(!E[v].inter(colors[i]))break;if(i==colors.size()){colors.emplace_back(N);opts.push_back(0);}colors[i].set(v);opts[i]|=U(1)<<types[v];}
  cout<<opts.size();for(U mask:opts)cout<<' '<<mask;cout<<'\n';
 }
 cout.flush();
 }
 return 0;
}
