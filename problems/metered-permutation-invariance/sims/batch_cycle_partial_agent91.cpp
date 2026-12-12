#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <functional>
#include <immintrin.h>
#include <vector>
#include <omp.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using u32=uint32_t;using u64=uint64_t;using i64=int64_t;using i128=__int128_t;using boost::multiprecision::cpp_int;
int n,t,B,A,D,sgn,H,mode,start,full,sz[16],bias,initialScale;u64 C[25][25],fall[25][6],stride[16],skipStride[16][16],fibers[16],totalStates;int fac[6]={1,1,2,6,24,120};
vector<u32> subrank,subs[6];
int pc(u32 m){return __builtin_popcount(m);} int lowbit(u32 m){return __builtin_ctz(m);} u32 dep(u32 a,u32 m){return _pdep_u32(a,m);}u32 ext(u32 a,u32 m){return _pext_u32(a,m);}
int gap(u32 occ,int a){u32 m=(full^occ)&~((1u<<(a+1))-1);return (m?lowbit(m):n)-a;}
void print128(i128 z){if(z<0){putchar('-');z=-z;}char s[60];int i=0;do{s[i++]='0'+z%10;z/=10;}while(z);while(i)putchar(s[--i]);}
i64 fl(i64 x,i64 d){return x>=0?x/d:-((-x+d-1)/d);}
void initRanks(){full=(1<<n)-1;for(int m=0;m<=n;m++){C[m][0]=fall[m][0]=1;for(int b=1;b<=m;b++){C[m][b]=C[m][b-1]*(m-b+1)/b;if(b<=5)fall[m][b]=fall[m][b-1]*(m-b+1);}}subrank.resize(full+1);for(u32 m=0;m<=u32(full);m++){int b=pc(m);if(b<=5){subrank[m]=subs[b].size();subs[b].push_back(m);}}
 int m=n-t;u64 z=1;for(int i=B-1;i>=0;i--){stride[i]=z;m+=sz[i];z*=C[m][sz[i]];}totalStates=z;
 for(int slot=0;slot<B;slot++){int m=n-t+sz[slot];u64 z=1;for(int i=B-1;i>=0;i--)if(i!=slot){skipStride[slot][i]=z;m+=sz[i];z*=C[m][sz[i]];}fibers[slot]=z;}
 fprintf(stderr,"n=%d t=%d groups=",n,t);for(int i=0;i<B;i++)fprintf(stderr,"%d,",sz[i]);fprintf(stderr," states=%llu\n",(unsigned long long)totalStates);
}
void fixed(u64 q,int slot,u32* p,u32& avail){u32 mask=full;for(int i=0;i<B;i++)if(i!=slot){int d=q/skipStride[slot][i];q%=skipStride[slot][i];p[i]=dep(subs[sz[i]][d],mask);mask^=p[i];}avail=mask;}
void fiberRanks(int slot,u32* p,u32 avail,u64* ranks){int b=sz[slot],k=n-t+b,K=C[k][b];u64 base=0;u32 mask=full;for(int i=0;i<slot;i++){base+=stride[i]*subrank[ext(p[i],mask)];mask^=p[i];}for(int a=0;a<K;a++){u32 P=dep(subs[b][a],avail),m=mask^P;u64 z=base+stride[slot]*subrank[ext(P,mask)];for(int i=slot+1;i<B;i++){z+=stride[i]*subrank[ext(p[i],m)];m^=p[i];}ranks[a]=z;assert(z<totalStates);}}
// At stage j the new prefix is unordered, and the old suffix is ordered.
// This exploits the fact that new cars do not depart within the active batch.
struct Step{vector<int> in,out;vector<uint8_t> x;int outN;};
struct Split{vector<u32>X,A;vector<int>idx;};
struct Plan{int b,k,d,K,maxN;vector<Step> step;vector<Split>splits;
 int stateIndex(const int* old,int r,u32 A){u32 m=(1<<k)-1;int rank=0;for(int i=0;i<r;i++){int x=old[i];rank=rank*(k-i)+pc(m&((1u<<x)-1));m^=1u<<x;}return rank*C[k-r][pc(A)]+subrank[ext(A,m)];}
 Plan(int b_):b(b_),k(n-t+b),d(n-t+1),K(C[k][b]),maxN(fall[k][b]),step(b+1),splits(b){u32 all=(1u<<k)-1;
 for(int j=b;j>=1;j--){auto &s=step[j];int r=b-j;int old[6];s.outN=j==1?K:fall[k][r+1]*C[k-r-1][j-1];
  function<void(int,u32)> dfs=[&](int i,u32 m){if(i<r){for(u32 u=m;u;u&=u-1){old[i]=lowbit(u);dfs(i+1,m^(u&-u));}return;}int ac=C[k-r][j-1];for(int a=0;a<ac;a++){u32 A=dep(subs[j-1][a],m),D=m^A;int o[6];copy(old,old+r,o+1);for(u32 u=D;u;u&=u-1){int x=lowbit(u);u32 bit=u&-u;o[0]=x;s.x.push_back(x);s.in.push_back(stateIndex(old,r,A|bit));s.out.push_back(j==1?subrank[(all^m)|bit]:stateIndex(o,r+1,A));}}};dfs(0,all);
  assert(s.in.size()==(size_t)fall[k][r+1]*C[k-r-1][j-1]);if(j>1){vector<int> seen(s.outN);for(int o:s.out)seen[o]++;for(int q:seen)assert(q==1);}else{vector<int> seen(K);for(int o:s.out)seen[o]++;for(int q:seen)assert(q==fac[b]);}
 }
 // Intermediate states: r old cars (ordered), b-r newest cars (unordered).
 for(int r=2;r<b;r++){auto &s=splits[r];int j=b-r;for(int x=0;x<int(C[k][r]);x++){u32 X=subs[r][x],M=all^X;int old[6],i=0;for(u32 u=X;u;u&=u-1)old[i++]=lowbit(u);for(int a=0;a<int(C[k-r][j]);a++){u32 A=dep(subs[j][a],M);s.X.push_back(X);s.A.push_back(A);do{s.idx.push_back(stateIndex(old,r,A));}while(next_permutation(old,old+r));}}assert(s.idx.size()==fall[k][r]*C[k-r][j]);}
 }
 template<class Callback>void applyPartial(u32 avail,const i64* input,i64* output,i64* v0,i64* v1,Callback partial)const{int loc[24],l=0;for(u32 u=avail;u;u&=u-1)loc[l++]=lowbit(u);assert(l==k);copy(input,input+K,v0);i64*cur=v0,*next=v1;
 for(int j=b;j>=1;j--){auto&s=step[j];if(j==1)fill(next,next+K,INT64_MAX);for(size_t i=0;i<s.in.size();i+=d){i64 base=0,values[24];int g[24];for(int a=0;a<d;a++){size_t z=i+a;g[a]=(a+1<d?loc[s.x[z+1]]:n)-loc[s.x[z]];values[a]=cur[s.in[z]];base+=g[a]*values[a];}for(int a=0;a<d;a++){i64 val=base+g[a]*((a?values[a-1]:0)-values[a]);int out=s.out[i+a];if(j==1)next[out]=min(next[out],val);else next[out]=val;}}swap(cur,next);int r=b-j+1;if(r>=2&&r<b)partial(r,cur);}copy(cur,cur+K,output);}
 void apply(u32 avail,const i64* input,i64* output,i64* v0,i64* v1)const{applyPartial(avail,input,output,v0,v1,[](int,const i64*){});}
};
// Classical weight of a fixed selected batch, aggregated over its orientations.
// Consecutive runs in the initial vacancy list are independent; interleave them.
vector<u32> runWeight[6];int baseWeight;
void initWeights(){baseWeight=n+1;for(int b=1;b<=5;b++){int m=1;for(int i=0;i<b;i++)m*=baseWeight;runWeight[b].resize(m);int gs[6];function<void(int,int,int)> gdfs=[&](int i,int s,int key){if(i==b){u64 total=0;function<void(int,int,u64)> cdfs=[&](int j,int used,u64 w){if(j==b){if(used==b)total+=w;return;}int lim=j+1-used;u64 pow=1;for(int c=0;c<=lim;c++){cdfs(j+1,used+c,w*C[b-used][c]*pow);pow*=gs[j];}};cdfs(0,0,1);assert(total<=UINT32_MAX);runWeight[b][key]=total;return;}for(int g=1;s+g<=n;g++){gs[i]=g;gdfs(i+1,s+g,key*baseWeight+g);}};gdfs(0,0,0);}}
u64 W(u32 occ,u32 S){int remaining=pc(S),b=0,key=0;u64 w=1;for(u32 u=S;u;u&=u-1){int x=lowbit(u);u32 m=(full^occ)&~((1u<<(x+1))-1);int y=m?lowbit(m):n;key=key*baseWeight+(y-x);b++;if(y==n||!(S>>y&1)){w*=C[remaining][b]*runWeight[b][key];remaining-=b;b=key=0;}}assert(!remaining);return w;}
u64 weight(const u32*p,int oldest,u32 O){u64 w=1;for(int j=0;j<B;j++){int i=(oldest+j)%B;w*=W(O,p[i]);O|=p[i];}return w;}
// A permanently vacant extra site can change a batch factor only if it
// is immediately after a selected site in the initial vacancy list.
void weights(const u32*p,int oldest,u64&w,u64&wsum,bool second){u32 all=0;for(int i=0;i<B;i++)all|=p[i];u32 O=0,touched=0;u64 num[24],den[24];w=1;for(int j=0;j<B;j++){u32 S=p[(oldest+j)%B];u64 f=W(O,S);w*=f;if(second){u32 extra=0;for(u32 u=S;u;u&=u-1){int x=lowbit(u);u32 a=(full^O)&~((1u<<(x+1))-1);if(a&&!(all&(a&-a)))extra|=a&-a;}for(u32 u=extra;u;u&=u-1){int x=lowbit(u);u64 g=W(O|(1u<<x),S);assert(g>=f);if(g==f)continue;if(!(touched>>x&1)){num[x]=g;den[x]=f;touched|=1u<<x;}else{num[x]*=g;den[x]*=f;}}}O|=S;}wsum=0;if(second){wsum=(n-t)*w;for(u32 u=touched;u;u&=u-1){int x=lowbit(u);assert(w%den[x]==0);wsum+=w/den[x]*num[x]-w;}}}
void checkWeights(){for(u32 O=0;O<=u32(full);O++){if(n>9&&O%97)continue;u32 m=full^O;int k=pc(m);for(int b=1;b<=min(4,k);b++)for(int q=0;q<int(C[k][b]);q++){u32 S=dep(subs[b][q],m);if(n>9&&q%23)continue;int p[6],i=0;for(u32 u=S;u;u&=u-1)p[i++]=lowbit(u);u64 total=0;do{u64 w=1;u32 o=O;for(int j=0;j<b;j++){w*=gap(o,p[j]);o|=1u<<p[j];}total+=w;}while(next_permutation(p,p+b));assert(W(O,S)==total);}}fprintf(stderr,"classical run weights PASS\n");}
#ifdef BYTE
using Score=uint8_t;constexpr int WIDTH=255;
#else
using Score=int16_t;constexpr int WIDTH=65520;
#endif
vector<Score> v,oldv;int oldbias;bool cycle;
int get(u64 i){return int(v[i])+bias;}void put(u64 i,int x,int b){
#ifdef BYTE
 assert(x-b>=0&&x-b<=255);
#else
 assert(x-b>=-32760&&x-b<=32760);
#endif
 v[i]=x-b;}
void initializeScores(int&mn,int&mx){mn=INT32_MAX;mx=INT32_MIN;int lo=min(-sgn*A,sgn*(D*t-A)),hi=max(-sgn*A,sgn*(D*t-A));initialScale=mode?WIDTH/2:WIDTH/(hi-lo);if(mode)lo=hi=mode;
#ifdef BYTE
 bias=lo*initialScale;
#else
 bias=(lo+hi)*initialScale/2;
#endif
 v.resize(totalStates);int slot=B-1,b=sz[slot],K=C[n-t+b][b];u64 visited=0;
#pragma omp parallel for reduction(min:mn) reduction(max:mx) reduction(+:visited) schedule(static)
 for(u64 q=0;q<fibers[slot];q++){u32 p[16],m;fixed(q,slot,p,m);u64 ranks[15504];fiberRanks(slot,p,m,ranks);for(int a=0;a<K;a++){u32 S=dep(subs[b][a],m),O=(full^m)|S;int z=initialScale*(mode?mode:sgn*(D*lowbit(full^O)-A));put(ranks[a],z,bias);mn=min(mn,z);mx=max(mx,z);visited++;}}assert(visited==totalStates);fprintf(stderr,"initial rank census PASS, scale=%d\n",initialScale);}
struct Ratio{i64 num,den;};Ratio ratio(int sign){Ratio answer=sign>0?Ratio{INT64_MAX/65520,1}:Ratio{0,1};
#pragma omp parallel
{Ratio r=answer;
#pragma omp for schedule(static)
for(u64 i=0;i<v.size();i++){i64 a=sign*(int(v[i])+bias),b=sign*(int(oldv[i])+oldbias);assert(a>0&&b>0);if((sign>0&&a*r.den<r.num*b)||(sign<0&&a*r.den>r.num*b))r={a,b};}
#pragma omp critical
{if((sign>0&&r.num*answer.den<answer.num*r.den)||(sign<0&&r.num*answer.den>answer.num*r.den))answer=r;}}return answer;}
i128 parts[5];
void pass(int slot,const Plan& plan,i64 d,int newbias,bool dot,bool dot1,bool mass,int&mn,int&mx,i128&z0,i128&z1){mn=INT32_MAX;mx=INT32_MIN;z0=z1=0;fill(parts,parts+5,0);u64 visited=0;int K=plan.K,b=plan.b;bool pd=dot&&d&&getenv("PARTIAL");
#pragma omp parallel
{int lo=INT32_MAX,hi=INT32_MIN;i128 s0=0,s1=0,ps[5]={};u64 vv=0;vector<i64>f(K),out(K),v0(plan.maxN),v1(plan.maxN);vector<u64> ranks(K);
#pragma omp for schedule(static)
for(u64 q=0;q<fibers[slot];q++){u32 p[16],m;fixed(q,slot,p,m);fiberRanks(slot,p,m,ranks.data());u64 base=1,extra[24]={},exsum=0;u32 U=full^m;if(dot){base=1;u32 O=0;for(int j=1;j<B;j++){u32 S=p[(slot+j)%B];base*=W(O,S);O|=S;}assert(O==U);if(dot1){for(u32 u=m;u;u&=u-1){int x=lowbit(u);u32 O=1u<<x;u64 w=1;for(int j=1;j<B;j++){u32 S=p[(slot+j)%B];w*=W(O,S);O|=S;}extra[x]=w;exsum+=w;}}}
 for(int a=0;a<K;a++){f[a]=mass?1:get(ranks[a]);if(dot){u32 S=dep(subs[b][a],m);u64 w=W(U,S),w0=base*w,w1=0;if(dot1){u64 z=exsum;for(u32 u=S;u;u&=u-1)z-=extra[lowbit(u)];w1=z*w;for(u32 u=S;u;u&=u-1){int x=lowbit(u);u32 v=m&~((1u<<(x+1))-1);if(v&&!(S&(v&-v))){int y=lowbit(v);u64 wnew=W(U|(1u<<y),S);assert(wnew>=w);w1+=extra[y]*(wnew-w);}}}s0+=(i128)w0*f[a];if(dot1)s1+=(i128)w1*f[a];}}vv+=K;if(d){if(pd){plan.applyPartial(m,f.data(),out.data(),v0.data(),v1.data(),[&](int r,const i64*cur){const auto&s=plan.splits[r];u32 previous=UINT32_MAX,O=0;u64 base=0;for(size_t z=0;z<s.X.size();z++){u32 X=dep(s.X[z],m),A=dep(s.A[z],m);if(X!=previous){previous=X;O=X;base=W(0,X);for(int j=1;j<B;j++){u32 S=p[(slot+j)%B];base*=W(O,S);O|=S;}}u64 w=base*W(O,A);i64 val=INT64_MAX;for(int j=0;j<fac[r];j++)val=min(val,cur[s.idx[z*fac[r]+j]]);ps[r]+=(i128)w*val;}});}else plan.apply(m,f.data(),out.data(),v0.data(),v1.data());for(int a=0;a<K;a++){int z=fl(out[a],d);put(ranks[a],z,newbias);lo=min(lo,z);hi=max(hi,z);}}}
#pragma omp critical
{mn=min(mn,lo);mx=max(mx,hi);z0+=s0;z1+=s1;for(int r=2;r<b;r++)parts[r]+=ps[r];visited+=vv;}}assert(visited==totalStates);}
void checkPlan(const Plan& P){int b=P.b,k=P.k,K=P.K;vector<i64>f(K),out(K),ref(K),v0(P.maxN),v1(P.maxN);for(int a=0;a<K;a++)f[a]=(719*a+131)%317-158;int tests=0;for(int i=0;i<int(C[n][k]);i+=max(1,int(C[n][k])/13)){u32 m=0;int left=k,rank=i;for(int z=n-1;z>=0&&left;z--)if(rank>=int(C[z][left])){m|=1u<<z;rank-=C[z][left];left--;}assert(pc(m)==k&&rank==0);u32 O=full^m;P.apply(m,f.data(),out.data(),v0.data(),v1.data());for(int a=0;a<K;a++){u32 S=dep(subs[b][a],m);int old[6],j=0;for(u32 u=S;u;u&=u-1)old[j++]=lowbit(u);i64 best=INT64_MAX;do{function<i64(int,u32,u32)> dfs=[&](int h,u32 occ,u32 news)->i64{if(h==b)return f[subrank[ext(news,m)]];i64 z=0;for(u32 u=full^occ;u;u&=u-1){int x=lowbit(u);z+=gap(occ,x)*dfs(h+1,(occ|(1u<<x))^(1u<<old[h]),news|(1u<<x));}return z;};best=min(best,dfs(0,O|S,0));}while(next_permutation(old,old+b));assert(out[a]==best);}tests++;}fprintf(stderr,"literal %d-arrival fiber PASS (%d geometries)\n",b,tests);}
int main(int argc,char**argv){if(argc<9)return 1;n=atoi(argv[1]);A=atoi(argv[2]);D=atoi(argv[3]);sgn=atoi(argv[4]);H=atoi(argv[5]);start=atoi(argv[6]);mode=atoi(argv[7]);cycle=atoi(argv[8]);assert(n<=20&&n>=2&&D>0&&A>=0&&A<D*n&&abs(sgn)==1&&abs(mode)<=1);for(int i=9;i<argc;i++){sz[B]=atoi(argv[i]);assert(sz[B]>=1&&sz[B]<=4);t+=sz[B++];}assert(t<n&&t<=10&&B>0);initRanks();initWeights();vector<Plan*>plans(5);for(int i=0;i<B;i++)if(!plans[sz[i]])plans[sz[i]]=new Plan(sz[i]);if(getenv("CHECK")){checkWeights();for(auto p:plans)if(p)checkPlan(*p);}int mn,mx,lo,hi;initializeScores(mn,mx);int slot=B-1;i128 z0,z1;if(getenv("MASS")){pass(slot,*plans[sz[slot]],0,0,true,true,true,lo,hi,z0,z1);i128 m0=n+1-t,m1=n-t;for(int i=0;i<t-1;i++)m0*=n+1;for(int i=0;i<t;i++)m1*=n+1;assert(z0==m0&&z1==m1);fprintf(stderr,"classical masses PASS\n");}cpp_int prod=1,dl=1,nl=1,cycprod=1;if(cycle){assert(mode);oldv=v;oldbias=bias;}
 for(int h=0;h<=H;){int b=sz[slot];i64 rate=1;for(int i=0;i<b;i++)rate*=n;i64 low=rate*min(mn,0),high=rate*max(mx,0),d=max<i64>(1,(high-low+WIDTH-2)/(WIDTH-1));int a=fl(low,d),bb=fl(high,d);assert(bb-a<=WIDTH);int newbias;
#ifdef BYTE
 newbias=a;
#else
 newbias=(a+bb)/2;
#endif
 bool cert=!cycle&&mode&&h>0&&(mode>0?mn*prod*dl>=initialScale*nl:(-mn)*prod*dl<=initialScale*nl);Ratio rat{0,1};bool cyc_cert=false;if(cycle&&h>0&&h%t==0){rat=ratio(mode);cpp_int lhs=cycprod*rat.num,rhs=rat.den;for(int z=0;z<t;z++){lhs*=D;rhs*=D*n-A;}cyc_cert=(h-t>=start)&&(mode>0?lhs>=rhs:lhs<=rhs);oldv=v;oldbias=bias;cycprod=1;}bool stop=h+b>H||(!mode&&(mn>0||mx<0))||cert||cyc_cert,dot=h>=start&&start>=0,dot1=dot&&getenv("DOT1");pass(slot,*plans[b],stop?0:d,newbias,dot,dot1,false,lo,hi,z0,z1);printf("h=%d m=%d min=%d max=%d dot0=",h,t+h,mn,mx);if(dot)print128(z0);else printf("NA");printf(" dot1=");if(dot1)print128(z1);else printf("NA");for(int r=2;r<=3;r++){printf(" part%d=",r);if(dot&&!stop&&getenv("PARTIAL")&&r<b)print128(parts[r]);else printf("NA");}printf(" divisor=%lld block_cert=%d ratio_num=%lld ratio_den=%lld cyc_cert=%d\n",(long long)d,(int)cert,(long long)rat.num,(long long)rat.den,(int)cyc_cert);fflush(stdout);if(stop)break;prod*=d;cycprod*=d;for(int j=0;j<b;j++){dl*=D;nl*=D*n-A;}h+=b;mn=lo;mx=hi;bias=newbias;slot=(slot+B-1)%B;}
}
