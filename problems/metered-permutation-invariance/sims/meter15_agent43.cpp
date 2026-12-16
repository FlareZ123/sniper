#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <functional>
#include <immintrin.h>
#include <iostream>
#include <numeric>
#include <vector>
#include <omp.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using I=int64_t; using U=uint64_t; using Q=uint32_t; using Z=__int128_t; using boost::multiprecision::cpp_int;
int n,t,B,signum,nb[12]; Q ALL; U C[22][22],P[22][22],stride[12],skip[12][12],nf[12],N; int fact[9]={1,1,2,6,24,120,720,5040,40320};
vector<Q> comb[9]; vector<int> ranksub; vector<int32_t> v;
int pop(Q x){return __builtin_popcount(x);} int first(Q x){assert(x);return __builtin_ctz(x);} Q low(Q x){return x&-x;} Q dep(Q x,Q m){return _pdep_u32(x,m);} Q ext(Q x,Q m){return _pext_u32(x,m);} int gap(Q occupied,int y){Q a=(ALL^occupied)&~((1u<<(y+1))-1);return (a?first(a):n)-y;}
I fl(I x,I d){assert(d>0);return x>=0?x/d:-((-x+d-1)/d);} void pz(Z x){if(x<0){putchar('-');x=-x;} char a[64];int i=0;do{a[i++]='0'+x%10;x/=10;}while(x);while(i)putchar(a[--i]);}
void setup(){ALL=(1u<<n)-1;for(int a=0;a<=n;a++){C[a][0]=P[a][0]=1;for(int b=1;b<=a;b++){C[a][b]=C[a][b-1]*(a-b+1)/b;P[a][b]=P[a][b-1]*(a-b+1);}}ranksub.resize(ALL+1,-1);for(Q s=0;s<=ALL;s++)if(pop(s)<=8){int b=pop(s);ranksub[s]=comb[b].size();comb[b].push_back(s);}int a=n-t;N=1;for(int i=B-1;i>=0;i--){stride[i]=N;N*=C[a+=nb[i]][nb[i]];}for(int k=0;k<B;k++){a=n-t+nb[k];U z=1;for(int i=B-1;i>=0;i--)if(i!=k){skip[k][i]=z;z*=C[a+=nb[i]][nb[i]];}nf[k]=z;assert(nf[k]*C[n-t+nb[k]][nb[k]]==N);}fprintf(stderr,"n=%d t=%d N=%llu groups=",n,t,(unsigned long long)N);for(int i=0;i<B;i++)fprintf(stderr,"%d,",nb[i]);fprintf(stderr,"\n");}
void fixed(U idx,int k,Q* m,Q& a){a=ALL;for(int i=0;i<B;i++)if(i!=k){int j=idx/skip[k][i];idx%=skip[k][i];m[i]=dep(comb[nb[i]][j],a);a^=m[i];}assert(idx==0);}
void ranks(int k,Q* m,Q a,U* out){int b=nb[k],K=C[n-t+b][b];Q avail=ALL;U base=0;for(int i=0;i<k;i++){base+=stride[i]*ranksub[ext(m[i],avail)];avail^=m[i];}for(int j=0;j<K;j++){Q s=dep(comb[b][j],a),rem=avail^s;U z=base+stride[k]*ranksub[ext(s,avail)];for(int i=k+1;i<B;i++){z+=stride[i]*ranksub[ext(m[i],rem)];rem^=m[i];}out[j]=z;assert(z<N);}}
// A fiber DP indexed by an ordered old suffix and an unordered new prefix.
struct Step{vector<int> in,out;vector<uint8_t> pos;int dest;};
struct Split{Q oldset,newset;vector<int> idx;};
struct Plan{int b,k,K,d,M;vector<Step> steps;vector<vector<Split>> parts;
 int id(const int* o,int r,Q A){Q m=(1u<<k)-1;int z=0;for(int i=0;i<r;i++){z=z*(k-i)+pop(m&((1u<<o[i])-1));m^=1u<<o[i];}return z*C[k-r][pop(A)]+ranksub[ext(A,m)];}
 Plan(int b):b(b),k(n-t+b),K(C[k][b]),d(n-t+1),M(P[k][b]),steps(b+1),parts(b){Q all=(1u<<k)-1;
  for(int r=1;r<=b;r++){auto &s=steps[r];s.dest=r==b?K:P[k][r]*C[k-r][b-r];int o[8];function<void(int,Q)> rec=[&](int i,Q m){if(i<r-1){for(Q u=m;u;u^=low(u)){o[i]=first(u);rec(i+1,m^low(u));}return;}for(int j=0;j<(int)C[pop(m)][b-r];j++){Q A=dep(comb[b-r][j],m),D=m^A;int oo[8];copy(o,o+r-1,oo+1);for(Q u=D;u;u^=low(u)){int x=first(u);oo[0]=x;s.pos.push_back(x);s.in.push_back(id(o,r-1,A|low(u)));s.out.push_back(r==b?ranksub[(all^m)|low(u)]:id(oo,r,A));}}};rec(0,all);assert(s.in.size()==P[k][r]*C[k-r][b-r]);vector<int> seen(s.dest);for(int j:s.out)seen[j]++;for(int q:seen)assert(q==(r==b?fact[b]:1));}
  for(int r=1;r<b;r++){for(int j=0;j<(int)C[k][r];j++){Q X=comb[r][j],m=all^X;int o[8],z=0;for(Q u=X;u;u^=low(u))o[z++]=first(u);for(int l=0;l<(int)C[k-r][b-r];l++){Q A=dep(comb[b-r][l],m);Split s{X,A,{}};do{s.idx.push_back(id(o,r,A));}while(next_permutation(o,o+r));parts[r].push_back(move(s));}}}
 }
 template<class F> void apply(Q a,const I* f,I* g,I* x,I* y,F part)const{int loc[22],l=0;for(Q u=a;u;u^=low(u))loc[l++]=first(u);assert(l==k);copy(f,f+K,x);for(int r=1;r<=b;r++){const auto&s=steps[r];if(r==b)fill(y,y+K,INT64_MAX);for(size_t j=0;j<s.in.size();j+=d){I base=0,z[22];int gg[22];for(int i=0;i<d;i++){z[i]=x[s.in[j+i]];gg[i]=(i+1<d?loc[s.pos[j+i+1]]:n)-loc[s.pos[j+i]];base+=gg[i]*z[i];}for(int i=0;i<d;i++){I val=base+gg[i]*((i?z[i-1]:0)-z[i]);int p=s.out[j+i];if(r==b)y[p]=min(y[p],val);else y[p]=val;}}swap(x,y);if(r<b)part(r,x);}copy(x,x+K,g);}
};
// W(O,S), precomputed for every disjoint O,S of size <=max batch.
// This implementation directly enumerates the at most b! classical orders.
vector<vector<uint32_t>> WT;int bmax;
void initW(){WT.resize(ALL+1);for(int i=0;i<B;i++)bmax=max(bmax,nb[i]);
#pragma omp parallel for schedule(dynamic,64)
 for(int ss=1;ss<=(int)ALL;ss++){Q S=ss;int b=pop(S);if(b>bmax)continue;Q m=ALL^S;int z=1<<pop(m);WT[S].resize(z);int p[8],j=0;for(Q u=S;u;u^=low(u))p[j++]=first(u);for(int a=0;a<z;a++){Q O=dep(a,m);U w=0;do{U c=1;Q o=O;for(int i=0;i<b;i++){c*=gap(o,p[i]);o|=1u<<p[i];}w+=c;}while(next_permutation(p,p+b));assert(w<=UINT32_MAX);WT[S][a]=w;}}
 fprintf(stderr,"classical table done\n");}
U W(Q O,Q S){assert(!(O&S));return S?WT[S][ext(O,ALL^S)]:1;}
// Start from a state oriented with slot k+1 oldest and k newest.
void massFiber(int k,Q* m,Q a,U* w0,U* w1,bool second){int b=nb[k],K=C[n-t+b][b];Q O=0;U base=1,extra[22]={},exsum=0;for(int i=1;i<B;i++){Q S=m[(k+i)%B];base*=W(O,S);O|=S;}assert(O==(ALL^a));if(second){for(Q u=a;u;u^=low(u)){int x=first(u);Q occ=1u<<x;U w=1;for(int i=1;i<B;i++){Q S=m[(k+i)%B];w*=W(occ,S);occ|=S;}extra[x]=w;exsum+=w;}}
 for(int j=0;j<K;j++){Q S=dep(comb[b][j],a);U w=W(O,S);w0[j]=base*w;if(second){U z=exsum;for(Q u=S;u;u^=low(u))z-=extra[first(u)];U ans=z*w;for(Q u=S;u;u^=low(u)){int x=first(u);Q y=a&~((1u<<(x+1))-1);if(y&&!(S&low(y))){int q=first(y);U ww=W(O|low(y),S);assert(ww>=w);ans+=extra[q]*(ww-w);}}w1[j]=ans;}}
}
struct R{I a,b;}; bool lessR(R x,R y){return (Z)x.a*y.b<(Z)y.a*x.b;}
constexpr I CAP=1000000000;int32_t mn,mx;bool dots,splitdots,checkMass,saveAnchor;int startDot;cpp_int scale=1,cycleScale=1; const char* anchorPath="anchor.bin";
void saveV(){FILE*f=fopen(anchorPath,"wb");assert(f);assert(fwrite(v.data(),sizeof(v[0]),N,f)==N);assert(fclose(f)==0);}
R compareV(){FILE*f=fopen(anchorPath,"rb");assert(f);vector<int32_t> old(1<<20);R ans=signum>0?R{INT64_MAX,1}:R{0,1};for(U i=0;i<N;){U k=min<U>(old.size(),N-i);assert(fread(old.data(),sizeof(old[0]),k,f)==k);R a=ans;
#pragma omp parallel
 {R b=ans;
#pragma omp for schedule(static)
 for(U j=0;j<k;j++){I x=signum*(I)v[i+j],y=signum*(I)old[j];assert(x>0&&y>0);R q{x,y};if(signum>0?lessR(q,b):lessR(b,q))b=q;}
#pragma omp critical
 {if(signum>0?lessR(b,a):lessR(a,b))a=b;}}
 ans=a;i+=k;}assert(fgetc(f)==EOF);fclose(f);return ans;}
void testPlan(const Plan& Pn){int b=Pn.b,K=Pn.K,k=Pn.k;vector<I>f(K),g(K),x(Pn.M),y(Pn.M);for(int j=0;j<K;j++)f[j]=(719*j+131)%317-158;int test=0;for(int j=0;j<(int)C[n][k];j+=max(1,(int)C[n][k]/25)){Q a=comb[k][j];Pn.apply(a,f.data(),g.data(),x.data(),y.data(),[](int,const I*){});for(int l=0;l<K;l++){Q S=dep(comb[b][l],a);int o[8],z=0;for(Q u=S;u;u^=low(u))o[z++]=first(u);I best=INT64_MAX;do{function<I(int,Q,Q)> dfs=[&](int h,Q occ,Q A)->I{if(h==b)return f[ranksub[ext(A,a)]];I sum=0;for(Q u=ALL^occ;u;u^=low(u)){int x=first(u);sum+=gap(occ,x)*dfs(h+1,(occ|low(u))^(1u<<o[h]),A|low(u));}return sum;};best=min(best,dfs(0,(ALL^a)|S,0));}while(next_permutation(o,o+b));assert(g[l]==best);test++;}}fprintf(stderr,"literal plan b=%d checks=%d PASS\n",b,test);}
// Apply block backward, optionally measuring exact mass dots (including partial blocks).
// v is written in-place, with frozen slots fixed throughout each disjoint fiber.
void pass(int slot,const Plan& plan,I div,bool dot,bool partial,bool mass,int32_t& lo,int32_t& hi,Z& s0,Z&s1,array<Z,8>& sp){lo=INT32_MAX;hi=INT32_MIN;s0=s1=0;sp.fill(0);U visited=0;int b=plan.b,K=plan.K;
#pragma omp parallel
 {vector<I> f(K),g(K),x(plan.M),y(plan.M);vector<U> r(K),w0(K),w1(K);Z z0=0,z1=0;array<Z,8> zp={};int32_t ll=INT32_MAX,hh=INT32_MIN;U cnt=0;
#pragma omp for schedule(static)
 for(U i=0;i<nf[slot];i++){Q m[12],a;fixed(i,slot,m,a);ranks(slot,m,a,r.data());if(dot)massFiber(slot,m,a,w0.data(),w1.data(),true);for(int j=0;j<K;j++){f[j]=mass?1:v[r[j]];if(dot){z0+=(Z)w0[j]*f[j];z1+=(Z)w1[j]*f[j];}}cnt+=K;if(div){plan.apply(a,f.data(),g.data(),x.data(),y.data(),[&](int r,const I* cur){if(!partial)return;Q prev=UINT32_MAX;U base=0;Q O=0;for(auto&s:plan.parts[r]){Q X=dep(s.oldset,a),A=dep(s.newset,a);if(X!=prev){prev=X;O=X;base=W(0,X);for(int j=1;j<B;j++){Q S=m[(slot+j)%B];base*=W(O,S);O|=S;}}U w=base*W(O,A);I val=INT64_MAX;for(int j:s.idx)val=min(val,cur[j]);zp[r]+=(Z)w*val;}});for(int j=0;j<K;j++){I z=fl(g[j],div);assert(z>=-CAP&&z<=CAP);v[r[j]]=z;ll=min(ll,(int32_t)z);hh=max(hh,(int32_t)z);}}}
#pragma omp critical
 {lo=min(lo,ll);hi=max(hi,hh);s0+=z0;s1+=z1;for(int j=0;j<8;j++)sp[j]+=zp[j];visited+=cnt;}}
 assert(visited==N);
}
int main(int argc,char**argv){assert(argc>=8);n=atoi(argv[1]);signum=atoi(argv[2]);int H=atoi(argv[3]),num=atoi(argv[4]),den=atoi(argv[5]);startDot=atoi(argv[6]);assert(n<=20&&n>=2&&abs(signum)==1&&num>0&&den>0);for(int i=7;i<argc;i++){nb[B]=atoi(argv[i]);assert(nb[B]>=1&&nb[B]<=4);t+=nb[B++];}assert(t<n&&t<=12);setup();if(startDot>=0)initW();vector<Plan*>plans(5);for(int i=0;i<B;i++)if(!plans[nb[i]])plans[nb[i]]=new Plan(nb[i]);if(getenv("CHECK"))for(auto p:plans)if(p)testPlan(*p);
 v.assign(N,signum*CAP);mn=mx=signum*CAP;int slot=B-1;Z s0,s1;array<Z,8> sp;int32_t lo,hi;saveV();if(getenv("MASS")&&startDot>=0){pass(slot,*plans[nb[slot]],0,true,false,true,lo,hi,s0,s1,sp);Z a=n+1-t,b=n-t;for(int i=0;i<t-1;i++)a*=n+1;for(int i=0;i<t;i++)b*=n+1;assert(s0==a&&s1==b);fprintf(stderr,"initial masses PASS\n");}
 for(int h=0;h<=H;){int b=nb[slot];I Rn=1;for(int j=0;j<b;j++)Rn*=n;I m=max(abs((I)mn),abs((I)mx)),d=max<I>(1,(Rn*m+CAP-1)/CAP);R r{0,1};bool cert=false;if(h&&h%t==0){r=compareV();cpp_int lhs=cycleScale*r.a,rhs=r.b;for(int j=0;j<t;j++){lhs*=den;rhs*=num;}cert=lhs>=rhs;if(signum<0)cert=lhs<=rhs;fprintf(stderr,"cycle h=%d ratio=%s/%lld target=%d/%d cert=%d\n",h,(cycleScale*r.a).convert_to<string>().c_str(),(long long)r.b,num,den,cert);if(!cert||!getenv("STOP"))saveV();cycleScale=1;}
 bool dot=startDot>=0&&t+h>=startDot;bool stop=h+b>H||(cert&&getenv("STOP"));pass(slot,*plans[b],stop?0:d,dot,dot&&getenv("PARTIAL"),false,lo,hi,s0,s1,sp);printf("h=%d m=%d slot=%d b=%d min=%d max=%d scale=%s div=%lld ratio_num=%lld ratio_den=%lld cert=%d dot0=",h,t+h,slot,b,mn,mx,scale.convert_to<string>().c_str(),(long long)d,(long long)r.a,(long long)r.b,cert);if(dot)pz(s0);else printf("NA");printf(" dot1=");if(dot)pz(s1);else printf("NA");for(int j=1;j<b;j++){printf(" part%d=",j);if(dot&&getenv("PARTIAL")&&!stop)pz(sp[j]);else printf("NA");}puts("");fflush(stdout);if(stop)break;scale*=d;cycleScale*=d;mn=lo;mx=hi;h+=b;slot=(slot+B-1)%B;}
}
