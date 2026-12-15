// Exact integral phase propagation for IRDCS #5461. No optimizer.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <random>
#include <tuple>
#include <vector>
using namespace std;
using I=__int128_t;
constexpr int N=2000, D=630, FIRST=201, MID=223, HIGH=501;
constexpr I INF=(I(1)<<100);
struct Row { int d,a,k; array<uint16_t,9> x{}; };
vector<Row> rows;
array<vector<int>,D> byD;
array<vector<int>,N+1> byP;
array<int,D> k0{},k1{};
struct Price {
  I P=0; vector<I> val;
  array<array<I,10>,D> V{};
  array<I,D>B{},delta{};
  vector<int> horder,lorder;
};
vector<Price> prices;
struct Masks { array<uint8_t,D> h{},l{}; }; // 0 forbidden, 1 optional, 2 forced
struct Cap { bool ok; I value; vector<int> take,leave; };
Cap cap(const array<I,D>& v,const vector<int>& order,const array<uint8_t,D>& a,int q){
  Cap c{true,0,{},{}};
  for(int d:order) if(a[d]==2){--q;c.value+=v[d];}
  if(q<0){c.ok=false;return c;}
  for(int d:order) if(a[d]==1){if(q>0){--q;c.take.push_back(d);c.value+=v[d];}else c.leave.push_back(d);}
  c.ok=q==0;return c;
}
void narrow(const array<I,D>& v,array<uint8_t,D>& a,const Cap& c,I gap){
  if(c.leave.empty()){for(int d:c.take)a[d]=2;return;}
  if(c.take.empty()){for(int d:c.leave)a[d]=0;return;}
  for(int d:c.take)if(v[d]-v[c.leave.front()]>gap)a[d]=2;
  for(int d:c.leave)if(v[c.take.back()]-v[d]>gap)a[d]=0;
}
struct Case {
  int H,m,T,t;
  array<int,4> low;
  vector<I> base,req;
  Masks init;
};
bool joint(const Case& z,Masks& s){
  for(;;){Masks old=s;
    for(size_t j=0;j<prices.size();++j){auto& p=prices[j];
      auto h=cap(p.B,p.horder,s.h,z.H), l=cap(p.delta,p.lorder,s.l,z.t);
      if(!h.ok||!l.ok)return false;
      I gap=h.value+l.value-z.req[j];if(gap<0)return false;
      narrow(p.B,s.h,h,gap);narrow(p.delta,s.l,l,gap);
    }
    if(old.h==s.h&&old.l==s.l)return true;
  }
}
struct State {
  vector<int> ids;
  vector<uint8_t> live;
  array<uint8_t,D> must{},h{};
  explicit State(const Case& z,const Masks& s,bool refl):live(rows.size(),0),h(s.h){
    for(int d:z.low)must[d]=1;
    for(int d=MID;d<HIGH;++d)if(d!=z.m)must[d]=1;
    for(int d=HIGH;d<D;++d)must[d]=(h[d]==2);
    for(int i=0;i<(int)rows.size();++i){auto&r=rows[i];int d=r.d;
      if(!must[d]&&!(d>=HIGH&&h[d]))continue;
      if(d>=MID&&d<HIGH&&k0[d]<k1[d]&&s.l[d]!=1 && r.k!=(s.l[d]==2?k1[d]:k0[d]))continue;
      if(refl&&d==z.low[0]&&2*r.a>N+1-(r.k-1)*d)continue;
      live[i]=1;ids.push_back(i);
    }
  }
  void compact(){ids.erase(remove_if(ids.begin(),ids.end(),[&](int i){return !live[i];}),ids.end());}
  void forceHigh(int d){assert(d>=HIGH&&h[d]);h[d]=2;must[d]=1;}
  void omitHigh(int d){assert(d>=HIGH&&h[d]!=2);h[d]=0;for(int i:byD[d])live[i]=0;}
};
bool conflict(int i,int j){auto&a=rows[i];auto&b=rows[j];int u=0,v=0;while(u<a.k&&v<b.k){if(a.x[u]==b.x[v])return true;if(a.x[u]<b.x[v])++u;else ++v;}return false;}
bool units(const Case& z,State& s){
  for(;;){s.compact();size_t old=s.ids.size();auto oh=s.h;
    array<int,D> cnt{},mn{},mx{},lastD{};mn.fill(10);
    array<int,N+1> deg{},lastP{};
    for(int i:s.ids){auto&r=rows[i];++cnt[r.d];lastD[r.d]=i;mn[r.d]=min(mn[r.d],r.k);mx[r.d]=max(mx[r.d],r.k);for(int j=0;j<r.k;++j){int x=r.x[j];++deg[x];lastP[x]=i;}}
    vector<int> forced;
    for(int x=1;x<=N;++x){if(!deg[x])return false;if(deg[x]==1)forced.push_back(lastP[x]);}
    for(int d=FIRST;d<D;++d)if(s.must[d]){if(!cnt[d])return false;if(cnt[d]==1)forced.push_back(lastD[d]);}
    for(int d=HIGH;d<D;++d)if(s.h[d]==1&&!cnt[d])s.omitHigh(d);
    int f=0,o=0;for(int d=HIGH;d<D;++d){f+=s.h[d]==2;o+=s.h[d]==1;}
    if(f>z.H||f+o<z.H)return false;
    for(int d=HIGH;d<D;++d)if(s.h[d]==1){if(f==z.H)s.omitHigh(d);else if(f+o==z.H)s.forceHigh(d);}
    int a=0,b=0;for(int d=MID;d<HIGH;++d)if(d!=z.m){a+=mn[d];b+=mx[d];}
    if(z.T<a||z.T>b)return false;
    if(z.T==a||z.T==b)for(int i:s.ids){auto&r=rows[i];if(r.d>=MID&&r.d<HIGH&&r.k!=(z.T==a?mn[r.d]:mx[r.d]))s.live[i]=0;}
    sort(forced.begin(),forced.end());forced.erase(unique(forced.begin(),forced.end()),forced.end());
    for(int i:forced){if(!s.live[i])return false;auto&r=rows[i];if(r.d>=HIGH)s.forceHigh(r.d);
      for(int j:byD[r.d])if(j!=i)s.live[j]=0;
      for(int k=0;k<r.k;++k)for(int j:byP[r.x[k]])if(j!=i)s.live[j]=0;
    }
    s.compact();if(old==s.ids.size()&&oh==s.h)return true;
  }
}
I cutoff(vector<I> a,int t){assert(0<=t&&t<=(int)a.size());if(a.empty())return 0;sort(a.begin(),a.end());return a[t==0?0:t-1];}
// Group normalization preserves the exact ledger equality.
bool groups(const Case& z,const State& s,vector<I>& c,array<I,D>& omit,I& R){
  array<array<I,10>,D> mn,off{};for(auto& a:mn)a.fill(INF);
  for(int i:s.ids)if(s.live[i]){auto&r=rows[i];mn[r.d][r.k]=min(mn[r.d][r.k],c[i]);}
  for(int d:z.low){if(mn[d][9]==INF)return false;off[d][9]=mn[d][9];R-=off[d][9];}
  array<int,D> lo{},hi{};vector<I> dif;int t=z.T;
  for(int d=MID;d<HIGH;++d)if(d!=z.m){for(int k=4;k<=8;++k)if(mn[d][k]!=INF){if(!lo[d])lo[d]=k;hi[d]=k;}
    if(!lo[d])return false;assert(hi[d]-lo[d]<=1);t-=lo[d];if(hi[d]>lo[d])dif.push_back(mn[d][hi[d]]-mn[d][lo[d]]);
  }
  if(t<0||t>(int)dif.size())return false;
  I lam=cutoff(dif,t);R-=lam*t;
  for(int d=MID;d<HIGH;++d)if(d!=z.m){I b=mn[d][lo[d]];if(hi[d]>lo[d])b=min(b,mn[d][hi[d]]-lam);off[d][lo[d]]=b;off[d][hi[d]]=b+lam*(hi[d]-lo[d]);R-=b;}
  dif.clear();t=z.H;
  for(int d=HIGH;d<D;++d){if(s.h[d]==2){if(mn[d][4]==INF)return false;--t;}else if(s.h[d]==1&&mn[d][4]!=INF)dif.push_back(mn[d][4]-omit[d]);}
  if(t<0||t>(int)dif.size())return false;
  lam=cutoff(dif,t);R-=lam*t;
  for(int d=HIGH;d<D;++d){if(s.h[d]==2){off[d][4]=mn[d][4];R-=off[d][4];}
    else if(s.h[d]==1&&mn[d][4]!=INF){I b=min(omit[d],mn[d][4]-lam);off[d][4]=b+lam;omit[d]-=b;R-=b;assert(omit[d]>=0);}
    else {R-=omit[d];omit[d]=0;}
  }
  for(int i:s.ids)if(s.live[i]){auto&r=rows[i];c[i]-=off[r.d][r.k];assert(c[i]>=0);}
  return R>=0;
}
bool prune(State& s,const vector<I>& c,const array<I,D>& omit,I R){
  if(R<0)return false;
  for(int i:s.ids)if(s.live[i]&&c[i]>R)s.live[i]=0;
  for(int d=HIGH;d<D;++d)if(s.h[d]==1&&omit[d]>R)s.forceHigh(d);
  return true;
}
bool share(State& s,vector<I>& c,I& R){
  array<I,N+1> m;m.fill(INF);
  for(int i:s.ids)if(s.live[i]){auto&r=rows[i];I a=c[i]/r.k;for(int j=0;j<r.k;++j)m[r.x[j]]=min(m[r.x[j]],a);}
  for(int x=1;x<=N;++x){if(m[x]==INF)return false;R-=m[x];}
  if(R<0)return false;
  for(int i:s.ids)if(s.live[i]){auto&r=rows[i];for(int j=0;j<r.k;++j)c[i]-=m[r.x[j]];assert(c[i]>=0);}
  return true;
}
bool pointpass(State& s,vector<I>& c,I& R,bool inward){
  for(int q=0;q<N;++q){int x=inward?(q%2?N-q/2:1+q/2):(q%2?N/2+1+q/2:N/2-q/2);
    I m=INF;for(int i:byP[x])if(s.live[i])m=min(m,c[i]);if(m==INF)return false;R-=m;if(R<0)return false;
    if(m)for(int i:byP[x])if(s.live[i]){c[i]-=m;assert(c[i]>=0);}
  }
  return true;
}
// A fixed literal row blocks at most nine phases of another modulus.
I compatible_min(int i,const vector<int>& v,const vector<I>& c){for(int j:v)if(!conflict(i,j))return c[j];return INF;}
I pair_min(const vector<int>& a,const vector<int>& b,const vector<I>& c){
  I best=INF;for(int i:a){if(c[i]+c[b.front()]>=best)break;I t=compatible_min(i,b,c);if(t!=INF)best=min(best,c[i]+t);}return best;
}
bool paircuts(State& s,const vector<I>& c,const array<I,D>& omit,I R){
  array<vector<int>,D> top;array<int,D> cnt{};
  for(int i:s.ids)if(s.live[i]&&s.must[rows[i].d]){int d=rows[i].d;++cnt[d];auto& v=top[d];auto it=lower_bound(v.begin(),v.end(),i,[&](int j,int k){return pair<I,int>{c[j],j}<pair<I,int>{c[k],k};});if(it!=v.end()||v.size()<10){v.insert(it,i);if(v.size()>10)v.pop_back();}}
  vector<int> ds;for(int d=FIRST;d<D;++d)if(s.must[d]){if(!cnt[d])return false;if(d<MID||cnt[d]<=12)ds.push_back(d);}
  vector<tuple<I,int,int>> e;
  for(size_t u=0;u<ds.size();++u)for(size_t v=u+1;v<ds.size();++v){int d=ds[u],f=ds[v];I m=pair_min(top[d],top[f],c);if(m==INF||m>R)return false;if(m>0)e.emplace_back(m,d,f);}
  sort(e.rbegin(),e.rend());array<int,D> partner{};array<I,D> edge{};I B=0;
  for(auto [m,d,f]:e)if(!partner[d]&&!partner[f]){partner[d]=f;partner[f]=d;edge[d]=edge[f]=m;B+=m;}
  if(B>R)return false;
  for(int i:s.ids)if(s.live[i]){int d=rows[i].d;if(!partner[d]){if(c[i]>R-B)s.live[i]=0;}else {I m=compatible_min(i,top[partner[d]],c);if(m==INF||c[i]+m>R-B+edge[d])s.live[i]=0;}}
  for(int d=HIGH;d<D;++d)if(s.h[d]==1&&omit[d]>R-B)s.forceHigh(d);
  return true;
}
using Tops=array<array<vector<int>,10>,D>;
I cheap(int fixed,int d,int k,const Tops& tops,const vector<I>& c){
  if(rows[fixed].d==d)return rows[fixed].k==k?c[fixed]:INF;
  return compatible_min(fixed,tops[d][k],c);
}
bool conditionalCuts(const Case& z,State& s,const vector<I>& c,const array<I,D>& omit,I R){
  Tops tops;array<int,D> cnt{};
  for(int i:s.ids)if(s.live[i]){auto&r=rows[i];++cnt[r.d];auto& v=tops[r.d][r.k];auto it=lower_bound(v.begin(),v.end(),i,[&](int j,int k){return pair<I,int>{c[j],j}<pair<I,int>{c[k],k};});if(it!=v.end()||v.size()<10){v.insert(it,i);if(v.size()>10)v.pop_back();}}
  for(int i:s.ids)if(s.live[i]&&(rows[i].d<MID||(s.must[rows[i].d]&&cnt[rows[i].d]<=12))){
    I bound=0;int t=z.T,h=z.H;vector<I> difM,difH;bool bad=false;
    for(int d:z.low){I a=cheap(i,d,9,tops,c);if(a==INF){bad=true;break;}bound+=a;}
    if(bad){s.live[i]=0;continue;}
    for(int d=MID;d<HIGH;++d)if(d!=z.m){int lo=0,hi=0;I a=INF,b=INF;
      for(int k=k0[d];k<=k1[d];++k){I v=cheap(i,d,k,tops,c);if(v!=INF){if(!lo){lo=k;a=v;}else{hi=k;b=v;}}}
      if(!lo){bad=true;break;}bound+=a;t-=lo;if(hi){assert(hi==lo+1);difM.push_back(b-a);}
    }
    if(bad||t<0||t>(int)difM.size()){s.live[i]=0;continue;}
    for(int d=HIGH;d<D;++d){I a=cheap(i,d,4,tops,c);if(s.h[d]==2||rows[i].d==d){if(a==INF){bad=true;break;}--h;bound+=a;}
      else {bound+=omit[d];if(s.h[d]==1&&a!=INF)difH.push_back(a-omit[d]);}
    }
    if(bad||h<0||h>(int)difH.size()){s.live[i]=0;continue;}
    sort(difM.begin(),difM.end());sort(difH.begin(),difH.end());
    for(int k=0;k<t;++k)bound+=difM[k];for(int k=0;k<h;++k)bound+=difH[k];
    if(bound>R)s.live[i]=0;
  }
  return true;
}
#include "four_nine_phase148_advanced.inc"
#include "four_nine_paired148.inc"
bool phase(const Case& z,State& s,int sweeps,int passes,bool pairs){
  if(!units(z,s))return false;
  vector<I> c(rows.size());
  for(int it=0;it<sweeps;++it){size_t old=s.ids.size();auto oh=s.h;
    for(auto& p:prices){array<I,D> omit{};I R=-2520*p.P;
      for(int i:s.ids)c[i]=-2520*p.val[i];
      if(!groups(z,s,c,omit,R)||!prune(s,c,omit,R))return false;
      for(int j=0;j<passes;++j){
        if(!share(s,c,R)||!pointpass(s,c,R,j%2==0)||!groups(z,s,c,omit,R)||!prune(s,c,omit,R))return false;
        if(pairs&&(!paircuts(s,c,omit,R)||!conditionalCuts(z,s,c,omit,R)))return false;
      }
      if(!units(z,s))return false;
    }
    if(pairs&&(!arcs(s)||!units(z,s)||!hall(z,s,false)||!units(z,s)||!hall(z,s,true)||!units(z,s)))return false;
    if(old==s.ids.size()&&oh==s.h)break;
  }
  if(pairs&&!paired148::run(z,s))return false;
  if(pairs&&recordQuads&&(!quadCuts(z,s,200000)||!units(z,s)))return false;
  return true;
}
void fixRow(State& s,int i){assert(s.live[i]);auto&r=rows[i];if(r.d>=HIGH)s.forceHigh(r.d);for(int j:byD[r.d])if(j!=i)s.live[j]=0;for(int k=0;k<r.k;++k)for(int j:byP[r.x[k]])if(j!=i)s.live[j]=0;s.compact();}
// A node limit or all four singleton lows without contradiction is UNKNOWN.
bool branchLow(const Case& z,const State& s,int& nodes,int capN,int sweeps,int passes,bool pairs){
  vector<int> choice;
  for(int d:z.low){vector<int> v;for(int i:byD[d])if(s.live[i])v.push_back(i);assert(!v.empty());if(v.size()>1&&(choice.empty()||v.size()<choice.size()))choice=move(v);}
  if(choice.empty())return true;
  for(int i:choice){if(nodes>=capN)return true;++nodes;State q=s;fixRow(q,i);if(phase(z,q,sweeps,passes,pairs)&&branchLow(z,q,nodes,capN,sweeps,passes,pairs))return true;}
  return false;
}
#include "four_nine_phase148_deep.inc"
void init(){
  for(int d=FIRST;d<D;++d)for(int a=1;a<=d;++a){int k=(N-a)/d+1;if(k<4||k>9||((d<MID)!=(k==9)))continue;
    Row r{d,a,k,{}};int i=rows.size();for(int j=0;j<k;++j){r.x[j]=a+j*d;byP[r.x[j]].push_back(i);}byD[d].push_back(i);rows.push_back(r);if(!k0[d])k0[d]=k1[d]=k;else{k0[d]=min(k0[d],k);k1[d]=max(k1[d],k);}}
  assert(rows.size()==139348);int W;cin>>W;assert(W>0&&W<=30);
  for(int j=0;j<W;++j){Price p;array<I,N+1>w{};for(int x=1;x<=N;++x){long long v;cin>>v;assert(cin&&abs(v)<300000000LL);w[x]=v;p.P+=w[x];}
    for(auto& a:p.V)a.fill(-INF);p.val.resize(rows.size());
    for(size_t i=0;i<rows.size();++i){auto&r=rows[i];for(int k=0;k<r.k;++k)p.val[i]+=w[r.x[k]];p.V[r.d][r.k]=max(p.V[r.d][r.k],p.val[i]);}
    for(int d=FIRST;d<D;++d){assert(k0[d]&&k1[d]-k0[d]<=1);p.B[d]=max(p.V[d][k0[d]],p.V[d][k1[d]]);if(d>=MID&&d<HIGH&&k0[d]!=k1[d]){p.delta[d]=p.V[d][k1[d]]-p.V[d][k0[d]];p.lorder.push_back(d);}if(d>=HIGH)p.horder.push_back(d);}
    auto sortby=[](vector<int>& o,const array<I,D>& a){sort(o.begin(),o.end(),[&](int d,int e){return make_pair(-a[d],d)<make_pair(-a[e],e);});};sortby(p.horder,p.B);sortby(p.lorder,p.delta);prices.push_back(move(p));
  }
}
int main(int argc,char**argv){
  assert(argc>=8&&argc<=10);int m=stoi(argv[1]),shard=stoi(argv[2]),nshard=stoi(argv[3]),sweeps=stoi(argv[4]),passes=stoi(argv[5]);bool pairs=stoi(argv[6]),refl=stoi(argv[7]);assert((m==0||(400<=m&&m<=500))&&0<=shard&&shard<nshard&&sweeps>=0&&passes>=1&&passes<=10);
  init();Case z{};z.m=m;z.H=m?94:93;z.T=N-36-4*z.H;z.t=z.T;
  for(int d=MID;d<HIGH;++d)if(d!=m){z.t-=k0[d];if(k0[d]!=k1[d])z.init.l[d]=1;}
  for(int d=HIGH;d<D;++d)z.init.h[d]=m?(d<=550?2:(d<=617?1:0)):1;
  vector<I> limit;for(auto& p:prices){I b=0;for(int d=MID;d<HIGH;++d)if(d!=m)b+=p.V[d][k0[d]];z.base.push_back(b);auto h=cap(p.B,p.horder,z.init.h,z.H),l=cap(p.delta,p.lorder,z.init.l,z.t);assert(h.ok&&l.ok);limit.push_back(h.value+l.value);}
  int ix=0,st=0,dead=0,live=0;size_t smallest=rows.size(),largest=0;
  for(int a=FIRST;a<MID;++a)for(int b=a+1;b<MID;++b)for(int c=b+1;c<MID;++c)for(int d=c+1;d<MID;++d){if(ix++%nshard!=shard)continue;z.low={a,b,c,d};z.req.clear();bool ok=true;
    for(size_t j=0;j<prices.size();++j){auto&p=prices[j];I r=p.P-z.base[j]-p.B[a]-p.B[b]-p.B[c]-p.B[d];z.req.push_back(r);if(r>limit[j]){ok=false;break;}}
    if(!ok)continue;Masks s=z.init;if(!joint(z,s))continue;++st;if(!sweeps)continue;
    State q(z,s,refl);lastQuads.clear();recordQuads=true;bool ans=phase(z,q,sweeps,passes,pairs);recordQuads=false;int nodes=0;
    if(ans&&argc>=9&&string(argv[8])=="deep"){deepNodes=0;deepLimit=argc==10?stoll(argv[9]):10000;deepMaxDepth=0;auto res=searchAny(z,q,0);cout<<"ROOTDEEP "<<m<<" "<<(res==Outcome::Dead?"DEAD":res==Outcome::Found?"FOUND":"UNKNOWN")<<" "<<deepNodes<<" "<<deepMaxDepth<<"\n"<<flush;ans=res!=Outcome::Dead;if(res==Outcome::Found){for(int i:witness)cout<<"WITNESS "<<rows[i].d<<" "<<rows[i].a<<"\n";}}
    if(ans&&argc>=9&&(string(argv[8])=="enum"||string(argv[8])=="enumdeep")){bool deep=string(argv[8])=="enumdeep";int deadq=0,liveq=0,imax=!deep&&argc==10?stoi(argv[9]):int(lastQuads.size());for(int j=0;j<(int)lastQuads.size()&&j<imax;++j){State u=q;bool valid=true;for(int i:lastQuads[j].v){if(!u.live[i]){valid=false;break;}fixRow(u,i);}bool ok=valid&&phase(z,u,2,2,false)&&phase(z,u,3,2,true);if(ok&&deep){deepNodes=0;deepLimit=argc==10?stoll(argv[9]):500;deepMaxDepth=0;auto res=searchAny(z,u,0);cout<<"FIXEDDEEP "<<m<<" "<<j<<" "<<(res==Outcome::Dead?"DEAD":res==Outcome::Found?"FOUND":"UNKNOWN")<<" "<<deepNodes<<" "<<deepMaxDepth<<"\n"<<flush;ok=res!=Outcome::Dead;if(res==Outcome::Found){for(int i:witness)cout<<"WITNESS "<<rows[i].d<<" "<<rows[i].a<<"\n";}}cout<<"FIXED "<<m<<" "<<j<<" "<<(ok?"LIVE":"DEAD")<<" "<<u.ids.size();for(int i:lastQuads[j].v)cout<<" "<<rows[i].a;cout<<"\n"<<flush;if(ok)++liveq;else ++deadq;}cout<<"FIXEDSUMMARY "<<m<<" "<<lastQuads.size()<<" "<<deadq<<" "<<liveq<<"\n";if(!lastQuads.empty()&&deadq==int(lastQuads.size()))ans=false;}if(ans&&argc==10&&string(argv[8])!="enum"&&string(argv[8])!="enumdeep"&&string(argv[8])!="deep")ans=branchLow(z,q,nodes,stoi(argv[9]),sweeps,passes,pairs);if(!ans)++dead;else{++live;smallest=min(smallest,q.ids.size());largest=max(largest,q.ids.size());}
    if(ans&&argc>=9){
      cerr<<"DOMAIN "<<m<<" "<<a<<" "<<b<<" "<<c<<" "<<d<<" "<<q.ids.size()<<" lowcounts";
      for(int e:z.low){int n=0;for(int i:byD[e])n+=q.live[i];cerr<<" "<<n;}cerr<<'\n';
      if(string(argv[8])=="dump"){cout<<"BEGIN "<<m<<" "<<a<<" "<<b<<" "<<c<<" "<<d<<"\n";for(int e=HIGH;e<D;++e)cout<<int(q.h[e])<<" ";cout<<"\n";for(int i:q.ids)cout<<i<<" ";cout<<"\nEND\n";}
    }
    cout<<(ans?"LIVE":"DEAD")<<' '<<m<<' '<<a<<' '<<b<<' '<<c<<' '<<d<<' '<<q.ids.size()<<' '<<nodes<<'\n'<<flush;
  }
  cerr<<"PAIRED_STATS "<<paired148::calls<<" "<<paired148::rejects<<"\n";
  assert(ix==7315);cout<<"SUMMARY "<<m<<' '<<shard<<' '<<nshard<<' '<<st<<' '<<dead<<' '<<live<<' '<<(live?smallest:0)<<' '<<largest<<'\n';
}
