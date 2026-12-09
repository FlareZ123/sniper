#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <climits>
#include <cstdlib>
#include <iostream>
#include <fstream>
#include <numeric>
#include <vector>
#include <omp.h>
#include <chrono>
using namespace std;using U=uint32_t;using R=array<int32_t,4>;using S=array<int16_t,4>;using I=array<int32_t,2>;
const U FULL=(1u<<27)-1;
const U A[27]={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
vector<S> F;
R widen(S a){return {a[0],a[1],a[2],a[3]};}R target(S a){return {-a[1],3*a[0]-a[2],-a[3],a[0]};}
int dot(R a,R b){int64_t z=0;for(int i=0;i<4;i++)z+=int64_t(a[i])*b[i];assert(z>=INT_MIN&&z<=INT_MAX);return (int)z;}
int score(S a,R d){return a[0]*d[0]+a[1]*d[1]+a[2]*d[2]+a[3]*d[3];}
const R olddirs[]={
{89,0,-34,0},{0,89,0,-34},{34,0,-89,0},{0,34,0,-89},
{89,89,-34,-34},{89,-89,-34,34},{178,89,-68,-34},{178,-89,-68,34},
{89,178,-34,-68},{89,-178,-34,68},{34,34,-89,-89},{34,-34,-89,89},
{924,-1780,-429,680},{890,-1746,-340,591},{856,-1780,-251,680},{890,-1814,-340,769},
{924,-1335,-429,510},{890,-1301,-340,421},{856,-1335,-251,510},{890,-1369,-340,599},
{924,-890,-429,340},{890,-856,-340,251},{856,-890,-251,340},{890,-924,-340,429},
{-4187,8153,1789,-3578},{32,8283,-918,-5528},{1215,-6268,3134,-7029},
{6519,6464,-2590,-3003},{-964,9160,544,-3857},{-225,9042,506,-4234},{-6015,6780,2601,-3330},
{-1262,9121,662,-3843},{-2517,8669,659,-4251},{-7002,6172,2661,-2408},
{-850,9113,571,-3989},{2307,6074,-7584,-518},{2101,8988,-600,-3799},{-2626,8799,1193,-3777},
{167,9261,126,-3766},{-631,9109,524,-4044},{-940,9184,570,-3801},
{-1604,8979,879,-4005},{-6088,6824,2539,-3151}};
struct Oracle {
 static constexpr int k=13,L=1<<k,H=1<<(27-k);R d;vector<I> bounds;vector<U> arglo,arghi,ol,oh;vector<vector<I>> cache;uint64_t builds=0,probes=0;
 Oracle(R dir):d(dir),bounds(H),arglo(H),arghi(H),ol(H),oh(H),cache(H){
  int64_t norm=0;for(int x:d)norm+=abs(int64_t(x));assert(norm*16000<INT_MAX);
#pragma omp parallel for schedule(static)
  for(int h=0;h<H;h++){int mn=INT_MAX,mx=INT_MIN;U a=0,b=0;for(int l=0;l<L;l++){int z=score(F[(h<<k)|l],d);if(z<mn)mn=z,a=l;if(z>mx)mx=z,b=l;}bounds[h]={mn,mx};arglo[h]=a;arghi[h]=b;}
  iota(ol.begin(),ol.end(),0);oh=ol;sort(ol.begin(),ol.end(),[&](U a,U b){return bounds[a][0]<bounds[b][0];});sort(oh.begin(),oh.end(),[&](U a,U b){return bounds[a][1]>bounds[b][1];});
 }
 const vector<I>& local(U h){auto &v=cache[h];if(!v.empty())return v;builds++;v.resize(L);for(int l=0;l<L;l++){int z=score(F[(h<<k)|l],d);v[l]={z,z};}for(int bit=1;bit<L;bit<<=1)for(int base=0;base<L;base+=2*bit)for(int j=0;j<bit;j++){I a=v[base+j];I &b=v[base+j+bit];b[0]=min(a[0],b[0]);b[1]=max(a[1],b[1]);}return v;}
 bool supports(U B,int t,int count=4){U dh=(FULL^B)>>k,dl=(FULL^B)&(L-1),bl=B&(L-1);bool hi=false,lo=false;
  for(U h:oh){probes++;if(int64_t(count)*bounds[h][1]<t)break;if(h&dh)continue;if(!(arghi[h]&dl)||int64_t(count)*local(h)[bl][1]>=t){hi=true;break;}}
  if(!hi)return false;for(U h:ol){probes++;if(int64_t(count)*bounds[h][0]>t)break;if(h&dh)continue;if(!(arglo[h]&dl)||int64_t(count)*local(h)[bl][0]<=t){lo=true;break;}}return lo;
 }
 I exact(U B){U dh=(FULL^B)>>k,dl=(FULL^B)&(L-1),bl=B&(L-1);int mn=INT_MAX,mx=INT_MIN;
  for(U h:oh){if(bounds[h][1]<=mx)break;if(h&dh)continue;mx=max(mx,(arghi[h]&dl)?local(h)[bl][1]:bounds[h][1]);}
  for(U h:ol){if(bounds[h][0]>=mn)break;if(h&dh)continue;mn=min(mn,(arglo[h]&dl)?local(h)[bl][0]:bounds[h][0]);}assert(mn<=mx);return {mn,mx};}
};
extern "C" void init(){F.resize(1u<<27);F[0]={1,0,0,0};int M=0;for(U s=1;s<=FULL;s++){int v=31-__builtin_clz(s);U p=s^(1u<<v);R a=widen(F[p]),b=widen(F[p&A[v]]);a[0]-=b[3];a[1]+=b[0];a[2]+=b[1]-3*b[3];a[3]+=b[2];for(int j=0;j<4;j++){M=max(M,abs(a[j]));assert(abs(a[j])<16000);F[s][j]=a[j];}}assert(F[FULL]==S{});cerr<<"subset table M="<<M<<"\n";}
extern "C" U filter(U *bases,U n,const int32_t *dd,int nd,U *counts,int count){for(int i=0;i<nd;i++){R d={dd[4*i],dd[4*i+1],dd[4*i+2],dd[4*i+3]};auto start=chrono::steady_clock::now();Oracle o(d);U k=0;for(U j=0;j<n;j++){U b=bases[j];if(o.supports(b,dot(target(F[b]),d),count))bases[k++]=b;}n=k;counts[i]=n;cerr<<"direction "<<i<<" survivors "<<n<<" lazy blocks "<<o.builds<<" probes "<<o.probes<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}return n;}
extern "C" void gettarget(U B,int32_t*t){auto z=target(F[B]);copy(z.begin(),z.end(),t);}
// All distinct submask residues in a base, with one witness mask per point.
uint64_t key(R a){return uint64_t(int64_t(a[0]))+(uint64_t(int64_t(a[1]))<<16)+(uint64_t(int64_t(a[2]))<<32)+(uint64_t(int64_t(a[3]))<<48);}
extern "C" int32_t* points(U B,U*n,const int32_t*dd,int nd,int count){R t=target(F[B]);vector<R> dirs;for(int i=0;i<nd;i++)dirs.push_back({dd[4*i],dd[4*i+1],dd[4*i+2],dd[4*i+3]});vector<I> bounds(nd,{INT_MAX,INT_MIN});for(U s=B;;s=(s-1)&B){S r=F[s];for(int j=0;j<nd;j++){int z=score(r,dirs[j]);bounds[j][0]=min(bounds[j][0],z);bounds[j][1]=max(bounds[j][1],z);}if(!s)break;}vector<I> allowed(nd);for(int j=0;j<nd;j++){int z=dot(t,dirs[j]);if(z<int64_t(count)*bounds[j][0]||z>int64_t(count)*bounds[j][1]){*n=0;return nullptr;}allowed[j]={z-(count-1)*bounds[j][1],z-(count-1)*bounds[j][0]};}
 vector<pair<uint64_t,U>> p;for(U s=B;;s=(s-1)&B){S r=F[s];bool ok=true;for(int j=0;j<nd;j++){int z=score(r,dirs[j]);if(z<allowed[j][0]||z>allowed[j][1]){ok=false;break;}}if(ok)p.push_back({key(widen(r)),s});if(!s)break;}sort(p.begin(),p.end());p.erase(unique(p.begin(),p.end(),[](auto a,auto b){return a.first==b.first;}),p.end());*n=p.size();int32_t*out=(int32_t*)malloc(5*sizeof(int32_t)*p.size());for(size_t i=0;i<p.size();i++){auto r=widen(F[p[i].second]);for(int j=0;j<4;j++)out[5*i+j]=r[j];out[5*i+4]=p[i].second;}return out;}
extern "C" void freeme(void*p){free(p);}
int main(int argc,char**argv){omp_set_num_threads(4);init();vector<U> bases;for(int a=0;a<27;a++)for(int b=a+1;b<27;b++)for(int c=b+1;c<27;c++)for(int d=c+1;d<27;d++)for(int e=d+1;e<27;e++)bases.push_back(FULL^((1u<<a)|(1u<<b)|(1u<<c)|(1u<<d)|(1u<<e)));assert(bases.size()==80730);vector<R> dirs(begin(olddirs),end(olddirs));if(argc>1){ifstream in(argv[1]);dirs.clear();R d;while(in>>d[0]>>d[1]>>d[2]>>d[3])dirs.push_back(d);}vector<U>counts(dirs.size());U n=filter(bases.data(),bases.size(),dirs[0].data(),dirs.size(),counts.data(),4);for(U i=0;i<n;i++)cout<<bases[i]<<"\n";}

#include <unordered_map>
#include <functional>
// Exact projected-pair-sum search. Return 0=no sum,1=witness,2=resource cap.
extern "C" int pairs(const int32_t *p,U n,const int32_t *t0,const int32_t *dd,int nd,U *hit,uint64_t *visits,uint64_t cap,uint64_t tablecap){
 if(!n){*visits=0;return 0;}R t={t0[0],t0[1],t0[2],t0[3]};vector<R> v(n);for(U i=0;i<n;i++)copy(p+5*i,p+5*i+4,v[i].begin());
 struct Dir{R d;vector<int> a;int lo,hi,td;uint64_t est;};vector<Dir> D;
 for(int j=0;j<nd;j++){R d={dd[4*j],dd[4*j+1],dd[4*j+2],dd[4*j+3]};vector<int>a(n);int mn=INT_MAX,mx=INT_MIN,td=dot(t,d);for(U i=0;i<n;i++)a[i]=dot(v[i],d),mn=min(mn,a[i]),mx=max(mx,a[i]);int l=max(2*mn,td-2*mx),h=min(2*mx,td-2*mn);if(l>h){*visits=0;return 0;}if(l==2*mn&&h==2*mx)continue;vector<int>s=a;sort(s.begin(),s.end());uint64_t est=0;for(U i=0;i<n;i++){auto lo=lower_bound(s.begin()+i,s.end(),l-s[i]);auto hi=upper_bound(lo,s.end(),h-s[i]);est+=hi-lo;}D.push_back({d,move(a),l,h,td,est});}
 if(D.empty()){R d={1,0,0,0};vector<int>a(n);int mn=INT_MAX,mx=INT_MIN;for(U i=0;i<n;i++)a[i]=v[i][0],mn=min(mn,a[i]),mx=max(mx,a[i]);int l=max(2*mn,t[0]-2*mx),h=min(2*mx,t[0]-2*mn);if(l>h){*visits=0;return 0;}D.push_back({d,move(a),l,h,t[0],uint64_t(n)*(n+1)/2});}
 sort(D.begin(),D.end(),[](auto&a,auto&b){return a.est<b.est;});if(D.size()>12)D.resize(12);auto &d=D[0];vector<U> idx(n);iota(idx.begin(),idx.end(),0);sort(idx.begin(),idx.end(),[&](U i,U j){return d.a[i]<d.a[j];});vector<int>a(n);for(U i=0;i<n;i++)a[i]=d.a[idx[i]];
 auto count=[&](int l,int h){uint64_t z=0;for(U i=0;i<n;i++){auto x=lower_bound(a.begin()+i,a.end(),l-a[i]);auto y=upper_bound(x,a.end(),h-a[i]);z+=y-x;}return z;};
 auto enumerate=[&](int l,int h,auto action)->bool{for(U i=0;i<n;i++){auto x=lower_bound(a.begin()+i,a.end(),l-a[i]);auto y=upper_bound(x,a.end(),h-a[i]);for(auto it=x;it!=y;it++){U u=idx[i],w=idx[it-a.begin()];++*visits;if(*visits>cap)return true;bool ok=true;for(size_t j=1;j<D.size();j++){int s=D[j].a[u]+D[j].a[w];if(s<D[j].lo||s>D[j].hi){ok=false;break;}}if(ok&&action(u,w))return true;}}return false;};
 *visits=0;int mid=d.td>=0?d.td/2:(d.td-1)/2;int lo=d.lo,hi=min(d.hi,mid);if(lo>hi)return 0;int status=0;
 function<void(int,int)> run=[&](int l,int h){if(status)return;uint64_t c=count(l,h);if(!c)return;if(c>tablecap){if(l==h){status=2;return;}int m=l+(h-l)/2;run(l,m);run(m+1,h);return;}
  unordered_map<uint64_t,uint64_t> M;M.reserve(c+1);auto sum=[&](U i,U j){R z=v[i];for(int k=0;k<4;k++)z[k]+=v[j][k];return z;};uint64_t tk=key(t);
  enumerate(l,h,[&](U i,U j){R z=sum(i,j);M.emplace(key(z),(uint64_t(i)<<32)|j);return false;});if(*visits>cap){status=2;return;}
  enumerate(d.td-h,d.td-l,[&](U i,U j){R z=sum(i,j);auto it=M.find(tk-key(z));if(it==M.end())return false;U k=it->second>>32,w=it->second;R s=sum(k,w);for(int a=0;a<4;a++)if(int64_t(s[a])+z[a]!=t[a])return false;hit[0]=i;hit[1]=j;hit[2]=k;hit[3]=w;status=1;return true;});if(*visits>cap&&!status)status=2;
 };run(lo,hi);return status;
}

// A reusable global residue index. Each leaf holds distinct residues and a chain of all masks.
struct GPoint{S r;U head,small,mandatory;array<int,4> coord;};
struct GNode{U l,h,left,right;array<I,43> bounds;U mandatory;};
vector<GPoint> gp;vector<GNode> gn;vector<U> glink;const U END=UINT32_MAX;
uint64_t mixkey(uint64_t a){a^=a>>30;a*=0xbf58476d1ce4e5b9ull;a^=a>>27;a*=0x94d049bb133111ebull;return a^(a>>31);}
U buildtree(U l,U h,int depth){U i=gn.size();gn.emplace_back();gn[i].l=l;gn[i].h=h;gn[i].left=gn[i].right=END;if(h-l<=64){auto &node=gn[i];node.mandatory=FULL;for(auto &a:node.bounds)a={INT_MAX,INT_MIN};for(U j=l;j<h;j++){node.mandatory&=gp[j].mandatory;for(int d=0;d<43;d++){int z=score(gp[j].r,olddirs[d]);node.bounds[d][0]=min(node.bounds[d][0],z);node.bounds[d][1]=max(node.bounds[d][1],z);}}return i;}
 int axis=depth%4;U mid=l+(h-l)/2;nth_element(gp.begin()+l,gp.begin()+mid,gp.begin()+h,[&](auto &a,auto &b){return a.coord[axis]<b.coord[axis];});U a=buildtree(l,mid,depth+1),b=buildtree(mid,h,depth+1);auto &node=gn[i];node.left=a;node.right=b;node.mandatory=gn[a].mandatory&gn[b].mandatory;for(int d=0;d<43;d++)node.bounds[d]={min(gn[a].bounds[d][0],gn[b].bounds[d][0]),max(gn[a].bounds[d][1],gn[b].bounds[d][1])};return i;}
extern "C" void initindex(){assert(!F.empty());auto start=chrono::steady_clock::now();constexpr U N=1u<<24;vector<uint64_t>K(N);vector<U>H(N,END),small(N),mandatory(N);glink.resize(1u<<27,END);U unique=0;
 for(U s=0;s<=FULL;s++){uint64_t k=key(widen(F[s]));U p=mixkey(k)&(N-1);while(H[p]!=END&&K[p]!=k)p=(p+1)&(N-1);if(H[p]==END){K[p]=k;small[p]=mandatory[p]=s;unique++;}else{assert(F[H[p]]==F[s]);mandatory[p]&=s;if(__builtin_popcount(s)<__builtin_popcount(small[p]))small[p]=s;}glink[s]=H[p];H[p]=s;}
 gp.reserve(unique);for(U p=0;p<N;p++)if(H[p]!=END){auto r=F[H[p]];array<int,4> coord;for(int d=0;d<4;d++)coord[d]=score(r,olddirs[d]);gp.push_back({r,H[p],small[p],mandatory[p],coord});}K.clear();K.shrink_to_fit();H.clear();H.shrink_to_fit();small.clear();small.shrink_to_fit();mandatory.clear();mandatory.shrink_to_fit();cerr<<"global index "<<gp.size()<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";gn.reserve(2*(1u<<18));assert(buildtree(0,gp.size(),0)==0);cerr<<"range tree nodes "<<gn.size()<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}
extern "C" void prepare(const U*bases,U n,int32_t*out,int count){for(int j=0;j<43;j++){auto start=chrono::steady_clock::now();Oracle o(olddirs[j]);for(U i=0;i<n;i++){auto a=o.exact(bases[i]);int z=dot(target(F[bases[i]]),olddirs[j]);out[(i*43+j)*2]=z-(count-1)*a[1];out[(i*43+j)*2+1]=z-(count-1)*a[0];}cerr<<"prepared "<<j<<" blocks "<<o.builds<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}}
extern "C" int32_t* rangequery(U B,const int32_t*bb,U*n){array<I,43> b;for(int i=0;i<43;i++)b[i]={bb[2*i],bb[2*i+1]};U D=FULL^B;vector<int> order(43);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int i,int j){int64_t wi=b[i][1]-b[i][0],wj=b[j][1]-b[j][0],ri=gn[0].bounds[i][1]-gn[0].bounds[i][0],rj=gn[0].bounds[j][1]-gn[0].bounds[j][0];return wi*rj<wj*ri;});vector<array<int32_t,5>> out;
 function<void(U)> walk=[&](U i){auto &node=gn[i];if(node.mandatory&D)return;for(int d:order)if(node.bounds[d][1]<b[d][0]||node.bounds[d][0]>b[d][1])return;if(node.left!=END){walk(node.left);walk(node.right);return;}for(U j=node.l;j<node.h;j++){auto &p=gp[j];if(p.mandatory&D)continue;bool ok=true;for(int d:order){int z=score(p.r,olddirs[d]);if(z<b[d][0]||z>b[d][1]){ok=false;break;}}if(!ok)continue;U s=p.small;if(s&D){for(s=p.head;s!=END&&s&D;s=glink[s]){}if(s==END)continue;}assert((s&D)==0&&F[s]==p.r);out.push_back({p.r[0],p.r[1],p.r[2],p.r[3],(int32_t)s});}};walk(0);*n=out.size();int32_t*p=(int32_t*)malloc(out.size()*5*sizeof(int32_t));for(U i=0;i<out.size();i++)copy(out[i].begin(),out[i].end(),p+5*i);return p;}
