// Exact finite overapproximation for smooth minimum fans, accelerated mask tests.
// This is an independent implementation of A60's bounded_fan60.py model.
// Acceptance uses only exact balanced-star and constant-line jet witnesses.
// All remaining masks are emitted for independent further certificates.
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
#include <utility>
#include <vector>
using namespace std;
using Mask=uint32_t;
using V=vector<int>;
using P=pair<int,int>;
constexpr int PRIME=1000000007;
P plusp(P a,P b){return {a.first+b.first,a.second+b.second};}
P minusp(P a,P b){return {a.first-b.first,a.second-b.second};}
P neg(P a){return {-a.first,-a.second};}
int dot(P a,P b){return a.first*b.first+a.second*b.second;}
int det(P a,P b){return a.first*b.second-a.second*b.first;}
V plusv(const V&a,const V&b){V c=a;for(size_t i=0;i<c.size();++i)c[i]+=b[i];return c;}
vector<vector<P>> fans(int m){
 set<vector<P>> F={{{1,0},{0,1}}};
 for(int j=2;j<m;++j){set<vector<P>>G;for(auto f:F)for(int i=0;i<j-1;++i){auto g=f;g.insert(g.begin()+i+1,plusp(f[i],f[i+1]));G.insert(g);}F=move(G);}
 vector<vector<P>> out;for(auto f:F){auto g=f;reverse(g.begin(),g.end());for(auto &p:g)swap(p.first,p.second);if(f<=g)out.push_back(f);}return out;
}
struct Geo{
 int M;vector<P> P0,Z,SP;vector<array<P,2>>B;vector<array<int,3>>T;vector<Mask> req;
 Geo(vector<P> p):M(p.size()),P0(p){
 Z.push_back({1,1});B.push_back({P{1,0},P{0,1}});
 for(int i=0;i<M-1;i++){P a=p[i],b=p[i+1];Z.push_back({-a.second-b.second,a.first+b.first});B.push_back({P{-a.second,a.first},P{-b.second,b.first}});}
 for(int i=0;i<M;i++){Z.push_back(neg(Z[i]));B.push_back({neg(B[i][0]),neg(B[i][1])});}
 SP=p;for(P a:p)SP.push_back(neg(a));
 for(int i=0;i<M;i++)for(int j=i+1;j<M;j++)if(det(p[i],p[j])==1){P q=plusp(p[i],p[j]);auto it=find(p.begin(),p.end(),q);if(it!=p.end())T.push_back({i,j,int(it-p.begin())});}
 assert((int)T.size()==M-2);
 for(P a:SP)for(P b:SP)if(a!=b){Mask r=0;for(int i=0;i<2*M;i++)if(dot(a,Z[i])>0&&(dot(b,Z[i])<0||dot(minusp(a,b),B[i][0])>0||dot(minusp(a,b),B[i][1])>0))r|=Mask(1)<<i;req.push_back(r);}
 }
 bool branches()const{for(auto t:T){int d=0;for(auto u:T)if(t!=u){int c=0;for(int a:t)for(int b:u)c+=a==b;d+=c==2;}if(d>=3)return true;}return false;}
};
struct Term{int b,delta;V v;};
struct Group{int base=0;vector<pair<Mask,Mask>> levels;bool satisfied(Mask mask)const{int s=base;for(auto [a,b]:levels)s+=__builtin_popcount(mask&a)-__builtin_popcount(mask&b);return s==0;}};
struct Direction{vector<Group> groups;vector<int> t;};
struct Stats{long long supports=0,masks=0,star=0,first=0,second=0,residual=0;Stats&operator+=(const Stats&s){supports+=s.supports;masks+=s.masks;star+=s.star;first+=s.first;second+=s.second;residual+=s.residual;return *this;}};
int mod(long long x){x%=PRIME;return x<0?x+PRIME:x;}
int powmod(int x,int n){long long r=1,a=mod(x);for(;n;n>>=1,a=a*a%PRIME)if(n&1)r=r*a%PRIME;return r;}
int rankmod(vector<V> a){if(a.empty())return 0;int m=a.size(),n=a[0].size(),r=0;for(int j=0;j<n&&r<m;j++){int k=r;while(k<m&&!a[k][j])k++;if(k==m)continue;swap(a[r],a[k]);int inv=powmod(a[r][j],PRIME-2);for(int l=j;l<n;l++)a[r][l]=mod(1LL*a[r][l]*inv);for(k=r+1;k<m;k++)if(a[k][j]){int t=a[k][j];for(int l=j;l<n;l++)a[k][l]=mod(a[k][l]-1LL*t*a[r][l]);}r++;if(r>=3)return r;}return r;}
struct Model{
 const Geo&g;vector<int> ss,idx;vector<V> all;vector<int>wf,pf,tf;vector<Term> terms;
 vector<Mask> implication,reverseimp;Mask on0=0,off0=0,full=0;vector<Group>stars;vector<Direction>dirs;
 bool valid=false;
 Model(const Geo&geo,vector<int> support):g(geo),ss(support){
  int M=g.M;Mask sm=0;for(int j:ss){sm|=Mask(1)<<j;if(j!=M)idx.push_back(j);}
  for(Mask r:g.req)if(!(sm&r))return;
  for(int a=0;a<2*M;a++){Mask h=0;for(int j=0;j<M;j++)h|=Mask(1)<<((a+j)%(2*M));if(!(sm&~h))return;}
  auto form=[&](vector<P> p){V v;for(int j:idx){P q={0,0};for(P a:p)if(dot(a,g.Z[j])>dot(q,g.Z[j]))q=a;v.push_back(q.first);v.push_back(q.second);}return v;};
  vector<V> W,Jo,Di;vector<int> diT;for(P p:g.P0)W.push_back(form({p}));
  for(int t=0;t<(int)g.T.size();t++){auto[a,b,r]=g.T[t];Jo.push_back(form({g.P0[a],g.P0[r]}));Jo.push_back(form({g.P0[b],g.P0[r]}));if(a!=0||b!=M-1){Di.push_back(plusv(W[a],W[b]));diT.push_back(t);}}
  set<V> uniq(W.begin(),W.end());uniq.insert(Jo.begin(),Jo.end());uniq.insert(Di.begin(),Di.end());all.assign(uniq.begin(),uniq.end());assert(all.size()<32);
  int N=all.size();full=(Mask(1)<<N)-1;terms.resize(N);for(int i=0;i<N;i++)terms[i]={0,0,all[i]};
  auto id=[&](const V&v){int j=lower_bound(all.begin(),all.end(),v)-all.begin();assert(j<N&&all[j]==v);return j;};
  for(auto v:W){int i=id(v);wf.push_back(i);terms[i].b++;on0|=Mask(1)<<i;}
  for(auto v:Jo){int i=id(v);pf.push_back(i);terms[i].delta--;}
  for(auto v:Di){int i=id(v);tf.push_back(i);terms[i].delta++;}
  auto dominates=[&](const V&v,const V&w){for(int l=0;l<(int)idx.size();l++){P a={v[2*l]-w[2*l],v[2*l+1]-w[2*l+1]};if(dot(a,g.B[idx[l]][0])<0||dot(a,g.B[idx[l]][1])<0)return false;}return true;};
  vector<V>forbidden;for(int i=0;i<2*M;i++){P a=g.SP[i],b=g.SP[(i+1)%(2*M)];bool x=0,y=0;for(int j:ss){int s=dot(a,g.Z[j]),t=dot(b,g.Z[j]);x|=s>0&&t<0;y|=s<0&&t>0;}if(x&&y)forbidden.push_back(plusv(W[i%M],W[(i+1)%M]));}
  for(int j:ss)if(dot(g.P0.front(),g.Z[j])>0&&dot(g.P0.back(),g.Z[j])>0){forbidden.push_back(plusv(W.front(),W.back()));break;}
  for(int i=0;i<N;i++)for(auto&f:forbidden)if(dominates(all[i],f)){off0|=Mask(1)<<i;break;}
  if(on0&off0)return;
  implication.resize(N);for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(dominates(all[i],all[j]))implication[i]|=Mask(1)<<j;
  for(int i=0;i<(int)diT.size();i++){auto[a,b,r]=g.T[diT[i]];int cnt=0;for(int t=0;t<(int)g.T.size();t++){auto u=g.T[t];if(find(u.begin(),u.end(),a)!=u.end()&&find(u.begin(),u.end(),b)!=u.end()){cnt++;implication[tf[i]]|=(Mask(1)<<pf[2*t])|(Mask(1)<<pf[2*t+1]);}}assert(cnt==2);}
  for(int k=0;k<N;k++)for(int i=0;i<N;i++)if(implication[i]&(Mask(1)<<k))implication[i]|=implication[k];
  Mask before=on0;for(int i=0;i<N;i++)if(before&(Mask(1)<<i))on0|=implication[i];
  if(on0&off0)return;
  reverseimp.assign(N,0);for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(implication[i]&(Mask(1)<<j))reverseimp[j]|=Mask(1)<<i;
  before=off0;for(int i=0;i<N;i++)if(before&(Mask(1)<<i))off0|=reverseimp[i];
  if(on0&off0)return;
  valid=true;prepare();
 }
 P project(const V&f,int i,int j)const{int D=idx.size();P a=i<D?P{f[2*i],f[2*i+1]}:P{0,0},b=j<D?P{f[2*j],f[2*j+1]}:P{0,0};return minusp(a,b);}
 Group group(const vector<int>& ids)const{
   Group x;vector<int> c(all.size());for(int i:ids){x.base+=terms[i].b;c[i]+=terms[i].delta;}
   for(int i=0;i<(int)c.size();i++){if(on0&(Mask(1)<<i)){x.base+=c[i];continue;}if(off0&(Mask(1)<<i))continue;for(int j=0;j<abs(c[i]);j++){if(j==(int)x.levels.size())x.levels.push_back({0,0});if(c[i]>0)x.levels[j].first|=Mask(1)<<i;else x.levels[j].second|=Mask(1)<<i;}}
   return x;
 }
 bool feasible(const Group&x)const{int lo=x.base,hi=x.base;for(auto[a,b]:x.levels){lo-=__builtin_popcount(b);hi+=__builtin_popcount(a);}return lo<=0&&hi>=0;}
 void prepare(){
   int D=idx.size(),N=all.size();vector<int> ix=idx;ix.push_back(g.M);
   set<vector<int>> seen;
   for(int i=0;i<=D;i++)for(int j=i+1;j<=D;j++){
     vector<P> pr;for(auto&f:all)pr.push_back(project(f,i,j));
     int crossings=0;for(P r:g.P0)crossings+=dot(r,g.Z[ix[i]])*dot(r,g.Z[ix[j]])<0;
     if(crossings==1){vector<int> ids;for(int a=0;a<N;a++)if(pr[a]!=P{0,0})ids.push_back(a);auto x=group(ids);if(feasible(x))stars.push_back(move(x));}
     set<P> cand={{1,0},{0,1},{1,1},{1,-1}};
     auto put=[&](P x){if(x==P{0,0})return;P w={x.second,-x.first};int d=gcd(abs(w.first),abs(w.second));w.first/=d;w.second/=d;if(w.first<0||(w.first==0&&w.second<0))w=neg(w);cand.insert(w);};
     for(P p:pr)put(p);for(P a:pr)for(P b:pr)put(minusp(a,b));
     for(P w:cand){map<int,vector<int>> groups;vector<int> t;for(int a=0;a<N;a++){int z=dot(pr[a],w);t.push_back(z);if(z)groups[z].push_back(a);}if(groups.empty()||!seen.insert(t).second)continue;
       Direction d;d.t=t;bool ok=true;for(auto&[z,ids]:groups){auto x=group(ids);if(!feasible(x)){ok=false;break;}if(!x.levels.empty()||x.base)d.groups.push_back(move(x));}
       if(ok){sort(d.groups.begin(),d.groups.end(),[](auto&a,auto&b){return a.levels.size()<b.levels.size();});dirs.push_back(move(d));}
     }
   }
 }
 int coefficient(int i,Mask mask)const{return terms[i].b+((mask&(Mask(1)<<i))?terms[i].delta:0);}
 int classify(Mask mask,int n)const{
  for(const Group&x:stars)if(x.satisfied(mask))return 1;
  int d=all[0].size(),N=all.size();
  for(auto&w:dirs){bool ok=true;for(auto&x:w.groups)if(!x.satisfied(mask)){ok=false;break;}if(!ok)continue;
    vector<__int128> j1(d);vector<__int128> q(N);for(int i=0;i<N;i++)if(w.t[i]&&coefficient(i,mask)){
      __int128 z=1;for(int j=0;j<n-2;j++)z*=w.t[i];q[i]=z*coefficient(i,mask);for(int j=0;j<d;j++)j1[j]+=q[i]*w.t[i]*all[i][j];}
    if(any_of(j1.begin(),j1.end(),[](__int128 x){return x!=0;}))return 2;
    vector<V> a(d,V(d));for(int i=0;i<N;i++)if(q[i]){int z=int(q[i]%PRIME);for(int j=0;j<d;j++)for(int k=0;k<d;k++)a[j][k]=mod(a[j][k]+1LL*z*all[i][j]*all[i][k]);}
    if(rankmod(move(a))>=3)return 3;
  }
  return 0;
 }
 void output(ostream&out,int fi,int n,Mask mask)const{
   out<<fi<<' '<<n<<' '<<ss.size();for(int i:ss)out<<' '<<i;out<<' '<<mask<<' ';
   int cnt=0;for(int i=0;i<(int)all.size();i++)cnt+=coefficient(i,mask)!=0;out<<cnt<<' '<<all[0].size();
   for(int i=0;i<(int)all.size();i++)if(int c=coefficient(i,mask)){out<<' '<<c;for(int v:all[i])out<<' '<<v;}out<<'\n';
 }
 void rec(Mask on,Mask off,int fi,int n,Stats&st,ostream&out)const{
   Mask unk=full&~(on|off);if(!unk){bool nonzero=false;for(int i=0;i<(int)all.size();i++)if(coefficient(i,on)){nonzero=true;break;}if(!nonzero)return;
    st.masks++;int c=classify(on,n);if(c==1)st.star++;else if(c==2)st.first++;else if(c==3)st.second++;else{st.residual++;output(out,fi,n,on);}return;}
   int best=-1,sz=-1;for(Mask m=unk;m;m&=m-1){int i=__builtin_ctz(m),z=__builtin_popcount(implication[i]);if(z>sz){sz=z;best=i;}}
   Mask a=on|implication[best];if(!(a&off))rec(a,off,fi,n,st,out);Mask b=off|reverseimp[best];if(!(b&on))rec(on,b,fi,n,st,out);
 }
};
int main(int argc,char**argv){
 if(argc<7){cerr<<"usage: fan_fast66 M n first_fan last_fan max_support residual_file [min_support]\n";return 2;}
 int M=stoi(argv[1]),n=stoi(argv[2]),lo=stoi(argv[3]),hi=stoi(argv[4]),maxs=stoi(argv[5]),mins=argc>7?stoi(argv[7]):3;
 // Bounds make every exact __int128 jet safe: at M<=8 all ray coordinates
 // <=21, hence projection coordinates <=21, candidates <=42 and |t|<=1764.
 // n<=6 => |jet| < 25*25*1764^5*21 < 2^80.
 assert(M>=3&&M<=8&&n>=5&&n<=6&&maxs<=n+1&&mins>=3);
 auto F=fans(M);assert(lo>=0&&hi<(int)F.size()&&lo<=hi);ofstream out(argv[6]);assert(out);
 Stats total;
 for(int fi=lo;fi<=hi;fi++){
   Geo g(F[fi]);Stats st;for(Mask s=0;s<(Mask(1)<<(2*M));s++){
     if(!(s&(Mask(1)<<M)))continue;int m=__builtin_popcount(s);if(m<mins||m>maxs)continue;
     vector<int>ss;for(int i=0;i<2*M;i++)if(s&(Mask(1)<<i))ss.push_back(i);
     Model x(g,ss);if(!x.valid)continue;long long a=st.masks;x.rec(x.on0,x.off0,fi,n,st,out);if(st.masks>a)st.supports++;
   }
   out.flush();total+=st;cout<<"FAN "<<fi<<" branch="<<g.branches()<<" supports="<<st.supports<<" masks="<<st.masks<<" star="<<st.star<<" first="<<st.first<<" second="<<st.second<<" residual="<<st.residual<<endl;
 }
 cout<<"TOTAL supports="<<total.supports<<" masks="<<total.masks<<" star="<<total.star<<" first="<<total.first<<" second="<<total.second<<" residual="<<total.residual<<endl;
}
