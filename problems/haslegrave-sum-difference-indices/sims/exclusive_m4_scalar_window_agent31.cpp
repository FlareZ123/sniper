// Exact fixed-word window transfer; compile with C++17, assertions enabled.
#include <map>
#include <unordered_map>
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;using ll=int64_t;using ull=uint64_t;using P=array<ll,5>;
struct Graph{
 int n,h,m=0;vector<vector<int>> adj;vector<ull> mask;vector<pair<int,int>> del;bool connected=false;
 Graph(int h,const vector<pair<int,int>>& del):n(h*2),h(h),adj(n),mask(n),del(del){assert(n<=64);for(int d:{0,1,4})for(int i=0;i<h-d;i++)if(find(del.begin(),del.end(),make_pair(d,i))==del.end()){int j=h+i+d;adj[i].push_back(j);adj[j].push_back(i);mask[i]|=1ULL<<j;mask[j]|=1ULL<<i;m++;}ull seen=1;vector<int> q{0};for(size_t i=0;i<q.size();i++)for(int j:adj[q[i]])if(!(seen>>j&1)){seen|=1ULL<<j;q.push_back(j);}connected=q.size()==(size_t)n;}
 bool side(int v)const{return v>=h;}
};
int short_rank(const Graph&g,int K){
 using U=__uint128_t;vector<vector<int>> eid(g.n,vector<int>(g.n,-1));int m=0;for(int i=0;i<g.h;i++)for(int j:g.adj[i])eid[i][j]=eid[j][i]=m++;vector<U> piv(m);int rank=0;
 auto insert=[&](U a){for(int i=m-1;i>=0;i--)if(a>>i&1){if(!piv[i]){piv[i]=a;rank++;return;}a^=piv[i];}};
 auto go=[&](auto&&self,int r,int v,int len,ull seen,U a)->void{for(int u:g.adj[v]){if(u==r&&len>=3)insert(a^((U)1<<eid[v][u]));else if(u>r&&!(seen>>u&1)&&len<K-1)self(self,r,u,len+1,seen|1ULL<<u,a^((U)1<<eid[v][u]));}};
 for(int r=0;r<g.n;r++)go(go,r,r,0,1ULL<<r,0);return rank;
}

struct Symbol{int n;vector<pair<int,int>> D;};
vector<Symbol> base_symbols(){
 vector<Symbol> sy={{5,{}},{5,{{4,0}}},{8,{{1,3}}},{9,{{0,4}}}};
 // More clusters with all holes lying outside each of the full four-column endpoint windows.
 for(int n:{8,9,10,11,12}){
  vector<pair<int,int>> pos;int L=n-4;
  for(int d:{0,1,4})for(int i=0;i<n-d;i++)if(i+d>=4&&i<L)pos.push_back({d,i});
  for(int j=0;j<(int)pos.size();j++)for(int k=j+1;k<(int)pos.size();k++){
   auto a=pos[j],b=pos[k];if(a.first==4&&b.first==4)continue; // ordinary steps handle these
   if(a.first==0&&a.second==b.second&&b.first==1)continue;
   if(n!=max(8,max(a.second,b.second)+5))continue;
   Graph g(n,{a,b});if(g.connected&&short_rank(g,10)==g.m-g.n+1)sy.push_back({n,{a,b}});
  }
 }
 for(auto s:sy){Graph g(s.n,s.D);assert(g.connected&&short_rank(g,10)==g.m-g.n+1);}
 return sy;
}
int W=4;
vector<Symbol> symbols(){static map<int,vector<Symbol>> memo;if(memo.count(W))return memo[W];auto a=base_symbols();if(W==4)return memo[W]=a;vector<Symbol> sy={{W+1,{}}};for(int i=1;i<(int)a.size();i++){auto s=a[i];s.n+=2*(W-4);for(auto &[d,j]:s.D)j+=W-4;Graph g(s.n,s.D);assert(g.connected&&short_rank(g,10)==g.m-g.n+1);sy.push_back(s);}return memo[W]=sy;}
struct Automaton{
 P p;vector<Symbol> sy;vector<Graph> G;vector<ull> states;
 vector<array<ll,12>> pos;unordered_map<ull,int> id;vector<int> dense;vector<unordered_map<int,vector<int>>> cache;struct StepPair{array<vector<int>,2> e;bool ready=false;};vector<StepPair> step4;
 ll U[16],V[16];array<char,126> membership{};bool scalar=false;
 bool has(ll d){return scalar?(d>=0&&d<=125&&membership[d]):find(p.begin(),p.end(),d)!=p.end();}
 int lookup(ull w){if(W==4){assert(w<dense.size()&&dense[w]>=0);return dense[w];}return id.at(w);}
 int color(ll d){auto it=find(p.begin(),p.end(),d);assert(it!=p.end());return it-p.begin();}
 void enumStates(int i,ull w){if(i==W){array<ll,12>x{};for(int j=0;j<W;j++)x.at(j)=V[j],x.at(j+W)=U[j];if(W==4)dense[w]=states.size();else id[w]=states.size();states.push_back(w);pos.push_back(x);return;}
  for(int c=0;c<5;c++){if(i==0&&c)continue;ll u=i?V[i-1]+p[c]:0;bool ok=true;for(int j=0;j<i;j++)if(U[j]==u||has(u-V[j])!=(j==i-1||j==i-4)){ok=false;break;}if(!ok)continue;U[i]=u;
   for(int d=0;d<5;d++){ll v=u-p[d];ok=true;for(int j=0;j<i;j++)if(V[j]==v||has(U[j]-v)){ok=false;break;}if(ok){V[i]=v;enumStates(i+1,i?w*25+c*5+d:d);}}
  }
 }
 Automaton(P p):p(p),sy(symbols()),cache(sy.size()){scalar=*min_element(p.begin(),p.end())>=0&&*max_element(p.begin(),p.end())<=125; if(scalar)for(ll v:p)membership[v]=1;if(W==4)dense.assign(78125,-1);enumStates(0,0);if(W==4)step4.resize(states.size());for(auto s:sy)G.emplace_back(s.n,s.D);}
 struct Extend{
  Automaton &a;const Graph&g;vector<ll> x;ull assigned=0;int count=0;vector<int> result;ull nodes=0;
  Extend(Automaton &a,int sym,int st):a(a),g(a.G[sym]),x(g.n){auto &q=a.pos[st];for(int i=0;i<W;i++){x[i]=q[i];x[g.h+i]=q[i+W];assigned|=(1ULL<<i)|(1ULL<<(g.h+i));}count=2*W;}
  bool allowed(int i,ll z){bool s=g.side(i);ull rem=assigned;while(rem){int j=__builtin_ctzll(rem);rem&=rem-1;if(s==g.side(j)){if(x[j]==z)return false;}else if(a.has(s?z-x[j]:x[j]-z)!=bool(g.mask[i]>>j&1))return false;}return true;}
  void dfs(){nodes++;if(count==g.n){ull w=0;int t=g.h-W;for(int i=t;i<g.h;i++){if(i>t)w=w*5+a.color(x[g.h+i]-x[i-1]);w=w*5+a.color(x[g.h+i]-x[i]);}result.push_back(a.lookup(w));return;}
   int best=-1,nb=6,degree=-1;P poss{};ull rem=((1ULL<<g.n)-1)&~assigned;
   while(rem){int i=__builtin_ctzll(rem);rem&=rem-1;ull ad=g.mask[i]&assigned;if(!ad)continue;int j=__builtin_ctzll(ad);int na=0;P q{};bool s=g.side(i);for(ll c:a.p){ll z=s?x[j]+c:x[j]-c;if(allowed(i,z))q[na++]=z;}
    if(!na)return;if(na<nb||(na==nb&&(int)g.adj[i].size()>degree)){best=i;nb=na;poss=q;degree=g.adj[i].size();if(nb==1)break;}}
   assert(best>=0);assigned|=1ULL<<best;count++;for(int j=0;j<nb;j++){x[best]=poss[j];dfs();}count--;assigned^=1ULL<<best;
  }
 };
 const vector<int>&get(int s,int sym){
  if(W==4&&sym<=1){auto &a=step4[s];if(a.ready)return a.e[sym];a.ready=true;auto&q=pos[s];for(int c=0;c<5;c++){ll u=q[3]+p[c];bool ok=true;for(int j=0;j<4;j++)if(u==q[4+j]||(j!=0&&has(u-q[j])!=(j==3))){ok=false;break;}if(!ok)continue;int bit=has(u-q[0])?0:1;
   for(int d=0;d<5;d++){ll v=u-p[d];ok=true;for(int j=0;j<4;j++)if(v==q[j]||has(q[4+j]-v)){ok=false;break;}if(ok){ull w=(states[s]%3125)*25+c*5+d;a.e[bit].push_back(lookup(w));}}
  }return a.e[sym];}
  auto& C=cache[sym];auto it=C.find(s);if(it!=C.end())return it->second;vector<int> out;
  if(sym==0||(sym==1&&W==4)){
   auto&q=pos[s];for(ll a:p){ll u=q[W-1]+a;bool ok=true;for(int j=0;j<W;j++)if(u==q[W+j]||has(u-q[j])!=(j==W-1||(sym==0&&j==W-4))){ok=false;break;}if(!ok)continue;
    for(ll b:p){ll v=u-b;ok=true;for(int j=0;j<W;j++)if(v==q[j]||has(q[W+j]-v)){ok=false;break;}if(!ok)continue;
     ull w=states[s];
     ull mod=1;for(int j=0;j<2*W-3;j++)mod*=5;w=(w%mod)*25+color(a)*5+color(b);out.push_back(lookup(w));
    }
   }
  }else{Extend e(*this,sym,s);e.dfs();out=move(e.result);}sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());return C.emplace(s,move(out)).first->second;}
 vector<int> step(const vector<int>&S,int sym){vector<char> seen(states.size());vector<int> out;for(int s:S)for(int j:get(s,sym))if(!seen[j])seen[j]=1,out.push_back(j);sort(out.begin(),out.end());return out;}
 vector<int> initial(){vector<int> out(states.size());iota(out.begin(),out.end(),0);return out;}

};
vector<P> readp(bool planar,const string&path){ifstream f(path);assert(f);vector<P> out;while(true){P p{};ll a,b;if(!(f>>a))break;if(planar){f>>b;assert(abs(a)<=50&&abs(b)<=50);p[0]=a+100000*b;}else p[0]=a;for(int i=1;i<5;i++){f>>a;if(planar){f>>b;assert(abs(a)<=50&&abs(b)<=50);p[i]=a+100000*b;}else p[i]=a;}assert(set<ll>(p.begin(),p.end()).size()==5);out.push_back(p);}return out;}

bool shortrel(P p){set<ll> s;for(int i=0;i<5;i++)for(int j=i;j<5;j++)for(int k=j;k<5;k++)if(!s.insert(p[i]+p[j]+p[k]).second)return true;return false;}
vector<int> word4={0,0,0,0,0,0,0,20,20,0,0,0,0,0,0,0,81,44,0,0,0,0,48,48,0,0,0,0,0,0,0,0,0,0,0,80,47,23,0,0,0,0,0,0,0,84,83,83,0,0,0,0,0,0,0,80,23,81,0,81,23,23,0,0,0,0,0,0,0,0,0,0,0,48,23,20,47,0,0,0,0,0,50,83,51,44,51,0,0,0,0,0,0,0,47,47,80,47,59,31,0,0,0,0,101,17,0,0,0,0,0,0,0,23,81,48,47,73,0,0,0,0,0,0,0,80,23,83,23,23,0,0,0,0,0,48,23,23,47,23,23,0,0,0,0,0,23,48,20,3,44,20,31,18,0,0,0,0,0,85,73,51,28,0,0,0,0,0,41,47,51,47,51,0,0,0,0,0,73,73,51,73,51,0,0,0,0,0,0,0,0,0,0,0,76,3,20,76,47,0,0,0,0,0,0,0,80,93,41,31,0,0,0,0,0,0,0,0,0,73,51,83,47,0,0,0,0,0,84,83,23,85,23,47,57,84};
vector<int> word6={0,0,0,0,0,74,18,57,5,6};
bool dead(P p,int width,const vector<int>&word,int &at,size_t &last){W=width;Automaton a(p);auto S=a.initial();at=0;for(int x:word){S=a.step(S,x);at++;if(S.empty())break;}last=S.size();return S.empty();}
void geometry(int width,const vector<int>&word){
 W=width;auto sy=symbols();assert(sy.size()==107);int cells=W,holes=0;set<pair<int,int>> D;for(int x:word){auto s=sy.at(x);int L=s.n-W;assert(L>0);Graph g(s.n,s.D);assert(g.connected&&short_rank(g,10)==g.m-g.n+1);for(auto[d,i]:s.D){assert(i+d>=W&&i<L);assert(D.insert({d,cells-W+i}).second);holes++;}cells+=L;}cerr<<"WORD width="<<W<<" symbols="<<word.size()<<" cells="<<cells<<" holes="<<holes<<" edges="<<3*cells-5-holes<<endl;
}

vector<int> longword(){vector<int>w;auto guard=[&]{w.insert(w.end(),24,0);};guard();for(string c:{"0","00","010","0110","01110","000","0010","0100","01010","00100","0000","011110","0111110","01111110","011111110","001100","010010","0010100","0001000"}){for(char b:c)w.push_back(b=='1'?0:1);guard();}assert(w.size()==576);return w;}
vector<int> runword(Automaton&a,vector<int>S,const vector<int>&word,int &at){at=0;bool fixed=false;for(int x:word){at++;if(x==0&&fixed)continue;auto T=a.step(S,x);fixed=x==0&&S==T;S=move(T);if(S.empty())break;}return S;}
int main(int argc,char**argv){assert(argc>=3);bool planar=atoi(argv[2]);auto ps=readp(planar,argv[1]);int lo=argc>3?atoi(argv[3]):0,hi=argc>4?atoi(argv[4]):ps.size();int count=0,k0=0,k4=0,k6=0,live=0;auto prefix=longword();
 for(int i=lo;i<min(hi,(int)ps.size());i++){P p=ps[i];if(!shortrel(p))continue;count++;int at;size_t last;W=4;Automaton a(p);auto S=runword(a,a.initial(),prefix,at);if(S.empty()){k0++;cout<<i<<" 1 "<<at<<" 0\n";}else {S=runword(a,move(S),word4,at);if(S.empty()){k4++;cout<<i<<" 4 "<<at<<" 0\n";}else if(dead(p,6,word6,at,last)){k6++;cout<<i<<" 6 "<<at<<" 0\n";}else{live++;cout<<i<<" 0 "<<at<<" "<<last<<"\n";}}if(count%100==0){cout.flush();cerr<<"i="<<i<<" checked="<<count<<" dead1="<<k0<<" dead4="<<k4<<" dead6="<<k6<<" live="<<live<<endl;}}
 cout.flush();cerr<<"FINAL checked="<<count<<" dead1="<<k0<<" dead4="<<k4<<" dead6="<<k6<<" live="<<live<<endl;
}
