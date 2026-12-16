#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint32_t;using W=uint64_t;
constexpr int M=750,NW=(M+63)/64;
using B=array<W,NW>;
struct Row{B m{};array<uint16_t,25> pos{};int t;};
struct Type{U sup;B m;};
vector<Type>T;vector<Row>rows;
int pc(U x){return __builtin_popcount(x);}
bool disj(const B&a,const B&b){for(int i=0;i<NW;++i)if(a[i]&b[i])return false;return true;}
void setbit(B&b,int x){b[x/64]|=W(1)<<(x%64);}
B minusmask(B a,const B&b){for(int i=0;i<NW;++i){assert((a[i]&b[i])==b[i]);a[i]^=b[i];}return a;}
Row make_row(const B&m,int shift,int type){Row r;r.t=type;int k=0;for(int i=0;i<M;++i)if(m[i/64]&(W(1)<<(i%64))){int j=(i+shift)%M;assert(k<25);r.pos[k++]=j;setbit(r.m,j);}assert(k==25);return r;}
uint64_t nodes=0;int maxdepth=0;vector<int> path;
int stride;vector<W>adj;
struct Pword{int i;W v;};using Active=vector<Pword>;
// Exact compatibility bitsets.  Each undirected edge is computed once.
void build_adj(){int n=rows.size();stride=(n+63)/64;adj.assign(size_t(n)*stride,0);
 for(int i=0;i<n;++i)for(int j=0;j<i;++j)if(disj(rows[i].m,rows[j].m)){
  adj[size_t(i)*stride+j/64]|=W(1)<<(j%64);adj[size_t(j)*stride+i/64]|=W(1)<<(i%64);
 }
}
void intersect(const Active&P,int row,Active&Q,int&n){Q.clear();n=0;const W*a=&adj[size_t(row)*stride];for(auto w:P){W v=w.v&a[w.i];if(v){Q.push_back({w.i,v});n+=__builtin_popcountll(v);}}}
bool dfs(const B&U,const Active&P,int count,int rem){
 ++nodes;maxdepth=max(maxdepth,30-rem);if(!rem)return true;if(count<rem)return false;
 B uni{};
 // A bitwise union certificate excludes most terminal nodes, without
 // performing 25 random counter updates for every candidate.
 for(auto w:P)for(W v=w.v;v;v&=v-1){int i=64*w.i+__builtin_ctzll(v);for(int j=0;j<NW;++j)uni[j]|=rows[i].m[j];}
 for(int j=0;j<NW;++j)if((uni[j]&U[j])!=U[j])return false;
 array<uint16_t,M> deg{};
 for(auto w:P)for(W v=w.v;v;v&=v-1){int i=64*w.i+__builtin_ctzll(v);for(int j:rows[i].pos)++deg[j];}
 int b=-1,mi=65536;
 for(int i=0;i<NW;++i)for(W v=U[i];v;v&=v-1){int j=64*i+__builtin_ctzll(v);int d=deg[j];if(d<mi){b=j;mi=d;if(mi<=1)goto found;}}
 found:assert(b>=0&&mi>=1);
 Active next;next.reserve(P.size());
 for(auto w:P)for(W v=w.v;v;v&=v-1){int i=64*w.i+__builtin_ctzll(v);if(rows[i].m[b/64]&(W(1)<<(b%64))){int n;intersect(P,i,next,n);path.push_back(i);if(dfs(minusmask(U,rows[i].m),next,n,rem-1))return true;path.pop_back();}}
 return false;
}
U rot(U x,int i){return ((x<<i)|(x>>(30-i)))&((1u<<30)-1);}
bool canonical(U x){for(int i=1;i<30;++i)if(rot(x,i)<x)return false;return true;}
vector<U>cases;
void gen(int k,int st,U b){if(!k){if(canonical(b))cases.push_back(b);return;}for(int i=st;i<=30-k;++i)gen(k-1,i+1,b|(1u<<i));}
int main(int argc,char**argv){
 int h=argc>1?atoi(argv[1]):29,lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):10000000;
 int alo=argc>4?atoi(argv[4]):0,ahi=argc>5?atoi(argv[5]):10000000;
 ifstream in("types3001.txt");int n,m;in>>n>>m;assert(n==1470&&m==750);T.resize(n);for(auto&t:T){in>>t.sup;for(W&x:t.m)in>>x;}assert(in);
 gen(30-h,0,0);sort(cases.begin(),cases.end());cout<<"h="<<h<<" cases="<<cases.size()<<endl;
 int count=0;
 for(int c=lo;c<(int)cases.size()&&c<hi;++c){U missing=cases[c],present=((1u<<30)-1)^missing;rows.clear();vector<int>ids;array<int,30>degree{};
  B universe{};for(int i=0;i<M;++i)if(present&(1u<<(i%30)))setbit(universe,i);
  for(int t=0;t<n;++t)if(!(T[t].sup&missing)){ids.push_back(t);for(int i=0;i<25;++i)rows.push_back(make_row(T[t].m,30*i,t));for(int j:rows[rows.size()-25].pos)++degree[j%30];}
  int b=-1;for(int i=0;i<30;++i)if(present&(1u<<i))if(b<0||degree[i]<degree[b])b=i;
  vector<int>anchors;
  if(h<30){for(int i=0;i<(int)rows.size();i+=25)if(T[rows[i].t].sup&(1u<<b))anchors.push_back(i);}
  else{
   vector<B>seen;
   for(int i=0;i<(int)rows.size();i+=25){bool done=false;for(const B&s:seen)if(s==rows[i].m){done=true;break;}if(done)continue;anchors.push_back(i);for(int k=0;k<M;++k)seen.push_back(make_row(rows[i].m,k,0).m);}
  }
  auto build=chrono::steady_clock::now();build_adj();cout<<"adj built rows="<<rows.size()<<" anchors="<<anchors.size()<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-build).count()<<endl;
  Active all;for(int i=0;i<stride;++i){int left=rows.size()-i*64;all.push_back({i,left>=64?~W(0):(W(1)<<left)-1});}
  nodes=0;maxdepth=0;bool found=false;auto start=chrono::steady_clock::now();
  for(int a=0;a<(int)anchors.size();++a){if(a<alo||a>=ahi)continue;int i=anchors[a];auto at=chrono::steady_clock::now();uint64_t old=nodes;Active P;int n;intersect(all,i,P,n);path={i};if(dfs(minusmask(universe,rows[i].m),P,n,h-1)){found=true;break;}cout<<"anchor "<<a<<" candidates="<<n<<" nodes="<<nodes-old<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-at).count()<<endl;}
  ++count;cout<<"case="<<c<<" missing="<<missing<<" types="<<ids.size()<<" anchors="<<anchors.size()<<" nodes="<<nodes<<" maxdepth="<<maxdepth<<" result="<<(found?"FOUND":"EXCLUDED")<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  if(found){cout<<"witness";for(int i:path)cout<<" "<<rows[i].t<<":"<<i%25;cout<<endl;return 1;}
 }
 cout<<"excluded "<<count<<" cases"<<endl;
}
