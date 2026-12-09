// Independent exact checker for the four-fold correspondence threshold.
// C++17; no solver, data files, or floating point required.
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
using namespace std;
using U=uint64_t; using W=uint16_t;
constexpr int N=36,F=16,G=576; constexpr U ALL=(1ULL<<N)-1;
int pc(U x){return __builtin_popcountll(x);} int low(U x){return __builtin_ctzll(x);}
using Perm=array<int,4>; using Sym=array<int,N>; using Full=array<int,G>;
vector<Perm> P; int mul[24][24],inv[24],rep[24],shift[24],id[6][4],qrep[6];
int Q[G],O[G],I[N][F]; vector<int>B; W M[N][N][F]; U active[N],inactive[N],complement[N][N];
vector<W> part[N][N]; vector<W> choices[20][4]; int relative[N][N],direction[N];
vector<Sym> H; vector<int> stabilizer0; 
int prod(int a,int b){return 24*mul[a/24][b/24]+mul[a%24][b%24];}
int inverse(int a){return 24*inv[a/24]+inv[a%24];}
int point(int a,int b){return 24*a+b;}
void generate(){
 Perm p={0,1,2,3};do{P.push_back(p);}while(next_permutation(p.begin(),p.end()));
 auto ix=[&](Perm p){return int(find(P.begin(),P.end(),p)-P.begin());};
 for(int a=0;a<24;a++)for(int b=0;b<24;b++){Perm t;for(int j=0;j<4;j++)t[j]=P[a][P[b][j]];mul[a][b]=ix(t);if(!mul[a][b])inv[a]=b;}
 int r=0;for(int a=0;a<24;a++)if(P[a][0]==0)qrep[r++]=a;assert(r==6);
 for(int a=0;a<24;a++){Perm t=P[a];shift[a]=t[0];for(int&v:t)v^=shift[a];rep[a]=int(find(qrep,qrep+6,ix(t))-qrep);assert(rep[a]<6);id[rep[a]][shift[a]]=a;}
 for(int a=0;a<G;a++){Q[a]=6*rep[a/24]+rep[a%24];O[a]=4*shift[a/24]+shift[a%24];I[Q[a]][O[a]]=a;}
 for(int a=0;a<G;a++){
  int allowed[4];for(int x=0;x<4;x++)allowed[x]=15&~((1<<x)|(1<<P[a/24][x])|(1<<P[a%24][x]));
  bool bad=false,good=false;for(int s=1;s<16;s++){int u=0;for(int x=0;x<4;x++)if(s>>x&1)u|=allowed[x];bad|=pc(u)<pc(s);}
  for(auto c:P){bool ok=true;for(int x=0;x<4;x++)ok&=bool(allowed[x]>>c[x]&1);good|=ok;}
  assert(bad!=good);if(bad)B.push_back(a);
 }
 assert(B.size()==80);array<bool,G> isbad{};for(int a:B)isbad[a]=true;
 for(int t=0;t<G;t++)for(int b:B){int z=prod(b,t);M[Q[z]][Q[t]][O[t]]|=W(1u<<O[z]);}
 for(int y=0;y<N;y++)for(int i=0;i<N;i++){
  auto& v=part[y][i];for(W w:M[y][i])v.push_back(w);sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());
  int a=y/6,b=y%6,c=i/6,d=i%6;
  bool expect=a!=c&&b!=d&&mul[inv[qrep[b]]][qrep[a]]!=mul[inv[qrep[d]]][qrep[c]];
  if(v.size()==1&&v[0]==0){assert(!expect);inactive[i]|=1ULL<<y;continue;}
  assert(expect&&v.size()==4);W u=0;for(W w:v){assert(pc(w)==4&&!(u&w));u|=w;int base=low(w);for(int x=0;x<F;x++)if(w>>x&1)for(int z=0;z<F;z++)if(w>>z&1)assert(w>>(x^z^base)&1);}assert(u==65535);
  active[y]|=1ULL<<i;
 }
 for(int y=0;y<N;y++){assert(pc(active[y])==20&&pc(inactive[y])==16);for(int i=0;i<N;i++)if(active[y]>>i&1)for(int j=i+1;j<N;j++)if(active[y]>>j&1){bool comp=true;for(W a:part[y][i])for(W b:part[y][j])comp&=pc(a&b)==1;if(comp){complement[y][i]|=1ULL<<j;complement[y][j]|=1ULL<<i;}}}
 int z=0;for(int i=0;i<N;i++)if(active[0]>>i&1){direction[i]=z;for(int s=1;s<15;s++){W w=0;for(int j=0;j<4;j++)if(s>>j&1)w|=part[0][i][j];choices[z][pc(s)].push_back(w);}z++;}else direction[i]=-1;assert(z==20);
 for(int y=0;y<N;y++){
  int t=inverse(I[y][0]);for(int i=0;i<N;i++){int j=Q[prod(I[i][0],t)];relative[y][i]=direction[j];assert(bool(active[y]>>i&1)==(direction[j]>=0));
   for(int off=0;off<F;off++){int nt=prod(I[i][off],t);assert(Q[nt]==j);W w=0;for(int x=0;x<F;x++)if(M[y][i][off]>>x&1){int q=prod(I[y][x],t);assert(Q[q]==0);w|=W(1u<<O[q]);}assert(w==M[0][j][O[nt]]);}
  }
 }
 // Verify incidence-preserving generators on all 576 points and columns.
 vector<Full> gen;Full f;for(int j=1;j<N;j++){for(int a=0;a<G;a++)f[a]=prod(a,I[j][0]);gen.push_back(f);}
 for(int p=1;p<24;p++){for(int a=0;a<G;a++)f[a]=point(mul[mul[p][a/24]][inv[p]],mul[mul[p][a%24]][inv[p]]);gen.push_back(f);}
 for(int a=0;a<G;a++)f[a]=point(a%24,a/24);gen.push_back(f);
 for(int a=0;a<G;a++)f[a]=point(inv[a/24],mul[inv[a/24]][a%24]);gen.push_back(f);
 vector<Sym> qgen;for(const Full& f:gen){array<bool,G>seen{};Sym h;for(int a=0;a<G;a++){assert(!seen[f[a]]);seen[f[a]]=true;if(O[a]==0)h[Q[a]]=Q[f[a]];else assert(Q[f[a]]==Q[f[I[Q[a]][0]]]);}
  for(int t=0;t<G;t++)for(int b:B)assert(isbad[prod(f[prod(b,t)],inverse(f[t]))]);qgen.push_back(h);}
 Sym e; iota(e.begin(),e.end(),0);set<Sym> orbit{e};H.push_back(e);
 for(size_t j=0;j<H.size();j++)for(auto g:qgen){Sym h;for(int i=0;i<N;i++)h[i]=g[H[j][i]];if(orbit.insert(h).second)H.push_back(h);}
 assert(H.size()==1296);for(int j=0;j<(int)H.size();j++)if(H[j][0]==0)stabilizer0.push_back(j);assert(stabilizer0.size()==36);
 // Explicit upper witness; check actual normalized placement pairs, not quotient counts.
 array<bool,G> cover{};for(int t:{2,36,75,92,145,189,270,281,305,394,409,539,550,565})for(int b:B)cover[prod(b,t)]=true;assert(count(cover.begin(),cover.end(),true)==G);
 cerr<<"incidence, affine planes, Latin-square formula, symmetry, upper witness PASS\n";
}
struct Sums{array<U,4>b{}; Sums add(U m,int k)const{Sums r;U carry=0;for(int j=0;j<4;j++){U a=b[j],v=(k>>j&1)?m:0;r.b[j]=a^v^carry;carry=(a&v)|((a^v)&carry);}assert(!carry);return r;}
 U eq(int k)const{U r=ALL;for(int j=0;j<4;j++)r&=(k>>j&1)?b[j]:~b[j];return r;}U over9()const{return b[3]&(b[2]|b[1]);}};
int countv[N];vector<pair<int,int>> path;unordered_map<U,bool> localCache;set<vector<pair<int,int>>> profiles;U nodes=0,leaves=0,localPass=0,tightReject=0;
bool localRec(const vector<pair<int,int>>&v,int at,W u,int rem){if(u==65535)return true;if(pc(u)+4*rem<16||at==(int)v.size())return false;auto[d,c]=v[at];for(W w:choices[d][c])if(localRec(v,at+1,u|w,rem-c))return true;return false;}
bool local(U key,int total){auto it=localCache.find(key);if(it!=localCache.end())return it->second;vector<pair<int,int>>v;for(int c=3;c>=1;c--)for(int d=0;d<20;d++)if(((key>>(2*d))&3)==U(c))v.push_back({d,c});bool ans=localRec(v,0,0,total);localCache.emplace(key,ans);return ans;}
bool tightOK(U tight,U used){for(;tight;tight&=tight-1){int y=low(tight);U s=active[y]&used;for(;s;s&=s-1)if(complement[y][low(s)]&s)return false;}return true;}
void completed(const Sums&s,U used,U big){leaves++;for(int inactiveCount=9;inactiveCount>=6;inactiveCount--)for(U test=s.eq(inactiveCount)&~big;test;test&=test-1){int y=low(test);U key=0;for(U u=used&active[y];u;u&=u-1){int i=low(u);assert(countv[i]<4);key|=U(countv[i])<<(2*relative[y][i]);}if(!local(key,13-inactiveCount))return;}
 localPass++;vector<pair<int,int>>best;for(auto[k,i]:path)best.push_back({-k,i});for(const auto&h:H){vector<pair<int,int>>v;for(auto[k,i]:path)v.push_back({-k,h[i]});sort(v.begin(),v.end());if(v<best)best=move(v);}profiles.insert(best);
}
// All profiles in each symmetry orbit have a lexicographic minimum of (-count,index).
// Such a minimum survives the pointwise-stabilizer pruning; we do not assume the converse.
void dfs(int rem,int prev,int last,U used,const Sums&s,U big,const vector<int>&stab){nodes++;if(!rem){completed(s,used,big);return;}U candidates=ALL&~used;
 if(stab.size()>1){for(U x=candidates;x;x&=x-1){int i=low(x);for(int g:stab)if(H[g][i]<i){candidates&=~(1ULL<<i);break;}}}
 for(int k=min(prev,rem);k>=1;k--){U todo=candidates;if(k==prev)todo&=ALL&~((1ULL<<(last+1))-1);for(;todo;todo&=todo-1){int i=low(todo);U nu=used|(1ULL<<i);Sums ns=s.add(inactive[i],k);if(ns.over9())continue;if(!tightOK(ns.eq(9),nu)){tightReject++;continue;}
  countv[i]=k;path.push_back({k,i});if(stab.size()==1)dfs(rem-k,k,i,nu,ns,big|(k>=4?(ALL^inactive[i]):0),stab);else{vector<int>st;for(int g:stab)if(H[g][i]==i)st.push_back(g);assert(!st.empty());dfs(rem-k,k,i,nu,ns,big|(k>=4?(ALL^inactive[i]):0),st);}path.pop_back();countv[i]=0;
 }}
}
void enumerate(const string&out){for(int k=9;k>=1;k--){countv[0]=k;path={{k,0}};Sums s=Sums{}.add(inactive[0],k);dfs(13-k,k,0,1,s,k>=4?(ALL^inactive[0]):0,stabilizer0);countv[0]=0;cerr<<"max count "<<k<<" nodes "<<nodes<<" leaves "<<leaves<<" profiles "<<profiles.size()<<" cache "<<localCache.size()<<" tight rejects "<<tightReject<<"\n";}
 ofstream f(out);map<int,int>support;for(auto&v:profiles){support[v.size()]++;f<<v.size();for(auto[k,i]:v)f<<' '<<i<<' '<<-k;f<<'\n';}for(auto [k,v]:support)cerr<<k<<':'<<v<<' ';cerr<<"\n"<<"completed profiles "<<profiles.size()<<" raw local pass "<<localPass<<"\n";
}
struct Option{W picked;array<W,N>cover;};
using Domain=vector<vector<int>>;
struct OffsetSolver{
 vector<int>cell,quota; vector<vector<Option>>opts; array<int,N>ac{};
 U searchNodes=0,localQueries=0,propagations=0,removed=0; bool found=false;
 OffsetSolver(const vector<pair<int,int>>&p){for(auto[k,i]:p){cell.push_back(i);quota.push_back(-k);for(int y=0;y<N;y++)if(active[y]>>i&1)ac[y]-=k;}
  int n=cell.size(),anchor=int(min_element(quota.begin(),quota.end())-quota.begin());opts.resize(n);
  for(int j=0;j<n;j++)for(unsigned s=1;s<65536;s++)if(pc(s)==quota[j]&&(j!=anchor||(s&1))){Option o{W(s),{}};bool ok=true;for(int y=0;y<N;y++)if(active[y]>>cell[j]&1){for(U u=s;u;u&=u-1)o.cover[y]|=M[y][cell[j]][low(u)];if(ac[y]==4&&pc(o.cover[y])!=4*quota[j])ok=false;}if(ok)opts[j].push_back(o);}
 }
 // An independent exact local decision: can one mask from each remaining domain
 // cover the still-uncovered subset? Memoize by (position, remaining points).
 struct LocalDP{
  vector<vector<W>>d;vector<W>suffix;vector<int>capacity;unordered_map<unsigned char,int>unused;unordered_map<unsigned,bool>memo;
  explicit LocalDP(vector<vector<W>>v):d(move(v)){sort(d.begin(),d.end(),[](auto&a,auto&b){int ma=0,mb=0;for(W x:a)ma=max(ma,pc(x));for(W x:b)mb=max(mb,pc(x));return a.size()!=b.size()?a.size()<b.size():ma>mb;});int n=d.size();suffix.resize(n+1);capacity.resize(n+1);for(int i=n-1;i>=0;i--){suffix[i]=suffix[i+1];int m=0;for(W x:d[i]){suffix[i]|=x;m=max(m,pc(x));}capacity[i]=capacity[i+1]+m;}}
  bool can(int i,W need){if(!need)return true;if(i==(int)d.size()||(need&~suffix[i])||pc(need)>capacity[i])return false;unsigned key=(unsigned(i)<<16)|need;auto it=memo.find(key);if(it!=memo.end())return it->second;
   // Try choices covering the most currently uncovered points first. No pruning by that order.
   array<pair<int,W>,16> order{};assert(d[i].size()<=16);int n=0;for(W x:d[i])order[n++]={-pc(x&need),x};sort(order.begin(),order.begin()+n);bool yes=false;for(int j=0;j<n&&!yes;j++)yes=can(i+1,need&~order[j].second);memo[key]=yes;return yes;}
 };
 bool propagate(Domain&d){int n=cell.size();U pending=ALL;for(auto&v:d)if(v.empty())return false;
  while(pending){int y=low(pending);pending&=pending-1;propagations++;vector<int>vars;vector<vector<W>>masks;W possible=0,guaranteed=0;
   for(int j=0;j<n;j++)if(active[y]>>cell[j]&1){vars.push_back(j);vector<W>v;W inter=65535;for(int t:d[j]){W w=opts[j][t].cover[y];v.push_back(w);possible|=w;inter&=w;}guaranteed|=inter;sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());masks.push_back(move(v));}
   if(possible!=65535)return false;if(guaranteed==65535)continue;
   // Test each local mask type for a completion using every other variable.
   for(int i=0;i<(int)vars.size();i++){if(masks[i].size()==1)continue;vector<vector<W>>other;for(int k=0;k<(int)vars.size();k++)if(k!=i)other.push_back(masks[k]);LocalDP dp(move(other));vector<W>support;for(W w:masks[i]){localQueries++;if(dp.can(0,W(65535^w)))support.push_back(w);}if(support.empty())return false;if(support.size()==masks[i].size())continue;
    int j=vars[i];auto&v=d[j];size_t old=v.size();v.erase(remove_if(v.begin(),v.end(),[&](int t){return !binary_search(support.begin(),support.end(),opts[j][t].cover[y]);}),v.end());removed+=old-v.size();assert(!v.empty());masks[i]=move(support);pending|=ALL^inactive[cell[j]];
   }
  }return true;
 }
 bool search(Domain d){searchNodes++;if(!propagate(d))return false;int j=-1;for(int i=0;i<(int)d.size();i++)if(d[i].size()>1&&(j<0||d[i].size()<d[j].size()))j=i;
  if(j<0){for(int y=0;y<N;y++){W u=0;for(int i=0;i<(int)d.size();i++)u|=opts[i][d[i][0]].cover[y];if(u!=65535)return false;}cerr<<"FOUND COVER";for(int i=0;i<(int)d.size();i++)for(U s=opts[i][d[i][0]].picked;s;s&=s-1)cerr<<' '<<I[cell[i]][low(s)];cerr<<'\n';return true;}
  auto choices=d[j];for(int t:choices){d[j]={t};if(search(d))return true;}return false;
 }
 bool solve(){Domain d(opts.size());for(int i=0;i<(int)d.size();i++){d[i].resize(opts[i].size());iota(d[i].begin(),d[i].end(),0);}return search(move(d));}
};
void verifyOffsets(const string&in){
 // The sixteen translation pairs fix quotient labels and act regularly inside each cell.
 for(int i=0;i<N;i++)for(int x=0;x<F;x++){set<int>orbit;for(int n=0;n<F;n++){int t=prod(I[i][x],I[0][n]);assert(Q[t]==i);orbit.insert(t);}assert(orbit.size()==16);}
 ifstream f(in);int n,ct=0;U nodes=0,queries=0,props=0,removed=0;while(f>>n){vector<pair<int,int>>p;int total=0;for(int j=0;j<n;j++){int i,k;f>>i>>k;assert(i>=0&&i<N&&k>0);p.push_back({-k,i});total+=k;}assert(total==13);OffsetSolver s(p);assert(!s.solve());ct++;nodes+=s.searchNodes;queries+=s.localQueries;props+=s.propagations;removed+=s.removed;if(ct%100==0)cerr<<"offset profiles "<<ct<<" nodes "<<nodes<<" local queries "<<queries<<"\n";}
 assert(ct==1225);cerr<<"offset PASS profiles "<<ct<<" search nodes "<<nodes<<" local queries "<<queries<<" propagations "<<props<<" options removed "<<removed<<"\n";
}
int main(int argc,char**argv){generate();if(argc==2){enumerate(argv[1]);verifyOffsets(argv[1]);}else if(argc==3&&string(argv[1])=="--offset")verifyOffsets(argv[2]);}
