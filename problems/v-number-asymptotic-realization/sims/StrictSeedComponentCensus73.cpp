#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <iostream>
#include <fstream>
#include <stdexcept>
#include <deque>
#include <boost/multiprecision/cpp_int.hpp>
#include <map>
using boost::multiprecision::cpp_rational;
using namespace std;
using B=uint64_t; using M=unsigned;
int pc(B x){return __builtin_popcountll(x);} int low(B x){return __builtin_ctzll(x);} B bit(int x){if(x<0||x>=64)throw runtime_error("mask/representative width exceeded");return B(1)<<x;}
array<B,6> L; array<bool,64> hasEdge,hasInd; array<B,64> poss,force; array<B,6> contain;
int internal_mask=-1; B types=0; uint64_t nodes=0,dead=0,viable=0,maxnodes=1000000000; int mind=0,maxd=0; bool stop=false; ostream& out=cout;
vector<B> rootObs;
struct Graph{int n=0;array<B,64> a{},upper{};array<int,64> idx{};};
bool forest(B s,const array<B,64>&a){while(s){B b=s&-s,t=b;int e=0;while(t){int i=low(t);t&=t-1;B q=s&a[i];e+=pc(q);t|=q&~b;b|=q;}if(e!=2*(pc(b)-1))return false;s&=~b;}return true;}
void init(int type){internal_mask=type==2?21:-1; vector<pair<int,int>> E=type!=1?vector<pair<int,int>>{{0,1},{0,5},{1,2},{2,3},{3,4},{4,5}}:vector<pair<int,int>>{{0,1},{0,4},{0,5},{1,2},{2,3},{3,4},{3,5}};array<B,64> g{};for(auto [i,j]:E){L[i]|=bit(j);L[j]|=bit(i);g[i]|=bit(j);g[j]|=bit(i);}for(int s=0;s<64;s++){for(B z=s;z;z&=z-1){int i=low(z);hasEdge[s]|=bool((z&(z-1))&L[i]);hasInd[s]|=bool((z&(z-1))&~L[i]);}if(forest(s,g)&&(internal_mask<0||pc(s&internal_mask)!=1)){types|=bit(s);for(int c=0;c<6;c++)if(s&bit(c))contain[c]|=bit(s);}}for(int s=0;s<64;s++)for(int t=0;t<64;t++)if(types&bit(s)&&types&bit(t)){if(!hasEdge[s&t]&&(s!=t||pc(s)<2||s==internal_mask)&&!(internal_mask>=0&&!(s&internal_mask)&&!(t&internal_mask)))poss[s]|=bit(t);if(!hasInd[s&t])force[s]|=bit(t);}for(auto [i,j]:E)rootObs.push_back(contain[i]&contain[j]);for(int i=0;i<6;i++)for(int j=0;j<i;j++)if(!(L[i]&bit(j)))for(int k=0;k<j;k++)if(!((L[i]|L[j])&bit(k)))rootObs.push_back(contain[i]&contain[j]&contain[k]);}
Graph build(B s,int dup=-1,int em=-1,int en=-1){Graph g;g.idx.fill(-1);g.n=7;for(int i=0;i<6;i++){g.a[i]=L[i]|bit(6);g.upper[i]=g.a[i];}g.a[6]=g.upper[6]=63;vector<int> ms;for(B z=s;z;z&=z-1){g.idx[low(z)]=g.n++;ms.push_back(low(z));}int in2=-1;if(internal_mask>=0&&(s&bit(internal_mask))){in2=g.n++;ms.push_back(internal_mask);}if(dup>=0){g.n++;ms.push_back(dup);}for(int i=7;i<g.n;i++){int m=ms[i-7];g.a[i]=g.upper[i]=m;for(B z=m;z;z&=z-1){g.a[low(z)]|=bit(i);g.upper[low(z)]|=bit(i);}for(int j=7;j<i;j++){int n=ms[j-7];if(poss[m]&bit(n)){g.upper[i]|=bit(j);g.upper[j]|=bit(i);}if(force[m]&bit(n)){g.a[i]|=bit(j);g.a[j]|=bit(i);}}}if(in2>=0){int i=g.idx[internal_mask];g.a[i]|=bit(in2);g.a[in2]|=bit(i);}if(em>=0){int i=g.idx[em],j=en==em?g.n-1:g.idx[en];g.a[i]|=bit(j);g.a[j]|=bit(i);}return g;}
// A73: exact rank of triangle boundaries.  Peel a row incident to one
// remaining column, then use modular elimination. Only exact rational
// dependence is a rejection; modular rank failure alone is not.
bool fullTriangleRank(const Graph&g){
 vector<array<int,3>> T; array<array<int,64>,64> ed{};int ne=0;
 for(int i=0;i<g.n;i++)for(B z=g.a[i]&(bit(i)-1);z;z&=z-1){int j=low(z);ed[i][j]=ed[j][i]=ne++;}
 for(int i=0;i<g.n;i++)for(B z=g.a[i]&(bit(i)-1);z;z&=z-1){int j=low(z);for(B w=g.a[i]&g.a[j]&(bit(j)-1);w;w&=w-1){int k=low(w);T.push_back({ed[i][j],ed[j][k],ed[i][k]});}}
 int nt=T.size();if(!nt)return true;
 vector<vector<int>> inc(ne);vector<int> deg(ne);vector<char> alive(nt,1);
 for(int j=0;j<nt;j++)for(int e:T[j])inc[e].push_back(j),deg[e]++;
 deque<int> q;for(int e=0;e<ne;e++)if(deg[e]==1)q.push_back(e);
 int rem=nt;while(!q.empty()){int e=q.front();q.pop_front();if(deg[e]!=1)continue;int j=-1;for(int k:inc[e])if(alive[k]){j=k;break;}if(j<0)throw runtime_error("peeling invariant");alive[j]=0;rem--;for(int f:T[j])if(--deg[f]==1)q.push_back(f);}
 if(!rem)return true;
 // A nonzero residual 2-cycle is a rational column dependence, which
 // implies dependence over every field (all full column minors vanish).
 constexpr int P=1000003;
 auto mod=[](long long x){x%=P;return int(x<0?x+P:x);};
 auto inv=[&](int a){int r=1,e=P-2;while(e){if(e&1)r=mod((long long)r*a);a=mod((long long)a*a);e>>=1;}return r;};
 vector<map<int,int>> pivot(ne);
 for(int j=0;j<nt;j++)if(alive[j]){
  map<int,int> x{{T[j][0],1},{T[j][1],1},{T[j][2],P-1}};
  while(!x.empty()){
   int e=x.begin()->first,c=x.begin()->second;if(pivot[e].empty()){int k=inv(c);for(auto&[f,a]:x)a=mod((long long)a*k);pivot[e]=move(x);break;}
   for(auto [f,a]:pivot[e]){int z=mod((long long)(x.count(f)?x[f]:0)-(long long)c*a);if(z)x[f]=z;else x.erase(f);}
  }
 }
 int nmod=0;for(auto&x:pivot)if(!x.empty())nmod++;if(nmod==rem)return true;
 vector<map<int,cpp_rational>> rp(ne);
 for(int j=0;j<nt;j++)if(alive[j]){
  map<int,cpp_rational>x{{T[j][0],1},{T[j][1],1},{T[j][2],-1}};bool installed=false;
  while(!x.empty()){
   int e=x.begin()->first;cpp_rational c=x.begin()->second;if(rp[e].empty()){for(auto&[f,a]:x)a/=c;rp[e]=move(x);installed=true;break;}
   for(auto&[f,a]:rp[e]){auto z=x.find(f);cpp_rational w=(z==x.end()?cpp_rational(0):z->second)-c*a;if(w!=0)x[f]=w;else if(z!=x.end())x.erase(z);}
  }
  if(!installed)return false;
 }
 return true;
}
bool valid(const Graph&g){for(int i=0;i<g.n;i++){if(g.a[i]&~g.upper[i])return false;for(int j=0;j<i;j++){B z=g.a[i]&g.a[j];if(g.a[i]&bit(j)){for(B q=z;q;q&=q-1)if(g.a[low(q)]&(q&(q-1)))return false;}else if(pc(z)>=3&&!forest(z,g.a))return false;}}int e=0,t=0,c=0;B seen=0;for(int i=0;i<g.n;i++){e+=pc(g.a[i]&(bit(i)-1));for(B z=g.a[i]&(bit(i)-1);z;z&=z-1)t+=pc(g.a[i]&g.a[low(z)]&(bit(low(z))-1));if(!(seen&bit(i))){c++;B fr=bit(i);seen|=fr;while(fr){int j=low(fr);fr&=fr-1;B q=g.a[j]&~seen;seen|=q;fr|=q;}}}return t<=e-g.n+c && fullTriangleRank(g);}
bool valid(B s){return valid(build(s));}
// All possible edge pairs relative to representatives of S, with candidates A.
struct Info{B A,S;array<B,64> adj;array<int,64> cap;};
Info compute(B S,B A,bool strong){Info I{};I.S=S;I.A=A;for(B z=A;z;z&=z-1){int m=low(z);if(!(S&bit(m))&&!valid(S|bit(m))){I.A&=~bit(m);continue;}I.cap[m]=valid(build(S|bit(m),m))?6:(m==internal_mask?2:1);if(pc(m)==0)I.cap[m]=min(I.cap[m],3);if(pc(m)==1)I.cap[m]=min(I.cap[m],2);}A=I.A;for(B z=A;z;z&=z-1){int m=low(z);for(B q=z&poss[m];q;q&=q-1){int n=low(q);if(m==n&&I.cap[m]<2)continue;if(m!=internal_mask&&n!=internal_mask&&(strong||((S&bit(m))&&(S&bit(n))))){if(!valid(build(S|bit(m)|bit(n),m==n?m:-1,m,n)))continue;}I.adj[m]|=bit(n);I.adj[n]|=bit(m);}}return I;}
// Possible witness pair where C are fixed link colors, candidates W mask types.
// A pair of outside vertices of the same type is granted whenever cap>=2 and their adjacency is not forced.
bool pairOK(B C,B W,const Info&I){if(hasInd[C])return true;for(B z=W;z;z&=z-1){int m=low(z);if(C&~m)return true;if(I.cap[m]>=2&&!(force[m]&bit(m)))return true;for(B q=z&(z-1);q;q&=q-1)if(!(force[m]&bit(low(q))))return true;}return false;}
int capacity(B W,const Info&I,int lim=6){int a=0;for(B z=W;z;z&=z-1){a+=I.cap[low(z)];if(a>=lim)return lim;}return a;}
int ldeg(int m,int c){return pc(B(m)&L[c]);}
// For each support obligation find candidate missing masks; require at least one from W when known options cannot suffice.
// This includes exact type-support necessary conditions, independent of total multiplicity.
struct Obs{B W=0;bool bad=false,need=false;};
void consider(Obs& o,B W){if(!o.need||pc(W)<pc(o.W)){o.W=W;o.need=true;o.bad=W==0;}}
void wantCap(Obs&o,B W,int req,const Info&I){if(req<=0)return;if(capacity(W&I.S,I)>=req)return;if(capacity(W,I)<req){consider(o,0);return;}consider(o,W&~I.S);}
void wantPair(Obs&o,B C,B W,const Info&I){if(pairOK(C,W&I.S,I))return;if(!pairOK(C,W,I)){consider(o,0);return;}consider(o,W&~I.S);}
bool needsInside(int m,B subset,const Info&I,int q){B outside=I.adj[m]&I.A&~subset,inside=I.adj[m]&subset;if(6-pc(m)-capacity(outside,I)>=q)return true;B req=0;for(B z=m;z;z&=z-1){int c=low(z);int r=2-ldeg(m,c)-capacity(outside&contain[c],I,2);if(r>=q)return true;if(r>0)req|=bit(c);}if(q==2&&req){B common=inside;for(B z=req;z;z&=z-1)common&=contain[low(z)];if(!common)return true;}if(q==1&&req)return true;return false;}
bool prune(Info&I){bool change=true;while(change){change=false;B bad=0;for(B z=I.A;z;z&=z-1){int m=low(z);B N=I.adj[m]&I.A;bool fail=capacity(N,I)<6-pc(m);for(B w=m;w&&!fail;w&=w-1)if(capacity(N&contain[low(w)],I,2)<2-ldeg(m,low(w)))fail=true;for(int a=0;a<6&&!fail;a++)if(!(m&bit(a)))for(int b=0;b<a&&!fail;b++)if(!(m&bit(b))&&!(L[a]&bit(b))&&!pairOK(B(m)&L[a]&L[b],N&contain[a]&contain[b],I))fail=true;
 // forced adjacency to present type must be possible
 if(force[m]&I.S&~I.adj[m]&~bit(m))fail=true;
 // independent triple of m,present type n, missed link c; if pair edge impossible.
 for(B w=I.S&~bit(m)&~I.adj[m];w&&!fail;w&=w-1){int n=low(w);for(int c=0;c<6&&!fail;c++)if(!((m|n)&bit(c))&&!pairOK(B(m&n)&L[c],N&I.adj[n]&contain[c],I))fail=true;}
 // independent triple of m and two present types
 for(B w=I.S&~bit(m)&~I.adj[m];w&&!fail;w&=w-1){int n=low(w);for(B q=(w&(w-1))&~I.adj[n];q&&!fail;q&=q-1){int k=low(q);if(!pairOK(B(m&n&k),N&I.adj[n]&I.adj[k],I))fail=true;}}
 if(fail)bad|=bit(m);}
 I.A&=~bad;if(bad)change=true;if(I.S&~I.A)return false;
 for(B z=I.A;z;z&=z-1){int m=low(z);for(B w=z&I.adj[m]&I.A;w;w&=w-1){int n=low(w);if(!pairOK(m&n,I.A&I.adj[m]&I.adj[n],I)){I.adj[m]&=~bit(n);I.adj[n]&=~bit(m);change=true;}}}
 // Forest cores with link pair common-neighbor star.
 for(int a=0;a<6;a++)for(int b=0;b<a;b++)if(!(L[a]&bit(b))){B R=L[a]&L[b],Q=I.A&contain[a]&contain[b];bool ch=true;while(ch){ch=false;B rem=0;for(B z=Q;z;z&=z-1){int m=low(z);int req=(m&R)?1:2;if(!needsInside(m,Q,I,req))rem|=bit(m);}if(rem){Q&=~rem;ch=true;}}if(Q){I.A&=~Q;change=true;if(I.S&~I.A)return false;}}
 }
 return true;}
Obs obligations(const Info&I){Obs o;for(B w:rootObs)wantCap(o,w&I.A,1,I);for(int a=0;a<6;a++)wantCap(o,contain[a]&I.A,3,I);for(B z=I.S;z&&!o.bad;z&=z-1){int m=low(z);B N=I.adj[m]&I.A;wantCap(o,N,6-pc(m),I);for(B w=m;w&&!o.bad;w&=w-1)wantCap(o,N&contain[low(w)],2-ldeg(m,low(w)),I);for(int a=0;a<6&&!o.bad;a++)if(!(m&bit(a)))for(int b=0;b<a&&!o.bad;b++)if(!(m&bit(b))&&!(L[a]&bit(b)))wantPair(o,B(m)&L[a]&L[b],N&contain[a]&contain[b],I);
 for(B w=z&(z-1);w&&!o.bad;w&=w-1){int n=low(w);if(force[m]&bit(n)){if(!(I.adj[m]&bit(n))){consider(o,0);break;}wantPair(o,B(m&n),N&I.adj[n],I);}if(!(I.adj[m]&bit(n))){for(int c=0;c<6&&!o.bad;c++)if(!((m|n)&bit(c)))wantPair(o,B(m&n)&L[c],N&I.adj[n]&contain[c],I);for(B q=(w&(w-1))&~I.adj[m]&~I.adj[n];q&&!o.bad;q&=q-1){int k=low(q);wantPair(o,B(m&n&k),N&I.adj[n]&I.adj[k],I);}}}}
 return o;}
void dfs(B S,B A,int depth){if(stop)return;if(++nodes>=maxnodes){stop=true;return;}if(nodes%100000==0)cerr<<"nodes "<<nodes<<" viable "<<viable<<" dead "<<dead<<" d "<<depth<<" S "<<pc(S)<<" A "<<pc(A)<<'\n';maxd=max(maxd,depth);if(!valid(S)){dead++;return;}Info I=compute(S,A,true);if(!prune(I)){dead++;return;}A=I.A;Obs o=obligations(I);if(o.bad){dead++;return;}if(o.need){B W=o.W;while(W){int m=low(W);W&=W-1;dfs(S|bit(m),A,depth+1);A&=~bit(m);if(stop)return;}return;}
 // The entire interval of supports S <= T <= A is now covered by this frontier record.
 ++viable;out<<hex<<S<<' '<<A;for(B z=A;z;z&=z-1){int m=low(z);out<<' '<<I.adj[m]<<':'<<dec<<I.cap[m]<<hex;}out<<dec<<'\n';if(viable<=20)cerr<<"frontier "<<viable<<" S="<<hex<<S<<" A="<<A<<dec<<" sizes "<<pc(S)<<","<<pc(A)<<'\n';}

int main(int argc,char**argv){int typ=argc>1?atoi(argv[1]):0;if(typ<0||typ>2)return 2;init(typ);B S=argc>2?strtoull(argv[2],nullptr,16):(internal_mask<0?0:bit(internal_mask)),A=argc>3?strtoull(argv[3],nullptr,16):types; if((S&~A)||(A&~types)||(internal_mask>=0&&!(S&bit(internal_mask))))return 2;dfs(S,A,0);cerr<<"status "<<(stop?"OPEN":"COMPLETE")<<" nodes "<<nodes<<" viable "<<viable<<" dead "<<dead<<" maxd "<<maxd<<'\n';return stop?1:0;}
