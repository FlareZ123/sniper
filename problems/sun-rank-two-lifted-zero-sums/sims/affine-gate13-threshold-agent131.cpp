#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <fstream>
#include <cstdint>
#include <cstdlib>
#include <chrono>
#include <cassert>
#include <cstring>
#include <memory>
#include <unordered_map>
#ifndef PRIME
#define PRIME 13
#endif
using namespace std;
constexpr int P=PRIME,Q=P*P,T=Q-1,LINES=P+1;
static_assert(P<=13);
struct V {int x,y;};
vector<V> vec;
int inv[P],lno[T],plusres[Q][T],carryx[Q][T],carryy[Q][T];
int mod(int x){x%=P;return x<0?x+P:x;}
int modq(int x){x%=Q;return x<0?x+Q:x;}
struct Basis{
 array<array<uint8_t,T+2>,T> rows{};
 array<bool,T> used{};
 int rank=0;
 bool add(array<uint8_t,T+2> a){for(int i=0;i<T;i++){if(!a[i])continue;if(used[i]){int c=a[i];for(int j=i;j<T+2;j++)a[j]=mod(a[j]-c*rows[i][j]);}else{int c=inv[a[i]];for(int j=i;j<T+2;j++)a[j]=mod(a[j]*c);rows[i]=a;used[i]=1;rank++;return true;}}return a[T]==0&&a[T+1]==0;}
 bool set(int k,int a,int b){array<uint8_t,T+2> r{};r[k]=1;r[T]=a;r[T+1]=b;return add(r);}
};
int counts[T],occ[T],nocc=0,lineuse[LINES]{};
int target=5*P-3,linecap=(3*(P-1)/2)-1,supportcap=T;
uint64_t nodes[T+1]{},leaves=0,largeD=0;
ofstream out;
int maxD=0;
using U=uint64_t;
// d free variable coefficients and two carry constants, packed as nibbles.
int D,freeid[16];
int at(U x,int i){return (x>>(4*i))&15;}
U put(U x,int i,int v){return x|(U(v)<<(4*i));}
U add(U a,U b){U s=0;for(int i=0;i<D+2;i++)s=put(s,i,mod(at(a,i)+at(b,i)));return s;}
U sub(U a,U b){U s=0;for(int i=0;i<D+2;i++)s=put(s,i,mod(at(a,i)-at(b,i)));return s;}
U scale(U a,int k){U s=0;for(int i=0;i<D+2;i++)s=put(s,i,mod(k*at(a,i)));return s;}
U cst(int a,int b){return put(put(0,D,a),D+1,b);}
// A representative and span of all differences; a pure nonzero constant
// after elimination certifies inconsistent equality of all these forms.
struct Span{
 U base=0;array<U,16> diff{};bool has=false,large=false,conflict=false;
 void insert(U x){if(!x||conflict)return;for(int i=0;i<D;i++){int c=at(x,i);if(!c)continue;if(diff[i])x=sub(x,scale(diff[i],c));else{diff[i]=scale(x,inv[c]);return;}}if(x)conflict=true;}
 void merge(const Span& a,U shift){if(!a.has)return;U x=add(a.base,shift);if(!has){*this=a;base=x;return;}large|=a.large;conflict|=a.conflict;if(conflict)return;insert(sub(x,base));for(int i=0;i<D;i++)if(a.diff[i])insert(a.diff[i]);}
};
using SDP=array<array<Span,Q>,P>;
void makeDP(const Basis& b,SDP &S){
 array<U,T> f{};D=0;
 for(int i=0;i<T;i++)if(counts[i]&&!b.used[i]){freeid[D]=i;f[i]=U(1)<<(4*D);++D;}
 maxD=max(maxD,D);assert(D<=14);
 for(int i=T-1;i>=0;i--)if(b.used[i]){U q=cst(b.rows[i][T],b.rows[i][T+1]);for(int j=i+1;j<T;j++)if(b.rows[i][j])q=sub(q,scale(f[j],b.rows[i][j]));f[i]=q;}
 S[0][0].has=true;
 for(int k=0;k<T;k++)if(counts[k]){
  for(int j=0;j<counts[k];j++)for(int l=P-2;l>=0;l--)for(int r=0;r<Q;r++)if(S[l][r].has){
   int t=plusres[r][k];U shift=add(f[k],cst(carryx[r][k],carryy[r][k]));
   if(counts[k]==P){Span s=S[l][r];s.large=true;S[l+1][t].merge(s,shift);}else S[l+1][t].merge(S[l][r],shift);
  }
 }
}
// Tiny equation basis on the free carries and the prospective new carry.
struct Tiny{
 array<array<uint8_t,17>,15> rows{};array<bool,15> used{};int rank=0;
 bool addRow(U f,int c){assert(D>=0&&D<=14);array<uint8_t,17> a{};for(int i=0;i<D;i++)a[i]=at(f,i);a[D]=c;a[D+1]=at(f,D);a[D+2]=at(f,D+1);
  for(int i=0;i<=D;i++){int x=a[i];if(!x)continue;if(used[i]){for(int j=i;j<=D+2;j++)a[j]=mod(a[j]-x*rows[i][j]);}else{int y=inv[x];for(int j=i;j<=D+2;j++)a[j]=mod(y*a[j]);rows[i]=a;used[i]=true;++rank;return true;}}
  return !a[D+1]&&!a[D+2];
 }
 Basis extend(const Basis &b,int k)const{Basis out=b;for(int i=0;i<=D;i++)if(used[i]){array<uint8_t,T+2> a{};for(int j=0;j<D;j++)a[freeid[j]]=rows[i][j];a[k]=rows[i][D];a[T]=mod(-rows[i][D+1]);a[T+1]=mod(-rows[i][D+2]);bool ok=out.add(a);assert(ok);}return out;}
};
int capSym(int k,int hi,const SDP&S,array<Tiny,P+1>&bs){
 bool mixed=false;bs[0]=Tiny{};
 for(int c=1;c<=hi;c++){
  bs[c]=bs[c-1];if(c==P){if(mixed)return c-1;continue;}
  int x=vec[k].x*c,y=vec[k].y*c,r=mod(-x)*P+mod(-y);const Span &comb=S[P-c][r];
  if(!comb.has)continue;
  mixed=true;if(comb.large||comb.conflict)return c-1;
  for(int i=0;i<D;i++)if(comb.diff[i]&&!bs[c].addRow(comb.diff[i],0))return c-1;
  U eq=add(comb.base,cst(mod((x+r/P)/P),mod((y+r%P)/P)));
  if(!bs[c].addRow(eq,c))return c-1;
 }
 return hi;
}
// Exact slow fallback for dimension above packed representation.
bool test_rels(int j,int len,int sx,int sy,array<uint8_t,T+2> &row,bool large,int k,int c,Basis &b){
 if(len && mod(sx+c*vec[k].x)==0 && mod(sy+c*vec[k].y)==0){
  if(large || counts[k]==P)return false;
  row[k]=c;row[T]=mod(-(sx+c*vec[k].x)/P);row[T+1]=mod(-(sy+c*vec[k].y)/P);
  if(!b.add(row))return false;
  row[k]=row[T]=row[T+1]=0;
 }
 if(len>=P-c)return true;
 for(int i=j;i<nocc;i++){
  int t=occ[i], lim=min(counts[t],P-c-len);
  for(int z=1;z<=lim;z++) {row[t]=z;if(!test_rels(i+1,len+z,sx+z*vec[t].x,sy+z*vec[t].y,row,large||counts[t]==P,k,c,b))return false;}
  row[t]=0;
 }
 return true;
}
int capSlow(int k,int hi,const Basis&b,array<Basis,P+1>&bs){
 bs[0]=b;
 for(int c=1;c<=hi;c++){
  bs[c]=bs[c-1];counts[k]=c;
  if(c==P){for(int u=1;u<P;u++){array<uint8_t,T+2> row{};if(!test_rels(0,0,0,0,row,false,k,u,bs[c])){counts[k]=0;return c-1;}}}
  else{array<uint8_t,T+2> row{};if(!test_rels(0,0,0,0,row,false,k,c,bs[c])){counts[k]=0;return c-1;}}
 }
 counts[k]=0;return hi;
}
using Caps=array<int,T>;

int lineLimit[LINES];
int capTwo=64;
static constexpr int rankoneMax[P+1]={0,8,12,14,16,16,18,18,20,20,22,22,24,24};
static constexpr int rankoneShape[55][P-1]={
    {13,0,0,0,0,0,0,0,0,0,0,0},
    {12,12,0,0,0,0,0,0,0,0,0,0},
    {12,10,1,0,0,0,0,0,0,0,0,0},
    {12,8,2,0,0,0,0,0,0,0,0,0},
    {12,7,1,1,0,0,0,0,0,0,0,0},
    {12,6,3,0,0,0,0,0,0,0,0,0},
    {12,5,2,1,0,0,0,0,0,0,0,0},
    {12,4,4,0,0,0,0,0,0,0,0,0},
    {12,3,3,1,0,0,0,0,0,0,0,0},
    {12,3,1,1,1,0,0,0,0,0,0,0},
    {12,2,2,2,0,0,0,0,0,0,0,0},
    {10,10,1,1,0,0,0,0,0,0,0,0},
    {10,8,2,1,0,0,0,0,0,0,0,0},
    {10,7,1,1,1,0,0,0,0,0,0,0},
    {10,6,3,1,0,0,0,0,0,0,0,0},
    {10,5,2,1,1,0,0,0,0,0,0,0},
    {10,4,4,1,0,0,0,0,0,0,0,0},
    {10,3,3,1,1,0,0,0,0,0,0,0},
    {10,3,1,1,1,1,0,0,0,0,0,0},
    {10,2,2,2,1,0,0,0,0,0,0,0},
    {8,8,2,2,0,0,0,0,0,0,0,0},
    {8,7,2,1,1,0,0,0,0,0,0,0},
    {8,6,3,2,0,0,0,0,0,0,0,0},
    {8,5,2,2,1,0,0,0,0,0,0,0},
    {8,4,4,2,0,0,0,0,0,0,0,0},
    {8,3,3,2,1,0,0,0,0,0,0,0},
    {8,3,2,1,1,1,0,0,0,0,0,0},
    {8,2,2,2,2,0,0,0,0,0,0,0},
    {7,7,1,1,1,1,0,0,0,0,0,0},
    {7,6,3,1,1,0,0,0,0,0,0,0},
    {7,5,2,1,1,1,0,0,0,0,0,0},
    {7,4,4,1,1,0,0,0,0,0,0,0},
    {7,3,3,1,1,1,0,0,0,0,0,0},
    {7,3,1,1,1,1,1,0,0,0,0,0},
    {7,2,2,2,1,1,0,0,0,0,0,0},
    {6,6,3,3,0,0,0,0,0,0,0,0},
    {6,5,3,2,1,0,0,0,0,0,0,0},
    {6,4,4,3,0,0,0,0,0,0,0,0},
    {6,3,3,3,1,0,0,0,0,0,0,0},
    {6,3,2,2,2,0,0,0,0,0,0,0},
    {5,5,2,2,1,1,0,0,0,0,0,0},
    {5,4,4,2,1,0,0,0,0,0,0,0},
    {5,3,3,2,1,1,0,0,0,0,0,0},
    {5,3,2,1,1,1,1,0,0,0,0,0},
    {5,2,2,2,2,1,0,0,0,0,0,0},
    {4,4,4,4,0,0,0,0,0,0,0,0},
    {4,4,3,3,1,0,0,0,0,0,0,0},
    {4,4,3,1,1,1,0,0,0,0,0,0},
    {4,4,2,2,2,0,0,0,0,0,0,0},
    {3,3,3,3,1,1,0,0,0,0,0,0},
    {3,3,3,1,1,1,1,0,0,0,0,0},
    {3,3,2,2,2,1,0,0,0,0,0,0},
    {3,3,1,1,1,1,1,1,0,0,0,0},
    {3,2,2,2,1,1,1,0,0,0,0,0},
    {2,2,2,2,2,2,0,0,0,0,0,0},
};
struct ShapeStats {int m,e1,e2;};
unordered_map<uint64_t,ShapeStats> shapeCache;
uint64_t shapePrunes=0;
ShapeStats shapeStats(array<int,P-1> a){
    sort(a.begin(),a.end(),greater<int>());uint64_t key=0;for(int x:a)key=(key<<4)|x;
    auto it=shapeCache.find(key);if(it!=shapeCache.end())return it->second;
    ShapeStats z{0,0,0};
    for(auto &s:rankoneShape){int m=0,e1=0,e2=0;for(int i=0;i<P-1;i++){int c=min(a[i],s[i]);m+=c;e1+=max(0,c-1);e2+=max(0,c-2);}z.m=max(z.m,m);z.e1=max(z.e1,e1);z.e2=max(z.e2,e2);}
    shapeCache.emplace(key,z);return z;
}
bool shapePossible(const Caps&cap){
    array<array<int,P-1>,LINES> v{};
    for(int k=0;k<T;k++){int c=counts[k]?counts[k]:max(0,cap[k]);v[lno[k]][(vec[k].x?vec[k].x:vec[k].y)-1]=c;}
    ShapeStats z{0,0,0};for(auto &a:v){auto t=shapeStats(a);z.m+=t.m;z.e1+=t.e1;z.e2+=t.e2;}
    bool ok=z.m>=target&&z.e1>=target-supportcap&&z.e2>=target-capTwo;if(!ok)++shapePrunes;return ok;
}

int capacity(const Caps &cap){int lcap[LINES]{};vector<int> avail;for(int k=2;k<T;k++)if(cap[k]>0){lcap[lno[k]]+=cap[k];avail.push_back(cap[k]);}
 int s=0;for(int i=0;i<LINES;i++)s+=min(lcap[i],lineLimit[i]-lineuse[i]);
 if((int)avail.size()+nocc>supportcap){sort(avail.rbegin(),avail.rend());int v=0;for(int i=0;i<supportcap-nocc;i++)v+=avail[i];s=min(s,v);}
 return s;
}
// A forced carry at its first mixed-relation threshold applies to every
// extension reaching that multiplicity. A clique of incompatible high
// thresholds can contribute at most one high part, irrespective of the
// remaining free variables. Only constant affine contradictions are used.
struct Forced{int k,t,high;U f;};
bool pairConflict(const Forced&a,const Forced&b,const SDP&S){
 for(int u=1;u<=a.t;u++)for(int v=1;v<=b.t&&u+v<=P;v++){
  int x=u*vec[a.k].x+v*vec[b.k].x,y=u*vec[a.k].y+v*vec[b.k].y;
  int r=mod(-x)*P+mod(-y);const Span& s=S[P-u-v][r];if(!s.has)continue;
  if(s.large||s.conflict)return true;
  U eq=add(add(scale(a.f,u),scale(b.f,v)),add(s.base,cst(mod((x+r/P)/P),mod((y+r%P)/P))));
  U mask=D?((U(1)<<(4*D))-1):0;if(!(eq&mask)&&eq)return true;
  for(int i=0;i<D;i++)if(at(eq,i)&&s.diff[i])eq=sub(eq,scale(s.diff[i],at(eq,i)));
  if(!(eq&mask)&&eq)return true;
 }return false;
}
struct ObjBound {int mass=0,e1=0,e2=0;};
uint64_t objectivePrunes=0;
bool cliquePossible(const Caps&cap,const SDP&S,int sum){
 ObjBound low;vector<Forced> f;
 for(int k=2;k<T;k++)if(cap[k]>0){int t=1;U carry=0;bool got=false;
  for(;t<=cap[k]&&t<P;t++){int x=t*vec[k].x,y=t*vec[k].y,r=mod(-x)*P+mod(-y);auto&s=S[P-t][r];if(!s.has)continue;carry=scale(add(s.base,cst(mod((x+r/P)/P),mod((y+r%P)/P))),mod(-inv[t]));got=true;break;}
  int z=got?t-1:cap[k];low.mass+=z;low.e1+=max(0,z-1);low.e2+=max(0,z-2);
  if(got)f.push_back({k,t,cap[k]-t+1,carry});
 }
 int used1=0,used2=0;for(int k=0;k<T;k++){used1+=max(0,counts[k]-1);used2+=max(0,counts[k]-2);}
 vector<vector<int8_t>> adj(f.size(),vector<int8_t>(f.size(),-1));
 auto conflict=[&](int i,int j){auto &v=adj[i][j];if(v<0)v=adj[j][i]=pairConflict(f[i],f[j],S);return v!=0;};
 for(int kind=2;kind>=0;--kind){
  vector<pair<int,int>> w;for(int i=0;i<(int)f.size();i++){int c=cap[f[i].k],z=f[i].t-1;int weight=max(0,c-kind)-max(0,z-kind);if(weight>0)w.push_back({weight,i});}
  stable_sort(w.begin(),w.end(),[](auto a,auto b){return a.first>b.first;});
  vector<vector<int>> cliques;int high=0;
  for(auto [weight,i]:w){bool placed=false;for(auto &cl:cliques){bool ok=true;for(int j:cl)if(!conflict(i,j)){ok=false;break;}if(ok){cl.push_back(i);placed=true;break;}}if(!placed){cliques.push_back({i});high+=weight;}}
  int bound=kind==2?used2+low.e2+high:kind==1?used1+low.e1+high:sum+low.mass+high;
  int need=kind==2?target-capTwo:kind==1?target-supportcap:target;
  if(bound<need){++objectivePrunes;return false;}
 }
 return true;
}
uint64_t totalNodes=0;chrono::steady_clock::time_point start;
void dfs(int depth,int sum,const Basis& b,Caps cap){
 nodes[depth]++;++totalNodes;if(totalNodes%10000==0)cerr<<"nodes "<<totalNodes<<" leaves "<<leaves<<" depth "<<depth<<" sum "<<sum<<" maxD "<<maxD<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 if(sum==target){leaves++;for(int i=0;i<T;i++)out<<counts[i]<<(i==T-1?'\n':' ');out.flush();return;}
 if(nocc>=supportcap||sum+capacity(cap)<target||!shapePossible(cap))return;
 int nfree=nocc-b.rank;bool sym=nfree<=14;unique_ptr<SDP> S;if(sym){S=make_unique<SDP>();makeDP(b,*S);for(int l=1;l<P;l++)for(int r=0;r<Q;r++)(*S)[l][r].merge((*S)[l-1][r],0);}else ++largeD;
 int parentD=D,parentFree[16];copy(freeid,freeid+16,parentFree);
 struct Candidate{int k,u,f;array<Tiny,P+1> tiny;};vector<Candidate> order;order.reserve(T);
 for(int k=2;k<T;k++)if(cap[k]>0){
  int hi=min({cap[k],target-sum,lineLimit[lno[k]]-lineuse[lno[k]]});if(hi<=0){cap[k]=0;continue;}
  int u,f;Candidate q{};q.k=k;
  if(sym){u=capSym(k,hi,*S,q.tiny);f=u>0?q.tiny[u].rank:0;}
  else{auto bs=make_unique<array<Basis,P+1>>();u=capSlow(k,hi,b,*bs);f=u>0?(*bs)[u].rank-b.rank:0;}
  cap[k]=u;if(u>0){q.u=u;q.f=f;order.push_back(move(q));}
 }
 if(sum+capacity(cap)<target||!shapePossible(cap))return;
 if(sym&&!cliquePossible(cap,*S,sum))return;
 S.reset();
 int used1=sum-nocc,used2=0;for(int k=0;k<T;k++)used2+=max(0,counts[k]-2);
 int threshold=used2<target-capTwo?3:used1<target-supportcap?2:1;
 // Every completion has a first remaining candidate reaching this threshold.
 // Earlier candidates retain low counts, rather than being excluded.
 stable_sort(order.begin(),order.end(),[](auto &a,auto &b){return a.f>b.f||(a.f==b.f&&a.u>b.u);});
 for(auto &q:order){int k=q.k;int hi=min(q.u,target-sum);if(hi<threshold)continue;if(sum+capacity(cap)<target||!shapePossible(cap))break;cap[k]=-1;
  int low=max(threshold,target-sum-capacity(cap));
  if(low<=hi){
   unique_ptr<array<Basis,P+1>> slow;if(!sym){slow=make_unique<array<Basis,P+1>>();int u=capSlow(k,hi,b,*slow);assert(u==hi);}
   for(int c=hi;c>=low;c--){
    D=parentD;copy(parentFree,parentFree+16,freeid);
    Basis nb=sym?q.tiny[c].extend(b,k):(*slow)[c];
    counts[k]=c;lineuse[lno[k]]+=c;occ[nocc++]=k;
    dfs(depth+1,sum+c,nb,cap);
    nocc--;lineuse[lno[k]]-=c;
   }
   counts[k]=0;
  }
  cap[k]=threshold-1;
 }
}
int main(int argc,char**argv){
 if(argc>1)target=atoi(argv[1]);out.open(argc>2?argv[2]:"profiles.txt");if(!out)return 2;
 if(argc>5)linecap=atoi(argv[5]);if(argc>6)supportcap=atoi(argv[6]);if(argc>7)capTwo=atoi(argv[7]);
 for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;
 vec={{1,0},{0,1},{P-1,0},{0,P-1}};
 for(int i=2;i<P-1;i++)vec.push_back({i,0});for(int i=2;i<P-1;i++)vec.push_back({0,i});
 for(int x=1;x<P;x++)for(int y=1;y<P;y++)vec.push_back({x,y});
 for(int k=0;k<T;k++){lno[k]=vec[k].x?mod(vec[k].y*inv[vec[k].x]):P;for(int r=0;r<Q;r++){int x=r/P+vec[k].x,y=r%P+vec[k].y;plusres[r][k]=mod(x)*P+mod(y);carryx[r][k]=x/P;carryy[r][k]=y/P;}}
 for(int a=min(P,linecap);a>=1;a--)for(int b=a;b>=1;b--){if(argc>3&&atoi(argv[3])!=a)continue;if(argc>4&&atoi(argv[4])!=b)continue;counts[0]=a;counts[1]=b;occ[0]=0;occ[1]=1;nocc=2;lineuse[0]=a;lineuse[P]=b;for(int l=0;l<LINES;l++)lineLimit[l]=min(linecap,rankoneMax[l==0?a:b]);Caps cap;for(int i=0;i<T;i++)cap[i]=i<2?-1:vec[i].y==0?a:b;Basis q;q.set(0,0,0);q.set(1,0,0);uint64_t old=leaves,nn=totalNodes;start=chrono::steady_clock::now();
 dfs(2,a+b,q,cap);cerr<<"a b "<<a<<' '<<b<<" leaves "<<leaves-old<<" nodes "<<totalNodes-nn<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<'\n';}
 cerr<<"total nodes "<<totalNodes<<" largeD "<<largeD<<" maxD "<<maxD<<" shapePrunes "<<shapePrunes<<" cache "<<shapeCache.size()<<" objectivePrunes "<<objectivePrunes<<"\n";
}
