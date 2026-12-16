#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <memory>
#include <vector>
#include <omp.h>
using namespace std; using U=uint64_t;
#ifdef SHORT
using S=int16_t; using I=int32_t;
#else
using S=int32_t; using I=int64_t;
#endif
constexpr I CAP=numeric_limits<S>::max()-4;
int t,L;U C[18][17];unsigned full;unique_ptr<uint32_t[]> pred;unique_ptr<uint16_t[]> vacant;U NSTATE;
struct Task{int d[18];int j;unsigned v;U tailoff,qoff,nt,nq;};vector<Task> tasks;
U rank_prepend(int x,const int* digits){
 U r=0;unsigned v=full;int l=L;
 if(x==L)r=U(l)*C[t-1][l-1];else{r=U(x)*C[t-1][l-1];v&=~(1u<<x);--l;}
 for(int j=0;j<t-1;++j){int d=digits[j],k=t-2-j;if(d==L){if(l)r+=U(l)*C[k][l-1];}else{assert(v&(1u<<d));r+=U(__builtin_popcount(v&((1u<<d)-1)))*C[k][l-1];v&=~(1u<<d);--l;}}
 return r;
}
void enum_tail(int j,unsigned v,int*d,U&to,U&qo){if(j==t-1){vacant[to++]=v;for(unsigned z=v;z;z&=z-1){int x=__builtin_ctz(z);U r=rank_prepend(x,d);assert(r<NSTATE);pred[qo++]=r;}U r=rank_prepend(L,d);assert(r<NSTATE);pred[qo++]=r;return;}for(unsigned z=v;z;z&=z-1){int x=__builtin_ctz(z);d[j]=x;enum_tail(j+1,v&~(1u<<x),d,to,qo);}d[j]=L;enum_tail(j+1,v,d,to,qo);}
void make_tasks(int j,unsigned v,Task a,U&to,U&qo){if(j==min(2,t-1)){a.j=j;a.v=v;a.tailoff=to;a.qoff=qo;a.nt=C[t-1-j][__builtin_popcount(v)];a.nq=C[t-j][__builtin_popcount(v)];tasks.push_back(a);to+=a.nt;qo+=a.nq;return;}for(unsigned z=v;z;z&=z-1){int x=__builtin_ctz(z);a.d[j]=x;make_tasks(j+1,v&~(1u<<x),a,to,qo);}a.d[j]=L;make_tasks(j+1,v,a,to,qo);}
I fl(I x,I d){return x/d-(x<0&&x%d!=0);}
// Positive quotient via a precomputed reciprocal, with exact correction.
struct Divider {I d; U inv; Divider(I dd):d(dd),inv((U(1)<<32)/dd){} I operator()(I x) const {
#ifdef SHORT
 U a=x<0?U(-I(x))+d-1:U(x); U q=(a*inv)>>32; if(a-q*d>=U(d))++q; return x<0?-I(q):I(q);
#else
 return fl(x,d);
#endif
}};

I corr(int d,int c,I diff){assert(c>=0&&c<=d);return c==d?I(c)*diff:I(c)*min<I>(0,diff);}
void enum_masks(int j,int p,unsigned v,uint16_t* out,U& idx){if(j==p){out[idx++]=v;return;}for(unsigned z=v;z;z&=z-1)enum_masks(j+1,p,v&~(1u<<__builtin_ctz(z)),out,idx);enum_masks(j+1,p,v,out,idx);}

int main(int argc,char**argv){assert(argc>=8);t=atoi(argv[1]);int n=atoi(argv[2]);L=atoi(argv[3]);int H=atoi(argv[4]),sign=atoi(argv[5]),a=atoi(argv[6]),b=atoi(argv[7]);assert(t>=1&&t<=16&&L>=1&&L<=15&&n>=L&&n>t&&n<=5000&&H>0&&H<300&&(sign==1||sign==-1));assert(a>0&&b>0&&a<=100000&&b<=100000);
 for(int l=0;l<=L;++l)C[0][l]=1;for(int k=1;k<=t;++k){C[k][0]=1;for(int l=1;l<=L;++l)C[k][l]=C[k-1][l]+U(l)*C[k-1][l-1];}NSTATE=C[t][L];assert(NSTATE<UINT32_MAX);full=(1u<<L)-1;pred.reset(new uint32_t[NSTATE]);vacant.reset(new uint16_t[C[t-1][L]]);U to=0,qo=0;make_tasks(0,full,Task{},to,qo);assert(to==C[t-1][L]&&qo==NSTATE);
 #pragma omp parallel for schedule(dynamic)
 for(size_t i=0;i<tasks.size();++i){Task x=tasks[i];U t0=x.tailoff,q0=x.qoff;enum_tail(x.j,x.v,x.d,t0,q0);assert(t0==x.tailoff+x.nt&&q0==x.qoff+x.nq);}
 cerr<<"t="<<t<<" n="<<n<<" L="<<L<<" tails="<<C[t-1][L]<<" states="<<NSTATE<<" tasks="<<tasks.size()<<" cap="<<CAP<<"\n";
 unique_ptr<S[]> f(new S[NSTATE]),g(new S[NSTATE]);const I scale=CAP/max<I>(a,abs(a-I(b)*t));assert(scale>0);I mx=0;int d=n-L;
 auto score=[&](unsigned v,int p)->I {int c=p-L+__builtin_popcount(v);if(c>d)return 0;int r=v?__builtin_ctz(v):(sign==1?p:L);return scale*sign*(a-b*r);};
 #pragma omp parallel for schedule(dynamic) reduction(max:mx)
 for(size_t i=0;i<tasks.size();++i){auto& x=tasks[i];U z=x.qoff;for(U ti=x.tailoff;ti<x.tailoff+x.nt;++ti){unsigned v=vacant[ti];for(unsigned w=v;w;w&=w-1){I val=score(v&~(1u<<__builtin_ctz(w)),t);assert(abs(val)<=CAP);mx=max(mx,abs(val));f[z++]=S(val);}I val=score(v,t);assert(abs(val)<=CAP);mx=max(mx,abs(val));f[z++]=S(val);}assert(z==x.qoff+x.nq);}
 vector<unique_ptr<S[]>> partial(t);vector<unique_ptr<uint16_t[]>> masks(t-1);
 for(int p=0;p<t;++p){partial[p].reset(new S[C[p][L]]);uint16_t* mm;if(p==t-1)mm=vacant.get();else{masks[p].reset(new uint16_t[C[p][L]]);mm=masks[p].get();U k=0;enum_masks(0,p,full,mm,k);assert(k==C[p][L]);}for(U k=0;k<C[p][L];++k){I val=score(mm[k],p);partial[p][k]=S(val);mx=max(mx,abs(val));}}
 for(int h=1;h<=H;++h){I mn=numeric_limits<I>::max(),newmx=0;I div=max<I>(1,(n*mx+CAP-1)/CAP);Divider floor_div(div);
 // Short queues: actual count p is known, so a full outside segment forces all spillover.
 for(int p=0;p<t;++p){uint16_t* mm=(p==t-1?vacant.get():masks[p].get());const S* src=(p+1==t?f.get():partial[p+1].get());auto part=[&](U j0,U j1,U u,I& lo,I& hi){for(U j=j0;j<j1;++j){unsigned vac=mm[j];int cnt=__builtin_popcount(vac),c=p-L+cnt;I zz=0;if(c<=d){I sum=d*I(src[u+cnt]);int last=L,k=cnt-1;for(unsigned vv=vac;vv;){int z=31-__builtin_clz(vv);vv&=~(1u<<z);sum+=(last-z)*I(src[u+k]);last=z;--k;}assert(k==-1);I wmax=cnt?src[u+cnt-1]:0;sum+=corr(d,c,wmax-I(src[u+cnt]));zz=floor_div(sum);assert(abs(zz)<=CAP);lo=min(lo,zz);hi=max(hi,abs(zz));}partial[p][j]=S(zz);u+=cnt+1;}return u;};if(p==t-1){
 #pragma omp parallel for schedule(dynamic) reduction(min:mn) reduction(max:newmx)
 for(size_t i=0;i<tasks.size();++i){auto& x=tasks[i];U u=part(x.tailoff,x.tailoff+x.nt,x.qoff,mn,newmx);assert(u==x.qoff+x.nq);}
 }else{U u=part(0,C[p][L],0,mn,newmx);assert(u==C[p+1][L]);}}

 #pragma omp parallel for schedule(dynamic) reduction(min:mn) reduction(max:newmx)
  for(size_t i=0;i<tasks.size();++i){auto& x=tasks[i];U u=x.qoff;for(U ti=x.tailoff;ti<x.tailoff+x.nt;++ti){unsigned vac=vacant[ti];int vs[16],count=0;I w[16];for(unsigned v=vac;v;v&=v-1){int y=__builtin_ctz(v);vs[count]=y;w[count]=f[u+count];++count;}vs[count]=L;I wi=f[u+count];int c=t-(L-count);
   I sum=d*wi;for(int j=0;j<count;++j)sum+=(vs[j+1]-vs[j])*w[j];I zz=0;if(c<=d){I r=sum+corr(d,c,(count?w[count-1]:0)-wi);zz=floor_div(r);assert(abs(zz)<=CAP);mn=min(mn,zz);newmx=max(newmx,abs(zz));}g[pred[u+count]]=S(zz);
   for(int j=0;j<count;++j){I zz=0;if(c-1<=d){I r=sum+(vs[j+1]-vs[j])*((j?w[j-1]:0)-w[j]);I wm=count==1?0:w[j==count-1?count-2:count-1];r+=corr(d,c-1,wm-wi);zz=floor_div(r);assert(abs(zz)<=CAP);mn=min(mn,zz);newmx=max(newmx,abs(zz));}g[pred[u+j]]=S(zz);}u+=count+1;}assert(u==x.qoff+x.nq);}
  f.swap(g);mx=newmx;cout<<h<<' '<<mn<<' '<<partial[0][0]<<' '<<div<<' '<<mx<<'\n'<<flush;if(mn>0&&h>=t)break;
 }
}
