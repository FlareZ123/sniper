#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std; using W=int;
int len(W w){return 31-__builtin_clz((unsigned)w);}
int bc(W w){return __builtin_popcount((unsigned)w)-1;}
int ac(W w){return len(w)-bc(w);}
W word(int a,int c){W w=1;for(int i=0;i<a;++i)w<<=1;w=w*2+1;for(int i=0;i<c;++i)w<<=1;return w;}
W reversew(W w){W v=1;for(int i=0;i<len(w);++i)v=2*v+((w>>i)&1);return v;}
W cmp(W x,W y){int a=len(x),b=len(y);if(a>b){swap(a,b);swap(x,y);}int k=b-a;if((y>>k)!=x)return 0;return (1<<k)|(y&((1<<k)-1));}
struct SP {
 array<unsigned,65536> mark{};unsigned epoch=0;vector<W> q;
 bool push(W x){if(x==1)return false;if(x&&mark[x]!=epoch){assert(x>0&&x<(int)mark.size());mark[x]=epoch;q.push_back(x);}return true;}
 bool add(const vector<W>& C,const vector<W>& R,W w,vector<W>* res=nullptr){++epoch;if(!epoch){mark.fill(0);++epoch;}q.clear();for(W r:R)assert(push(r));
  for(W v:C)if(!push(cmp(v,w)))return false;
  for(W r:R)if(!push(cmp(r,w)))return false;
  for(size_t p=R.size();p<q.size();++p){W r=q[p];if(!push(cmp(r,w)))return false;for(W v:C)if(!push(cmp(r,v)))return false;}
  if(res)*res=q;return true;
 }
} sp;

#include <unordered_map>
#include <sstream>
#include <cstdint>
#include <cmath>
struct Node{int child[2]={-1,-1};bool end=false;};
constexpr int K=16;
using Bits=array<uint64_t,K>;
struct H { size_t operator()(const Bits& a) const {size_t s=0;for(auto u:a)s^=(u+0x9e3779b97f4a7c15ULL+(s<<6)+(s>>2));return s;}};
struct DFA {
 vector<Node> nodes{Node{}};
 vector<Bits> states;
 vector<array<int,2>> tr;
 unordered_map<Bits,int,H> ids;
 void add(W w){int k=0;for(int i=len(w)-1;i>=0;--i){int b=(w>>i)&1;if(nodes[k].child[b]<0){nodes[k].child[b]=nodes.size();nodes.push_back(Node{});}k=nodes[k].child[b];}nodes[k].end=true;}
 int intern(Bits x){auto it=ids.find(x);if(it!=ids.end())return it->second;int s=states.size();ids.emplace(x,s);states.push_back(x);tr.push_back({-1,-1});return s;}
 DFA(const vector<W>& D){for(W w:D)add(w);assert(nodes.size()<=64*K);Bits x{};x[0]=1;intern(x);for(size_t s=0;s<states.size();++s){Bits z=states[s];for(int c=0;c<2;++c){Bits y{};for(int k=0;k<K;++k){uint64_t u=z[k];while(u){int i=64*k+__builtin_ctzll(u);u&=u-1;int j=nodes[i].child[c];if(j<0)continue;y[j/64]|=1ULL<<(j%64);if(nodes[j].end)y[0]|=1;}}bool nonzero=false;for(auto u:y)nonzero|=u!=0;if(nonzero){int v=intern(y);tr[s][c]=v;}}}}
 // Cap[a,b] = number of distinct accepted words, not accepting paths.
 vector<uint64_t> caps(int B,int A){int n=states.size();vector<vector<uint64_t>> current(A+1,vector<uint64_t>(n)),next(A+1,vector<uint64_t>(n));current[0][0]=1;vector<uint64_t> out((B+1)*(A+1));for(int b=0;b<=B;++b){for(int a=0;a<=A;++a){uint64_t acc=0;for(int s=0;s<n;++s){auto u=current[a][s];if(!u)continue;if(states[s][0]&1)acc+=u;if(a<A&&tr[s][0]>=0)current[a+1][tr[s][0]]+=u;if(b<B&&tr[s][1]>=0)next[a][tr[s][1]]+=u;}out[b*(A+1)+a]=acc;}current.swap(next);for(auto& x:next)fill(x.begin(),x.end(),0);}return out;}

 // Exact rational certificate from a floating proposal: y M(x) q <= q.
 // x = p/d, y = numerator / 10^9. Matrix paths are a^k b, k<=10.
 uint64_t pressure(int p,int d){
  vector<int> sub{0};vector<int> idx(states.size(),-1);idx[0]=0;
  for(int s=0;s<(int)states.size();++s)if(tr[s][1]>=0&&idx[tr[s][1]]<0){idx[tr[s][1]]=sub.size();sub.push_back(tr[s][1]);}
  int n=sub.size();vector<vector<pair<int,int>>> e(n);vector<double> xpow(11,1);vector<uint64_t> w(11);uint64_t dd=1;
  for(int i=0;i<10;++i)dd*=d;w[0]=dd;for(int i=1;i<=10;++i){w[i]=w[i-1]/d*p;xpow[i]=xpow[i-1]*double(p)/d;}
  for(int i=0;i<n;++i){int s=sub[i];for(int k=0;k<=10&&s>=0;++k){if(tr[s][1]>=0){int j=idx[tr[s][1]];assert(j>=0);e[i].push_back({j,k});}s=tr[s][0];}assert(s<0);}
  vector<double> q(n,1),v(n);for(int it=0;it<32;++it){double M=0;for(int i=0;i<n;++i){double z=0;for(auto [j,k]:e[i])z+=xpow[k]*q[j];v[i]=z;M=max(M,z);}if(M==0)return 1000000000;for(int i=0;i<n;++i)q[i]=max(1e-10,v[i]/M);}
  vector<uint64_t> qi(n);for(int i=0;i<n;++i)qi[i]=max(1LL,(long long)llround(q[i]*1000000000));uint64_t yn=1000000000;
  for(int i=0;i<n;++i){__uint128_t v=0;for(auto [j,k]:e[i])v+=(__uint128_t)w[k]*qi[j];if(v){auto y=(__uint128_t)qi[i]*dd*1000000000/v;if(y<yn)yn=y;}}
  assert(yn>0);for(int i=0;i<n;++i){__uint128_t v=0;for(auto [j,k]:e[i])v+=(__uint128_t)w[k]*qi[j];assert(v*yn<=(__uint128_t)qi[i]*dd*1000000000);}
  return yn;
 }
};
int type_cap(const vector<W>& base,const vector<W>& R,const vector<W>& pool){int n=pool.size();if(n<=1)return n;assert(n<=63);vector<uint64_t> adj(n);for(int i=0;i<n;++i){vector<W>C=base,T;assert(sp.add(C,R,pool[i],&T));C.push_back(pool[i]);for(int j=0;j<i;++j)if(sp.add(C,T,pool[j]))adj[i]|=1ULL<<j,adj[j]|=1ULL<<i;}vector<int> order(n);for(int i=0;i<n;++i)order[i]=i;int best=n;for(int mode=0;mode<3;++mode){if(mode==1)sort(order.begin(),order.end(),[&](int i,int j){return __builtin_popcountll(adj[i])<__builtin_popcountll(adj[j]);});if(mode==2)reverse(order.begin(),order.end());uint64_t rem=(1ULL<<n)-1;int col=0;while(rem){uint64_t independent=0,allow=rem;for(int i:order)if(allow>>i&1){independent|=1ULL<<i;allow&=~(adj[i]|(1ULL<<i));}assert(independent);rem^=independent;++col;}best=min(best,col);}return best;}
int main(int argc,char**argv){assert(argc==3);int S=atoi(argv[1]),B=atoi(argv[2]),A=5*B;string line;int k=0;while(getline(cin,line)){istringstream in(line);vector<W> base,V,D;W w;while(in>>w&&w)base.push_back(w);while(in>>w)V.push_back(w);D=base;D.insert(D.end(),V.begin(),V.end());DFA d(D);auto cap=d.caps(B,A);vector<W> R,C;for(W w:base){vector<W>T;assert(sp.add(C,R,w,&T));R.swap(T);C.push_back(w);}cout<<k++;for(int b=2;b<=S;++b)for(int a=1;a<=5;++a){if(a>=3&&a+b>3+S)continue;vector<W>pool;for(W w:V)if(ac(w)==a&&bc(w)==b)pool.push_back(w);cout<<' '<<(a==1?min(1,(int)pool.size()):type_cap(base,R,pool));}cout<<" 0";for(auto [p,q]:vector<pair<int,int>>{{2,5},{1,2},{11,20},{3,5},{5,8},{2,3},{7,10},{3,4},{4,5}})cout<<' '<<d.pressure(p,q);cout<<" 0";for(auto c:cap)cout<<' '<<c;cout<<'\n';if(k%500==0)cerr<<k<<" states "<<d.states.size()<<'\n';}cerr<<"DONE "<<k<<'\n';}
