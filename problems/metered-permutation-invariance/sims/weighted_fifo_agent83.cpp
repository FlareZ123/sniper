// Weighted FIFO quotient with exact occupancy and ages of the first L sites.
// Agent83, #4208. All arithmetic in certificate mode is directed integer arithmetic.
// Reversed sites; a preference parks at the greatest available site <= preference.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <limits>
#include <numeric>
#include <random>
#include <string>
#include <vector>
#include <atomic>
#include <chrono>
#include <boost/multiprecision/cpp_int.hpp>
#include <omp.h>
using U=uint32_t; using W=uint64_t; using I=int64_t; using Z=__int128_t;
using boost::multiprecision::cpp_int;
constexpr int FP=30; constexpr I SCALE=I(1)<<FP, CAP=I(1)<<25;
constexpr W MSCALE=W(1)<<20;
struct Bounds { I lo,hi; };
int n,t,L,sgn,A,D,steps,amp,pairbonus; bool countmode,dodot;
U full,lowmask; int w[25][25],v[25],maxw,maxpow,maxstep;
std::vector<cpp_int> pa,pb;
std::vector<Bounds> forwardp,inversep,outp;
std::vector<U> masks[25];
std::vector<W> base; W sizes[25]{};
std::vector<U> codes[25][8]; std::vector<int> rankcode[25][8];
std::vector<int> newmap[8][9],oldmap[8][9];
std::vector<int32_t> f,g;
std::vector<W> ml,mh;
I init_scale;
int pc(U x){return __builtin_popcount(x);}
int ctz(U x){assert(x);return __builtin_ctz(x);}
int gap(int y,U holes){U z=holes&~((1u<<(y+1))-1);return (z?ctz(z):n)-y;}
std::string str(Z x){if(!x)return "0";bool neg=x<0;__uint128_t z=neg?-x:x;std::string s;while(z){s.push_back('0'+z%10);z/=10;}if(neg)s.push_back('-');std::reverse(s.begin(),s.end());return s;}
Bounds bound(int e,bool inv,I div=1){
  assert(e>=0&&e<=maxpow&&div>0);
  cpp_int num=(inv?pb[e]:pa[e])*SCALE, den=(inv?pa[e]:pb[e])*div;
  cpp_int q=num/den, r=num%den;
  assert(q>=0&&q<cpp_int(std::numeric_limits<I>::max()-1));
  I lo=q.convert_to<I>();return {lo,lo+(r!=0)};
}
I md(I x,Bounds b){Z z=Z(x)*(x>=0?b.lo:b.hi);return z>=0?I(z>>FP):-I((-z+SCALE-1)>>FP);}
W massmul(W x,Bounds b,bool upper,int k){
  Z z=Z(x)*(upper?b.hi:b.lo)*k;
  if(upper)z+=SCALE-1;
  z>>=FP;assert(z>=0&&z<=std::numeric_limits<W>::max());return W(z);
}
int weight(U S,int y,bool incoming){
 int e=0;for(U u=S;u;u&=u-1){int z=ctz(u);e+=incoming?w[z][y]:w[y][z];}return e;
}
U ins(U code,int k,int a){U m=(1u<<(4*k))-1;return (code&m)|(U(a)<<(4*k))|((code&~m)<<4);}
U erase_age(U code,int k){U m=(1u<<(4*k))-1;return (code&m)|((code>>(4*(k+1)))<<(4*k));}
U inc(U code,int b){for(int i=0;i<b;i++)code+=1u<<(4*i);return code;}
int rk(int p,int b,U code){
 // Rank by the order of the unused age symbols. No dependence on site labels.
 int r=0;U unused=(1u<<p)-1;
 for(int i=0;i<b;i++){int a=(code>>(4*i))&15;assert(unused&(1u<<a));r=r*(p-i)+pc(unused&((1u<<a)-1));unused^=1u<<a;}return r;
}
void enumerate_codes(int p,int b,U unused,U code,int j){
 if(j==b){assert((int)codes[p][b].size()==rk(p,b,code));codes[p][b].push_back(code);return;}
 for(U u=unused;u;u&=u-1){int a=ctz(u);enumerate_codes(p,b,unused^(1u<<a),code|(U(a)<<(4*j)),j+1);}
}
void build(){
 assert(n<=23&&n>t&&t<=12&&t>=1&&L>=0&&L<=5&&L<=n&&amp>=0&&amp<=60&&pairbonus>=0&&pairbonus<=20);
 full=(1u<<n)-1;lowmask=(1u<<L)-1;
 // Weight b^(sum_{i<j} w(q_i,q_j)), b=1023/1024.
 // Pure ramp on untracked sites; optional nonnegative adjacent-order interaction.
 double a=amp;
 for(int y=0;y<n;y++){v[y]=y<L?0:int(a+0.5);if(y>=L)a*=0.5;}
 maxw=0;for(int x=0;x<n;x++)for(int y=0;y<n;y++){
   w[x][y]=v[y]+((y>=L&&x+1==y)?pairbonus:0);
   maxw=std::max(maxw,w[x][y]);
 }
 maxstep=(t-1)*maxw;maxpow=t*(t-1)/2*maxw;
 pa.resize(maxpow+1);pb.resize(maxpow+1);pa[0]=pb[0]=1;
 for(int e=1;e<=maxpow;e++){pa[e]=pa[e-1]*1023;pb[e]=pb[e-1]*1024;}
 forwardp.resize(maxstep+1);inversep.resize(maxpow+1);
 for(int e=0;e<=maxstep;e++)forwardp[e]=bound(e,false);
 // Avoid computing huge inverse bounds that never occur. With these CLI bounds,
 // even the coarse maximum exponent is below 5280, giving inverse <175.
 for(int e=0;e<=maxpow;e++)inversep[e]=bound(e,true);
 base.assign(W(1)<<n,0);
 for(int p=0;p<=t;p++)for(int b=0;b<=std::min(p,L);b++)enumerate_codes(p,b,(1u<<p)-1,0,0);
 for(U O=0;O<=full;O++){int p=pc(O);if(p>t)continue;int b=pc(O&lowmask);base[O]=sizes[p];sizes[p]+=codes[p][b].size();masks[p].push_back(O);}
 for(int b=0;b<=std::min(t-1,L);b++)for(int k=0;k<=b+1;k++){
   if(k<=b&&b==L)continue;
   for(U c:codes[t-1][b]){
     U nc=k==b+1?c:ins(c,k,t-1);
     U oc=k==b+1?inc(c,b):ins(inc(c,b),k,0);
     int nb=b+(k<=b);
     newmap[b][k].push_back(rk(t,nb,nc));oldmap[b][k].push_back(rk(t,nb,oc));
   }
 }
 assert(sizes[t]<W(std::numeric_limits<int64_t>::max()));
 f.resize(sizes[t]);g.resize(sizes[t]);
 std::cout<<"# config n="<<n<<" t="<<t<<" L="<<L<<" sign="<<sgn<<" A="<<A<<" D="<<D<<" amp="<<amp<<" pair="<<pairbonus<<" count="<<countmode<<" states="<<sizes[t]<<" layers";
 for(int p=0;p<=t;p++)std::cout<<" "<<sizes[p];
 std::cout<<" weights";for(int y=0;y<n;y++)std::cout<<" "<<v[y];std::cout<<std::endl;
}
std::pair<int,int> extremes(U O,U code){
 int emin=0,emax=0;U ages=(1u<<t)-1;
 std::vector<int> hi;int j=0;
 for(U u=O;u;u&=u-1){int y=ctz(u);if(y<L){int a=(code>>(4*j++))&15;emin+=a*v[y];emax+=a*v[y];ages^=1u<<a;}else hi.push_back(v[y]);}
 std::sort(hi.begin(),hi.end(),std::greater<int>());
 std::vector<int> ai;for(U u=ages;u;u&=u-1)ai.push_back(ctz(u));assert(ai.size()==hi.size());
 for(size_t i=0;i<hi.size();i++){emin+=hi[i]*ai[i];emax+=hi[i]*ai[hi.size()-1-i];}
 // Every optional adjacent ordered-pair contribution is either 0 or pairbonus.
 int adjacent=pc(O&(O<<1)&~lowmask);
 emax+=adjacent*pairbonus;
 assert(emin>=0&&emax>=emin&&emax<=maxpow);return {emin,emax};
}
void init(){
 I maxg=countmode?1:std::max<I>(std::abs(A),std::abs(A-D*t));
 I maxinverse=inversep[maxpow].hi;
 init_scale=I((Z(CAP)*SCALE)/(Z(maxg)*maxinverse));assert(init_scale>0);
 #pragma omp parallel for schedule(static)
 for(size_t z=0;z<masks[t].size();z++){
   U O=masks[t][z];int b=pc(O&lowmask);I val=sgn*(countmode?1:A-D*ctz(full^O));
   for(size_t i=0;i<codes[t][b].size();i++){
     auto [emin,emax]=extremes(O,codes[t][b][i]);
     I a=md(init_scale*val,inversep[val>=0?emin:emax]);assert(a>=-CAP-1&&a<=CAP);
     f[base[O]+i]=int32_t(a);
   }
 }
}
void atomicmin(int32_t& a,int32_t b){
 std::atomic_ref<int32_t> ar(a);int32_t x=ar.load(std::memory_order_relaxed);
 while(b<x&&!ar.compare_exchange_weak(x,b,std::memory_order_relaxed)){}
}
I choose_div(I maxabs){
 // forward factors <=1; |rounded input| <= maxabs+1. Outgoing factor
 // bounded by inversep[maxstep].hi / SCALE.
 Z u=Z(n)*(maxabs+1)*inversep[maxstep].hi, v=Z(CAP-2)*SCALE;
 return std::max<I>(1,I((u+v-1)/v));
}
void transfer(I div){
 outp.resize(maxstep+1);for(int e=0;e<=maxstep;e++)outp[e]=bound(e,true,div);
 std::fill(g.begin(),g.end(),std::numeric_limits<int32_t>::max());
 #pragma omp parallel for schedule(dynamic,128)
 for(size_t z=0;z<masks[t-1].size();z++){
   U S=masks[t-1][z], holes=full^S, l=S&lowmask;
   int b=pc(l),m=0;
   int y[25],gapv[25],ei[25],eo[25],k[25];W off[25];
   const int *nm[25],*om[25];
   for(U u=holes;u;u&=u-1){
     int x=ctz(u);y[m]=x;gapv[m]=gap(x,holes);ei[m]=weight(S,x,true);eo[m]=weight(S,x,false);
     off[m]=base[S|(1u<<x)];k[m]=x<L?pc(l&((1u<<x)-1)):b+1;
     nm[m]=newmap[b][k[m]].data();om[m]=oldmap[b][k[m]].data();m++;
   }
   for(size_t j=0;j<codes[t-1][b].size();j++){
     I val[25],sum=0;
     for(int i=0;i<m;i++){val[i]=md(f[off[i]+nm[i][j]],forwardp[ei[i]]);sum+=gapv[i]*val[i];}
     I prev=0;
     for(int i=0;i<m;i++){
       I row=sum+gapv[i]*(prev-val[i]);prev=val[i];
       I a=md(row,outp[eo[i]]);assert(a>=-CAP-2&&a<=CAP+2);
       W id=off[i]+om[i][j];
       if(y[i]<L)g[id]=int32_t(a); // age zero identifies a unique departing low site
       else atomicmin(g[id],int32_t(a)); // age zero is an untracked high site
     }
   }
 }
 #pragma omp parallel for schedule(static)
 for(size_t j=0;j<g.size();j++)assert(g[j]!=std::numeric_limits<int32_t>::max());
}
void masses(){
 std::vector<W> lo(1,MSCALE),hi(1,MSCALE);
 for(int p=1;p<=t;p++){
   std::vector<W> nl(sizes[p]),nh(sizes[p]);
   #pragma omp parallel for schedule(dynamic,128)
   for(size_t z=0;z<masks[p].size();z++){
     U O=masks[p][z],l=O&lowmask;int b=pc(l);
     int gy[25],ey[25];W off[25];for(U u=O;u;u&=u-1){
       int y=ctz(u);U S=O^(1u<<y);gy[y]=gap(y,full^S);ey[y]=weight(S,y,true);off[y]=base[S];
     }
     for(size_t j=0;j<codes[p][b].size();j++){
       U code=codes[p][b][j],last=0;int k=0,lastk=-1;
       for(U u=l;u;u&=u-1,k++)if(int((code>>(4*k))&15)==p-1){last=1u<<ctz(u);lastk=k;break;}
       U candidates=last?last:(O&~lowmask);
       W a=0,c=0;
       for(U u=candidates;u;u&=u-1){
         int y=ctz(u);U prevcode=last?erase_age(code,lastk):code;
         W id=off[y]+rk(p-1,b-(last!=0),prevcode);
         W aa=massmul(lo[id],forwardp[ey[y]],false,gy[y]),cc=massmul(hi[id],forwardp[ey[y]],true,gy[y]);
         assert(a<=UINT64_MAX-aa&&c<=UINT64_MAX-cc);a+=aa;c+=cc;
       }
       assert(a<=c&&c>0);nl[base[O]+j]=a;nh[base[O]+j]=c;
     }
   }
   lo.swap(nl);hi.swap(nh);
 }
 ml.swap(lo);mh.swap(hi);Z sl=0,sh=0;for(size_t i=0;i<ml.size();i++){sl+=ml[i];sh+=mh[i];}
 std::cout<<"# mass interval "<<str(sl)<<" "<<str(sh)<<" scale "<<MSCALE<<std::endl;
}
Z dot(){
 Z ans=0;
 #pragma omp parallel for reduction(+:ans) schedule(static)
 for(size_t j=0;j<f.size();j++)ans+=Z(f[j])*(f[j]>=0?ml[j]:mh[j]);
 return ans;
}
std::pair<I,I> range(const std::vector<int32_t>& a){
 I mn=CAP*10,mx=-CAP*10;
 #pragma omp parallel for reduction(min:mn) reduction(max:mx)
 for(size_t i=0;i<a.size();i++){mn=std::min(mn,I(a[i]));mx=std::max(mx,I(a[i]));}
 return {mn,mx};
}
void ratio(I div,I &num,I &den){
 // Greatest lower Collatz quotient for positive f; least upper for negative f.
 // With both same signs, numerator and denominator below are positive integers.
 num=sgn>0?INT64_MAX/4:0;den=1;
 #pragma omp parallel
 {
   I a=sgn>0?INT64_MAX/4:0,b=1;
   #pragma omp for nowait
   for(size_t j=0;j<f.size();j++){
     I x=sgn*I(g[j])*div,y=sgn*I(f[j]);assert(x>0&&y>0);
     if((sgn>0&&Z(x)*b<Z(a)*y)||(sgn<0&&Z(x)*b>Z(a)*y)){a=x;b=y;}
   }
   #pragma omp critical
   if((sgn>0&&Z(a)*den<Z(num)*b)||(sgn<0&&Z(a)*den>Z(num)*b)){num=a;den=b;}
 }
}
W project(const std::vector<int>& q){
 U O=0,code=0;int ages[25];for(size_t j=0;j<q.size();j++){O|=1u<<q[j];ages[q[j]]=j;}
 int b=0;for(U u=O&lowmask;u;u&=u-1)code|=U(ages[ctz(u)])<<(4*b++);
 return base[O]+rk(q.size(),b,code);
}
void selftest(){
 assert(n<=8&&t<=5);std::mt19937 gen(832026);
 for(auto &z:f)z=int(gen()%20001)-10000;
 I div=3;transfer(div);
 std::vector<int32_t> brute(f.size(),INT32_MAX);std::vector<cpp_int> exactm(f.size());
 std::vector<int> q;W queues=0;
 std::function<void(U)> walk=[&](U O){
   if((int)q.size()<t){for(U u=full^O;u;u&=u-1){int y=ctz(u);q.push_back(y);walk(O|(1u<<y));q.pop_back();}return;}
   queues++;W id=project(q);int x=q[0];U S=O^(1u<<x),holes=full^O;
   std::vector<int> qq(q.begin()+1,q.end());qq.push_back(0);
   I sum=0;cpp_int exactnum=0;
   // Direct literal preferences, not the frozen-survivor row correction.
   for(int a=0;a<n;a++){
     U allowed=holes&((1u<<(a+1))-1);if(!allowed)continue;
     int y=31-__builtin_clz(allowed);qq.back()=y;I val=f[project(qq)];
     int e=weight(S,y,true);sum+=md(val,forwardp[e]);
     exactnum+=cpp_int(val)*pa[e]*pb[maxstep-e];
   }
   int eo=weight(S,x,false);I got=md(sum,outp[eo]);brute[id]=std::min(brute[id],int32_t(got));
   // Verify the exact rational inequality before taking the minimum.
   assert(cpp_int(got)*div*pb[maxstep]*pa[eo]<=exactnum*pb[eo]);
   // Independent exact weighted prefix mass, common denominator pb[maxpow].
   U occ=0;W multiplicity=1;int exp=0;
   for(int y:q){multiplicity*=gap(y,full^occ);exp+=weight(occ,y,true);occ|=1u<<y;}
   exactm[id]+=cpp_int(multiplicity)*pa[exp]*pb[maxpow-exp];
 };
 walk(0);assert(brute==g);masses();
 for(size_t j=0;j<ml.size();j++){cpp_int z=exactm[j]*MSCALE;assert(cpp_int(ml[j])*pb[maxpow]<=z&&z<=cpp_int(mh[j])*pb[maxpow]);}
 std::cout<<"SELFTEST PASS literal_queues="<<queues<<" projected="<<f.size()<<std::endl;
}
int main(int argc,char **argv){
 if(argc==2&&std::string(argv[1])=="selftest"){
   n=7;t=4;L=2;sgn=1;A=1;D=1;amp=16;pairbonus=7;countmode=false;build();selftest();return 0;
 }
 assert(argc==11);n=atoi(argv[1]);t=atoi(argv[2]);L=atoi(argv[3]);steps=atoi(argv[4]);sgn=atoi(argv[5]);A=atoi(argv[6]);D=atoi(argv[7]);amp=atoi(argv[8]);pairbonus=atoi(argv[9]);dodot=atoi(argv[10]);countmode=D==0;
 assert(sgn==1||sgn==-1);assert(steps>=1&&A>=0&&D>=0);build();init();if(dodot)masses();
 auto [mn,mx]=range(f);std::cout<<"# init_scale "<<init_scale<<" min "<<mn<<" max "<<mx<<" dot "<<(dodot?str(dot()):"-")<<std::endl;
 for(int h=1;h<=steps;h++){
   auto start=std::chrono::steady_clock::now();I div=choose_div(std::max(std::abs(mn),std::abs(mx)));transfer(div);
   auto [mi,ma]=range(g);I num=0,den=1;
   if(countmode&&((sgn>0&&mn>0&&mi>0)||(sgn<0&&mx<0&&ma<0)))ratio(div,num,den);
   f.swap(g);mn=mi;mx=ma;
   std::cout<<"h "<<h<<" div "<<div<<" min "<<mn<<" max "<<mx<<" dot "<<(dodot?str(dot()):"-")<<" rate "<<num<<"/"<<den;
   if(num)std::cout<<" approx "<<std::setprecision(12)<<double(num)/den;
   std::cout<<" sec "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<std::endl;
   if(!countmode&&mn>0)break;
 }
}
