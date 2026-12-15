// Pair-weighted exact visible-mask / chronological spatial-group quotient.
// Agent83, #4208. Reversed sites, literal FIFO. Hidden tail has common geometry.
// Compile g++ -O3 -march=native -std=c++20 -fopenmp weighted_groups_agent83.cpp.
#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iomanip>
#include <iostream>
#include <limits>
#include <numeric>
#include <random>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
#include <omp.h>
using U=uint32_t;using W=uint64_t;using I=int64_t;using Z=__int128_t;
using boost::multiprecision::cpp_int;
#ifdef SMALL
using Cell=int16_t;
constexpr I CAP=32760;
#else
using Cell=int32_t;
constexpr I CAP=I(1)<<25;
#endif
constexpr int FP=30;constexpr I SCALE=I(1)<<FP;
struct Bounds{I lo,hi;};
int n,t,V,G,k,sgn,A,D,amp,pairbonus,steps,profiles,maxw,maxpow,maxstep,tailP=95,tailQ=100;
bool countmode;
U all;
std::vector<int> cap,start,stride;
int gr[25],v[25],w[25][25];
W fact[15],sizep[15]{};
std::vector<cpp_int> pa,pb;
std::vector<Bounds> fp,ip,op;
struct Profile{std::array<int,25> c{};U words=0;std::vector<std::vector<U>> append;std::vector<U> pre;};
std::vector<Profile> prof[15];
std::vector<U> masks[15];
std::vector<W> base[15];
std::vector<int> pid;
std::vector<Cell> f[15],g;
I init_scale;
int pc(U u){return __builtin_popcount(u);}
int ctz(U u){assert(u);return __builtin_ctz(u);}
Bounds bound(int e,bool inv,I div=1){
 assert(e>=0&&e<=maxpow&&div>0);cpp_int a=(inv?pb[e]:pa[e])*SCALE,b=(inv?pa[e]:pb[e])*div,q=a/b,r=a%b;
 assert(q>=0&&q<cpp_int(INT64_MAX-1));I z=q.convert_to<I>();return {z,z+(r!=0)};
}
I md(I x,Bounds b){Z z=Z(x)*(x>=0?b.lo:b.hi);return z>=0?I(z>>FP):-I((-z+SCALE-1)>>FP);}
// Keep every incoming coefficient at its fixed-point scale until the whole row
// has been formed. Only the final outgoing multiplication/division is floored.
I scaled(I x,Bounds b){Z z=Z(x)*(x>=0?b.lo:b.hi);assert(z>=INT64_MIN&&z<=INT64_MAX);return I(z);}
I scaled_down(I x,Bounds b){Z z=Z(x)*(x>=0?b.lo:b.hi),unit=Z(1)<<(2*FP);return z>=0?I(z>>(2*FP)):-I((-z+unit-1)>>(2*FP));}
// An integer-valued occupancy gauge on the entire hidden physical tail.
// The approximate harmonic recurrence chooses weights only; every bound
// below uses the actual integer weights, with no numerical-equality premise.
constexpr W KS=W(1)<<40;
std::vector<W> tk;
W minK[25],globalMin;
I rowbound;
U tailall;
struct Point{I a,b;bool operator<(const Point& x)const{return a<x.a||(a==x.a&&b<x.b);}bool operator==(const Point& x)const{return a==x.a&&b==x.b;}};
struct Gamma{I lo=INT64_MAX,hi=-1;};
Gamma gammaTable[25][25];
std::vector<Point> hulls[25][25][4];
int lead(U H){U vac=tailall^H;return vac?ctz(vac):G;}
int tgap(U holes,int y){U rest=holes&~((1u<<(y+1))-1);return (rest?ctz(rest):G)-y;}
Bounds rb(Z a,W b){assert(a>=0&&b);Z num=a*SCALE,lo=num/b;assert(lo<INT64_MAX-1);return {I(lo),I(lo+(num%b!=0))};}
Z cross(Point a,Point b,Point c){return Z(b.a-a.a)*(c.b-a.b)-Z(b.b-a.b)*(c.a-a.a);}
void hull(std::vector<Point>& x){
 std::sort(x.begin(),x.end());x.erase(std::unique(x.begin(),x.end()),x.end());if(x.size()<3)return;
 std::vector<Point> y;for(Point p:x){while(y.size()>=2&&cross(y[y.size()-2],y.back(),p)<=0)y.pop_back();y.push_back(p);}
 size_t l=y.size();for(size_t i=x.size()-1;i-->0;){Point p=x[i];while(y.size()>l&&cross(y[y.size()-2],y.back(),p)<=0)y.pop_back();y.push_back(p);}
 y.pop_back();x.swap(y);
}
Z gammanum(U old,U survivor){
 Z sum=0;U holes=tailall^old;for(U u=holes;u;u&=u-1){int y=ctz(u);sum+=Z(tgap(holes,y))*tk[survivor|(1u<<y)];}return sum;
}
void buildtail(){
 assert(G<=16&&tailQ>0&&tailP>=0&&tailP<=tailQ);tailall=(1u<<G)-1;
 tk.resize(W(1)<<G);tk[tailall]=KS;
 for(U H=tailall;H-->0;){Z s=gammanum(H,H);I den=I(tailQ)*G-I(tailP)*lead(H);assert(den>0);tk[H]=W(s*tailQ/den);assert(tk[H]>0&&tk[H]<=KS);}
 std::fill(minK,minK+25,KS);globalMin=KS;rowbound=I(n)*SCALE;
 for(U H=0;H<=tailall;H++){
   int h=pc(H),r=lead(H);minK[h]=std::min(minK[h],tk[H]);globalMin=std::min(globalMin,tk[H]);
   if(h>t)continue;
   Bounds b=rb(gammanum(H,H),tk[H]);auto &gg=gammaTable[h][r];gg.lo=std::min(gg.lo,b.lo);gg.hi=std::max(gg.hi,b.hi);
   rowbound=std::max(rowbound,I(V+r)*SCALE+b.hi);
   if(h)for(U u=H;u;u&=u-1){
     U S=H^(u&-u);Bounds a=rb(tk[S],tk[H]),b=rb(gammanum(H,S),tk[H]);
     rowbound=std::max(rowbound,I(V+r)*a.hi+b.hi);
     for(int c=0;c<4;c++)hulls[h-1][r][c].push_back({c&1?a.hi:a.lo,c&2?b.hi:b.lo});
   }
 }
 W total=0,maxh=0;for(int h=0;h<t;h++)for(int r=0;r<=G;r++)for(int c=0;c<4;c++){hull(hulls[h][r][c]);total+=hulls[h][r][c].size();maxh=std::max<W>(maxh,hulls[h][r][c].size());}
 std::cout<<"# tail gauge "<<tailP<<"/"<<tailQ<<" Kempty "<<tk[0]<<" Kmin "<<globalMin<<" Kscale "<<KS<<" hullpoints "<<total<<" maxhull "<<maxh<<" rowbound "<<rowbound<<std::endl;
}
I floorfp(Z z){Z a=z>=0?z>>FP:-((-z+SCALE-1)>>FP);assert(a>=INT64_MIN&&a<=INT64_MAX);return I(a);}
I tadjust(int h,I last,I tv){
 I ans=INT64_MAX;for(int r=0;r<=h;r++){auto b=gammaTable[h][r];if(b.hi<0)continue;Z z=Z(r)*last+Z(tv)*(tv>=0?b.lo:b.hi);assert(z>=INT64_MIN&&z<=INT64_MAX);ans=std::min(ans,I(z));}assert(ans!=INT64_MAX);return ans;
}
I told(int h,I s,I last,I tv){
 Z ans=Z(1)<<125;
 for(int r=0;r<=h+1;r++){
   I x=s+r*last;int c=(x<0?1:0)|(tv<0?2:0);Z y=Z(tv)*SCALE;
   for(Point p:hulls[h][r][c])ans=std::min(ans,Z(p.a)*x+Z(p.b)*y);
 }
 assert(ans!=(Z(1)<<125));return floorfp(ans);
}
I invtail(I inv,W m){Z num=Z(inv)*KS,z=(num+m-1)/m;assert(z<INT64_MAX);return I(z);}
int wc(U S,int h,int x,bool incoming){
 int e=0;for(U u=S;u;u&=u-1){int y=ctz(u);e+=incoming?w[y][x]:w[x][y];}
 e+=h*(incoming?w[V][x]:w[x][V]);return e;
}
U words(std::array<int,25> c,int p){
 W den=1;for(int j=0;j<=k;j++){if(c[j]<0)return 0;den*=fact[c[j]];}return U(fact[p]/den);
}
U rankword(const std::vector<int>& q,std::array<int,25> c){
 U r=0;int left=q.size();
 for(int x:q){for(int j=0;j<x;j++)if(c[j]){c[j]--;r+=words(c,left-1);c[j]++;}assert(c[x]>0);c[x]--;left--;}
 return r;
}
void emit(int p,int id,std::array<int,25>& c,int left,int last,U& rank,std::array<U,25>& cursor){
 if(!left){
   int prior=id-(last<k?stride[last]:0);
   auto &m=prof[p-1][prior].append[last];assert(cursor[last]<m.size());m[cursor[last]++]=rank++;return;
 }
 for(int j=0;j<=k;j++)if(c[j]){c[j]--;emit(p,id,c,left-1,j,rank,cursor);c[j]++;}
}
void build(){
 assert(n<=23&&t>=1&&t<n&&t<=12&&V<=n&&V<=16&&k>=1&&amp>=0&&amp<=150&&pairbonus>=0&&pairbonus<=20);
 all=(1u<<V)-1;G=n-V;buildtail();
 int a=0,first=V;for(int j=0;j<k;j++){start.push_back(a);if(cap[j]>1)first=std::min(first,a);for(int x=0;x<cap[j];x++)gr[a++]=j;}assert(a==V);gr[V]=k;
 // Group-constant factors are a gauge. Only within-group differences matter.
 auto raw=[&](int x){return int(amp*std::pow(0.65,std::max(0,x-first))+0.5);};
 for(int x=0;x<V;x++){int end=start[gr[x]]+cap[gr[x]]-1;v[x]=std::max(0,raw(x)-raw(end));}
 v[V]=0;maxw=0;
 for(int x=0;x<=V;x++)for(int y=0;y<=V;y++){
   w[x][y]=v[y]+(x<V&&y<V&&x+1==y&&gr[x]==gr[y]?pairbonus:0);
   maxw=std::max(maxw,w[x][y]);
 }
 maxstep=(t-1)*maxw;maxpow=t*(t-1)/2*maxw;
 pa.resize(maxpow+1);pb.resize(maxpow+1);pa[0]=pb[0]=1;
 for(int e=1;e<=maxpow;e++){pa[e]=pa[e-1]*1023;pb[e]=pb[e-1]*1024;}
 fp.resize(maxstep+1);ip.resize(maxpow+1);
 for(int e=0;e<=maxstep;e++)fp[e]=bound(e,false);
 for(int e=0;e<=maxpow;e++)ip[e]=bound(e,true);
 fact[0]=1;for(int p=1;p<=t;p++)fact[p]=fact[p-1]*p;
 profiles=1;for(int j=0;j<k;j++){stride.push_back(profiles);profiles*=cap[j]+1;}
 for(int p=0;p<=t;p++){prof[p].resize(profiles);base[p].resize(W(1)<<V);}
 for(int id=0;id<profiles;id++){
   std::array<int,25> c{};int s=0;for(int j=0;j<k;j++){c[j]=(id/stride[j])%(cap[j]+1);s+=c[j];}
   for(int p=0;p<=t;p++){int h=p-s;if(h<0||h>G)continue;c[k]=h;auto &q=prof[p][id];q.c=c;q.words=words(c,p);if(p<t){q.append.resize(k+1);q.pre.resize(k+1);}}
 }
 pid.resize(W(1)<<V);
 for(U U0=0;U0<=all;U0++){
   int id=0;for(U u=U0;u;u&=u-1)id+=stride[gr[ctz(u)]];pid[U0]=id;
   for(int p=pc(U0);p<=t;p++){auto z=prof[p][id].words;if(!z)continue;base[p][U0]=sizep[p];sizep[p]+=z;masks[p].push_back(U0);}
 }
 W mapcells=0;
 for(int p=0;p<t;p++)for(int id=0;id<profiles;id++){
   auto &q=prof[p][id];if(!q.words)continue;
   for(int j=0;j<=k;j++)if(q.c[j]<(j==k?G:cap[j])){
     int ni=id+(j<k?stride[j]:0);auto &r=prof[p+1][ni];assert(r.words);
     q.append[j].resize(q.words);mapcells+=q.words;int s=0;for(int z=0;z<j;z++)s+=r.c[z];
     assert((W(r.words)*s)%(p+1)==0);q.pre[j]=W(r.words)*s/(p+1);
   }
 }
 #pragma omp parallel for schedule(dynamic,1)
 for(int id=0;id<profiles;id++)for(int p=1;p<=t;p++){
   auto &q=prof[p][id];if(!q.words)continue;U rank=0;std::array<U,25> cursor{};auto c=q.c;emit(p,id,c,p,-1,rank,cursor);assert(rank==q.words);
   for(int j=0;j<=k;j++)if(q.c[j]){int prior=id-(j<k?stride[j]:0);assert(cursor[j]==prof[p-1][prior].words);}
 }
 for(int p=0;p<=t;p++)f[p].resize(sizep[p]);g.resize(sizep[t]);
 std::cout<<"# config n="<<n<<" t="<<t<<" V="<<V<<" G="<<G<<" sgn="<<sgn<<" A="<<A<<" D="<<D<<" amp="<<amp<<" pair="<<pairbonus<<" groups";
 for(int x:cap)std::cout<<" "<<x;std::cout<<" weights";for(int x=0;x<=V;x++)std::cout<<" "<<v[x];std::cout<<" layers";for(int p=0;p<=t;p++)std::cout<<" "<<sizep[p];
 std::cout<<" mapcells "<<mapcells<<" cellbytes "<<sizeof(Cell)<<std::endl;
}
void init(){
 I maxg=countmode?1:std::max<I>(std::abs(A),std::abs(A-D*t));
 init_scale=I((Z(CAP-2)*SCALE)/(Z(maxg)*invtail(ip[maxpow].hi,globalMin)));assert(init_scale>0);
 for(int p=0;p<=t;p++){
   #pragma omp parallel for schedule(static)
   for(size_t i=0;i<masks[p].size();i++){
     U U0=masks[p][i];int h=p-pc(U0),R=U0==all?(V+(sgn>0?h:0)):ctz(all^U0);
     I z=sgn*(countmode?1:A-D*R);
     // Safe upper exponent, independent of the hidden order and geometry.
     int e=0;std::vector<int> vv;for(U u=U0;u;u&=u-1)vv.push_back(v[ctz(u)]);while((int)vv.size()<p)vv.push_back(0);
     std::sort(vv.begin(),vv.end());for(int j=0;j<p;j++)e+=j*vv[j];
     for(U u=U0&(U0<<1);u;u&=u-1){int y=ctz(u);if(gr[y]==gr[y-1])e+=pairbonus;}
     assert(e<=maxpow);
     I val=md(init_scale*z,z<0?Bounds{0,invtail(ip[e].hi,minK[h])}:Bounds{SCALE,SCALE});assert(val>=-CAP-1&&val<=CAP);
     auto N=prof[p][pid[U0]].words;std::fill_n(f[p].begin()+base[p][U0],N,Cell(val));
   }
 }
}
void atomicmin(Cell &a,Cell b){std::atomic_ref<Cell> r(a);Cell x=r.load(std::memory_order_relaxed);while(b<x&&!r.compare_exchange_weak(x,b,std::memory_order_relaxed)){}}
struct Rate{I num,den;Rate():num(sgn>0?INT64_MAX/4:0),den(1){};void add(I a,I b){
 if(a<=0||b<=0)return;
 if((sgn>0&&Z(a)*den<Z(num)*b)||(sgn<0&&Z(a)*den>Z(num)*b)){num=a;den=b;}
 }void merge(const Rate &r){add(r.num,r.den);}};
I extremum(I slope,int h){assert(0<=h&&h<=G);return h==G?I(h)*slope:std::min<I>(0,I(h)*slope);}
I choose_div(I maxabs){
 Z a=Z(rowbound)*(maxabs+1)*ip[maxstep].hi,b=Z(CAP-3)*SCALE*SCALE;return std::max<I>(1,I((a+b-1)/b));
}
Rate transfer(I div,bool computeRate){
 op.resize(maxstep+1);for(int e=0;e<=maxstep;e++)op[e]=bound(e,true,div);
 std::fill(g.begin(),g.end(),std::numeric_limits<Cell>::max());Rate allrate;
 for(int p=0;p<t;p++){
   #pragma omp parallel
   {
     Rate rr;
     #pragma omp for schedule(dynamic,1)
     for(size_t mi=0;mi<masks[p].size();mi++){
       U S=masks[p][mi],holes=all^S;int h=p-pc(S),id=pid[S],m=0;
       auto &q=prof[p][id];int yy[25],gg[25],ei[25],eo[25],gapv[25];W off[25],out[25];
       const U* nr[25];
       for(U u=holes;u;u&=u-1){
         int x=ctz(u),j=gr[x];U O=S|(1u<<x);
         yy[m]=x;gg[m]=j;ei[m]=wc(S,h,x,true);eo[m]=wc(S,h,x,false);
         U rest=u&(u-1);gapv[m]=(rest?ctz(rest):V)-x;
         off[m]=base[p+1][O];out[m]=off[m]+q.pre[j];nr[m]=q.append[j].data();m++;
       }
       bool tail=h<G;int te=0,to=0;W tf=0,tout=0;const U*tr=nullptr;
       if(tail){te=wc(S,h,V,true);to=wc(S,h,V,false);tf=base[p+1][S];tout=tf+q.pre[k];tr=q.append[k].data();}
       W partial=base[p][S];
       for(U j=0;j<q.words;j++){
         I val[25],s=0;
         for(int i=0;i<m;i++){val[i]=scaled(f[p+1][off[i]+nr[i][j]],fp[ei[i]]);s+=gapv[i]*val[i];}
         assert(te==0);I tv=tail?I(f[p+1][tf+tr[j]]):0,last=m?val[m-1]:0;
         I adj=tadjust(h,last,tv),a=scaled_down(s+adj,op[0]);assert(a>=-CAP-2&&a<=CAP+2);
         if(computeRate)rr.add(sgn*a*div,sgn*I(f[p][partial+j]));
         f[p][partial+j]=Cell(a);
         if(p==t-1){
           I prev=0;
           for(int i=0;i<m;i++){
             I row=s+I(gapv[i])*(prev-val[i]);
             I la=i==m-1?prev:last;
             I z=scaled_down(row+(i==m-1?tadjust(h,la,tv):adj),op[eo[i]]);
             assert(z>=-CAP-2&&z<=CAP+2);
             if(cap[gg[i]]==1)g[out[i]+j]=Cell(z);else atomicmin(g[out[i]+j],Cell(z));
             prev=val[i];
           }
           if(tail){I z=scaled_down(told(h,s,last,tv),op[to]);assert(z>=-CAP-2&&z<=CAP+2);g[tout+j]=Cell(z);}
         }
       }
     }
     #pragma omp critical
     allrate.merge(rr);
   }
 }
 #pragma omp parallel
 {
   Rate rr;
   #pragma omp for nowait
   for(size_t j=0;j<g.size();j++){
     assert(g[j]!=std::numeric_limits<Cell>::max());
     if(computeRate)rr.add(sgn*I(g[j])*div,sgn*I(f[t][j]));
   }
   #pragma omp critical
   allrate.merge(rr);
 }
 f[t].swap(g);return allrate;
}
std::pair<I,I> range(){
 I mn=CAP*10,mx=-CAP*10;
 for(int p=0;p<=t;p++){
   I lo=CAP*10,hi=-CAP*10;
   #pragma omp parallel for reduction(min:lo) reduction(max:hi) schedule(static)
   for(size_t i=0;i<f[p].size();i++){lo=std::min(lo,I(f[p][i]));hi=std::max(hi,I(f[p][i]));}
   mn=std::min(mn,lo);mx=std::max(mx,hi);
 }return {mn,mx};
}
W project(const std::vector<int>& q){
 U U0=0;std::vector<int> z;for(int x:q){z.push_back(x<V?gr[x]:k);if(x<V)U0|=1u<<x;}
 int p=q.size(),id=pid[U0];return base[p][U0]+rankword(z,prof[p][id].c);
}
void selftest(){
 assert(n<=8&&t<=5);std::mt19937 gen(832026);std::vector<Cell> old[15],brute[15];
 for(int p=0;p<=t;p++){for(auto &z:f[p])z=Cell(int(gen()%20001)-10000);old[p]=f[p];brute[p].assign(sizep[p],std::numeric_limits<Cell>::max());}
 I div=3;transfer(div,false);
 U full=(1u<<n)-1;W queues=0;std::vector<int> q;
 std::function<void(U)> walk=[&](U O){
   int p=q.size();queues++;W id=project(q);std::vector<int> S=q;int eo=0;
   if(p==t){int x=S[0];S.erase(S.begin());for(int z:S)eo+=w[x<V?x:V][z<V?z:V];}
   I vis=0,tv=0;Z gn=0;U H=O>>V,HS=0;for(int x:S)if(x>=V)HS|=1u<<(x-V);cpp_int exactnum=0;
   for(int a=0;a<n;a++){
     U vac=(full^O)&((1u<<(a+1))-1);if(!vac)continue;int y=31-__builtin_clz(vac),e=0;
     for(int z:S)e+=w[z<V?z:V][y<V?y:V];
     auto qq=S;qq.push_back(y);I val=old[qq.size()][project(qq)];
     U HN=HS;
     if(y<V)vis+=scaled(val,fp[e]);else{assert(e==0);tv=val;HN|=1u<<(y-V);gn+=tk[HN];}
     exactnum+=cpp_int(val)*pa[e]*pb[maxstep-e]*tk[HN];
   }
   Bounds aa=rb(tk[HS],tk[H]),bb=rb(gn,tk[H]);
   I row=floorfp(Z(vis)*(vis>=0?aa.lo:aa.hi)+Z(tv)*SCALE*(tv>=0?bb.lo:bb.hi));
   I z=scaled_down(row,op[eo]);brute[p][id]=std::min(brute[p][id],Cell(z));
   assert(cpp_int(z)*div*pb[maxstep]*pa[eo]*tk[H]<=exactnum*pb[eo]);
   if(p<t)for(U u=full^O;u;u&=u-1){int x=ctz(u);q.push_back(x);walk(O|(1u<<x));q.pop_back();}
 };
 walk(0);for(int p=0;p<=t;p++)assert(f[p]==brute[p]);
 std::cout<<"SELFTEST PASS literal_queues="<<queues<<std::endl;
}
void parsegroups(const std::string& s){cap.clear();start.clear();stride.clear();V=0;size_t p=0;while(p<s.size()){size_t e=s.find(',',p);int a=std::stoi(s.substr(p,e-p));assert(a>0);cap.push_back(a);V+=a;if(e==std::string::npos)break;p=e+1;}k=cap.size();}
int main(int argc,char **argv){
 if(argc==8&&std::string(argv[1])=="selftest"){
   n=atoi(argv[2]);t=atoi(argv[3]);parsegroups(argv[4]);amp=atoi(argv[5]);tailP=atoi(argv[6]);tailQ=atoi(argv[7]);pairbonus=7;sgn=1;A=1;D=1;countmode=false;build();selftest();return 0;
 }
 assert(argc==12);n=atoi(argv[1]);t=atoi(argv[2]);parsegroups(argv[3]);steps=atoi(argv[4]);sgn=atoi(argv[5]);A=atoi(argv[6]);D=atoi(argv[7]);amp=atoi(argv[8]);pairbonus=atoi(argv[9]);tailP=atoi(argv[10]);tailQ=atoi(argv[11]);countmode=D==0;
 assert(sgn==1||sgn==-1);assert(steps>=1&&A>=0&&D>=0);build();init();auto [mn,mx]=range();
 std::cout<<"# init_scale "<<init_scale<<" min "<<mn<<" max "<<mx<<" empty "<<I(f[0][0])<<std::endl;
 for(int h=1;h<=steps;h++){
   auto s=std::chrono::steady_clock::now();I div=choose_div(std::max(std::abs(mn),std::abs(mx)));bool rate=countmode&&((sgn>0&&mn>0)||(sgn<0&&mx<0));Rate rr=transfer(div,rate);
   std::tie(mn,mx)=range();if(rate)assert(sgn>0?mn>0:mx<0);
   std::cout<<"h "<<h<<" div "<<div<<" min "<<mn<<" max "<<mx<<" empty "<<I(f[0][0])<<" rate "<<(rate?rr.num:0)<<"/"<<(rate?rr.den:1);
   if(rate)std::cout<<" approx "<<std::setprecision(12)<<double(rr.num)/rr.den;
   std::cout<<" sec "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-s).count()<<std::endl;
   if(!countmode&&mn>0&&h>=23)break;
 }
}
