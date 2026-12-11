#include <libqhullcpp/Qhull.h>
#include <libqhullcpp/QhullFacetList.h>
#include <libqhullcpp/QhullHyperplane.h>
#include <libqhullcpp/QhullError.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
#include <chrono>
#include <numeric>
#include <cmath>
using namespace std;
using R=array<int32_t,4>;
R operator+(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R operator-(R a,R b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
R X(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
R Xi(R a){return {a[1],a[2]-3*a[0],a[3],-a[0]};}
using V=array<int32_t,8>;
V dirs(R a){return {8*a[0]-21*a[2],8*a[1]-21*a[3],21*a[0]-8*a[2],21*a[1]-8*a[3],-21*a[1]+55*a[3],-8*a[1]+3*a[3],-21*a[0]+55*a[2],-8*a[0]+3*a[2]};}
constexpr int xd[]={4,0,5,2}, x2d[]={6,4,7,5};
struct Bound {V lo,hi;};
Bound singleton(R a){V v=dirs(a);return {v,v};}
void merge(Bound &a,Bound const&b){for(int k=0;k<8;k++){a.lo[k]=min(a.lo[k],b.lo[k]);a.hi[k]=max(a.hi[k],b.hi[k]);}}
constexpr int rows[]={730,3698,1618,1618,1762,141,2085,1650,1404,1643,1651,3862,132,1618,2552};
constexpr int ext[]={3564,3580,2747,3895,1742,911,3859,3895,3819,3580,987,975};
struct Base {array<int,4> del;int E;vector<int> row;};
int compress(int m,int E){int o=0,j=0;for(int k=0;k<12;k++)if((E>>k)&1){o|=((m>>k)&1)<<j;j++;}return o;}
vector<Base> makebases(){vector<Base> bases;set<pair<int,vector<int>>> seen;for(int a=0;a<27;a++)for(int b=a+1;b<27;b++)for(int c=b+1;c<27;c++)for(int d=c+1;d<27;d++){int D=(1<<a)|(1<<b)|(1<<c)|(1<<d),E=4095&~(D>>15);vector<int> row;for(int j=0;j<15;j++)if(!(D>>j&1))row.push_back(compress(rows[j],E));sort(row.begin(),row.end());if(seen.emplace(E,row).second)bases.push_back({{a,b,c,d},E,row});}return bases;}
struct Group{uint32_t m;int w,deg;bool clique;};
struct Search{
 vector<Group> gr;vector<int> rad,stride,prefix;vector<uint32_t> Q;vector<R> p;vector<vector<Bound>> bounds;
 int g,N,id,cut;R target;V tv;
 Search(Base const&b,int id_):id(id_){
  int r=b.row.size(),q=__builtin_popcount((unsigned)b.E),n=r+q;assert(n==23);vector<uint32_t>a(n);for(int i=0;i<r;i++){a[i]=((1U<<r)-1)^(1U<<i);a[i]|=uint32_t(b.row[i])<<r;}int j=0;for(int u=0;u<12;u++)if((b.E>>u)&1){a[r+j]=uint32_t(compress(ext[u],b.E))<<r;for(int i=0;i<r;i++)if((b.row[i]>>j)&1)a[r+j]|=1U<<i;j++;}
  for(int i=0;i<n;i++)for(int j=0;j<n;j++)assert(((a[i]>>j)&1)==((a[j]>>i)&1));
  uint32_t unused=(1U<<n)-1;while(unused){int v=__builtin_ctz(unused);uint32_t m=1U<<v;for(int u=v+1;u<n;u++)if((unused>>u&1)&&((a[u]^a[v])&~((1U<<u)|(1U<<v)))==0)m|=1U<<u;int w=__builtin_popcount(m);bool cl=w>1&&((a[v]&m)==(m^(1U<<v)));gr.push_back({m,w,__builtin_popcount(a[v]),cl});unused&=~m;}
  stable_sort(gr.begin(),gr.end(),[](Group a,Group b){return a.deg>b.deg||(a.deg==b.deg&&a.w>b.w);});
  g=gr.size();Q.assign(g,0);rad.resize(g);stride.resize(g);prefix.resize(g+1);prefix[0]=1;for(int i=0;i<g;i++){rad[i]=gr[i].w+1;prefix[i+1]=prefix[i]*rad[i];int v=__builtin_ctz(gr[i].m);for(int j=0;j<g;j++)if(i!=j){uint32_t x=a[v]&gr[j].m;assert(x==0||x==gr[j].m);if(x)Q[i]|=1U<<j;}}N=prefix[g];for(int i=0;i<g;i++)stride[i]=N/prefix[i+1];
  p.resize(N);p[0]={1,0,0,0};
  for(int i=g-1;i>=0;i--){int M=stride[i],proj=0;vector<int> digits(g);for(int j=0;j<M;j++){
   R base=p[j],link=p[proj],val=link,inc=X(link);for(int d=1;d<rad[i];d++){val=gr[i].clique?val+X(val):val+inc;p[d*M+j]=base+val-link;}
   for(int h=g-1;h>i;h--){digits[h]++;if(digits[h]<rad[h]){if(Q[i]>>h&1)proj+=stride[h];break;}digits[h]=0;if(Q[i]>>h&1)proj-=(rad[h]-1)*stride[h];}
  }}
  target=R{}-Xi(p.back());tv=dirs(target);cut=g-1;while(cut>0 && N/prefix[cut-1]<=64)cut--;bounds.resize(cut+1);
  for(int i=cut;i>=0;i--){int cnt=prefix[i];bounds[i].resize(cnt);for(int j=0;j<cnt;j++){if(i==cut){int len=N/cnt,b=j*len;Bound u=singleton(p[b]);for(int k=1;k<len;k++)merge(u,singleton(p[b+k]));bounds[i][j]=u;}else{int b=j*rad[i];Bound u=bounds[i+1][b];for(int d=1;d<rad[i];d++)merge(u,bounds[i+1][b+d]);bounds[i][j]=u;}}}
 }
 using W=array<int64_t,4>;
 using D=array<long double,4>;
 int64_t score(R const&a,W const&w,int k)const{V v=dirs(a);int64_t z=0;for(int i=0;i<4;i++){int j=k==0?i:k==1?xd[i]:x2d[i];z+=w[i]*v[j];}return z;}
 int64_t upper(Bound const&a,W const&w,int k)const{int64_t z=0;for(int i=0;i<4;i++){int j=k==0?i:k==1?xd[i]:x2d[i];z+=w[i]*(w[i]>=0?a.hi[j]:a.lo[j]);}return z;}
 void supportRec(int d,int j,W const&w,int k,int& bi,int64_t& best)const{
  if(d==cut){int len=N/prefix[d],b=j*len;for(int t=b;t<b+len;t++){auto z=score(p[t],w,k);if(z>best){best=z;bi=t;}}return;}
  vector<pair<int64_t,int>> cand;int start=j*rad[d];for(int c=0;c<rad[d];c++){int h=start+c;auto z=upper(bounds[d+1][h],w,k);if(z>best)cand.emplace_back(z,h);}sort(cand.rbegin(),cand.rend());for(auto [z,h]:cand)if(z>best)supportRec(d+1,h,w,k,bi,best);
 }
 pair<int64_t,int> support(W const&w,int k,int start=0)const{int bi=start;auto best=score(p[bi],w,k);if(upper(bounds[0][0],w,k)>best)supportRec(0,0,w,k,bi,best);return {best,bi};}
 D scaled(R const&a,D const&sc)const{auto v=dirs(a);D z{};for(int i=0;i<4;i++)z[i]=v[i]/sc[i];return z;}
 long double dot(D a,D b)const{long double z=0;for(int i=0;i<4;i++)z+=a[i]*b[i];return z;}
 // Closest point in a small simplex, numerical only. Enumerating its faces avoids degeneracy ambiguity.
 D closest(vector<D>&v)const{int n=v.size();long double best=1e100L;D bp{};vector<D> keep;for(int mask=1;mask<(1<<n);mask++){
   vector<int> ix;for(int i=0;i<n;i++)if(mask>>i&1)ix.push_back(i);int m=ix.size()-1;if(m>4)continue;long double A[4][5]{};D a=v[ix[0]],dif[4];for(int i=0;i<m;i++)for(int j=0;j<4;j++)dif[i][j]=v[ix[i+1]][j]-a[j];for(int i=0;i<m;i++){for(int j=0;j<m;j++)A[i][j]=dot(dif[i],dif[j]);A[i][m]=-dot(dif[i],a);}bool ok=true;for(int c=0;c<m;c++){int piv=c;for(int i=c+1;i<m;i++)if(abs(A[i][c])>abs(A[piv][c]))piv=i;if(abs(A[piv][c])<1e-20L){ok=false;break;}for(int j=c;j<=m;j++)swap(A[c][j],A[piv][j]);long double q=A[c][c];for(int j=c;j<=m;j++)A[c][j]/=q;for(int i=0;i<m;i++)if(i!=c){q=A[i][c];for(int j=c;j<=m;j++)A[i][j]-=q*A[c][j];}}if(!ok)continue;long double lam[5]={1,0,0,0,0};for(int i=0;i<m;i++){lam[i+1]=A[i][m];lam[0]-=lam[i+1];}for(int i=0;i<=m;i++)if(lam[i]<-1e-12L)ok=false;if(!ok)continue;D z{};for(int i=0;i<=m;i++)for(int j=0;j<4;j++)z[j]+=max(0.L,lam[i])*v[ix[i]][j];long double d=dot(z,z);if(d<best){best=d;bp=z;keep.clear();for(int i=0;i<=m;i++)if(lam[i]>1e-12L)keep.push_back(v[ix[i]]);}}
  assert(!keep.empty());v=keep;return bp;
 }
 bool gjk(int knd,W& cert,int64_t& gap,int& iters)const{
  int mult[3]={3,knd, knd==3?1:0}; // kind equals edge count
  D sc{};for(int i=0;i<4;i++)sc[i]=max({1,abs(bounds[0][0].lo[i]),abs(bounds[0][0].hi[i]),abs(tv[i])});
  D w=scaled(target,sc);vector<D> verts;int bi[3]{};long double prev=1e100L;
  for(int it=0;it<50;it++){
   iters=it+1;long double mx=0;for(auto v:w)mx=max(mx,abs(v));if(mx<1e-14L)return false;
   W dir{};for(int i=0;i<4;i++)dir[i]=llround(1e9L*(w[i]/mx)/sc[i]);
   int64_t lhs=0;for(int i=0;i<4;i++)lhs-=dir[i]*tv[i];R r=R{}-target;
   for(int k=0;k<3;k++)if(mult[k]){auto [z,j]=support(dir,k,bi[k]);bi[k]=j;lhs+=mult[k]*z;R a=p[j];for(int i=0;i<k;i++)a=X(a);for(int m=0;m<mult[k];m++)r=r+a;}
   if(lhs<0){cert=dir;gap=-lhs;return true;}
   D s=scaled(r,sc);bool repeat=false;for(auto a:verts){D z{};for(int i=0;i<4;i++)z[i]=s[i]-a[i];if(dot(z,z)<1e-22L)repeat=true;}if(repeat)return false;
   verts.push_back(s);D c=closest(verts);long double d=dot(c,c);if(d<1e-22L||d>=prev*(1-1e-13L))return false;prev=d;for(int i=0;i<4;i++)w[i]=-c[i];
  }return false;
 }
 using I=__int128_t;
 I exactdot(R const&a,W const&w)const{auto v=dirs(a);I z=0;for(int j=0;j<4;j++)z+=I(w[j])*v[j];return z;}
 vector<W> hullDirs(vector<R> const&a)const{
  vector<W> out;array<double,4>sc{1,1,1,1};for(auto r:a){auto v=dirs(r);for(int j=0;j<4;j++)sc[j]=max(sc[j],double(abs(v[j])));}
  vector<double> pts;pts.reserve(4*a.size());for(auto r:a){auto v=dirs(r);for(int j=0;j<4;j++)pts.push_back(v[j]/sc[j]);}
  vector<pair<double,W>> cand;
  try {orgQhull::Qhull q;q.runQhull("",4,a.size(),pts.data(),"Qt Qx");auto u=dirs(target);for(auto f:q.facetList()){auto hp=f.hyperplane();W w{};double z=hp.offset();for(int j=0;j<4;j++){w[j]=llround(1e9*hp[j]/sc[j]);z+=hp[j]*u[j]/(3*sc[j]);}if(w!=W{})cand.emplace_back(-z,w);}}
  catch(orgQhull::QhullError const&e){cerr<<"qhull-fail "<<id<<" "<<a.size()<<endl;}
  sort(cand.begin(),cand.end());set<W> seen;for(auto [z,w]:cand)if(seen.insert(w).second){out.push_back(w);if(out.size()==128)break;}
  return out;
 }
 // All deletions use exact linear integer extrema on the current palette.
 // Three identical domains: if a+ b+c=T then each term lies in [wT-2max,wT-2min].
 bool arc(vector<R>&a,vector<W>const&bank,int maxround,vector<W>&used)const{
  for(int round=0;round<maxround;round++){size_t n=a.size();for(auto const&w:bank){if(a.empty())return true;I lo=exactdot(a[0],w),hi=lo;for(auto r:a){I z=exactdot(r,w);lo=min(lo,z);hi=max(hi,z);}I t=exactdot(target,w),l=t-2*hi,h=t-2*lo;size_t old=a.size();a.erase(remove_if(a.begin(),a.end(),[&](R const&r){I z=exactdot(r,w);return z<l||z>h;}),a.end());if(a.size()!=old)used.push_back(w);if(a.empty())return true;}if(a.size()==n)break;}
  return a.empty();
 }
 int independent(vector<W> &used,size_t &left){
  vector<R> a=p;vector<W> bank;for(int j=0;j<4;j++){W w{};w[j]=1;bank.push_back(w);}if(arc(a,bank,8,used)){left=0;return 1;}
  sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());
  for(int k=0;k<8;k++){size_t n=a.size();if(a.size()<6)break;auto h=hullDirs(a);if(arc(a,h,8,used)){left=0;return 1;}if(n==a.size())break;}
  left=a.size();if(a.size()>20000)return 0;for(size_t i=0;i<a.size();i++)for(size_t j=i;j<a.size();j++){R r=target-a[i]-a[j];if(binary_search(a.begin()+j,a.end(),r)){cerr<<"HIT "<<id<<" ";for(auto x:{a[i],a[j],r}){cerr<<" [";for(int y:x)cerr<<y<<",";cerr<<"]";}cerr<<endl;return 2;}}return 3;
 }
};
int main(int argc,char**argv){auto bases=makebases();assert(bases.size()==12168);int a=argc>1?atoi(argv[1]):0,b=argc>2?atoi(argv[2]):bases.size();assert(0<=a&&a<=b&&b<=int(bases.size()));int closed[4]{},root[4]{},arc=0,unresolved=0;uint64_t cuts=0;for(int i=a;i<b;i++){Search s(bases[i],i);for(int k=0;k<4;k++){Search::W w{};int64_t gap=0;int it=0;bool yes=s.gjk(k,w,gap,it);if(yes){root[k]++;closed[k]++;cout<<i<<" "<<k<<" ROOT "<<gap;for(auto u:w)cout<<" "<<u;cout<<endl;}else if(k==0){vector<Search::W> used;size_t left=0;int status=s.independent(used,left);if(status==1||status==3){closed[0]++;arc++;cuts+=used.size();}else unresolved++;cout<<i<<" 0 ARC "<<status<<" "<<left<<" "<<used.size();for(auto v:used)for(auto u:v)cout<<" "<<u;cout<<endl;}else cout<<i<<" "<<k<<" OPEN\n";}cerr<<"i="<<i<<" roots="<<root[0]<<","<<root[1]<<","<<root[2]<<","<<root[3]<<" arc="<<arc<<" unresolved="<<unresolved<<endl;}cout<<"SUMMARY "<<a<<" "<<b<<" root="<<root[0]<<","<<root[1]<<","<<root[2]<<","<<root[3]<<" arc="<<arc<<" cuts="<<cuts<<" closed="<<closed[0]<<","<<closed[1]<<","<<closed[2]<<","<<closed[3]<<" unresolvedIndependent="<<unresolved<<endl;return unresolved?1:0;}
