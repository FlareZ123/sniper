// Exact branch-and-bound on rational ellipsoids. Requires GMP C++.
// Floating point proposes branches/prunes only; every rejection is certified.
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <vector>
using namespace std;
constexpr int N=32;
using Z=mpz_class;
using ZV=array<Z,N>;
using ZM=array<ZV,N>;
using DV=array<double,N>;
using DM=array<DV,N>;
struct Row { long off,lo,hi; vector<pair<int,long>> r; };
struct Group { int first,last,maxv; vector<int> h,prefix; };
struct Moment { bool psd; array<array<long,N>,N> Q;array<long,N>B; };
struct State { ZM A; ZV b; Z c,d; };
vector<Row> rows;vector<Group> groups;vector<Moment> moments;
uint64_t nodes=0, intervals=0, emptyprunes=0,hallprunes=0,majorprunes=0,momentprunes=0,leaves=0;
int depthmax=0;
constexpr long INF=1000000000;
Z root(const Z& v){assert(v>=0);Z z;mpz_sqrt(z.get_mpz_t(),v.get_mpz_t());return z;}
Z floorq(const Z& x,const Z& d){Z z;mpz_fdiv_q(z.get_mpz_t(),x.get_mpz_t(),d.get_mpz_t());return z;}
void addmul(Z& a,const Z& b,long k){if(k>=0)mpz_addmul_ui(a.get_mpz_t(),b.get_mpz_t(),(unsigned long)k);else mpz_submul_ui(a.get_mpz_t(),b.get_mpz_t(),(unsigned long)(-k));}
Z dot(const Row&r,const ZV&x){Z a=0;for(auto [i,k]:r.r)addmul(a,x[i],k);return a;}
Z var(const State&s,const Row&r){Z a=0;for(auto [i,k]:r.r)for(auto [j,l]:r.r)addmul(a,s.A[i][j],k*l);assert(a>=0);return a;}
Row readrow(){Row r;int k;cin>>r.off>>r.lo>>r.hi>>k;for(int t=0;t<k;++t){int i;long v;cin>>i>>v;assert(i>=0&&i<N&&v!=0);r.r.emplace_back(i,v);}return r;}
void reduce(State&s){Z g;mpz_gcd(g.get_mpz_t(),s.c.get_mpz_t(),s.d.get_mpz_t());for(auto &a:s.b){if(g==1)return;mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),a.get_mpz_t());}for(auto &row:s.A)for(auto &a:row){if(g==1)return;mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),a.get_mpz_t());}if(g>1){s.c/=g;s.d/=g;for(auto&a:s.b)a/=g;for(auto&r:s.A)for(auto&a:r)a/=g;}}
bool cond(const State&s,const Row&r,long val,State&t){ZV a{};for(int i=0;i<N;++i)for(auto [j,k]:r.r)addmul(a[i],s.A[i][j],k);Z v=dot(r,a),w=(val-r.off)*s.d-dot(r,s.b);assert(v>=0);if(v==0){if(w!=0)return false;t=s;return true;}t.c=s.c*v-w*w;if(t.c<0)return false;t.d=s.d*v;for(int i=0;i<N;++i){t.b[i]=s.b[i]*v+a[i]*w;for(int j=0;j<=i;++j){t.A[i][j]=v*s.A[i][j]-a[i]*a[j];if(j<i)t.A[j][i]=t.A[i][j];}}reduce(t);return true;}
struct Bound{long lo,hi;bool varying;};
Bound bound(const State&s,const Row&r){++intervals;Z v=var(s,r),m=r.off*s.d+dot(r,s.b),z=root(s.c*v);Z l=-floorq(z-m,s.d),h=floorq(z+m,s.d);assert(l.fits_slong_p()&&h.fits_slong_p());return {max(l.get_si(),r.lo),min(h.get_si(),r.hi),v>0};}
double ratio(const Z&a,const Z&b){if(a==0)return 0;long ea,eb;double fa=mpz_get_d_2exp(&ea,a.get_mpz_t()),fb=mpz_get_d_2exp(&eb,b.get_mpz_t());return ldexp(fa/fb,int(ea-eb));}
// Check one aggregate histogram inequality: sum over chosen distinct rows <= limit.
bool aggregate(const State&s,const array<long,N>&a,long off,long limit){Row r{off,-INF,INF,{}};for(int i=0;i<N;++i)if(a[i])r.r.emplace_back(i,a[i]);Z m=(off-limit)*s.d+dot(r,s.b);return m>0 && m*m>s.c*var(s,r);}
bool moment_prune(const State&s,const Moment&M){ZV u{};Z e=0;for(int i=0;i<N;++i){for(int j=0;j<N;++j)addmul(u[i],s.b[j],M.Q[i][j]);e+=s.b[i]*(u[i]+2*M.B[i]*s.d);u[i]+=M.B[i]*s.d;}Z z=0;for(int i=0;i<N;++i)for(int j=0;j<N;++j)z+=u[i]*s.A[i][j]*u[j];assert(z>=0);Z lin=2*(root(s.c*z)+1);if(M.psd&&e>lin)return true;if(!M.psd&&abs(e)<=lin)return false;if(M.psd&&e+lin>=0)return false;
 ZM aq{};for(int i=0;i<N;++i)for(int j=0;j<N;++j)for(int k=0;k<N;++k)if(M.Q[k][j])addmul(aq[i][j],s.A[i][k],M.Q[k][j]);Z fs=0;for(int i=0;i<N;++i)for(int j=0;j<N;++j)fs+=aq[i][j]*aq[j][i];assert(fs>=0);Z quad=s.c*(root(fs)+1);return M.psd? e+lin+quad<0:abs(e)>lin+quad;}
// Check all six moment equations at a point in the original coordinates.
bool atleaf(const State&s,int q){ZV x;for(int i=0;i<N;++i){if(s.b[i]%s.d!=0)return true;x[i]=s.b[i]/s.d;}for(const auto&M:moments){Z e=0;for(int i=0;i<N;++i){Z u=2*M.B[i];for(int j=0;j<N;++j)addmul(u,x[j],M.Q[i][j]);e+=x[i]*u;}if(e!=0)return true;}for(const auto&g:groups){vector<int> hh(g.maxv+1);for(int k=g.first;k<g.last;++k){Z v=rows[k].off+dot(rows[k],x);if(v<0||v>g.maxv)return true;++hh[v.get_si()];}if(hh!=g.h)return true;}cerr<<"SURVIVING exact x at q="<<q<<':';for(auto&a:x)cerr<<' '<<a;cerr<<'\n';return false;}

bool recur(const State&s,int depth,int q){++nodes;depthmax=max(depthmax,depth);assert(s.c>=0&&s.d>0);int nr=rows.size();DM A;DV b;double c=ratio(s.c,s.d);for(int i=0;i<N;++i){b[i]=ratio(s.b[i],s.d);for(int j=0;j<N;++j)A[i][j]=ratio(s.A[i][j],s.d);}vector<double> center(nr),vv(nr);vector<long> lo(nr),hi(nr);vector<Bound> cache(nr);vector<unsigned char> have(nr);auto get=[&](int k)->Bound{if(!have[k]){cache[k]=bound(s,rows[k]);have[k]=1;}return cache[k];};
 for(int k=0;k<nr;++k){const auto&r=rows[k];double m=r.off,v=0;for(auto [i,a]:r.r){m+=a*b[i];for(auto [j,z]:r.r)v+=double(a)*z*A[i][j];}center[k]=m;vv[k]=v;double rad=sqrt(max(0.,c*v));if(isfinite(m)&&isfinite(rad)&&abs(m)+rad<INF){lo[k]=max(r.lo,(long)ceil(m-rad-1e-7));hi[k]=min(r.hi,(long)floor(m+rad+1e-7));}else{lo[k]=r.lo;hi[k]=r.hi;}if(lo[k]>hi[k]){auto z=get(k);if(z.lo>z.hi){++emptyprunes;return true;}lo[k]=z.lo;hi[k]=z.hi;}}
 // Histogram Hall pruning: any interval [a,b] can contain at most the
 // target multiplicity sum. Approximate violation is checked literally.
 for(const auto&g:groups){int M=g.maxv;int counts[32][32]{};assert(M<32);for(int k=g.first;k<g.last;++k)if(lo[k]>=0&&hi[k]<=M&&lo[k]<=hi[k])++counts[lo[k]][hi[k]];
  for(int a=M;a>=0;--a)for(int b0=0;b0<=M;++b0){if(a<M)counts[a][b0]+=counts[a+1][b0];if(b0>0)counts[a][b0]+=counts[a][b0-1];if(a<M&&b0>0)counts[a][b0]-=counts[a+1][b0-1];if(a<=b0&&counts[a][b0]>g.prefix[b0+1]-g.prefix[a]){int cap=g.prefix[b0+1]-g.prefix[a],n=0;for(int k=g.first;k<g.last;++k)if(lo[k]>=a&&hi[k]<=b0){auto z=get(k);if(z.lo>z.hi){++emptyprunes;return true;}if(z.lo>=a&&z.hi<=b0&&++n>cap){++hallprunes;return true;}}}}
 }
 // Majorization support: sum of scores on k distinct permutations cannot
 // exceed the sum of the k greatest target scores. Use centre ordering to
 // propose subsets, and exact quadratic Cauchy-Schwarz for rejection.
 if(depth<=6 || depth%5==0)for(const auto&g:groups){vector<int> inds(g.last-g.first);iota(inds.begin(),inds.end(),g.first);sort(inds.begin(),inds.end(),[&](int i,int j){return center[i]>center[j];});array<long,N> a{};DV ar{};long off=0,lim=0;int t=g.maxv,left=g.h[t];double m=0,v=0;for(int k:inds){while(!left&&t>0)left=g.h[--t];assert(left>0);--left;lim+=t;const auto&r=rows[k];m+=center[k];off+=r.off;double cross=0,self=0;for(auto [i,z]:r.r){cross+=z*ar[i];for(auto [j,w]:r.r)self+=double(z)*w*A[i][j];}v+=2*cross+self;for(auto [i,z]:r.r){a[i]+=z;for(int j=0;j<N;++j)ar[j]+=z*A[j][i];}if(m-sqrt(max(0.,c*v))>lim+1e-6&&aggregate(s,a,off,lim)){++majorprunes;return true;}}}
 // Moment Taylor bounds; floating values are just candidate selectors.
 for(const auto&M:moments){DV u{};double e=0;for(int i=0;i<N;++i){double z=0;for(int j=0;j<N;++j)z+=M.Q[i][j]*b[j];e+=b[i]*(z+2*M.B[i]);u[i]=z+M.B[i];}double z=0;for(int i=0;i<N;++i)for(int j=0;j<N;++j)z+=u[i]*A[i][j]*u[j];double lin=2*sqrt(max(0.,c*z));if(M.psd&&e>lin+1e-6){if(moment_prune(s,M)){++momentprunes;return true;}continue;}if((M.psd&&e+lin>=-1e-6)||(!M.psd&&abs(e)<=lin+1e-6))continue;
  DM aq{};for(int i=0;i<N;++i)for(int k=0;k<N;++k)for(int j=0;j<N;++j)aq[i][j]+=A[i][k]*M.Q[k][j];double fs=0;for(int i=0;i<N;++i)for(int j=0;j<N;++j)fs+=aq[i][j]*aq[j][i];double quad=c*sqrt(max(0.,fs));if((M.psd? e+lin+quad<-1e-6:abs(e)>lin+quad+1e-6)&&moment_prune(s,M)){++momentprunes;return true;}}
 vector<int> order(nr);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int i,int j){bool vi=vv[i]>1e-11,vj=vv[j]>1e-11;if(vi!=vj)return vi;long ki=hi[i]-lo[i],kj=hi[j]-lo[j];if(ki!=kj)return ki<kj;return vv[i]<vv[j];});int k=-1;Bound z{};for(int i:order){z=get(i);if(z.lo>z.hi){++emptyprunes;return true;}if(z.varying){k=i;break;}}
 if(k<0){++leaves;return atleaf(s,q);}for(long v=z.lo;v<=z.hi;++v){State t;if(cond(s,rows[k],v,t)&&!recur(t,depth+1,q))return false;}return true;}
int main(){ios::sync_with_stdio(false);cin.tie(nullptr);int nr,ng,nm;cin>>nr>>ng>>nm;for(int k=0;k<nr;++k)rows.push_back(readrow());for(int k=0;k<ng;++k){Group g;cin>>g.first>>g.last>>g.maxv;g.h.resize(g.maxv+1);g.prefix.push_back(0);for(int&v:g.h){cin>>v;g.prefix.push_back(g.prefix.back()+v);}assert(g.prefix.back()==g.last-g.first);groups.push_back(g);}for(int k=0;k<nm;++k){Moment m;cin>>m.psd;for(auto&r:m.Q)for(auto&v:r)cin>>v;for(auto&v:m.B)cin>>v;moments.push_back(m);}Row qr=readrow();int q,np;while(cin>>q>>np){if(!q)break;State s;for(auto&r:s.A)for(auto&v:r)cin>>v;for(auto&v:s.b)cin>>v;cin>>s.c>>s.d;State r;bool feasible=cond(s,qr,q,r);assert(feasible||np==0);uint64_t n0=nodes,c0=intervals,e0=emptyprunes,h0=hallprunes,a0=majorprunes,m0=momentprunes,l0=leaves;for(int p=0;p<np;++p){int i,j;cin>>i>>j;assert(feasible);State t,u;assert(cond(r,rows[i],0,t));assert(cond(t,rows[j],0,u));assert(recur(u,0,q));if(p%100==99)cerr<<"progress "<<q<<' '<<p+1<<'/'<<np<<" nodes "<<nodes-n0<<'\n';}cout<<"PASS shell "<<q<<" pairs "<<np<<" nodes "<<nodes-n0<<" exact intervals "<<intervals-c0<<" empty "<<emptyprunes-e0<<" Hall "<<hallprunes-h0<<" majorization "<<majorprunes-a0<<" moment "<<momentprunes-m0<<" leaves "<<leaves-l0<<" depth "<<depthmax<<endl;}assert(cin.good());}
