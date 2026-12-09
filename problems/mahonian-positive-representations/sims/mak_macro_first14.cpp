// Exact branch-and-bound on rational ellipsoids with saturated affine lattices. Requires GMP C++.
// Floating point proposes branches/prunes only; every rejection is certified.
#include <gmpxx.h>
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <fstream>
#include <climits>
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
// Exact saturated affine lattice x=p+sum z_i L_i, z_i in Z.
struct Lattice { ZV p{}; vector<ZV> L; };
struct Congruence { Z g,base; };
uint64_t congruenceprunes=0;
Lattice initial_lattice(){Lattice l;l.L.resize(N);for(int i=0;i<N;++i)l.L[i][i]=1;return l;}
vector<Row> rows;vector<Group> groups;vector<Moment> moments;
uint64_t nodes=0, intervals=0, emptyprunes=0,hallprunes=0,majorprunes=0,momentprunes=0,leaves=0;
int depthmax=0;
constexpr long INF=1000000000;
Z root(const Z& v){assert(v>=0);Z z;mpz_sqrt(z.get_mpz_t(),v.get_mpz_t());return z;}
Z floorq(const Z& x,const Z& d){Z z;mpz_fdiv_q(z.get_mpz_t(),x.get_mpz_t(),d.get_mpz_t());return z;}
void addmul(Z& a,const Z& b,long k){if(k>=0)mpz_addmul_ui(a.get_mpz_t(),b.get_mpz_t(),(unsigned long)k);else mpz_submul_ui(a.get_mpz_t(),b.get_mpz_t(),(unsigned long)(-k));}
Z dot(const Row&r,const ZV&x){Z a=0;for(auto [i,k]:r.r)addmul(a,x[i],k);return a;}
Congruence congruence(const Lattice&l,const Row&r){Z g=0;for(const auto&v:l.L){Z t=dot(r,v);mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),t.get_mpz_t());if(g==1)return {g,0};}Z b=r.off+dot(r,l.p);if(g>0){Z t;mpz_fdiv_r(t.get_mpz_t(),b.get_mpz_t(),g.get_mpz_t());b=t;}return {g,b};}
// After exact unimodular column operations, r L=(g,0,...,0).
// Return the updated homogeneous basis and direction for varying the RHS.
struct Split { Lattice l; ZV dir{}; Z g,base; };
Split split_lattice(const Lattice&l,const Row&r){Split out;out.l=l;out.base=r.off+dot(r,l.p);auto &L=out.l.L;vector<Z>a;for(const auto&v:L)a.push_back(dot(r,v));int k=-1;for(int j=0;j<(int)a.size();++j)if(a[j]!=0&&(k<0||abs(a[j])<abs(a[k])))k=j;if(k<0){out.g=0;return out;}swap(a[0],a[k]);swap(L[0],L[k]);for(int j=1;j<(int)a.size();++j)if(a[j]!=0){Z g,u,v;mpz_gcdext(g.get_mpz_t(),u.get_mpz_t(),v.get_mpz_t(),a[0].get_mpz_t(),a[j].get_mpz_t());Z m=-a[j]/g,n=a[0]/g;for(int i=0;i<N;++i){Z t=u*L[0][i]+v*L[j][i];L[j][i]=m*L[0][i]+n*L[j][i];L[0][i]=t;}a[0]=g;a[j]=0;}if(a[0]<0){a[0]=-a[0];for(auto&v:L[0])v=-v;}out.g=a[0];out.dir=L[0];L.erase(L.begin());assert(out.g>0);return out;}
bool apply_split(const Split&sp,long value,Lattice&out){Z t=Z(value)-sp.base;if(sp.g==0){if(t!=0)return false;out=sp.l;return true;}if(t%sp.g!=0)return false;out=sp.l;t/=sp.g;for(int i=0;i<N;++i)out.p[i]+=t*sp.dir[i];return true;}
bool condition_lattice(const Lattice&l,const Row&r,long value,Lattice&out){return apply_split(split_lattice(l,r),value,out);}
Z var(const State&s,const Row&r){Z a=0;for(auto [i,k]:r.r)for(auto [j,l]:r.r){__int128 v=(__int128)k*l;if(v>=LONG_MIN&&v<=LONG_MAX)addmul(a,s.A[i][j],(long)v);else a+=Z(k)*Z(l)*s.A[i][j];}assert(a>=0);return a;}
Row readrow(){Row r;int k;cin>>r.off>>r.lo>>r.hi>>k;for(int t=0;t<k;++t){int i;long v;cin>>i>>v;assert(i>=0&&i<N&&v!=0);r.r.emplace_back(i,v);}return r;}
void reduce(State&s){Z g;mpz_gcd(g.get_mpz_t(),s.c.get_mpz_t(),s.d.get_mpz_t());for(auto &a:s.b){if(g==1)return;mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),a.get_mpz_t());}for(auto &row:s.A)for(auto &a:row){if(g==1)return;mpz_gcd(g.get_mpz_t(),g.get_mpz_t(),a.get_mpz_t());}if(g>1){s.c/=g;s.d/=g;for(auto&a:s.b)a/=g;for(auto&r:s.A)for(auto&a:r)a/=g;}}
bool cond(const State&s,const Row&r,long val,State&t){ZV a{};for(int i=0;i<N;++i)for(auto [j,k]:r.r)addmul(a[i],s.A[i][j],k);Z v=dot(r,a),w=(val-r.off)*s.d-dot(r,s.b);assert(v>=0);if(v==0){if(w!=0)return false;t=s;return true;}t.c=s.c*v-w*w;if(t.c<0)return false;t.d=s.d*v;for(int i=0;i<N;++i){t.b[i]=s.b[i]*v+a[i]*w;for(int j=0;j<=i;++j){t.A[i][j]=v*s.A[i][j]-a[i]*a[j];if(j<i)t.A[j][i]=t.A[i][j];}}reduce(t);return true;}
struct Bound{long lo,hi;bool varying;};
Bound restrict_congruence(Bound z,const Congruence&cg){if(z.lo>z.hi)return z;if(cg.g==1)return z;if(cg.g==0){if(cg.base<z.lo||cg.base>z.hi)return {1,0,z.varying};long v=cg.base.get_si();return {v,v,z.varying};}Z lo=cg.base-cg.g*floorq(cg.base-z.lo,cg.g),hi=cg.base+cg.g*floorq(Z(z.hi)-cg.base,cg.g);if(lo>hi)return {1,0,z.varying};assert(lo.fits_slong_p()&&hi.fits_slong_p());return {lo.get_si(),hi.get_si(),z.varying};}
long step_cap(const Congruence&cg){return cg.g==0?1:cg.g>2*INF?2*INF+1:cg.g.get_si();}
Bound bound(const State&s,const Row&r){++intervals;Z v=var(s,r),m=r.off*s.d+dot(r,s.b),z=root(s.c*v);Z l=-floorq(z-m,s.d),h=floorq(z+m,s.d);assert(l.fits_slong_p()&&h.fits_slong_p());return {max(l.get_si(),r.lo),min(h.get_si(),r.hi),v>0};}
double ratio(const Z&a,const Z&b){if(a==0)return 0;long ea,eb;double fa=mpz_get_d_2exp(&ea,a.get_mpz_t()),fb=mpz_get_d_2exp(&eb,b.get_mpz_t());return ldexp(fa/fb,int(ea-eb));}
// Check one aggregate histogram inequality: sum over chosen distinct rows <= limit.
bool aggregate(const State&s,const array<long,N>&a,long off,long limit){Row r{off,-INF,INF,{}};for(int i=0;i<N;++i)if(a[i])r.r.emplace_back(i,a[i]);Z m=(off-limit)*s.d+dot(r,s.b);return m>0 && m*m>s.c*var(s,r);}
bool moment_prune(const State&s,const Moment&M){ZV u{};Z e=0;for(int i=0;i<N;++i){for(int j=0;j<N;++j)addmul(u[i],s.b[j],M.Q[i][j]);e+=s.b[i]*(u[i]+2*M.B[i]*s.d);u[i]+=M.B[i]*s.d;}Z z=0;for(int i=0;i<N;++i)for(int j=0;j<N;++j)z+=u[i]*s.A[i][j]*u[j];assert(z>=0);Z lin=2*(root(s.c*z)+1);if(M.psd&&e>lin)return true;if(!M.psd&&abs(e)<=lin)return false;if(M.psd&&e+lin>=0)return false;
 ZM aq{};for(int i=0;i<N;++i)for(int j=0;j<N;++j)for(int k=0;k<N;++k)if(M.Q[k][j])addmul(aq[i][j],s.A[i][k],M.Q[k][j]);Z fs=0;for(int i=0;i<N;++i)for(int j=0;j<N;++j)fs+=aq[i][j]*aq[j][i];assert(fs>=0);Z quad=s.c*(root(fs)+1);return M.psd? e+lin+quad<0:abs(e)>lin+quad;}
// Check all six moment equations at a point in the original coordinates.
bool atleaf(const State&s,int q){ZV x;for(int i=0;i<N;++i){if(s.b[i]%s.d!=0)return true;x[i]=s.b[i]/s.d;}for(const auto&M:moments){Z e=0;for(int i=0;i<N;++i){Z u=2*M.B[i];for(int j=0;j<N;++j)addmul(u,x[j],M.Q[i][j]);e+=x[i]*u;}if(e!=0)return true;}for(const auto&g:groups){vector<int> hh(g.maxv+1);for(int k=g.first;k<g.last;++k){Z v=rows[k].off+dot(rows[k],x);if(v<0||v>g.maxv)return true;++hh[v.get_si()];}if(hh!=g.h)return true;}cerr<<"SURVIVING exact x at q="<<q<<':';for(auto&a:x)cerr<<' '<<a;cerr<<'\n';return false;}

bool recur(const State&s,const Lattice&lat,int depth,int q){++nodes;depthmax=max(depthmax,depth);assert(s.c>=0&&s.d>0);int nr=rows.size();DM A;DV b;double c=ratio(s.c,s.d);for(int i=0;i<N;++i){b[i]=ratio(s.b[i],s.d);for(int j=0;j<N;++j)A[i][j]=ratio(s.A[i][j],s.d);}vector<double> center(nr),vv(nr);vector<long> lo(nr),hi(nr);vector<Bound> cache(nr);vector<unsigned char> have(nr),havecg(nr);vector<Congruence> cgs(nr);vector<long> steps(nr,1);auto getcg=[&](int k)->const Congruence&{if(!havecg[k]){cgs[k]=congruence(lat,rows[k]);havecg[k]=1;}return cgs[k];};auto get=[&](int k)->Bound{if(!have[k]){auto z=bound(s,rows[k]);cache[k]=restrict_congruence(z,getcg(k));if(z.lo<=z.hi&&cache[k].lo>cache[k].hi)++congruenceprunes;have[k]=1;}return cache[k];};
 for(int k=0;k<nr;++k){const auto&r=rows[k];double m=r.off,v=0;for(auto [i,a]:r.r){m+=a*b[i];for(auto [j,z]:r.r)v+=double(a)*z*A[i][j];}center[k]=m;vv[k]=v;double rad=sqrt(max(0.,c*v));if(isfinite(m)&&isfinite(rad)&&abs(m)+rad<INF){lo[k]=max(r.lo,(long)ceil(m-rad-1e-7));hi[k]=min(r.hi,(long)floor(m+rad+1e-7));}else{lo[k]=r.lo;hi[k]=r.hi;}if(lo[k]>hi[k]){auto z=get(k);if(z.lo>z.hi){++emptyprunes;return true;}lo[k]=z.lo;hi[k]=z.hi;}else if(hi[k]-lo[k]<=5){const auto&cg=getcg(k);steps[k]=step_cap(cg);auto z=restrict_congruence({lo[k],hi[k],vv[k]>1e-11},cg);if(z.lo>z.hi){z=get(k);if(z.lo>z.hi){++emptyprunes;return true;}}lo[k]=z.lo;hi[k]=z.hi;}}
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
 vector<int> order(nr);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int i,int j){bool vi=vv[i]>1e-11,vj=vv[j]>1e-11;if(vi!=vj)return vi;long ki=(hi[i]-lo[i])/steps[i],kj=(hi[j]-lo[j])/steps[j];if(ki!=kj)return ki<kj;return vv[i]<vv[j];});int k=-1;Bound z{};for(int i:order){z=get(i);if(z.lo>z.hi){++emptyprunes;return true;}if(z.varying){k=i;break;}}
 if(k<0){++leaves;return atleaf(s,q);}auto sp=split_lattice(lat,rows[k]);assert(sp.g>0);long step=step_cap(getcg(k));for(long v=z.lo;v<=z.hi;v+=step){State t;Lattice next;assert(apply_split(sp,v,next));if(cond(s,rows[k],v,t)&&!recur(t,next,depth+1,q))return false;}return true;}

// Two exact positive-definite triangular forms in the primitive macro y.
// Form f denotes sum_i w[i]*(off[i]+sum_j>=i T[i][j]*y[j])^2 <= budget.
constexpr int M=15;
using RQ=mpq_class;
using MV=array<Z,M>;
using MM=array<MV,M>;
using RV=array<RQ,M>;
using RM=array<RV,M>;
using YV=array<long,M>;
struct Form{MM T{};MV off{},w{};Z budget,den;};
array<Row,M> macroRows;
Form norm;
struct Cubic {int i,j,k;long a;};
struct Quad {int i,j;long a;};
vector<Cubic> cubic;
array<vector<Quad>,17> cq;
array<int,17> freecoord;
uint64_t macnodes=0,macdirs=0,cubicprunes=0,maclatticeprunes=0,macroextended=0;
bool countonly=false;
Z lcmz(const Z&a,const Z&b){Z z;mpz_lcm(z.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return z;}
RQ frac(const Z&a,const Z&b){RQ q(a,b);q.canonicalize();return q;}
Z exactint(const RQ&q){assert(q.get_den()==1);return q.get_num();}
// Conditional Gaussian elimination on the projected covariance gives
// conditional means affine in the already-fixed higher coordinates.
// Each term in the squared ellipsoid cost is a square divided by its
// positive conditional variance. Clear denominators exactly.
Form project(const State&s){RM V{},coef{};RV mu{},weights{};Form f;for(int i=0;i<M;++i){mu[i]=frac(dot(macroRows[i],s.b),s.d);for(int j=0;j<M;++j){Z a=0;for(auto[k,u]:macroRows[i].r)for(auto[l,v]:macroRows[j].r)addmul(a,s.A[k][l],u*v);V[i][j]=frac(a,s.d);}}for(int i=M-1;i>=0;--i){RQ v=V[i][i];assert(v>0);Z d=mu[i].get_den();for(int j=i+1;j<M;++j)d=lcmz(d,coef[i][j].get_den());f.T[i][i]=d;f.off[i]=exactint(-mu[i]*d);for(int j=i+1;j<M;++j)f.T[i][j]=exactint(-coef[i][j]*d);weights[i]=1/(v*d*d);for(int k=0;k<i;++k){RQ z=V[k][i]/v;mu[k]-=z*mu[i];coef[k][i]=z;for(int j=i+1;j<M;++j)coef[k][j]-=z*coef[i][j];}for(int k=0;k<i;++k)for(int j=0;j<i;++j)V[k][j]-=V[k][i]*V[i][j]/v;}
 RQ rho=frac(s.c,s.d);f.den=rho.get_den();for(auto&v:weights)f.den=lcmz(f.den,v.get_den());f.budget=exactint(rho*f.den);for(int i=0;i<M;++i)f.w[i]=exactint(weights[i]*f.den);assert(f.budget>=0);return f;}
// Given y, the leading third-cumulant difference is affine in the 17
// free original coordinates. All terms with two macro-null variables
// were certified zero by the generator. A nondivisible constant excludes
// the entire integer fibre; otherwise impose this equality by exact slicing.
bool fibre(const State&s,const Lattice&lat,const YV&y,int q){++macdirs;array<long,16> yy{};for(int i=0;i<M;++i){assert(abs(y[i])<54);yy[i]=y[i];}yy[15]=1;long off=0;for(auto t:cubic)off+=t.a*yy[t.i]*yy[t.j]*yy[t.k];Row cr{off,-INF,INF,{}};long g=0;for(int i=0;i<17;++i){long u=0;for(auto t:cq[i])u+=t.a*yy[t.i]*yy[t.j];g=gcd(g,abs(u));if(u)cr.r.emplace_back(freecoord[i],u);}if((g==0&&off!=0)||(g!=0&&off%g!=0)){++cubicprunes;return true;}if(countonly)return true;
 State st=s;Lattice lt=lat;for(int i=M-1;i>=0;--i){State next;Lattice nl;if(!cond(st,macroRows[i],y[i],next)||!condition_lattice(lt,macroRows[i],y[i],nl)){++maclatticeprunes;return true;}st=move(next);lt=move(nl);}if(g){cr.off/=g;for(auto&v:cr.r)v.second/=g;State next;Lattice nl;if(!cond(st,cr,0,next)||!condition_lattice(lt,cr,0,nl)){++cubicprunes;return true;}st=move(next);lt=move(nl);}++macroextended;return recur(st,lt,0,q);}
// Descend in the same triangular order for both ellipsoids. The second
// budget is the exact norm, hence its final residual must be zero.
bool macrorec(const State&s,const Lattice&lat,const Form&f,YV&y,int k,const Z&r0,const Z&r1,int q){++macnodes;if(k<0){if(r1!=0)return true;return fibre(s,lat,y,q);}assert(r0>=0&&r1>=0&&f.w[k]>0&&norm.w[k]>0&&f.T[k][k]>0&&norm.T[k][k]>0);Z a=f.off[k],b=norm.off[k];for(int j=k+1;j<M;++j){a+=f.T[k][j]*y[j];b+=norm.T[k][j]*y[j];}Z t0=root(r0/f.w[k]),t1=root(r1/norm.w[k]);Z lo=max(-floorq(t0+a,f.T[k][k]),-floorq(t1+b,norm.T[k][k]));Z hi=min(floorq(t0-a,f.T[k][k]),floorq(t1-b,norm.T[k][k]));if(lo>hi)return true;assert(lo.fits_slong_p()&&hi.fits_slong_p());long l=lo.get_si(),h=hi.get_si();assert(l>-54&&h<54);for(long v=l;v<=h;++v){y[k]=v;Z c0=f.T[k][k]*v+a,c1=norm.T[k][k]*v+b;Z z0=r0-f.w[k]*c0*c0,z1=r1-norm.w[k]*c1*c1;assert(z0>=0&&z1>=0);if(!macrorec(s,lat,f,y,k-1,z0,z1,q))return false;}return true;}
void readmacro(const char*path){ifstream in(path);assert(in);for(auto&r:macroRows){r={0,-INF,INF,{}};for(int j=0;j<N;++j){long v;in>>v;if(v)r.r.emplace_back(j,v);}}in>>norm.den;for(auto&v:norm.w)in>>v;for(auto&r:norm.T)for(auto&v:r)in>>v;int n;in>>n;for(int i=0;i<n;++i){Cubic t;in>>t.i>>t.j>>t.k>>t.a;cubic.push_back(t);}for(auto&v:freecoord)in>>v;for(auto&vec:cq){in>>n;for(int i=0;i<n;++i){Quad t;in>>t.i>>t.j>>t.a;vec.push_back(t);}}assert(in);}
int main(int argc,char**argv){assert(argc>=2);readmacro(argv[1]);countonly=argc>=3;ios::sync_with_stdio(false);cin.tie(nullptr);int nr,ng,nm;cin>>nr>>ng>>nm;for(int k=0;k<nr;++k)rows.push_back(readrow());for(int k=0;k<ng;++k){Group g;cin>>g.first>>g.last>>g.maxv;g.h.resize(g.maxv+1);g.prefix.push_back(0);for(int&v:g.h){cin>>v;g.prefix.push_back(g.prefix.back()+v);}assert(g.prefix.back()==g.last-g.first);groups.push_back(g);}for(int k=0;k<nm;++k){Moment m;cin>>m.psd;for(auto&r:m.Q)for(auto&v:r)cin>>v;for(auto&v:m.B)cin>>v;moments.push_back(m);}Row qr=readrow();int q,np;while(cin>>q>>np){if(!q)break;State s;for(auto&r:s.A)for(auto&v:r)cin>>v;for(auto&v:s.b)cin>>v;cin>>s.c>>s.d;State r;Lattice rl;bool feasible=cond(s,qr,q,r)&&condition_lattice(initial_lattice(),qr,q,rl);assert(feasible||np==0);uint64_t n0=nodes,c0=intervals,e0=emptyprunes,h0=hallprunes,a0=majorprunes,m0=momentprunes,l0=leaves;for(int p=0;p<np;++p){int i,j;cin>>i>>j;assert(feasible);State t,u;assert(cond(r,rows[i],0,t));assert(cond(t,rows[j],0,u));Lattice tl,ul;if(!condition_lattice(rl,rows[i],0,tl)||!condition_lattice(tl,rows[j],0,ul)){++congruenceprunes;continue;}Form f=project(u);YV y{};assert(macrorec(u,ul,f,y,M-1,f.budget,norm.den*q,q));if(p%100==99)cerr<<"progress "<<q<<' '<<p+1<<'/'<<np<<" nodes "<<nodes-n0<<" macro dirs "<<macdirs<<" macro nodes "<<macnodes<<'\n';}cout<<(countonly?"COUNT shell ":"PASS shell ")<<q<<" pairs "<<np<<" nodes "<<nodes-n0<<" exact intervals "<<intervals-c0<<" empty "<<emptyprunes-e0<<" Hall "<<hallprunes-h0<<" majorization "<<majorprunes-a0<<" moment "<<momentprunes-m0<<" leaves "<<leaves-l0<<" congruence_total "<<congruenceprunes<<" macro nodes "<<macnodes<<" macro dirs "<<macdirs<<" cubic prunes "<<cubicprunes<<" macro lattice prunes "<<maclatticeprunes<<" macro extended "<<macroextended<<" depth "<<depthmax<<endl;}assert(cin.good());}
