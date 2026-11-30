#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using U=__uint128_t;
using W=uint64_t;
int pop(U a){return __builtin_popcountll((W)a)+__builtin_popcountll((W)(a>>64));}
int first(U a){return (W)a?__builtin_ctzll((W)a):64+__builtin_ctzll((W)(a>>64));}
constexpr int MAXE=2048, NN=MAXE/64;
struct Bits{
 array<W,NN> a{};
 bool any()const{for(W x:a)if(x)return true;return false;}
 int count()const{int s=0;for(W x:a)s+=__builtin_popcountll(x);return s;}
 void set(int i){a[i/64]|=1ULL<<(i%64);}
 void clr(int i){a[i/64]&=~(1ULL<<(i%64));}
 int take(){for(int j=0;j<NN;++j)if(a[j]){int k=__builtin_ctzll(a[j]);a[j]&=a[j]-1;return 64*j+k;}return -1;}
 void exclude(Bits const& b){for(int j=0;j<NN;++j)a[j]&=~b.a[j];}
 void meet(Bits const& b){for(int j=0;j<NN;++j)a[j]&=b.a[j];}
};
struct E{int a,b;U mask;vector<U> forb;};
struct Search{
 int m,n;U base=0;vector<E> es;vector<Bits> adj;array<Bits,128> inc;vector<int> chosen,witness;uint64_t nodes=0;int target;chrono::steady_clock::time_point start;
 bool valid(int i,U occ)const{for(U f:es[i].forb)if((f&occ)==f)return false;return true;}
 Search(int m,int n,vector<int> rows):m(m),n(n){
  for(int i=0;i<m;++i)base|=(U)rows[i]<<(n*i);
  vector<int> h;for(int i=0;i<m*n;++i)if(!(base>>i&1))h.push_back(i);
  auto bit=[&](int r,int c){return (U)1<<(r*n+c);};
  for(int a:h)for(int b:h)if(a<b){int i=a/n,j=a%n,p=b/n,q=b%n;E x{a,b,((U)1<<a)|((U)1<<b),{}};
   if(i!=p&&j!=q)x.forb.push_back(bit(i,q)|bit(p,j));
   for(int k=0;k<m;++k)if(k!=i&&k!=p)for(int l=0;l<n;++l)if(l!=j&&l!=q)x.forb.push_back(bit(k,l)|bit(k,j)|bit(k,q)|bit(i,l)|bit(p,l));
   for(U& f:x.forb)f&=~(base|x.mask);
   sort(x.forb.begin(),x.forb.end(),[](U a,U b){return pop(a)<pop(b)||(pop(a)==pop(b)&&a<b);});
   if(!x.forb.empty()&&!x.forb[0])continue;
   vector<U> fmin;for(U f:x.forb){bool redundant=false;for(U g:fmin)if((f&g)==g){redundant=true;break;}if(!redundant)fmin.push_back(f);}x.forb=fmin;es.push_back(x);
  }
  assert(es.size()<=MAXE);int s=es.size();adj.resize(s);
  for(int i=0;i<s;++i){inc[es[i].a].set(i);inc[es[i].b].set(i);for(int j=i+1;j<s;++j)if(!(es[i].mask&es[j].mask)&&valid(i,es[j].mask)&&valid(j,es[i].mask)){adj[i].set(j);adj[j].set(i);}}
  cerr<<"pair candidates="<<s<<endl;
 }
 bool dfs(Bits P,U occ){
  ++nodes;int need=target-chosen.size();if(!need){witness=chosen;return true;}
  if(nodes%1000000==0)cerr<<"nodes="<<nodes<<" depth="<<chosen.size()<<" t="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  if(P.count()<need)return false;
  U forbidden=0;for(int i:chosen)for(U f:es[i].forb){U g=f&~occ;if(!g)return false;if(!(g&(g-1)))forbidden|=g;}
  while(forbidden){int k=first(forbidden);forbidden&=forbidden-1;P.exclude(inc[k]);}
  U available=0;Bits scan=P;int v;
  while((v=scan.take())>=0){if(!valid(v,occ))P.clr(v);else available|=es[v].mask;}
  if(pop(available)<2*need||P.count()<need)return false;
  vector<int> order,bound;int col=0;Bits rem=P;
  while(rem.any()){
   ++col;Bits Q=rem;while((v=Q.take())>=0){rem.clr(v);order.push_back(v);bound.push_back(col);Q.exclude(adj[v]);}
  }
  for(int k=(int)order.size()-1;k>=0;--k){
   if(bound[k]<need)return false;v=order[k];P.clr(v);
   U nextocc=occ|es[v].mask;bool ok=true;for(int w:chosen)if(!valid(w,nextocc)){ok=false;break;}if(!ok)continue;
   chosen.push_back(v);Bits Q=P;Q.meet(adj[v]);if(dfs(Q,nextocc))return true;chosen.pop_back();
  }return false;
 }
 bool run(int t){target=t;start=chrono::steady_clock::now();Bits P;for(int i=0;i<(int)es.size();++i)P.set(i);bool yes=dfs(P,0);cout<<"target="<<target<<" nodes="<<nodes<<" success="<<yes<<" time="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" pairs=";for(int i:witness)cout<<"("<<es[i].a<<","<<es[i].b<<")";cout<<endl;return yes;}
};
int main(int argc,char**argv){assert(argc>=4);int m=atoi(argv[1]),n=6,t=atoi(argv[2]);assert(argc==3+m&&m*n<=128);vector<int>b;for(int i=0;i<m;++i)b.push_back(atoi(argv[i+3]));Search s(m,n,b);s.run(t);}
