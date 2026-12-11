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
 if(i<7){int q=x.g[i][z];for(auto&m:masks[q]){if(mc+m.c>budget)break;uint16_t rh=RH&((x.ph[i]==z)?m.mask:ALL^m.mask),rk=RK&((x.pk[i]==z)?m.mask:ALL^m.mask);if(!rh||!rk)continue;ms[i]=m.mask;local_rec(x,z,i+1,mdeg+m.deg,rh,rk,mc+m.c,ms,out);}return;}
 int s=x.H[0],t=x.K[0],h=x.H[z],k=x.K[z];
 for(int ac=0;ac+mc<=budget;ac++){
  const vector<AS>*av=&aa[ac];if(z==0){auto it=starAA[ac].find({x.dh[0],x.dk[0],x.shared[0],s-int(mdeg&31),t-int(mdeg>>5&31)});if(it==starAA[ac].end())continue;av=&it->second;}
  for(auto&v:*av){uint64_t p=mdeg+v.deg;int cnt[12],last=20,U=-h,V=-k;uint16_t mh=0,mk=0;bool ok=true;
   for(int r=0;r<12;r++){int q=p>>(5*r)&31;cnt[r]=q;if(q>last){ok=false;break;}last=q;U+=min(q,h);V+=min(q,k);if(q==h)mh|=1<<r;if(q==k)mk|=1<<r;}if(!ok)continue;
   if(z==0){if(mc+ac<x.cs)continue;if(cnt[0]!=s||cnt[1]!=t)continue;for(int r=2;r<12;r++){int cap=t<=3?t:(r==2||(r==3&&s==4)?(t==5?3:4):3);if(cnt[r]>cap)ok=false;}if(!ok)continue;}
   auto rh=RH&mh&(x.dh[z]?v.diag:ALL^v.diag),rk=RK&mk&(x.dk[z]?v.diag:ALL^v.diag);if(!rh||!rk)continue;
   for(int a=0;a<12;a++)if(rh>>a&1)for(int b=0;b<12;b++)if(b!=a&&(rk>>b&1)&&edgeat(v.edge,a,b)==x.shared[z]){
    int na=0,nb=0;for(int r=0;r<12;r++)if(r!=a&&r!=b){na+=edgeat(v.edge,a,r);nb+=edgeat(v.edge,b,r);}
    int J=jpair(na,nb,common(v.edge,a,b));
    out.push_back({p,v.edge,v.diag,ms,(uint8_t)a,(uint8_t)b,v.D,v.P,(uint8_t)U,(uint8_t)V,(uint8_t)(mc+ac),(uint8_t)J});
   }
  }
 }
}
vector<Loc> local(const Case&x,int z){array<uint16_t,7> ms{};vector<Loc> ret;local_rec(x,z,0,0,z?ALL:1,z?ALL:2,0,ms,ret);return ret;}
Vals value(const Loc&l){return {l.D,l.P,l.U,l.V,l.c,l.J};}
// Filter exact D,P and H/K incident deficits through all seven colors.
// We deliberately relax the two-deletion residual deficit, as it is nonnegative.
using State=uint64_t;
State packv(Vals a){return a[0]|(uint64_t(a[1])<<4)|(uint64_t(a[2])<<11)|(uint64_t(a[3])<<18)|(uint64_t(a[4])<<25)|(uint64_t(a[5])<<29);}
Vals unpackv(State x){return {int(x&15),int(x>>4&127),int(x>>11&127),int(x>>18&127),int(x>>25&15),int(x>>29)};}
Vals add(Vals a,Vals b){for(int i=0;i<6;i++)a[i]+=b[i];return a;}
bool bounded(const Vals&a,int Jmax){return a[0]<=12&&a[1]<=66&&a[2]<=99&&a[3]<=99&&a[4]<=S&&a[5]<=Jmax;}
bool finalv(const Vals&a,int dhk,int Jmax){int d=99-a[2],e=99-a[3];return bounded(a,Jmax)&&a[0]==12&&a[1]==66&&a[4]+d+e-dhk<=S&&a[4]+d<=S&&a[4]+e<=S&&a[5]+(S-a[4]-d-e+dhk)<=Jmax;}
vector<Vals> uniquevals(const vector<Loc>&loc){vector<Vals> ret;for(auto&l:loc)ret.push_back(value(l));sort(ret.begin(),ret.end());ret.erase(unique(ret.begin(),ret.end()),ret.end());return ret;}
vector<Vals> conv(const vector<Vals>&a,const vector<Vals>&b,int Jmax){unordered_set<State> st;for(auto&u:a)for(auto&v:b){auto x=add(u,v);if(bounded(x,Jmax))st.insert(packv(x));}vector<Vals> r;r.reserve(st.size());for(auto x:st)r.push_back(unpackv(x));return r;}
// All-but-z convolution, cheap because nonstar budget <=2 in this branch.
// Maintain minimum star cost by summing exact values; retain only extendible profiles.
bool pruneLoc(const Case&x,array<vector<Loc>,7>&ls){int Jmax=268-(347-S)+deltaPair(x),dhk=9-ov(x.H,x.K);if(Jmax<0)return false;array<vector<Vals>,7> vv;for(int z=0;z<7;z++){if(ls[z].empty())return false;vv[z]=uniquevals(ls[z]);}
 for(int z=0;z<7;z++){vector<Vals> st(1);vector<int> order;for(int i=0;i<7;i++)if(i!=z)order.push_back(i);sort(order.begin(),order.end(),[&](int a,int b){return vv[a].size()<vv[b].size();});for(int i:order){st=conv(st,vv[i],Jmax);if(st.empty())return false;}
  set<Vals> good;for(auto&a:vv[z])for(auto&b:st)if(finalv(add(a,b),dhk,Jmax)){good.insert(a);break;}
  if(good.empty())return false;auto &v=ls[z];v.erase(remove_if(v.begin(),v.end(),[&](const Loc&l){return !good.count(value(l));}),v.end());vv[z].assign(good.begin(),good.end());
 }
 return true;
}
// Third-row projection. Keep aggregate totals of row counts, overlap with all other rows,
// exact mixed-column coverage, diagonal, edges to both anchors, and deletion charges.
struct Opt {int h,m,d,eh,ek,U,c,delta,wedge,jh,jk,j3;uint16_t ranks;};
using OKey=array<int,12>;
OKey key(const Opt&o){return {o.h,o.m,o.d,o.eh,o.ek,o.U,o.c,o.delta,o.wedge,o.jh,o.jk,o.j3};}
vector<Opt> makeOpts(const Case&x,int z,const vector<Loc>&ls){map<OKey,uint16_t> out;
 for(auto&l:ls){int a=l.H,b=l.K;for(int r=0;r<12;r++)if(r!=a&&r!=b){int h=countat(l,r),m=0;for(int j=0;j<7;j++)if(l.mixed[j]>>r&1)m|=1<<j;int d=l.diag>>r&1,eh=edgeat(l.edge,a,r),ek=edgeat(l.edge,b,r),U=-h;for(int t=0;t<12;t++)U+=min(h,countat(l,t));int deg=h-__builtin_popcount(m)-d;
 int nh=0,nk=0,nr=0,crh=0,crk=0;array<int,4> levels{};
 for(int t=0;t<12;t++)if(t!=r&&t!=a&&t!=b){int A=edgeat(l.edge,a,t),B=edgeat(l.edge,b,t),R=edgeat(l.edge,r,t);nh+=A;nk+=B;nr+=R;crh+=A&&R;crk+=B&&R;for(int i=1;i<=A+B+R;i++)levels[i]++;}
 // H/R and K/R pair deletion has the remaining distinguished row among survivors.
 int jh=jpair(nh+x.shared[z],nr+ek,crh+(x.shared[z]&&ek));
 int jk=jpair(nk+x.shared[z],nr+eh,crk+(x.shared[z]&&eh));
 int j3=C(levels[1])+C(levels[2])+C(levels[3]);
 Opt o{h,m,d,eh,ek,U,l.c,mixedDelta(x,z,m),C(deg),jh,jk,j3,0};out[key(o)]|=1<<r;
 }}
 vector<Opt> ret;for(auto&[k,r]:out)ret.push_back({k[0],k[1],k[2],k[3],k[4],k[5],k[6],k[7],k[8],k[9],k[10],k[11],r});return ret;
}
struct Stats{long long nodes=0,leaves=0;};
// Additive state (h, U, overlap H, overlap K, cost, delta, wedge,
// corrected pair deletion margins, corrected triple deletion margin, 7 B overlaps).
constexpr int N=17;
using Vec=array<int,N>;
struct Entry{Vec v;int mask,d,eh,ek;uint16_t ranks;};
struct RowSearch{
 const Case&x; array<vector<Entry>,7> es;array<int,7> order{};array<uint16_t,7> support{};array<int,7> chosen{};Stats stats;int dH,dK,dHK,dhk;array<Vec,8> lo,hi;array<int,8> remMask{};bool stop=false;
 RowSearch(const Case&xx):x(xx){dH=dK=0;for(int b=0;b<7;b++){dH+=x.g[b][x.ph[b]]-1;dK+=x.g[b][x.pk[b]]-1;}dHK=deltaPair(x);dhk=9-ov(x.H,x.K);}
 bool prepare(const array<vector<Loc>,7>&ls){for(int z=0;z<7;z++){auto oo=makeOpts(x,z,ls[z]);for(auto&o:oo){int sameh=0,samek=0,sameboth=0;for(int b=0;b<7;b++)if(o.m>>b&1){sameh+=x.ph[b]==z;samek+=x.pk[b]==z;sameboth+=(x.ph[b]==z&&x.pk[b]==z);}
  // Delta_D is sum individual deltas minus number of deleted equal-colour pairs.
  // Triple corrections involving R are sameh+samek; H/K correction is in dHK.
  Vec v{o.h,o.U,min(o.h,x.H[z]),min(o.h,x.K[z]),o.c,o.delta,o.wedge,o.jh+sameh-o.delta,o.jk+samek-o.delta,o.j3+sameh+samek-o.delta};
  for(int b=0;b<7;b++)v[10+b]=min(o.h,x.g[b][z]+(z==0?7:0));es[z].push_back({v,o.m,o.d,o.eh,o.ek,o.ranks});}
  if(es[z].empty())return false;order[z]=z;
 }
 lo[7].fill(0);hi[7].fill(0);sort(order.begin(),order.end(),[&](int a,int b){return es[a].size()<es[b].size();});for(int i=6;i>=0;i--){int z=order[i];Vec a,b;a.fill(INT_MAX);b.fill(INT_MIN);int u=0;for(auto&e:es[z]){u|=e.mask;for(int j=0;j<N;j++){a[j]=min(a[j],e.v[j]);b[j]=max(b[j],e.v[j]);}}for(int j=0;j<N;j++){lo[i][j]=lo[i+1][j]+a[j];hi[i][j]=hi[i+1][j]+b[j];}remMask[i]=remMask[i+1]|u;}
 return true;}
 bool feasible(int i,const Vec&v){int c=v[4]+lo[i][4];int slack=S-c;if(slack<0)return false;if(v[0]+lo[i][0]>19||v[0]+hi[i][0]<19)return false;for(int j=1;j<=3;j++){int bound=j==1?99:9;if(v[j]+lo[i][j]>bound||v[j]+hi[i][j]<bound-slack)return false;}
 // Combined deficits among distinct pairs with R and H/K must fit global deficit.
 if(max(0,9-v[2]-hi[i][2])+max(0,9-v[3]-hi[i][3])+dhk>slack)return false;
 if(99-v[1]-hi[i][1]+dhk>slack)return false;
 if((347-S)-v[5]-hi[i][5]+v[6]+lo[i][6]>307)return false;
 if((347-S)-dH+v[7]+lo[i][7]>268)return false;
 if((347-S)-dK+v[8]+lo[i][8]>268)return false;
 if((347-S)-dHK+v[9]+lo[i][9]>227)return false;
 for(int b=0;b<7;b++)if(v[10+b]+lo[i][10+b]>9)return false;
 return true;}
 void dfs(int i,Vec&v,int mask,int d,int eh,int ek){stats.nodes++;if(stop)return;if(!feasible(i,v)||((mask|remMask[i])!=127))return;
 if(i==7){if(mask!=127||d!=1||eh!=1||ek!=1)return;stats.leaves++;for(int j=0;j<7;j++){int z=order[j];support[z]|=es[z][chosen[j]].ranks;}return;}
 int z=order[i];for(int j=0;j<(int)es[z].size();j++){auto&e=es[z][j];if((mask&e.mask)||d+e.d>1||eh+e.eh>1||ek+e.ek>1)continue;chosen[i]=j;for(int k=0;k<N;k++)v[k]+=e.v[k];dfs(i+1,v,mask|e.mask,d+e.d,eh+e.eh,ek+e.ek);for(int k=0;k<N;k++)v[k]-=e.v[k];}
 }
 bool run(const array<vector<Loc>,7>&ls){if(!prepare(ls))return false;Vec v{};dfs(0,v,0,0,0,0);
 // Each color requires distinct ranks for all rows; at most two can be unsupported
 // by third rows, and they must be available to the two anchored rows simultaneously.
 for(int z=0;z<7;z++){int miss=ALL^support[z];bool ok=false;for(auto&l:ls[z])if((miss&~((1<<l.H)|(1<<l.K)))==0){ok=true;break;}if(!ok)return false;}return true;}
};
int main(int argc,char**argv){init();Case x;int n=0,pass=0,locbad=0;long long nodes=0,leaves=0;while(cin>>x){n++;array<vector<Loc>,7> ls;for(int z=0;z<7;z++)ls[z]=local(x,z);size_t raw=0;for(auto&v:ls)raw+=v.size();if(!pruneLoc(x,ls)){locbad++;cerr<<n<<" locbad raw="<<raw<<"\n";continue;}RowSearch sr(x);bool ok=sr.run(ls);nodes+=sr.stats.nodes;leaves+=sr.stats.leaves;pass+=ok;cerr<<n<<" raw="<<raw<<" nodes="<<sr.stats.nodes<<" leaves="<<sr.stats.leaves<<" pass="<<ok<<" masks=";for(auto m:sr.support)cerr<<m<<",";cerr<<" opt=";for(auto&e:sr.es)cerr<<e.size()<<",";cerr<<"\n";if(ok){cout<<x.id;for(auto*a:{&x.H,&x.K,&x.ph,&x.pk,&x.dh,&x.dk,&x.shared})for(int v:*a)cout<<' '<<v;cout<<' '<<x.cs;for(auto&r:x.g)for(int v:r)cout<<' '<<v;cout<<'\n';cout.flush();}}
 cerr<<"FINAL n="<<n<<" pass="<<pass<<" locbad="<<locbad<<" nodes="<<nodes<<" leaves="<<leaves<<"\n";
}
