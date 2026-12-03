// Fixed-word boundary transfer replay; compile with -DWIDTH=4,6,8.
// argv: palette-file planar(0/1) id-file word-file cycle-bound guard-length
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;using ll=int64_t;using ull=uint64_t;using P=array<ll,5>;
#ifndef WIDTH
#define WIDTH 6
#endif
const int K=WIDTH; static_assert(K==4||K==6||K==8); using St=array<ll,2*K>;
struct Hash {size_t operator()(const St&s)const{ull h=0x9e3779b97f4a7c15ULL;for(ll x:s){ull y=x;y^=y>>33;y*=0xff51afd7ed558ccdULL;y^=y>>33;h^=y+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
struct Sym{int k; vector<int> masks;vector<pair<int,int>> holes;};
bool shortbasis(vector<pair<int,int>> holes,int n,int limit){using U=__uint128_t;vector<vector<pair<int,int>>> adj(2*n);int m=0;for(int d:{0,1,4})for(int i=0;i<n-d;i++)if(find(holes.begin(),holes.end(),make_pair(d,i))==holes.end()){adj[i].push_back({n+i+d,m});adj[n+i+d].push_back({i,m++});}uint64_t seen=1;vector<int> bfs{0};for(int j=0;j<(int)bfs.size();j++)for(auto [v,k]:adj[bfs[j]])if(!(seen>>v&1)){seen|=1ULL<<v;bfs.push_back(v);}if(bfs.size()!=2*n)return false;vector<U> piv(m);int rank=0;auto insert=[&](U a){for(int i=m-1;i>=0;i--)if(a>>i&1){if(!piv[i]){piv[i]=a;rank++;return;}a^=piv[i];}};auto go=[&](auto&&self,int r,int v,int len,ull used,U a)->void{for(auto [u,k]:adj[v]){if(u==r&&len>=3)insert(a^((U)1<<k));else if(u>r&&!(used>>u&1)&&len<limit-1)self(self,r,u,len+1,used|1ULL<<u,a^((U)1<<k));}};for(int r=0;r<2*n;r++)go(go,r,r,0,1ULL<<r,0);return rank==m-2*n+1;}
struct Machine{
 P p; vector<Sym> syms;vector<St> states;unordered_map<St,int,Hash> idx;vector<vector<vector<int>>> trans;vector<int> init;int maxstates=200000;bool overflow=false;uint64_t nodes=0;
 Machine(P p,vector<Sym> syms):p(p),syms(syms),trans(syms.size()){}
 bool in(ll x)const{return find(p.begin(),p.end(),x)!=p.end();}
 int id(St s){auto it=idx.find(s);if(it!=idx.end())return it->second;if(states.size()>=maxstates){overflow=true;return -1;}int i=states.size();states.push_back(s);idx.emplace(s,i);return i;}
 void start(){vector<ll>v(K),u(K);v[0]=0;auto go=[&](auto&&self,int j)->void{if(j==K){St st;for(int i=0;i<K;i++){st[2*i]=v[i];st[2*i+1]=u[i];}int t=id(st);if(t>=0)init.push_back(t);return;}for(ll c:p){u[j]=j?v[j-1]+c:c;bool ok=true;for(int i=0;i<j;i++){if(u[i]==u[j]||in(u[j]-v[i])!=(j-i==1||j-i==4)){ok=false;break;}}if(!ok)continue;if(!j){self(self,j+1);continue;}for(ll d:p){v[j]=u[j]-d;bool ok=true;for(int i=0;i<j;i++){if(v[i]==v[j]||in(u[i]-v[j])){ok=false;break;}}if(ok)self(self,j+1);}}};go(go,0);sort(init.begin(),init.end());init.erase(unique(init.begin(),init.end()),init.end());}
 vector<int> extend(int sid,int sym){St old=states[sid];auto s=syms[sym];if(sym){s.masks.insert(s.masks.end(),K,7);s.k+=K;}int n=K+s.k;const int N=2*(2*K+4);ll x[N]{};ull mask[N]{},assigned=0;int depth=0;uint64_t local=0;bool capped=false;
 static constexpr int SZ=512;ll keys[2][SZ];int vals[2][SZ];for(auto& row:vals)fill(begin(row),end(row),-1);
 auto hash=[](ll a){ull u=a;u^=u>>33;u*=0xff51afd7ed558ccdULL;u^=u>>33;return u&(SZ-1);};
 auto get=[&](bool s,ll a){auto h=hash(a);while(vals[s][h]!=-1){if(keys[s][h]==a)return vals[s][h];h=(h+1)&(SZ-1);}return -1;};
 auto put=[&](bool s,ll a,int i){auto h=hash(a);while(vals[s][h]!=-1)h=(h+1)&(SZ-1);keys[s][h]=a;vals[s][h]=i;return h;};
 for(int j=0;j<K;j++){x[j]=old[2*j];x[n+j]=old[2*j+1];assigned|=(1ULL<<j)|(1ULL<<(n+j));put(0,x[j],j);put(1,x[n+j],n+j);depth+=2;}
 for(int j=K;j<n;j++)for(int l=0;l<3;l++)if(s.masks[j-K]>>l&1){int d=array<int,3>{0,1,4}[l],i=j-d;mask[i]|=1ULL<<(n+j);mask[n+j]|=1ULL<<i;}
 auto allowed=[&](int i,ll a){bool side=i>=n;if(get(side,a)>=0)return false;ull nb=0;for(ll c:p){int j=get(!side,side?a-c:a+c);if(j>=0){ull b=1ULL<<j;if(!(mask[i]&b))return false;nb|=b;}}return nb==(mask[i]&assigned);};
 vector<int> out;
 auto go=[&](auto&&self)->void{nodes++;if(++local>2000000){capped=true;return;}if(depth==2*n){St t;ll z=x[s.k];for(int j=0;j<K;j++){t[2*j]=x[j+s.k]-z;t[2*j+1]=x[n+j+s.k]-z;}auto it=idx.find(t);assert(it!=idx.end());out.push_back(it->second);return;}int best=-1,nb=6;P poss{};ull rem=((1ULL<<(2*n))-1)&~assigned;while(rem){int i=__builtin_ctzll(rem);rem&=rem-1;ull ad=mask[i]&assigned;if(!ad)continue;int j=__builtin_ctzll(ad);P a;int na=0;for(ll c:p){ll z=x[j]+(i>=n?c:-c);if(allowed(i,z))a[na++]=z;}if(!na)return;if(na<nb){best=i;nb=na;poss=a;if(nb==1)break;}}assert(best>=0);assigned|=1ULL<<best;depth++;for(int j=0;j<nb&&!capped;j++){x[best]=poss[j];int h=put(best>=n,x[best],best);self(self);vals[best>=n][h]=-1;}depth--;assigned^=1ULL<<best;};go(go);if(capped){overflow=true;return {};}sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());return out;}
 vector<int> step(const vector<int>&cur,int sym){auto &tr=trans[sym];vector<int> out;if(overflow)return out;for(int i:cur){if(i>=(int)tr.size())tr.resize(i+1,vector<int>{-1});if(tr[i].size()==1&&tr[i][0]==-1)tr[i]=extend(i,sym);out.insert(out.end(),tr[i].begin(),tr[i].end());if(overflow)return{};}sort(out.begin(),out.end());out.erase(unique(out.begin(),out.end()),out.end());return out;}
 vector<int> guard(vector<int> cur,int len){for(int i=0;i<len&&!cur.empty();i++){auto nxt=step(cur,0);if(nxt==cur)break;cur=move(nxt);}return cur;}
 vector<int> apply(const vector<int>&cur,int sym,int g){return guard(step(cur,sym),g);}
};
vector<P> readp(bool planar,const string&path){ifstream f(path);assert(f);vector<P> out;while(true){P p{};ll a,b;if(!(f>>a))break;if(planar){f>>b;p[0]=a+100000*b;}else p[0]=a;for(int i=1;i<5;i++){f>>a;if(planar){f>>b;p[i]=a+100000*b;}else p[i]=a;}assert(set<ll>(p.begin(),p.end()).size()==5);out.push_back(p);}return out;}
int main(int argc,char**argv){int limit=atoi(argv[5]),gap=atoi(argv[6]);ifstream wf(argv[4]);assert(wf);string line;vector<Sym> syms{{1,{7},{}}};map<string,int> mid;vector<vector<int>> words;while(getline(wf,line)){vector<int>w;string z;for(char c:line+' '){if(c==' '){if(!z.empty()){if(!mid.count(z)){vector<int> masks;vector<pair<int,int>>holes;for(char a:z){assert(a>='0'&&a<='7');masks.push_back(a-'0');}assert(masks.size()<=3);for(int j=0;j<(int)masks.size();j++)for(int l=0;l<3;l++)if(!(masks[j]>>l&1)){int d=array<int,3>{0,1,4}[l];holes.push_back({d,K+j-d});}assert(shortbasis(holes,2*K+masks.size(),limit));mid[z]=syms.size();syms.push_back({(int)masks.size(),masks,holes});}w.push_back(mid[z]);z.clear();}}else z+=c;}if(!w.empty())words.push_back(w);}
 cerr<<"symbols="<<syms.size()<<" words="<<words.size()<<endl;auto ps=readp(atoi(argv[2]),argv[1]);ifstream f(argv[3]);assert(f);int i;while(f>>i){Machine m(ps.at(i),syms);m.start();auto core=m.guard(m.init,30);int win=-1;for(int j=0;j<(int)words.size();j++){auto cur=core;for(int s:words[j]){cur=m.apply(cur,s,gap);if(cur.empty())break;}if(!m.overflow&&cur.empty()){win=j;break;}if(m.overflow)break;}cout<<i<<" "<<(win>=0)<<" "<<win<<" "<<m.nodes<<endl;}}
