// Exact anchored CRT-domain propagation, independent finite reduction.
#include <array>
#include <vector>
#include <bitset>
#include <set>
#include <map>
#include <algorithm>
#include <numeric>
#include <iostream>
#include <fstream>
#include <chrono>
#include <cassert>
#include <cstdint>
using namespace std;
#include "projection_data18.hpp"
using Pat=bitset<243>;using D=uint32_t;
const D ALL=(1u<<21)-1;
Pat PH[21],PC[5][3];int hc[243],pc[243][5],pos[120][100],res[2][21],gadd[2][9][9],ginv[2][9];
D hm[3];uint16_t conv2[16][16],conv3[512][512];
vector<int> weights[2];
struct State{array<Pat,120> pat;array<D,120> h;array<uint8_t,100>x;};
struct Pair {int s,t;vector<pair<int,int>> pos;};vector<Pair> doublePairs;
long long roots=0,nodes=0,cap=0;
void init(){
 for(int s=0;s<120;s++){fill(pos[s],pos[s]+100,-1);for(int i=0;i<5;i++)pos[s][SS[s][i]]=i;}
 for(int i=0;i<243;i++){int t=i;array<int,3>h{};for(int j=0;j<5;j++){int c=t%3;t/=3;pc[i][j]=c;PC[j][c].set(i);h[c]++;}int j=find(HH.begin(),HH.end(),h)-HH.begin();assert(j<21);hc[i]=j;PH[j].set(i);}
 for(int j=0;j<21;j++){for(int c=0;c<3;c++)if(HH[j][c])hm[c]|=1u<<j;for(int k=0;k<2;k++){int p=k+2;res[k][j]=(HH[j][0]%p)*p+HH[j][1]%p;}}
 for(int k=0;k<2;k++){int p=k+2,n=p*p;for(int a=0;a<n;a++){ginv[k][a]=((p-a/p)%p)*p+(p-a%p)%p;for(int b=0;b<n;b++)gadd[k][a][b]=((a/p+b/p)%p)*p+(a%p+b%p)%p;}}
 for(int k=0;k<2;k++){int n=(k+2)*(k+2),L=1<<n;for(int a=0;a<L;a++)for(int b=0;b<L;b++){int z=0;for(int i=a;i;i&=i-1)for(int j=b;j;j&=j-1)z|=1<<gadd[k][__builtin_ctz(i)][__builtin_ctz(j)];if(k)conv3[a][b]=z;else conv2[a][b]=z;}}
 for(auto e:FF){Pair p{e[0],e[1],{}};for(int i=0;i<5;i++){int j=pos[p.t][SS[p.s][i]];if(j>=0)p.pos.push_back({i,j});}if(p.pos.size()==2)doublePairs.push_back(p);}assert(doublePairs.size()==240);
}
D hist(Pat p){D h=0;for(int j=0;j<21;j++)if((p&PH[j]).any())h|=1u<<j;return h;}
Pat maskh(D h){Pat p;for(D z=h;z;z&=z-1)p|=PH[__builtin_ctz(z)];return p;}
bool restrictPat(State&st,int s,Pat p,bool&chg){p&=st.pat[s];if(p.none())return false;if(p!=st.pat[s]){st.pat[s]=p;chg=true;}return true;}
bool restrictH(State&st,int s,D h,bool&chg){h&=st.h[s];if(!h)return false;if(h!=st.h[s]){st.h[s]=h;chg=true;}return true;}
bool hall(array<D,6>&q){
 // The union of the domains of any subset must contain at least |subset|
 // values. A tight subset excludes those values from every outside seat.
 D un[64]={};for(int m=1;m<64;m++){int i=__builtin_ctz(m);un[m]=un[m&(m-1)]|q[i];int k=__builtin_popcount(m),z=__builtin_popcount(un[m]);if(z<k)return false;if(z==k)for(int j=0;j<6;j++)if(!(m>>j&1)){q[j]&=~un[m];if(!q[j])return false;}}
 // Earlier unions can become stale after a pruning; they remain supersets,
 // so any rejection/tight-set deduction is sound. Outer fixed-point repeats.
 return true;
}
bool basic(State&st,bool&chg,int level){
 for(int s=0;s<120;s++){
  Pat p=st.pat[s]&maskh(st.h[s]);for(int i=0;i<5;i++){int v=SS[s][i],d=st.x[v];if(d!=7){Pat q;for(int c=0;c<3;c++)if(d>>c&1)q|=PC[i][c];p&=q;}}
  if(!restrictPat(st,s,p,chg))return false;if(!restrictH(st,s,hist(p),chg))return false;
  for(int i=0;i<5;i++){int v=SS[s][i],d=0;for(int c=0;c<3;c++)if((p&PC[i][c]).any())d|=1<<c;d&=st.x[v];if(!d)return false;if(d!=st.x[v])st.x[v]=d,chg=true;}
 }
 for(int v=0;v<100;v++){
  const auto&ss=VS[v];array<D,6>q;for(int i=0;i<6;i++)q[i]=st.h[ss[i]];if(!hall(q))return false;for(int i=0;i<6;i++)if(!restrictH(st,ss[i],q[i],chg))return false;
  if(level<1||__builtin_popcount(st.x[v])==1)continue;
  array<Pat,6>allow;int dc=0;
  for(int c=0;c<3;c++)if(st.x[v]>>c&1){array<Pat,6>p;array<D,6>h;for(int i=0;i<6;i++){int s=ss[i];p[i]=st.pat[s]&PC[pos[s][v]][c];h[i]=hist(p[i])&st.h[s];}if(!hall(h))continue;dc|=1<<c;for(int i=0;i<6;i++)allow[i]|=p[i]&maskh(h[i]);}
  if(!dc)return false;if(dc!=st.x[v])st.x[v]=dc,chg=true;
  for(int i=0;i<6;i++)if(!restrictPat(st,ss[i],allow[i],chg))return false;
 }
 if(level>=2)for(const auto&e:doublePairs){
  // Enforce equal colors on both common views and unequal full histogram.
  auto[a,b]=e.pos[0];auto[c,d]=e.pos[1];Pat ps,pt;
  for(int x=0;x<3;x++)for(int y=0;y<3;y++){
   Pat u=st.pat[e.s]&PC[a][x]&PC[c][y],v=st.pat[e.t]&PC[b][x]&PC[d][y];if(u.none()||v.none())continue;
   D hu=hist(u)&st.h[e.s],hv=hist(v)&st.h[e.t];if(!hu||!hv)continue;
   if(__builtin_popcount(hv)==1)u&=~maskh(hv);if(__builtin_popcount(hu)==1)v&=~maskh(hu);
   if(u.any()&&v.any())ps|=u,pt|=v;
  }
  if(!restrictPat(st,e.s,ps,chg)||!restrictPat(st,e.t,pt,chg))return false;
 }
 return true;
}
int conv(int k,int a,int b){return k?conv3[a][b]:conv2[a][b];}
int inverseMask(int k,int a){int r=0;for(;a;a&=a-1)r|=1<<ginv[k][__builtin_ctz(a)];return r;}
int residues(int k,D h){int z=0;for(;h;h&=h-1)z|=1<<res[k][__builtin_ctz(h)];return z;}
bool trade(State&st,const vector<pair<int,int>>&row,int k,bool&chg){
 int n=row.size(),all=(1<<((k+2)*(k+2)))-1;int a[31],pre[32],suf[32];assert(n<=30);int full=0;
 for(int i=0;i<n;i++){auto[s,g]=row[i];a[i]=residues(k,st.h[s]);if(g<0)a[i]=inverseMask(k,a[i]);full+=a[i]==all;}
 if(full>=2)return true;
 pre[0]=suf[n]=1;for(int i=0;i<n;i++)pre[i+1]=conv(k,pre[i],a[i]);if(!(pre[n]&1))return false;
 for(int i=n-1;i>=0;i--)suf[i]=conv(k,a[i],suf[i+1]);
 for(int i=0;i<n;i++){auto[s,g]=row[i];int z=conv(k,pre[i],suf[i+1]);if(z==all)continue;z=inverseMask(k,z);if(g<0)z=inverseMask(k,z);D h=0;for(D x=st.h[s];x;x&=x-1){int j=__builtin_ctz(x);if(z>>res[k][j]&1)h|=1u<<j;}if(!restrictH(st,s,h,chg))return false;}
 return true;
}
#include "affine18.hpp"
#include "affine_hull18.hpp"
vector<vector<pair<int,int>>>br;
bool propagate(State&st,int level,bool modular){
 for(bool chg=true;chg;){chg=false;if(!basic(st,chg,level))return false;if(modular){if(!full_affine(st,chg,true))return false;for(auto&r:br)if(!trade(st,r,0,chg))return false;for(auto&r:ZR)if(!trade(st,r,1,chg))return false;}}
 return true;
}
State start(const array<int,100>&fix){State q;for(int s=0;s<120;s++)q.pat[s].set(),q.h[s]=ALL;for(int v=0;v<100;v++)q.x[v]=fix[v]<0?7:1<<fix[v];return q;}
// All selected endpoint histograms and residual pair types are imposed by
// the full anchor. Unselected variation is not needed for UNSAT.
bool witness(const State&st,long long mask){array<int,100>x;for(int v=0;v<100;v++){if(__builtin_popcount(st.x[v])!=1)return false;x[v]=__builtin_ctz(st.x[v]);}array<array<int,3>,120>h{};for(int s=0;s<120;s++)for(int v:SS[s])h[s][x[v]]++;for(auto e:FF)if(h[e[0]]==h[e[1]])return false;long long got=0;for(int j=0;j<60;j++){set<array<int,2>>z;for(int s:VS[TV[j]]){array<int,2>p{x[SS[s][0]],x[SS[s][4]]};sort(p.begin(),p.end());z.insert(p);}if(z.size()==1)got|=1ll<<j;}cout<<"WITNESS mask="<<got<<" target="<<mask<<" colors=";for(int c:x)cout<<c;cout<<"\n";return true;}
int dfs(State st,int level,long long mask){if(++nodes>cap)return -1;if(!propagate(st,level,true))return 0;int best=100,s=-1,v=-1;for(int i=0;i<100;i++){int n=__builtin_popcount(st.x[i]);if(n>1&&n<best)best=n,v=i,s=-1;}for(int i=0;i<120;i++){int n=__builtin_popcount(st.h[i]);if(n>1&&n<best)best=n,s=i,v=-1;}if(v<0&&s<0){if(witness(st,mask))return 1;return 0;}
 if(v>=0){for(int c=0;c<3;c++)if(st.x[v]>>c&1){State q=st;q.x[v]=1<<c;int a=dfs(q,level,mask);if(a)return a;}}
 else{for(D h=st.h[s];h;h&=h-1){State q=st;q.h[s]=h&-h;int a=dfs(q,level,mask);if(a)return a;}}
 return 0;
}
using Fix=array<int,100>;using Rows=vector<Fix>;
Fix empty(){Fix r;r.fill(-1);return r;}
bool merge(const Fix&a,const Fix&b,Fix&z){for(int i=0;i<100;i++){if(a[i]>=0&&b[i]>=0&&a[i]!=b[i])return false;z[i]=max(a[i],b[i]);}return true;}
Rows interiors(int v){set<int>vv;vector<array<int,2>>pairs;for(int s:VS[v]){array<int,2>p;int n=0;for(int i=1;i<=3;i++)if(SS[s][i]!=v)p[n++]=SS[s][i],vv.insert(SS[s][i]);assert(n==2);pairs.push_back(p);}vector<int>w(vv.begin(),vv.end());assert(w.size()==8);Rows out;for(int k=0;k<6561;k++){Fix f=empty();int t=k;for(int i:w)f[i]=t%3,t/=3;int seen=0;for(auto p:pairs){int a=f[p[0]],b=f[p[1]];if(a>b)swap(a,b);seen|=1<<(3*a+b);}if(__builtin_popcount(seen)==6)out.push_back(f);}assert(out.size()==24);return out;}
Rows endpoints(int v){set<int>vv;vector<array<int,2>>pairs;for(int s:VS[v]){pairs.push_back({SS[s][0],SS[s][4]});vv.insert(SS[s][0]);vv.insert(SS[s][4]);}assert(vv.size()==10);Rows out;for(int a=0;a<3;a++)for(int b=a;b<3;b++){if(a==b){Fix f=empty();for(int i:vv)f[i]=a;out.push_back(f);continue;}
 vector<int>w(vv.begin(),vv.end());for(int k=0;k<1024;k++){Fix f=empty();for(int i=0;i<10;i++)f[w[i]]=(k>>i&1)?a:b;bool ok=true;for(auto p:pairs)if(f[p[0]]==f[p[1]])ok=false;if(ok)out.push_back(f);}}
 assert(out.size()==51);return out;}
Rows join(const Rows&a,const Rows&b){Rows r;Fix z;for(auto&x:a)for(auto&y:b)if(merge(x,y,z))r.push_back(z);return r;}
vector<int>normal(const Fix&f,const vector<int>&w,const array<int,100>*a=nullptr){array<int,3>perm{-1,-1,-1};int n=0;vector<int>r;r.reserve(w.size());for(int i:w){int c=f[a?(*a)[i]:i];assert(c>=0);if(perm[c]<0)perm[c]=n++;r.push_back(perm[c]);}return r;}
int main(int argc,char**argv){if(argc<3){cerr<<"usage projection18 rep level [nodecap=0] [lo=0] [hi=inf]\n";return 2;}int rep=atoi(argv[1]),level=atoi(argv[2]);cap=argc>3?atoll(argv[3]):0;long long lo=argc>4?atoll(argv[4]):0,hi=argc>5?atoll(argv[5]):1ll<<60;init();affine_init();hull_init();for(auto&r:BR){vector<pair<int,int>>z;for(int s:r)z.push_back({s,1});br.push_back(z);}
 long long mask=MASKS[rep];vector<int>mark;for(int j=0;j<60;j++)if(mask>>j&1)mark.push_back(TV[j]);assert(mark.size()==2);int a=mark[0],b=mark[1];vector<const array<int,100>*>stab;for(auto&g:ACT)if((g[a]==a&&g[b]==b)||(g[a]==b&&g[b]==a))stab.push_back(&g);
 Rows I=join(interiors(a),interiors(b)),E=join(endpoints(a),endpoints(b));long long raw=0,canon=0,forced=0,base=0,mod=0,survive=0,closed=0,unknown=0,win=0,done=0;auto begin=chrono::steady_clock::now();vector<int>W;vector<array<int,2>>edges;
 for(auto&i:I)for(auto&e:E){Fix f;assert(merge(i,e,f));for(int x=0;x<3;x++)for(int y=0;y<3;y++){if(f[a]>=0&&f[a]!=x)continue;if(f[b]>=0&&f[b]!=y)continue;Fix q=f;q[a]=x;q[b]=y;raw++;
  if(W.empty()){for(int v=0;v<100;v++)if(q[v]>=0)W.push_back(v);for(auto*g:stab)for(int v:W)assert(q[(*g)[v]]>=0);for(auto z:FF){bool ok=true;int s=z[0],t=z[1];for(int v:SS[s])if(pos[t][v]<0&&q[v]<0)ok=false;for(int v:SS[t])if(pos[s][v]<0&&q[v]<0)ok=false;if(ok)edges.push_back(z);}}
  vector<int>word;for(int v:W)word.push_back(q[v]);if(word!=normal(q,W))continue;bool good=true;for(auto*g:stab)if(normal(q,W,g)<word){good=false;break;}if(!good)continue;long long id=canon++;if(id<lo||id>=hi)continue;done++;
  bool collision=false;for(auto z:edges){int h[3]={};int s=z[0],t=z[1];for(int v:SS[s])if(pos[t][v]<0)h[q[v]]++;for(int v:SS[t])if(pos[s][v]<0)h[q[v]]--;if(!h[0]&&!h[1]&&!h[2]){collision=true;break;}}
  if(collision){forced++;continue;}if(level<0){survive++;continue;}State st=start(q);if(!propagate(st,level,false)){base++;continue;}if(!propagate(st,level,true)){mod++;cout<<"MODFAIL rep="<<rep<<" root="<<id<<" fixed=";for(int z:q)cout<<(z<0?'-':char('0'+z));cout<<"\n";continue;}survive++;
  if(cap){nodes=0;int r=dfs(st,level,mask);if(r==0)closed++;else if(r<0)unknown++;else win++;}
  if(done%100==0)cerr<<"rep="<<rep<<" done="<<done<<" forced="<<forced<<" base="<<base<<" mod="<<mod<<" survive="<<survive<<" closed="<<closed<<" unknown="<<unknown<<" wins="<<win<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }}
 cout<<"RESULT rep="<<rep<<" mask="<<mask<<" stab="<<stab.size()<<" I="<<I.size()<<" E="<<E.size()<<" views="<<W.size()<<" raw="<<raw<<" canonical="<<canon<<" range="<<lo<<":"<<hi<<" done="<<done<<" forced="<<forced<<" base="<<base<<" modular="<<mod<<" survivors="<<survive<<" closed="<<closed<<" unknown="<<unknown<<" wins="<<win<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";assert(done==forced+base+mod+survive);return 0;
}
