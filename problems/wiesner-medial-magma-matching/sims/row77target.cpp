#include <bits/stdc++.h>
using namespace std; using A=array<int,7>;using Mat=array<A,7>;
int C(int x){return x*(x-1)/2;}
int ov(const A&a,const A&b){int s=0;for(int z=0;z<7;z++)s+=min(a[z],b[z]);return s;}
#include "slack_profiles_general106.hpp"
using namespace profiles;
// New anchored local profile model; retains actual edges to H,K and local mixed masks.
struct Case{int id; A H,K,ph,pk,dh,dk,shared;int cs;Mat g;};
istream& operator>>(istream&in,Case&x){if(!(in>>x.id))return in;for(auto *a:{&x.H,&x.K,&x.ph,&x.pk,&x.dh,&x.dk,&x.shared})for(auto &v:*a)in>>v;in>>x.cs;for(auto&r:x.g)for(int&v:r)in>>v;return in;}
constexpr int S=PROFILE_LIMIT;
struct Loc {uint64_t counts;uint64_t edge;uint16_t diag;array<uint16_t,7> mixed;uint8_t H,K,D,P,U,V,c,J;};
using Vals=array<int,6>; // D,P,U,V,c,J(H,K)
int countat(const Loc&l,int r){return (l.counts>>(5*r))&31;}
bool edgeat(uint64_t e,int r,int t){int i=edgeidx[r][t];return i>=0&&(e>>i&1);}
int common(uint64_t e,int a,int b){int k=0;for(int r=0;r<12;r++)if(r!=a&&r!=b&&edgeat(e,a,r)&&edgeat(e,b,r))k++;return k;}
int deltaPair(const Case&x){int d=0;for(int b=0;b<7;b++)d+=x.g[b][x.ph[b]]+x.g[b][x.pk[b]]-2-(x.ph[b]==x.pk[b]);return d;}
int mixedDelta(const Case&x,int z,int mask){int d=0;for(int b=0;b<7;b++)if(mask>>b&1)d+=x.g[b][z]-1;return d;}
int jpair(int a,int b,int c){return C(a)+C(b)+(a-c)*(b-c);}
void local_rec(const Case&x,int z,int i,uint64_t mdeg,uint16_t RH,uint16_t RK,int mc,array<uint16_t,7>&ms,vector<Loc>&out){
 int budget=z?S-x.cs:S;
 if(i<7){int q=x.g[i][z];for(auto&m:masks[q]){if(mc+m.c>budget)break;uint16_t rh=RH&((x.ph[i]==z)?m.mask:ALL^m.mask),rk=x.K[0]?RK&((x.pk[i]==z)?m.mask:ALL^m.mask):ALL;if(!rh||!rk)continue;ms[i]=m.mask;local_rec(x,z,i+1,mdeg+m.deg,rh,rk,mc+m.c,ms,out);}return;}
 int s=x.H[0],t=x.K[0],h=x.H[z],k=x.K[z];
 for(int ac=0;ac+mc<=budget;ac++){
  const vector<AS>*av=&aa[ac];if(z==0&&t){auto it=starAA[ac].find({x.dh[0],x.dk[0],x.shared[0],s-int(mdeg&31),t-int(mdeg>>5&31)});if(it==starAA[ac].end())continue;av=&it->second;}
  for(auto&v:*av){uint64_t p=mdeg+v.deg;int cnt[12],last=20,U=-h,V=-k;uint16_t mh=0,mk=0;bool ok=true;
   for(int r=0;r<12;r++){int q=p>>(5*r)&31;cnt[r]=q;if(q>last){ok=false;break;}last=q;U+=min(q,h);V+=min(q,k);if(q==h)mh|=1<<r;if(q==k)mk|=1<<r;}if(!ok)continue;
   if(z==0){if(mc+ac<x.cs)continue;if(cnt[0]!=s||(t?cnt[1]!=t:cnt[1]>3))continue;for(int r=2;r<12;r++){int cap=!t?3:t<=3?t:(r==2||(r==3&&s==4)?(t==5?3:4):3);if(cnt[r]>cap)ok=false;}if(!ok)continue;}
   auto rh=RH&mh&(x.dh[z]?v.diag:ALL^v.diag),rk=t?RK&mk&(x.dk[z]?v.diag:ALL^v.diag):ALL;if(!rh||!rk)continue;
   if(!t){for(int a=0;a<12;a++)if(rh>>a&1){int na=0;for(int r=0;r<12;r++)if(r!=a)na+=edgeat(v.edge,a,r);out.push_back({p,v.edge,v.diag,ms,(uint8_t)a,12,v.D,v.P,(uint8_t)U,0,(uint8_t)(mc+ac),(uint8_t)C(na)});}continue;}
   for(int a=0;a<12;a++)if(rh>>a&1)for(int b=0;b<12;b++)if(b!=a&&(rk>>b&1)&&edgeat(v.edge,a,b)==x.shared[z]){
    int na=0,nb=0;for(int r=0;r<12;r++)if(r!=a&&r!=b){na+=edgeat(v.edge,a,r);nb+=edgeat(v.edge,b,r);}
    int J=jpair(na,nb,common(v.edge,a,b));
    out.push_back({p,v.edge,v.diag,ms,(uint8_t)a,(uint8_t)b,v.D,v.P,(uint8_t)U,(uint8_t)V,(uint8_t)(mc+ac),(uint8_t)J});
   }
  }
 }
}
// Cache exact local profiles after sorting columns by (q,H membership,K membership).
// Mixed masks are permuted back, so the returned set is the same as direct generation.
using LKey=array<int,16>;
map<LKey,vector<Loc>> lcache;size_t lcache_size=0;long long lhit=0,lmiss=0;
vector<Loc> local(const Case&x,int z){array<int,7> ord; iota(ord.begin(),ord.end(),0);
 auto code=[&](int b){return 4*x.g[b][z]+2*(x.ph[b]==z)+(x.pk[b]==z);};
 sort(ord.begin(),ord.end(),[&](int b,int c){return code(b)<code(c);});
 LKey key{int(z==0),x.cs,x.H[0],x.K[0],x.H[z],x.K[z],x.dh[z],x.dk[z],x.shared[z]};for(int i=0;i<7;i++)key[9+i]=code(ord[i]);
 auto it=lcache.find(key);if(it==lcache.end()){
  ++lmiss;Case y=x;for(int i=0;i<7;i++){y.g[i][z]=x.g[ord[i]][z];y.ph[i]=x.ph[ord[i]];y.pk[i]=x.pk[ord[i]];}
  array<uint16_t,7> ms{};vector<Loc> v;local_rec(y,z,0,0,z?ALL:1,z||!x.K[0]?ALL:2,0,ms,v);
  if(lcache_size+v.size()>2000000){lcache.clear();lcache_size=0;}
  lcache_size+=v.size();it=lcache.emplace(key,move(v)).first;
 }else ++lhit;
 auto ret=it->second;for(auto&l:ret){auto m=l.mixed;for(int i=0;i<7;i++)l.mixed[ord[i]]=m[i];}return ret;
}
Vals value(const Loc&l){return {l.D,l.P,l.U,l.V,l.c,l.J};}
// Filter exact D,P and H/K incident deficits through all seven colors.
// We deliberately relax the two-deletion residual deficit, as it is nonnegative.
using State=uint64_t;
State packv(Vals a){return a[0]|(uint64_t(a[1])<<4)|(uint64_t(a[2])<<11)|(uint64_t(a[3])<<18)|(uint64_t(a[4])<<25)|(uint64_t(a[5])<<29);}
Vals unpackv(State x){return {int(x&15),int(x>>4&127),int(x>>11&127),int(x>>18&127),int(x>>25&15),int(x>>29)};}
Vals add(Vals a,Vals b){for(int i=0;i<6;i++)a[i]+=b[i];return a;}
bool bounded(const Vals&a,int Jmax){return a[0]<=12&&a[1]<=66&&a[2]<=99&&a[3]<=99&&a[4]<=S&&a[5]<=Jmax;}
bool finalv(const Vals&a,int dhk,int Jmax,bool two){int d=99-a[2],e=two?99-a[3]:0;return bounded(a,Jmax)&&a[0]==12&&a[1]==66&&a[4]+d+e-dhk<=S&&a[4]+d<=S&&a[4]+e<=S&&a[5]+(S-a[4]-d-e+dhk)<=Jmax;}
vector<Vals> uniquevals(const vector<Loc>&loc){vector<Vals> ret;for(auto&l:loc)ret.push_back(value(l));sort(ret.begin(),ret.end());ret.erase(unique(ret.begin(),ret.end()),ret.end());return ret;}
vector<Vals> conv(const vector<Vals>&a,const vector<Vals>&b,int Jmax){unordered_set<State> st;for(auto&u:a)for(auto&v:b){auto x=add(u,v);if(bounded(x,Jmax))st.insert(packv(x));}vector<Vals> r;r.reserve(st.size());for(auto x:st)r.push_back(unpackv(x));return r;}
// All-but-z convolution, cheap because nonstar budget <=2 in this branch.
// Maintain minimum star cost by summing exact values; retain only extendible profiles.
bool pruneLoc(const Case&x,array<vector<Loc>,7>&ls){bool two=x.K[0];int delta=0;for(int b=0;b<7;b++)delta+=x.g[b][x.ph[b]]-1;int Jmax=(two?268+deltaPair(x):307+delta)-(347-S),dhk=two?9-ov(x.H,x.K):0;if(Jmax<0)return false;array<vector<Vals>,7> vv;for(int z=0;z<7;z++){if(ls[z].empty())return false;vv[z]=uniquevals(ls[z]);}
 for(int z=0;z<7;z++){vector<Vals> st(1);vector<int> order;for(int i=0;i<7;i++)if(i!=z)order.push_back(i);sort(order.begin(),order.end(),[&](int a,int b){return vv[a].size()<vv[b].size();});for(int i:order){st=conv(st,vv[i],Jmax);if(st.empty())return false;}
  set<Vals> good;for(auto&a:vv[z])for(auto&b:st)if(finalv(add(a,b),dhk,Jmax,two)){good.insert(a);break;}
  if(good.empty())return false;auto &v=ls[z];v.erase(remove_if(v.begin(),v.end(),[&](const Loc&l){return !good.count(value(l));}),v.end());vv[z].assign(good.begin(),good.end());
 }
 return true;
}
// Each necessary linear inequality is its own additive coordinate. In particular
// the exact residual deficit after deleting any subset of the anchors and test row
// is retained, rather than relaxed to zero. Suffix extrema are computed for these
// coupled expressions, not for individual summands of the expressions.
constexpr int N=40;
using Vec=array<int16_t,N>;
struct Entry{Vec v{};uint16_t mask=0,ranks=0;uint8_t bits=0;};
struct Range{Vec lo,hi;};
constexpr int STATES=128*8*20;
int skey(int mask,int bits,int h){return mask|(bits<<7)|(h<<10);}
struct Suffix{vector<Range> r;vector<uint8_t> good;vector<int> keys;Suffix():r(STATES),good(STATES,0){}};
struct MemoKey{Vec v;uint16_t mb;bool operator==(const MemoKey&o)const{return v==o.v&&mb==o.mb;}};
struct MH{size_t operator()(const MemoKey&k)const{uint64_t h=k.mb+0x9e3779b97f4a7c15ULL;for(auto v:k.v){h^=uint16_t(v)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
struct RowSearch{
 const Case&x;bool two;int nr,full,bitsfull;array<vector<Entry>,7> es;array<int,7> order{};array<uint16_t,7> support{};long long nodes=0,leaves=0,hits=0;array<Suffix,8> suf;array<unordered_map<MemoKey,bool,MH>,7> memo;Vec lower{},upper{};int nv=0;
 int fixedDelta[8]{},fixedO[8]{};
 // Rows indexed R=0, H=1, K=2. The K bit is absent for a one-anchor case.
 RowSearch(const Case&xx):x(xx),two(x.K[0]!=0),nr(two?3:2),full((1<<nr)-1),bitsfull(two?7:3){
  int dh=0,dk=0;for(int b=0;b<7;b++){dh+=x.g[b][x.ph[b]]-1;if(two)dk+=x.g[b][x.pk[b]]-1;}for(int mask=1;mask<=full;mask++){if(mask&2)fixedDelta[mask]+=dh;if(mask&4)fixedDelta[mask]+=dk;if((mask&6)==6){fixedDelta[mask]=deltaPair(x);fixedO[mask]=ov(x.H,x.K);}}
  bound(19,19);bound(0,S);bound(12,12);bound(66,66); // mass, total regret, diagonals, edges
  for(int i=0;i<nr;i++)bound(0,99); // incident overlap of each distinguished row
  for(int i=1;i<nr;i++)bound(0,9); // test-row/anchor pair overlaps
  // Each anchor/test row has at most 9 overlap with every unmarked row.
  for(int i=0;i<nr;i++)bound(-300,9*(12-nr)-(i&&two?fixedO[6]:0));
  // Union of pair deficits and exact complement deletion inequalities.
  for(int mask=1;mask<=full;mask++){
   int t=__builtin_popcount((unsigned)mask);bound(-1000,S-99*t+9*C(t)-fixedO[mask]);
   int cap=t==1?307:t==2?268:227;bound(-1000,cap-347+fixedDelta[mask]+99*t-9*C(t)+fixedO[mask]);
  }
  for(int b=0;b<7;b++)bound(0,9);assert(nv<=N);for(int k=nv;k<N;k++)bound(0,0);
 }
 void bound(int l,int u){assert(nv<N);lower[nv]=l;upper[nv]=u;nv++;}
 // Exact local profile with one candidate rank distinct from each anchor.
 Entry entry(int z,const Loc&l,int r){int rows[3]{r,l.H,l.K};int h[3]{},U[3]{},O[3][3]{},mask=0;for(int b=0;b<7;b++)if(l.mixed[b]>>r&1)mask|=1<<b;
  for(int i=0;i<nr;i++){h[i]=countat(l,rows[i]);U[i]=-h[i];for(int j=0;j<12;j++)U[i]+=min(h[i],countat(l,j));for(int j=0;j<i;j++)O[i][j]=O[j][i]=min(h[i],h[j]);}
  int delta=mixedDelta(x,z,mask),same[3]{};for(int b=0;b<7;b++)if(mask>>b&1){same[1]+=x.ph[b]==z;if(two)same[2]+=x.pk[b]==z;}
  Entry e;e.mask=mask;e.ranks=1<<r;e.bits=((l.diag>>r)&1)|(edgeat(l.edge,r,l.H)<<1)|(two?(edgeat(l.edge,r,l.K)<<2):0);int p=0;
  auto put=[&](int v){assert(v>=-32768&&v<=32767&&p<N);e.v[p++]=v;};
  put(h[0]);put(l.c);put(l.D);put(l.P);for(int i=0;i<nr;i++)put(U[i]);for(int i=1;i<nr;i++)put(O[0][i]);
  for(int i=0;i<nr;i++){int q=U[i];for(int j=0;j<nr;j++)if(i!=j&&(i==0||j==0))q-=O[i][j];put(q);}
  for(int D=1;D<=full;D++){
   int totalU=0,ovR=0,cor=0,levels[4]{};uint16_t del=0;
   for(int i=0;i<nr;i++)if(D>>i&1){totalU+=U[i];del|=1<<rows[i];if(i&&(D&1)){ovR+=O[0][i];cor+=same[i];}}
   for(int j=0;j<12;j++)if(!(del>>j&1)){int v=0;for(int i=0;i<nr;i++)if(D>>i&1)v+=edgeat(l.edge,rows[i],j);for(int k=1;k<=v;k++)levels[k]++;}
   int J=C(levels[1])+C(levels[2])+C(levels[3]);put(l.c-totalU+ovR);put(J+cor-(D&1?delta:0)-l.c+totalU-ovR);
  }
  for(int b=0;b<7;b++)put(min(h[0],x.g[b][z]+(z==0?7:0)));return e;
 }
 bool prepare(const array<vector<Loc>,7>&ls){for(int z=0;z<7;z++){map<tuple<Vec,uint16_t,uint8_t>,uint16_t> uniq;for(auto&l:ls[z])for(int r=0;r<12;r++)if(r!=l.H&&r!=l.K){auto e=entry(z,l,r);uniq[{e.v,e.mask,e.bits}]|=e.ranks;}for(auto&[k,v]:uniq){auto&[vec,mask,bits]=k;es[z].push_back({vec,mask,v,bits});}if(es[z].empty())return false;order[z]=z;}
  sort(order.begin()+1,order.end(),[&](int a,int b){return es[a].size()<es[b].size();});suf[7].good[0]=1;suf[7].keys.push_back(0);suf[7].r[0].lo.fill(0);suf[7].r[0].hi.fill(0);
  for(int i=6;i>=1;i--){int z=order[i];auto&cur=suf[i];auto&next=suf[i+1];for(auto&e:es[z]){int mb=e.mask|(e.bits<<7);for(int k:next.keys){if(mb&k)continue;int h=(k>>10)+e.v[0];if(h>19)continue;auto&r=next.r[k];if(r.lo[1]+e.v[1]>S||r.lo[2]+e.v[2]>12||r.lo[3]+e.v[3]>66)continue;int nk=(k&1023)|mb|(h<<10);auto&v=cur.r[nk];if(!cur.good[nk]){cur.good[nk]=1;cur.keys.push_back(nk);for(int j=0;j<N;j++){v.lo[j]=r.lo[j]+e.v[j];v.hi[j]=r.hi[j]+e.v[j];}}else for(int j=0;j<N;j++){v.lo[j]=min<int>(v.lo[j],r.lo[j]+e.v[j]);v.hi[j]=max<int>(v.hi[j],r.hi[j]+e.v[j]);}}}if(cur.keys.empty())return false;}
  return true;
 }
 bool feasible(int i,const Vec&v,int mb){if(v[0]>19)return false;int k=skey(127^(mb&127),bitsfull^(mb>>7),19-v[0]);if(!suf[i].good[k])return false;auto&l=suf[i].r[k].lo;auto&u=suf[i].r[k].hi;for(int j=1;j<N;j++)if(v[j]+l[j]>upper[j]||v[j]+u[j]<lower[j])return false;return true;}
 bool dfs(int i,Vec&v,int mb){nodes++;if(!feasible(i,v,mb))return false;if(i==7){leaves++;return true;}MemoKey k{};bool use=i>=2;if(use){k.v=v;k.mb=mb;auto it=memo[i].find(k);if(it!=memo[i].end()){hits++;return it->second;}}int z=order[i];bool yes=false;for(auto&e:es[z]){int b=e.mask|(e.bits<<7);if(mb&b)continue;for(int k=0;k<N;k++)v[k]+=e.v[k];yes=dfs(i+1,v,mb|b);for(int k=0;k<N;k++)v[k]-=e.v[k];if(yes)break;}if(use)memo[i].emplace(k,yes);return yes;}
 bool run(const array<vector<Loc>,7>&ls){if(!prepare(ls))return false;for(int r=two?2:1;r<12;r++){if(support[0]>>r&1)continue;bool ok=false;for(auto&e:es[0])if(e.ranks>>r&1){Vec v=e.v;if(dfs(1,v,e.mask|(e.bits<<7))){support[0]|=e.ranks;ok=true;break;}}if(!ok)return false;}return true;}

};
int main(){init();Case x;int n=0,pass=0,locbad=0;long long nodes=0,leaves=0;while(cin>>x){n++;array<vector<Loc>,7> ls;for(int z=0;z<7;z++)ls[z]=local(x,z);size_t raw=0;for(auto&v:ls)raw+=v.size();if(!pruneLoc(x,ls)){locbad++;cerr<<n<<" locbad raw="<<raw<<'\n';continue;}RowSearch sr(x);bool ok=sr.run(ls);nodes+=sr.nodes;leaves+=sr.leaves;pass+=ok;cerr<<n<<" raw="<<raw<<" nodes="<<sr.nodes<<" leaves="<<sr.leaves<<" pass="<<ok<<" masks=";for(auto m:sr.support)cerr<<m<<",";cerr<<" opt=";for(auto&e:sr.es)cerr<<e.size()<<",";cerr<<'\n';if(ok){cout<<x.id;for(auto*a:{&x.H,&x.K,&x.ph,&x.pk,&x.dh,&x.dk,&x.shared})for(int v:*a)cout<<' '<<v;cout<<' '<<x.cs;for(auto&r:x.g)for(int v:r)cout<<' '<<v;cout<<'\n';cout.flush();}}
 cerr<<"FINAL n="<<n<<" pass="<<pass<<" locbad="<<locbad<<" nodes="<<nodes<<" leaves="<<leaves<<" cache="<<lhit<<"/"<<lmiss<<'\n';
}
