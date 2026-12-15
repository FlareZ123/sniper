// Directed two-chronological-block parking transfer, Agent 50.
// Local profile of incoming block and old suffix; K exact oldest suffix sites.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <functional>
#include <iostream>
#include <iomanip>
#include <limits>
#include <map>
#include <memory>
#include <numeric>
#include <tuple>
#include <unordered_map>
#include <vector>
#include <omp.h>
#include <immintrin.h>
#include <unistd.h>
#include <fcntl.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using U=uint32_t;using C=uint16_t;using I=uint64_t;using Z=__uint128_t;
using boost::multiprecision::cpp_int;
constexpr int NMAX=20,BMAX=6,WMAX=11,Q=5461,NE=12,SHIFT=5;
constexpr I CAP=I(2*Q-1)<<(SHIFT+NE-1),FLOOR=I(Q)<<SHIFT;
int n,t,bsize[2],d,E,M,K,sgn,H,nt;U ALL,EL,ML;
int pc(U x){return __builtin_popcount(x);}int first(U x){assert(x);return __builtin_ctz(x);}U bit(U x){return x&-x;}
I extreme(){return sgn>0?UINT64_MAX:0;}I better(I a,I b){return sgn>0?min(a,b):max(a,b);}
I ceildiv(I x,I y){assert(y);return x/y+(x%y!=0);}I divround(I x,I y){return sgn>0?x/y:ceildiv(x,y);}
I dec(C c){assert(c<Q*NE);return I(Q+c%Q)<<(SHIFT+c/Q);}
C enc(I x){assert(FLOOR<=x&&x<=CAP);int e=max(0,int(63-__builtin_clzll(x))-int(63-__builtin_clzll(FLOOR)));e=min(e,NE-1);while(e&&x<(I(Q)<<(SHIFT+e)))--e;while(e+1<NE&&x>=(I(Q)<<(SHIFT+e+1)))++e;I a=divround(x,I(1)<<(SHIFT+e));if(a==2*Q){assert(e+1<NE);++e;a=Q;}assert(a>=Q&&a<2*Q);return C(e*Q+a-Q);}
string printz(Z x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
vector<U> masks[NMAX+1][NMAX+1];vector<U> rankmask;
void initmasks(){rankmask.resize(1u<<n);for(int k=0;k<=n;k++){for(int j=0;j<=k;j++){auto&v=masks[k][j];if(!j){v.push_back(0);continue;}U S=(1u<<j)-1,lim=1u<<k;while(S<lim){v.push_back(S);U c=bit(S),r=S+c;S=(((r^S)>>2)/c)|r;}}}for(int j=0;j<=n;j++)for(U i=0;i<masks[n][j].size();i++)rankmask[masks[n][j][i]]=i;}
// Raw code assigns relative chronological slot to each occupied site in spatial order.
// Reserve exact ages (low sites and K oldest), then assign each bin, then anonymous.
U canon(int b,int j,int off,int e,int m,int k,U raw){U used=0,z=0,done=0;int width=(b+1)/2;for(int a=0;a<j;a++){int u=(raw>>(4*a))&15;assert(u<j);if(a<e||u<k){assert(!(used>>u&1));used|=1u<<u;done|=1u<<a;z|=U(u)<<(4*a);}}
 for(int a=e;a<e+m;a++)if(!(done>>a&1)){int u=(raw>>(4*a))&15,v=0;while(v<j&&((used>>v&1)||(off+u)/width!=(off+v)/width))v++;assert(v<j);used|=1u<<v;done|=1u<<a;z|=U(v)<<(4*a);}
 for(int a=0;a<j;a++)if(!(done>>a&1)){int v=first(((1u<<j)-1)^used);used|=1u<<v;z|=U(v)<<(4*a);}return z;}
struct Prof{vector<U> codes;};
map<array<int,6>,Prof> pt;
const Prof* profile(int b,int j,int off,int e,int m,int k){k=min(k,j);array<int,6> key={b,j,off,e,m,k};auto it=pt.find(key);if(it!=pt.end())return &it->second;auto&v=pt[key].codes;int p[BMAX]={0,1,2,3,4,5};do{U z=0;for(int a=0;a<j;a++)z|=U(p[a])<<(4*a);v.push_back(canon(b,j,off,e,m,k,z));}while(next_permutation(p,p+j));sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());return &pt.at(key);}
int codeid(const Prof*p,U c){auto it=lower_bound(p->codes.begin(),p->codes.end(),c);assert(it!=p->codes.end()&&*it==c);return it-p->codes.begin();}
U insertcode(U c,int a,int age){int s=4*a;U low=(1u<<s)-1;return (c&low)|(U(age)<<s)|((c&~low)<<4);}
U shiftages(U c,int j){U add=0;for(int i=0;i<j;i++)add|=1u<<(4*i);return c+add;}
U rawcode(const vector<int>&q,U S){U c=0;for(int i=0;i<(int)q.size();i++)c|=U(i)<<(4*pc(S&((1u<<q[i])-1)));return c;}
struct Group{U h,in[WMAX],out[WMAX];};
struct Phase{
 int r,j,k,b;U all,el,ml;int look;U nn=0;
 vector<const Prof*> pn,po;vector<U> offsets;U no;
 Phase(int b_,int k_,int e,int m,int r_,int K_):r(r_),j(b_-r_),k(k_),b(b_),all((1u<<k)-1),el((1u<<e)-1),ml(((1u<<(e+m))-1)^el),look(r<b?K_:0),pn(1u<<k,nullptr),po(1u<<k,nullptr){
  for(U S:masks[k][j])pn[S]=profile(b,j,0,pc(S&el),pc(S&ml),0);
  for(U O:masks[k][r])po[O]=profile(b,r,b-r,pc(O&el),pc(O&ml),look);
  no=masks[k-j][r].size();offsets.resize(masks[k][j].size()*no);
  I sum=0;for(U S:masks[k][j]){U sr=rankmask[S];for(U o:masks[k-j][r]){U O=_pdep_u32(o,all^S);offsets[I(sr)*no+rankmask[o]]=sum;sum+=I(pn[S]->codes.size())*po[O]->codes.size();assert(sum<UINT32_MAX);}}nn=sum;
 }
 U base(U S,U O)const{return offsets[I(rankmask[S])*no+rankmask[_pext_u32(O,all^S)]];}
 U index(U S,U O,U cs,U co)const{return base(S,O)+codeid(pn[S],cs)*po[O]->codes.size()+codeid(po[O],co);}
};
struct Plan{
 int b,k,w,e,m,look;U all,el,ml;vector<unique_ptr<Phase>> p;vector<Group> groups[BMAX+1];vector<U> holes;U peak=0;
 Plan(int b_,int e_,int m_,int look_):b(b_),k(d+b),w(d+1),e(e_),m(m_),look(look_),all((1u<<k)-1),el((1u<<e)-1),ml(((1u<<(e+m))-1)^el),holes(masks[k][w]){
  assert(k<=16&&w<=WMAX);for(int r=0;r<=b;r++){p.push_back(make_unique<Phase>(b,k,e,m,r,look));peak=max(peak,p.back()->nn);}assert(p[0]->nn==p[b]->nn);
  for(int r=1;r<=b;r++){auto&prev=*p[r-1];auto&next=*p[r];int j=b-r;auto&gg=groups[r];
   for(U S:masks[k][j])for(U o:masks[k-j][r-1]){U O=_pdep_u32(o,all^S),V=all^(S|O);assert(pc(V)==w);const Prof* ps=next.pn[S];const Prof* po=prev.po[O];
    vector<U> hit;int a=0;for(U cs:ps->codes)for(U co:po->codes){Group g{};g.h=rankmask[V];int i=0;for(U vv=V;vv;vv^=bit(vv),i++){int y=first(vv);U Sy=S|bit(vv),Oy=O|bit(vv);U rawN=insertcode(cs,pc(S&(bit(vv)-1)),j);U cn=canon(b,j+1,0,pc(Sy&el),pc(Sy&ml),0,rawN);U rawO=insertcode(shiftages(co,r-1),pc(O&(bit(vv)-1)),0);U con=canon(b,r,b-r,pc(Oy&el),pc(Oy&ml),next.look,rawO);g.in[i]=prev.index(Sy,O,cn,co);g.out[i]=next.index(S,Oy,cs,con);(void)y;assert(g.in[i]<prev.nn&&g.out[i]<next.nn);}gg.push_back(g);}
   }
  }
 }
 void makegaps(U pool,vector<uint8_t>&gap)const{int loc[16],j=0;for(U a=pool;a;a^=bit(a))loc[j++]=first(a);assert(j==k);gap.resize(I(holes.size())*w);for(U h=0;h<holes.size();h++){int z=0,y[WMAX+1];for(U a=holes[h];a;a^=bit(a))y[z++]=loc[first(a)];y[z]=n;assert(z==w);for(int i=0;i<w;i++)gap[I(h)*w+i]=y[i+1]-y[i];}}
 template<class F> void apply(const uint8_t*gap,I*x,I*y,F dot)const{dot(0,x);I*base=x;for(int r=1;r<=b;r++){fill(y,y+p[r]->nn,extreme());for(auto&g:groups[r]){const auto*a=gap+I(g.h)*w;I z[WMAX],sum=0;for(int j=0;j<w;j++){z[j]=x[g.in[j]];sum+=a[j]*z[j];}I prev=0;for(int j=0;j<w;j++){I u=sum-a[j]*z[j]+a[j]*prev;U out=g.out[j];y[out]=better(y[out],u);prev=z[j];}}swap(x,y);if(r<b)dot(r,x);}if(x!=base)copy(x,x+p[b]->nn,base);}
};
map<array<int,3>,unique_ptr<Plan>> plans;
const Plan& getplan(int b,U pool){auto key=array<int,3>{b,pc(pool&EL),pc(pool&ML)};return *plans.at(key);}
vector<const Prof*> gp[2];vector<I> off0;vector<vector<U>> off1;vector<U> str0;I N;vector<C> vals;
void prepare(){initmasks();for(int i=0;i<2;i++){int b=bsize[i];gp[i].resize(1u<<n,nullptr);for(U S:masks[n][b])gp[i][S]=profile(b,b,0,pc(S&EL),pc(S&ML),0);}
 off0.resize(1u<<n);str0.resize(1u<<n);off1.resize(1u<<n);I sum=0;for(U S:masks[n][bsize[0]]){U avail=ALL^S;off0[S]=sum;auto&v=off1[S];v.resize(masks[n-bsize[0]][bsize[1]].size());U stride=0;for(U s:masks[n-bsize[0]][bsize[1]]){v[rankmask[s]]=stride;U F=_pdep_u32(s,avail);stride+=gp[1][F]->codes.size();}str0[S]=stride;sum+=I(stride)*gp[0][S]->codes.size();}N=sum;
 cerr<<"N="<<N<<" bytes="<<2*N<<"\n";
 for(int slot=0;slot<2;slot++){int b=bsize[slot];for(U F:masks[n][bsize[1-slot]]){U pool=ALL^F;auto key=array<int,3>{b,pc(pool&EL),pc(pool&ML)};if(!plans.count(key)){auto p=make_unique<Plan>(b,key[1],key[2],K);I groups=0;for(int r=1;r<=b;r++)groups+=p->groups[r].size();cerr<<"PLAN b="<<b<<" e="<<key[1]<<" m="<<key[2]<<" peak="<<p->peak<<" groups="<<groups<<"\n";plans.emplace(key,move(p));}}}
 cout<<"PARAM n="<<n<<" t="<<t<<" b0="<<bsize[0]<<" b1="<<bsize[1]<<" E="<<E<<" M="<<M<<" K="<<K<<" sign="<<sgn<<" cap="<<CAP<<" floor="<<FLOOR<<" states="<<N<<"\n"<<flush;
}
I rankglobal(U S0,U S1,int a,int c){assert(!(S0&S1));return off0[S0]+I(a)*str0[S0]+off1[S0][rankmask[_pext_u32(S1,ALL^S0)]]+c;}
I rankq(const vector<int>&q,int slot){U S[2]={},cs[2];int j=0;for(int k=0;k<2;k++){int i=(slot+k)%2,b=bsize[i];vector<int> a(q.begin()+j,q.begin()+j+b);j+=b;for(int y:a)S[i]|=1u<<y;cs[i]=canon(b,b,0,pc(S[i]&EL),pc(S[i]&ML),0,rawcode(a,S[i]));}return rankglobal(S[0],S[1],codeid(gp[0][S[0]],cs[0]),codeid(gp[1][S[1]],cs[1]));}
#include "mass50_batch.hpp"
#include "batch50.hpp"
struct StepResult{I mn,mx,visit;array<Z,BMAX> dots,masses;};
StepResult step(int slot,I divisor,int dotlo=BMAX,int dothi=-1){int b=bsize[slot],f=bsize[1-slot];const auto&frozen=masks[n][f];I lo=UINT64_MAX,hi=0,visit=0;Z dots[BMAX]={},masses[BMAX]={};
 #pragma omp parallel reduction(min:lo) reduction(max:hi) reduction(+:visit,dots[:BMAX],masses[:BMAX])
 {vector<I>x,y,rr,fs;vector<uint8_t>gap;DotPhase dp[BMAX];DotPhase::Cache cache[BMAX+1];
 #pragma omp for schedule(dynamic,1)
  for(U fi=0;fi<frozen.size();fi++){U F=frozen[fi],pool=ALL^F;auto&p=getplan(b,pool);p.makegaps(pool,gap);int nf=gp[1-slot][F]->codes.size(),sz=p.p[0]->nn;x.resize(p.peak);y.resize(p.peak);rr.resize(sz);fs.resize(sz);
   int z=0;for(U s:masks[p.k][b]){U S=_pdep_u32(s,pool);int ns=gp[slot][S]->codes.size();assert(ns==p.p[0]->pn[s]->codes.size());for(int a=0;a<ns;a++,z++){if(slot==0){rr[z]=rankglobal(S,F,a,0);fs[z]=1;}else{rr[z]=rankglobal(F,S,0,a);fs[z]=str0[F];}}}assert(z==sz);for(int r=0;r<b;r++)if(dotlo<=r&&r<=dothi)dp[r].prepare(p,r,pool,F,gp[1-slot][F],cache[b-r]);
   for(int a=0;a<nf;){int rem=nf-a;int L=rem>=8?8:rem>=4?4:rem>=2?2:1;if(getenv("SCALAR"))L=1;x.resize(I(p.peak)*L);y.resize(I(p.peak)*L);
    for(int j=0;j<sz;j++)for(int l=0;l<L;l++){I id=rr[j]+I(a+l)*fs[j];assert(id<N);x[I(j)*L+l]=dec(vals[id]);}
    auto dotfn=[&](int r,const I*v,int lanes){if(dotlo<=r&&r<=dothi)for(int l=0;l<L;l++){auto[dd,mm]=dp[r].dot(v,a+l,lanes,l);dots[r]+=dd;masses[r]+=mm;}};
    if(L==8){if(sgn>0)applybatch<8,true>(p,gap.data(),x.data(),y.data(),dotfn);else applybatch<8,false>(p,gap.data(),x.data(),y.data(),dotfn);}
    else if(L==4){if(sgn>0)applybatch<4,true>(p,gap.data(),x.data(),y.data(),dotfn);else applybatch<4,false>(p,gap.data(),x.data(),y.data(),dotfn);}
    else if(L==2){if(sgn>0)applybatch<2,true>(p,gap.data(),x.data(),y.data(),dotfn);else applybatch<2,false>(p,gap.data(),x.data(),y.data(),dotfn);}
    else{if(sgn>0)applybatch<1,true>(p,gap.data(),x.data(),y.data(),dotfn);else applybatch<1,false>(p,gap.data(),x.data(),y.data(),dotfn);}
    for(int j=0;j<sz;j++)for(int l=0;l<L;l++){I v=x[I(j)*L+l];assert(v!=extreme()&&v>0);C c=enc(divround(v,divisor));I id=rr[j]+I(a+l)*fs[j];vals[id]=c;v=dec(c);lo=min(lo,v);hi=max(hi,v);}visit+=I(sz)*L;a+=L;}
  }
 }assert(visit==N);array<Z,BMAX> dd{},mm{};for(int r=0;r<b;r++){dd[r]=dots[r];mm[r]=masses[r];if(dotlo<=r&&r<=dothi){Z want=n-t+1;for(int z=1;z<t;z++)want*=n+1;assert(mm[r]==want);}}return{lo,hi,visit,dd,mm};}
void io(bool write,int fd,void*data,size_t bytes,size_t off){char*p=(char*)data;while(bytes){ssize_t z=write?pwrite(fd,p,min<size_t>(bytes,1u<<26),off):pread(fd,p,min<size_t>(bytes,1u<<26),off);if(z<0&&errno==EINTR)continue;assert(z>0);p+=z;off+=z;bytes-=z;}}
void snapshot(int fd){for(size_t i=0;i<N;){size_t k=min<size_t>(N-i,1u<<22);io(true,fd,vals.data()+i,k*2,i*2);assert(fdatasync(fd)==0);posix_fadvise(fd,i*2,k*2,POSIX_FADV_DONTNEED);i+=k;}}
pair<I,I> cycle_ratio(int fd){vector<C>old(1u<<22);I a=sgn>0?UINT64_MAX:0,b=1;for(size_t i=0;i<N;){size_t k=min<size_t>(N-i,old.size());io(false,fd,old.data(),k*2,i*2);posix_fadvise(fd,i*2,k*2,POSIX_FADV_DONTNEED);for(size_t j=0;j<k;j++){I x=dec(vals[i+j]),y=dec(old[j]);if(sgn>0?Z(x)*b<Z(a)*y:Z(x)*b>Z(a)*y){a=x;b=y;}}i+=k;}return{a,b};}
// Independent literal-preference phase oracle (not the grouped formula).
void oracle(){assert(n<=8&&t<=7);vector<vector<int>> qs;vector<int> q;function<void(U)> rec=[&](U S){if((int)q.size()==t){qs.push_back(q);return;}for(int y=0;y<n;y++)if(!(S>>y&1)){q.push_back(y);rec(S|(1u<<y));q.pop_back();}};rec(0);I checks=0;
 for(int sign:{1,-1}){sgn=sign;for(int slot=0;slot<2;slot++){int b=bsize[slot],f=bsize[1-slot];vals.resize(N);for(I j=0;j<N;j++)vals[j]=enc(CAP/4+(j*1234567)%(CAP/2));
 // Group phase-r states by literal frozen profile and local active profile.
 using Key=pair<U,I>;auto key=[&](const vector<int>&q,int r)->Key{U F=0,S=0,O=0;vector<int> oq(q.begin(),q.begin()+r),fq(q.begin()+r,q.begin()+r+f),sq(q.begin()+r+f,q.end());for(int x:oq)O|=1u<<x;for(int x:fq)F|=1u<<x;for(int x:sq)S|=1u<<x;U pool=ALL^F;auto&p=getplan(b,pool);const auto&ph=*p.p[r];U cs=canon(b,b-r,0,pc(S&EL),pc(S&ML),0,rawcode(sq,S)),co=canon(b,r,b-r,pc(O&EL),pc(O&ML),ph.look,rawcode(oq,O)),cf=canon(f,f,0,pc(F&EL),pc(F&ML),0,rawcode(fq,F));I fr=codeid(gp[1-slot][F],cf);return {F,fr*ph.nn+ph.index(_pext_u32(S,pool),_pext_u32(O,pool),cs,co)};};
 map<Key,I> cur;for(auto&q:qs)cur[key(q,0)]=dec(vals[rankq(q,1-slot)]);array<Z,BMAX> wantdot{};auto dotliteral=[&](int r){Z z=0;for(auto&q:qs){U occ=0;I mass=1;for(int y:q){U V=(ALL^occ)&~((1u<<(y+1))-1);int v=V?first(V):n;mass*=v-y;occ|=1u<<y;}z+=Z(mass)*cur.at(key(q,r));}wantdot[r]=z;};dotliteral(0);
 for(int r=1;r<=b;r++){map<Key,I>next;for(auto&q:qs){U O=0;for(int y:q)O|=1u<<y;I z=0;for(int p=0;p<n;p++){U V=(ALL^O)&((1u<<(p+1))-1);if(!V)continue;int y=31-__builtin_clz(V);vector<int> qq(q.begin()+1,q.end());qq.push_back(y);z+=cur.at(key(qq,r-1));}auto kk=key(q,r);auto it=next.find(kk);if(it==next.end())next.emplace(kk,z);else it->second=better(it->second,z);checks++;}cur.swap(next);if(r<b)dotliteral(r);}
 vector<C>want(N);I div=1;for(int i=0;i<b;i++)div*=n;for(auto&q:qs)want[rankq(q,slot)]=enc(divround(cur.at(key(q,b)),div));auto got=step(slot,div,0,b-1);assert(vals==want&&got.dots==wantdot);}}
 cout<<"ORACLE PASS literal_phase_rows="<<checks<<"\n";}
int main(int argc,char**argv){assert(argc==10);n=atoi(argv[1]);bsize[0]=atoi(argv[2]);bsize[1]=atoi(argv[3]);t=bsize[0]+bsize[1];E=atoi(argv[4]);M=atoi(argv[5]);K=atoi(argv[6]);sgn=atoi(argv[7]);H=atoi(argv[8]);bool test=atoi(argv[9]);d=n-t;assert(n<=19&&t<n&&d<=10&&d>=1&&bsize[0]>=1&&bsize[0]<=6&&bsize[1]>=1&&bsize[1]<=6&&E>=0&&M>=0&&E+M<=n&&K>=0&&K<=5&&abs(sgn)==1);ALL=(1u<<n)-1;EL=(1u<<E)-1;ML=((1u<<(E+M))-1)^EL;prepare();int ds=getenv("DOT_START")?atoi(getenv("DOT_START")):INT32_MAX,de=getenv("DOT_END")?atoi(getenv("DOT_END")):INT32_MAX;if(test||ds<INT32_MAX)prepareMass();if(test){oracle();return 0;}vals.assign(N,enc(CAP));int h0=0;cpp_int scale=1,cycle=1;I mn=CAP,mx=CAP;if(const char*init=getenv("INIT")){assert(getenv("H0")&&getenv("INITSCALE"));h0=atoi(getenv("H0"));assert(h0>=0&&h0%t==0&&h0<H);scale=cpp_int(getenv("INITSCALE"));assert(scale>0);int f=open(init,O_RDONLY);assert(f>=0&&lseek(f,0,SEEK_END)==I(2)*N);io(false,f,vals.data(),N*2,0);assert(close(f)==0);mn=UINT64_MAX;mx=0;for(C c:vals){I v=dec(c);mn=min(mn,v);mx=max(mx,v);}cout<<"RESUME h="<<h0<<" scale="<<scale<<" min="<<mn<<" max="<<mx<<"\n";}
 char tmp[]="/tmp/blocks50-XXXXXX";int fd=mkstemp(tmp);assert(fd>=0&&unlink(tmp)==0);snapshot(fd);int slot=1;for(int h=h0;h<H;){int b=bsize[slot];I power=1;for(int j=0;j<b;j++)power*=n;I div=ceildiv(mx*power,CAP);double start=omp_get_wtime();int dl=max(0,ds-t-h),dh=min(b-1,de-t-h);auto q=step(slot,div,dl,dh);for(int r=0;r<b;r++)if(dl<=r&&r<=dh)cout<<"dot m="<<t+h+r<<" value="<<printz(q.dots[r])<<" mass="<<printz(q.masses[r])<<" scale="<<scale<<" denom="<<CAP<<"\n";h+=b;mn=q.mn;mx=q.mx;scale*=div;cycle*=div;cout<<"h="<<h<<" slot="<<slot<<" b="<<b<<" div="<<div<<" min="<<mn<<" max="<<mx<<" scale="<<scale<<" sec="<<omp_get_wtime()-start<<"\n";if(h%t==0){auto[a,c]=cycle_ratio(fd);cout<<"cycle h="<<h<<" ratio="<<a<<"/"<<c<<" divprod="<<cycle<<" root="<<setprecision(12)<<powl(cycle.convert_to<long double>()*a/c,1.L/t)<<"\n";snapshot(fd);cycle=1;if(const char*out=getenv("CHECKPOINT")){int f=open(out,O_WRONLY|O_CREAT|O_TRUNC,0600);assert(f>=0);io(true,f,vals.data(),2*N,0);assert(fdatasync(f)==0&&close(f)==0);cout<<"CHECKPOINT h="<<h<<" scale="<<scale<<" file="<<out<<"\n";}}cout<<flush;slot=1-slot;}if(const char*out=getenv("SAVE")){assert(H%t==0);int f=open(out,O_WRONLY|O_CREAT|O_TRUNC,0600);assert(f>=0);io(true,f,vals.data(),2*N,0);assert(fdatasync(f)==0&&close(f)==0);}assert(close(fd)==0);cout<<"COMPLETE h>="<<H<<"\n";}
