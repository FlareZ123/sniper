// Independent exact finite rank-two excess search. g++ -O3 -std=c++17 rank2.cpp -o rank2
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
using W=uint32_t;using L=uint64_t;using G=vector<W>;
W bit(int i){return W(1)<<i;} W mask(int n){return bit(n)-1;}
int pc(W x){return __builtin_popcount(x);}int low(W x){return __builtin_ctz(x);}
void toggle(G&g,int u,int v){g[u]^=bit(v);g[v]^=bit(u);}
int E(const G&g){int t=0;for(W x:g)t+=pc(x);return t/2;}
vector<int> cls(const G&g){int n=g.size();vector<int> c(n);for(int i=0;i<n;++i){c[i]=i;for(int j=0;j<i;++j)if(!((g[i]^g[j])&~(bit(i)|bit(j)))){c[i]=c[j];break;}}return c;}
string canon(const G&g){int n=g.size();auto c=cls(g);vector<int>d(n),want(n),p(n);for(int i=0;i<n;++i)d[i]=want[i]=pc(g[i]);sort(want.begin(),want.end());string best;auto rec=[&](auto&&self,int i,W used)->void{if(i==n){string s;for(int u=0;u<n;++u)for(int v=u+1;v<n;++v)s+=char('0'+bool(g[p[u]]&bit(p[v])));if(best.empty()||s<best)best=s;return;}W skip=0;for(int j=0;j<n;++j)if(!(used&bit(j))&&d[j]==want[i]&&!(skip&bit(c[j]))){skip|=bit(c[j]);p[i]=j;self(self,i+1,used|bit(j));}};rec(rec,0,0);return best;}
// Isomorphism-invariant individualization/refinement. Colors are sorted
// (previous color, multiset of neighbor colors) signatures; at each branch
// split a singleton from the first nonsingleton cell, then refine again.
vector<int> refine(const G&g,vector<int> c){int n=g.size();while(true){vector<vector<int>> sig(n);for(int i=0;i<n;++i){sig[i].push_back(c[i]);vector<int> nei;for(W z=g[i];z;z&=z-1)nei.push_back(c[low(z)]);sort(nei.begin(),nei.end());sig[i].insert(sig[i].end(),nei.begin(),nei.end());}auto ss=sig;sort(ss.begin(),ss.end());ss.erase(unique(ss.begin(),ss.end()),ss.end());vector<int> d(n);for(int i=0;i<n;++i)d[i]=lower_bound(ss.begin(),ss.end(),sig[i])-ss.begin();if(d==c)return d;c=d;}}
string irkey(const G&g){int n=g.size();vector<int>c(n);for(int i=0;i<n;++i)c[i]=pc(g[i]);auto twin=cls(g);string best;auto go=[&](auto&&self,vector<int> p)->void{p=refine(g,p);vector<int>cnt(n);for(int x:p)cnt[x]++;int cell=-1;for(int i=0;i<n;++i)if(cnt[i]>1){cell=i;break;}if(cell<0){vector<int>order(n);for(int i=0;i<n;++i)order[p[i]]=i;string s;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)s+=char('0'+bool(g[order[i]]&bit(order[j])));if(best.empty()||s<best)best=s;return;}W skip=0;for(int i=0;i<n;++i)if(p[i]==cell&&!(skip&bit(twin[i]))){skip|=bit(twin[i]);auto q=p;for(int j=0;j<n;++j)if(q[j]>cell||(q[j]==cell&&j!=i))q[j]++;self(self,q);}};go(go,c);return to_string(n)+":"+best;}
struct Comp{int e,n;G g;};
vector<Comp> library;
void buildLibrary(int maxPart,int T){vector<vector<G>> a(T+1);a[1].push_back(G{2,1});for(int t=2;t<=T;++t){set<string>seen;for(const G&h:a[t-1]){int n=h.size();auto c=cls(h);set<pair<int,int>> pairs;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if(!(h[i]&bit(j))){auto p=minmax(c[i],c[j]);if(!pairs.emplace(p.first,p.second).second)continue;G g=h;toggle(g,i,j);if(seen.insert(irkey(g)).second)a[t].push_back(move(g));}if(n<maxPart){W seenClass=0;for(int i=0;i<n;++i)if(!(seenClass&bit(c[i]))){seenClass|=bit(c[i]);G g=h;g.push_back(0);toggle(g,i,n);if(seen.insert(irkey(g)).second)a[t].push_back(move(g));}}}cerr<<"connected "<<t<<" "<<a[t].size()<<"\n";}for(int t=1;t<=T;++t)for(auto&g:a[t])library.push_back({t,(int)g.size(),move(g)});}
// Enumerate multisets of nontrivial connected components, in library order;
// fill the unused vertices with isolated vertices. No repeated augmentation
// of disconnected graphs across different part sizes.
vector<vector<G>> types(int n,int T){vector<vector<G>> out(T+1);G g(n);auto go=[&](auto&&self,int first,int used,int t)->void{out[t].push_back(g);for(int i=first;i<(int)library.size();++i){auto&c=library[i];if(t+c.e>T)break;if(used+c.n>n)continue;for(int j=0;j<c.n;++j)g[used+j]=c.g[j]<<used;self(self,i,used+c.n,t+c.e);for(int j=0;j<c.n;++j)g[used+j]=0;}};go(go,0,0,0);return out;}
pair<int,int> score(const G&g){int n=g.size();vector<int>d(n);for(int i=0;i<n;++i)d[i]=pc(g[i]);int p=0,r=0;for(int i=0;i<n;++i){int l=0,h=0,q=0;for(W z=g[i];z;z&=z-1){int j=low(z);l+=d[j]<d[i];h+=d[j]>d[i];q+=d[j]==d[i];}p+=l*h+q*(l+h)+q*(q-1)/2;r+=q;}return {p,r/2};}
int triangles(const G&g){int t=0;for(int i=0;i<(int)g.size();++i)for(W z=g[i]&~mask(i+1);z;z&=z-1)t+=pc(g[i]&g[low(z)]);assert(t%3==0);return t/3;}
struct Result{int best=1000000,best0=1000000,minR=1000000;L visited=0,passed=0,nbest=0,nbest0=0,nonstandard=0;set<string> codes,codes0;map<string,L> shapes;bool full=false;
 void record(const G&g,int p,int r,string shape){++passed;minR=min(minR,r);if(p<best){best=p;nbest=nonstandard=0;codes.clear();shapes.clear();}if(p==best){++nbest;nonstandard+=shape=="other";shapes[shape]++;if(g.size()<=12)codes.insert(canon(g));else if(g.size()<=16)codes.insert(irkey(g).substr(irkey(g).find(':')+1));}if(!r){if(p<best0){best0=p;nbest0=0;codes0.clear();}if(p==best0){++nbest0;if(g.size()<=12)codes0.insert(canon(g));else if(g.size()<=16)codes0.insert(irkey(g).substr(irkey(g).find(':')+1));}}}
 void print(int n,int k,int e,int U,int T){cout<<"n="<<n<<" k="<<k<<" e="<<e<<" U="<<U<<" T="<<T<<" visited="<<visited<<" passed="<<passed<<" P="<<best<<" R="<<minR<<" P0="<<best0<<" ties="<<nbest<<" ties0="<<nbest0<<" other="<<nonstandard<<" iso="<<codes.size()<<" iso0="<<codes0.size()<<"\n";for(auto&[s,c]:shapes)cout<<"shape "<<s<<" "<<c<<"\n";for(auto&s:codes)cout<<"iso "<<s<<"\n";for(auto&s:codes0)cout<<"iso0 "<<s<<"\n";cout<<flush;}
};
// Small full census (no graph-isomorphism pruning). Only canonize minimizers at the end.
void small(int n,int k){int M=n/2,e=M*(n-M)-(n%2==0)+k,N=n*(n-1)/2,m=min(e,N-e);assert(m>=0&&N<64);vector<pair<int,int>> es;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)es.emplace_back(i,j);Result res;res.full=true;L x=(L(1)<<m)-1,lim=L(1)<<N;for(;;){G g(n);if(e>N-e)for(int i=0;i<n;++i)g[i]=mask(n)^bit(i);for(L z=x;z;z&=z-1){auto [u,v]=es[__builtin_ctzll(z)];toggle(g,u,v);}++res.visited;auto [p,r]=score(g);res.minR=min(res.minR,r);if(p<=res.best||(r==0&&p<=res.best0))res.record(g,p,r,"other");if(!m)break;L a=x&-x,b=x+a;x=b|(((b^x)/a)>>2);if(x>=lim)break;}res.print(n,k,e,-1,-1);}
struct Search{int n,a,b,k,e,U,ta,tb,m;G g;vector<int> id,d,ca,cb,cap,last,done,deleted;Result&res;string shape;
 // A safe lower bound on sum d_final^2: independently distribute remaining
 // degree decrements to the current largest available degree in each part.
 // This relaxes all cross-edge compatibility constraints.
 int minSquares(int lo,int hi,int row,int left){vector<int> z;int s=0;for(int i=lo;i<hi;++i){s+=d[i]*d[i];int avail=i<a?(i<row?0:min(b-id[i],last[ca[i]])):min(a-row,d[i]-2*id[i]);for(int j=0;j<avail;++j)z.push_back(2*(d[i]-j)-1);}if((int)z.size()<left)return 100000000;sort(z.rbegin(),z.rend());for(int j=0;j<left;++j)s-=z[j];return s;}
 // Guaranteed open monotone paths at a partial row: degree intervals,
 // permanently retained edges and permanently absent endpoint edges.
 int openLower(int row,int left){vector<int>c(n),lo(n);for(int i=0;i<n;++i){c[i]=min(left,i<a?(i<row?0:min(b-id[i],last[ca[i]])):min(a-row,d[i]-2*id[i]));lo[i]=d[i]-c[i];}int ans=0;for(int v=0;v<n;++v){W L=0,H=0;for(W z=g[v];z;z&=z-1){int u=low(z);if((u<a)!=(v<a)){int av=u<a?u:v;if(av>=row&&c[u]&&c[v])continue;}if(d[u]<=lo[v])L|=bit(u);if(lo[u]>=d[v])H|=bit(u);}W q=L&H;for(W z=L;z;z&=z-1){int u=low(z);ans+=pc(H&~g[u]&~bit(u));}for(W z=q;z;z&=z-1){int u=low(z);ans-=pc(q&~g[u]&~mask(u+1));}}return ans;}
 void finish(int t){++res.visited;if(t>U)return;int sq=0;for(int x:d)sq+=x*x;if(n*(ta+tb)>n*e-sq+6*U)return;auto [p,r]=score(g);if(p<=U)res.record(g,p,r,shape);}
 void rows(int row,int left,int t){if(!left){finish(t);return;}if(row==a)return;int A=0,B=0,caMax=0,cbMax=0;for(int i=row;i<a;++i){int z=min(b-id[i],last[ca[i]]);A+=z;if(z)caMax=max(caMax,id[i]);}for(int j=a;j<n;++j){int z=min(a-row,d[j]-2*id[j]);B+=z;if(z)cbMax=max(cbMax,id[j]);}if(A<left||B<left)return;int lower=t-left*(caMax+cbMax);if(lower>U)return;
  if(a==b){int x=0,y=0;for(int i=0;i<a;++i)x+=id[i]==0&&d[i]==b;for(int j=a;j<n;++j)y+=id[j]==0&&d[j]==a;x=max(0,x-left);y=max(0,y-left);if(x*y*(x+y-2)/2+lower>U)return;}
  if(n*(ta+tb)>n*e-minSquares(0,a,row,left)-minSquares(a,n,row,left)+6*U)return;
  if(lower+openLower(row,left)>U)return;
  map<std::pair<int,W>,vector<int>> groups;for(int j=a;j<n;++j)if(d[j]>2*id[j])groups[{cb[j-a],g[j]&mask(row)}].push_back(j);vector<vector<int>> blocks;for(auto&[_,v]:groups)blocks.push_back(v);int upper=min({left,b-id[row],last[ca[row]]}),old=last[ca[row]];
  auto go=[&](auto&&self,int z,int used,int tri)->void{if(z==(int)blocks.size()){last[ca[row]]=used;rows(row+1,left-used,tri);last[ca[row]]=old;return;}auto&v=blocks[z];int lim=min((int)v.size(),upper-used);self(self,z+1,used,tri);for(int j=0;j<lim;++j){int u=v[j];tri-=pc(g[u]&g[row]);toggle(g,row,u);--d[u];--d[row];self(self,z+1,used+j+1,tri);}for(int j=0;j<lim;++j){int u=v[j];toggle(g,row,u);++d[u];++d[row];}};go(go,0,0,t);
 }
 void pair(const G&A,const G&B){g.assign(n,0);id.assign(n,0);d.assign(n,0);ca=cls(A);cb=cls(B);last.assign(a,b);int ma=0,mb=0;for(int i=0;i<a;++i){id[i]=pc(A[i]);d[i]=b+id[i];g[i]=A[i]|(mask(b)<<a);ma=max(ma,id[i]);}for(int j=0;j<b;++j){id[a+j]=pc(B[j]);d[a+j]=a+id[a+j];g[a+j]=(B[j]<<a)|mask(a);mb=max(mb,id[a+j]);}if(ma>b||mb>a)return;int t=ta*b+tb*a+triangles(A)+triangles(B);if(t-m*(ma+mb)>U)return;
  shape="other";if(!m&&tb==0&&ta==k&&a==n/2-(n%2==0)){if(ma==k)shape="star";else if(score(A)==make_pair(0,0)){shape="other-pure";}}
  rows(0,m,t);
 }
};
void core(int n,int k,int U){int M=n/2,e=M*(n-M)-(n%2==0)+k,T=(n*n*e-4*e*e+6*n*U)/(n*n);assert(n<=30&&T<=14);int maxPart=0;for(int a=1;a<=M;++a)if(e-a*(n-a)<=T)maxPart=max(maxPart,n-a);buildLibrary(maxPart,T);Result res;for(int a=1;a<=M;++a){int b=n-a;if(e-a*b>T)continue;auto A=types(a,T),B=types(b,T);for(int t=max(0,e-a*b);t<=T;++t){int m=t-e+a*b;if(m<0||m>a*b)continue;for(int ta=0;ta<=t;++ta){int tb=t-ta;Search s{n,a,b,k,e,U,ta,tb,m,{}, {}, {}, {}, {}, {}, {}, {}, {},res,""};vector<pair<int,int>> as,bs;for(auto&x:A[ta]){int md=0;for(W z:x)md=max(md,pc(z));as.emplace_back(md,triangles(x));}for(auto&y:B[tb]){int md=0;for(W z:y)md=max(md,pc(z));bs.emplace_back(md,triangles(y));}for(int i=0;i<(int)as.size();++i)for(int j=0;j<(int)bs.size();++j)if(as[i].first<=b&&bs[j].first<=a&&ta*b+tb*a+as[i].second+bs[j].second-m*(as[i].first+bs[j].first)<=U)s.pair(A[ta][i],B[tb][j]);}}}res.print(n,k,e,U,T);assert(res.best<=U&&res.best0<=U);}
int main(int argc,char**argv){assert(argc==4||argc==5);int n=stoi(argv[2]),k=stoi(argv[3]);if(string(argv[1])=="small")small(n,k);else core(n,k,argc==5?stoi(argv[4]):k*(n/2+1));}
