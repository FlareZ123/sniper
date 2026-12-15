// Agent 6: exact chronological block transfer with insertion-closed
// hierarchical within-block age projections, signed directed companding.
#include <algorithm>
#include <array>
#include <cassert>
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
using namespace std; using U=uint32_t; using C=uint16_t; using I=uint64_t; using Z=__uint128_t; using boost::multiprecision::cpp_int;
constexpr int J=20, BMAX=4, Q=186, NEXP=11, SHIFT=8;
constexpr I CAP=I(2*Q-1)<<(SHIFT+NEXP-1), FLOOR=I(Q)<<SHIFT;
int n,t,B,E,M,R,sgn,H,splitkind,nb[BMAX],d,nt,G; U ALL,EL,ML,TL;
int pc(U x){return __builtin_popcount(x);} int first(U x){assert(x);return __builtin_ctz(x);} U bit(U x){return x&-x;}
U firstbits(U a,int k){U b=0;while(k--){assert(a);U c=bit(a);b|=c;a^=c;}return b;}
bool tailcanon(U S,U A){return (S&TL)==firstbits(A&TL,pc(S&TL));}
I ceildiv(I x,I y){assert(y);return x/y+(x%y!=0);} I divround(I x,I y){return sgn>0?x/y:ceildiv(x,y);}
I dec(C c){assert(c<Q*NEXP);return I(Q+c%Q)<<(SHIFT+c/Q);}
C enc(I x){assert(FLOOR<=x&&x<=CAP);int e=max(0,int(63-__builtin_clzll(x))-int(63-__builtin_clzll(FLOOR)));if(e>=NEXP)e=NEXP-1;while(e&&x<(I(Q)<<(SHIFT+e)))--e;while(e+1<NEXP&&x>=(I(Q)<<(SHIFT+e+1)))++e; I u=I(1)<<(SHIFT+e),a=divround(x,u);if(a==2*Q){assert(e+1<NEXP);++e;a=Q;}assert(a>=Q&&a<2*Q);return C(e*Q+a-Q);}
I valbest(I a,I b){return sgn>0?min(a,b):max(a,b);} I extreme(){return sgn>0?UINT64_MAX:0;}
int split(int b){return splitkind?b/2:(b+1)/2;}
// Greedy representative: exact sites first, then sites with binary slot bins,
// then erased ages. Later sites always have coarser chronological partitions.
C canon(int b,int j,int e,int m,C raw){U unused=(1u<<j)-1;C code=0;for(int a=0;a<j;a++){int z=(raw>>(4*a))&15;assert(z<j);U allowed=a<e?(1u<<z):a<e+m?(z<split(b)?((1u<<split(b))-1):~((1u<<split(b))-1)):~0u;U u=unused&allowed;assert(u);int x=first(u);code|=C(x)<<(4*a);unused^=1u<<x;}return code;}
vector<C> prof[J][5][5][5];
void makeprof(int b){for(int j=0;j<=b;j++)for(int e=0;e<=j;e++)for(int m=0;m<=j-e;m++){auto &a=prof[b][j][e][m];if(!a.empty())continue;int p[4]={0,1,2,3};do{C z=0;for(int i=0;i<j;i++)z|=C(p[i])<<(4*i);a.push_back(canon(b,j,e,m,z));}while(next_permutation(p,p+j));sort(a.begin(),a.end());a.erase(unique(a.begin(),a.end()),a.end());}}
pair<int,int> detail6(U S,U el,U ml){int e=pc(S&el),m=min(pc(S&ml),max(0,R-e));return {e,m};}
const vector<C>& codes(int b,U S,U el,U ml){auto [e,m]=detail6(S,el,ml);return prof[b][pc(S)][e][m];}
int codeid(int b,U S,U el,U ml,C code){auto &v=codes(b,S,el,ml);auto it=lower_bound(v.begin(),v.end(),code);assert(it!=v.end()&&*it==code);return it-v.begin();}
C ordercode(int b,int j,U S,U el,U ml,C order){C z=0;for(int i=0;i<j;i++){int y=(order>>(4*i))&15;assert(S>>y&1);z|=C(i)<<(4*pc(S&((1u<<y)-1)));}auto [e,m]=detail6(S,el,ml);return canon(b,j,e,m,z);}
C append(int b,U S,U el,U ml,C code,int y){int j=pc(S),a=pc(S&((1u<<y)-1)),s=4*a;U v=code;U low=(1u<<s)-1;C z=C((v&low)|(U(j)<<s)|((v&~low)<<4));auto [e,m]=detail6(S|(1u<<y),el,ml);return canon(b,j+1,e,m,z);}
template<class F> void ordered(U available,int r,C prefix,int j,F&& f){if(r==0){f(prefix);return;}for(U x=available;x;x^=bit(x)){int y=first(x);ordered(available^(1u<<y),r-1,C(prefix|(C(y)<<(4*j))),j+1,f);}}
U maskof(C ord,int r){U S=0;for(int j=0;j<r;j++){int y=(ord>>(4*j))&15;assert(!(S>>y&1));S|=1u<<y;}return S;}
vector<U> submasks(int k,int a){vector<U> v;if(a<0||a>k)return v;if(a==0){v.push_back(0);return v;}U s=(1u<<a)-1,lim=1u<<k;while(s<lim){v.push_back(s);U c=bit(s),r=s+c;s=(((r^s)>>2)/c)|r;}return v;}
struct State{C S,code,old;};
struct Group{C hole;C in[12],out[12];};
struct Plan{int b,k,w,e,m,nn[5]{};U el,ml,all;vector<State> st[5];vector<Group> groups[5];vector<U> holes;vector<int> hm;unordered_map<I,C> index[5];
 I key(U S,C c,C o){return S|(I(c)<<k)|(I(o)<<(k+16));}
 Plan(int b_,int e_,int m_):b(b_),k(d+b),w(d+1),e(e_),m(m_),el((1u<<e)-1),ml(((1u<<(e+m))-1)^el),all((1u<<k)-1),holes(submasks(k,w)),hm(1u<<k,-1){
  for(int z=0;z<(int)holes.size();z++)hm[holes[z]]=z;
  for(int r=0;r<b;r++){int j=b-r;for(U S:submasks(k,j))for(C c:codes(b,S,el,ml))ordered(all^S,r,0,0,[&](C o){int id=st[r].size();assert(id<65535);st[r].push_back({C(S),c,o});assert(index[r].emplace(key(S,c,o),C(id)).second);});nn[r]=st[r].size();}
  nn[b]=nn[0];
  for(int r=1;r<=b;r++){int j=b-r;for(U S:submasks(k,j))for(C c:codes(b,S,el,ml))ordered(all^S,r-1,0,0,[&](C o){U unused=all^(S|maskof(o,r-1));assert(pc(unused)==w);Group g{};g.hole=hm[unused];int i=0;for(U x=unused;x;x^=bit(x),i++){int y=first(x);U A=S|(1u<<y);C c1=append(b,S,el,ml,c,y),o1=C(y|(o<<4));g.in[i]=index[r-1].at(key(A,c1,o));if(r<b)g.out[i]=index[r].at(key(S,c,o1));else{U A1=maskof(o1,b);C c2=ordercode(b,b,A1,el,ml,o1);g.out[i]=index[0].at(key(A1,c2,0));}}groups[r].push_back(g);});}
  for(int r=0;r<b;r++)index[r].clear();
  for(int r=1;r<b;r++){vector<int> hits(nn[r]);for(auto&g:groups[r])for(int j=0;j<w;j++)hits[g.out[j]]++;for(int x:hits)assert(x==1);}
 }
 template<class F> void apply(const uint8_t* gap,I* x,I* y,F part)const{part(0,x);for(int r=1;r<=b;r++){if(r==b)fill(y,y+nn[b],extreme());for(auto &g:groups[r]){const auto* a=gap+g.hole*w;I z[12],sum=0;for(int j=0;j<w;j++){z[j]=x[g.in[j]];sum+=a[j]*z[j];}I prev=0;for(int j=0;j<w;j++){I u=sum-a[j]*z[j]+a[j]*prev;int k=g.out[j];if(r==b)y[k]=valbest(y[k],u);else y[k]=u;prev=z[j];}}swap(x,y);if(r<b)part(r,x);}
 // The caller needs an even-parity destination in its original x; copy on odd b.
 if(b&1)copy(x,x+nn[b],y);
 }
};
map<tuple<int,int,int>,unique_ptr<Plan>> plans;
struct Geometry{const Plan* pl=nullptr;vector<uint8_t> gap;};
vector<Geometry> geom[5];
vector<I> cnt[BMAX+1]; vector<vector<I>> off[BMAX]; vector<U> choices[5][J]; vector<int> rankmask; vector<int> np[5]; // Exact 11-bit logical codes: a low byte plus 3 high bits; ten high fields
// share one aligned atomic uint32_t. Disjoint fibers own disjoint codes.
// A compare-exchange preserves every other field even when writers collide.
struct Packed11 {
 vector<uint8_t> lo; vector<uint32_t> hi;
 void resize(I N){lo.resize(N);hi.resize((N+9)/10);}
 C get(I j)const{uint32_t h=__atomic_load_n(&hi[j/10],__ATOMIC_RELAXED);return C(lo[j])|C(((h>>(3*(j%10)))&7)<<8);}
 void set(I j,C c){assert(c<2048);lo[j]=uint8_t(c);auto *p=&hi[j/10];unsigned sh=3*(j%10);uint32_t mask=7u<<sh,v=__atomic_load_n(p,__ATOMIC_RELAXED),want;do{want=(v&~mask)|(uint32_t(c>>8)<<sh);}while(!__atomic_compare_exchange_n(p,&v,want,true,__ATOMIC_RELAXED,__ATOMIC_RELAXED));}
 void assign(I N,C c){assert(c<2048);lo.assign(N,uint8_t(c));uint32_t v=0;for(int i=0;i<10;i++)v|=uint32_t(c>>8)<<(3*i);hi.assign((N+9)/10,v);}
}; Packed11 vals;
I N;
void initrank(){rankmask.resize(1u<<n);for(int a=0;a<=n;a++){auto v=submasks(n,a);for(int j=0;j<(int)v.size();j++)rankmask[v[j]]=j;}for(int b=1;b<=4;b++){np[b].resize(1u<<n);for(U S:submasks(n,b))np[b][S]=codes(b,S,EL,ML).size();for(int k=b;k<=n;k++)choices[b][k]=submasks(k,b);}
 for(int i=0;i<=B;i++)cnt[i].resize(1u<<n);for(U A:submasks(n,n-t))cnt[B][A]=1;
 int rem=n-t;for(int i=B-1;i>=0;i--){rem+=nb[i];off[i].resize(1u<<n);for(U A:submasks(n,rem)){auto &o=off[i][A];auto &vs=choices[nb[i]][rem];o.resize(vs.size());I s=0;for(int j=0;j<(int)vs.size();j++){U S=_pdep_u32(vs[j],A);o[j]=s;if(tailcanon(S,A))s+=I(np[nb[i]][S])*cnt[i+1][A^S];}cnt[i][A]=s;}}N=cnt[0][ALL];}
I base_rank(const U* S,I* stride){U A=ALL;I r=0;for(int i=0;i<B;i++){U C=(S[i]&~TL)|firstbits(A&TL,pc(S[i]&TL));assert((C&A)==C);U loc=_pext_u32(C,A);r+=off[i][A][rankmask[loc]];A^=C;stride[i]=cnt[i+1][A];}return r;}
I rankq(const vector<int>& q,int slot){U S[BMAX]{};I stride[BMAX],ori[BMAX];int pos=0;for(int k=0;k<B;k++){int i=(slot+k)%B;C o=0;for(int j=0;j<nb[i];j++){int y=q[pos++];S[i]|=1u<<y;o|=C(y)<<(4*j);} // global physical site may be 16: handle without 4-bit site packing.
 C raw=0;for(int j=0;j<nb[i];j++){int y=q[pos-nb[i]+j];raw|=C(j)<<(4*pc(S[i]&((1u<<y)-1)));}auto[e,m]=detail6(S[i],EL,ML);ori[i]=codeid(nb[i],S[i],EL,ML,canon(nb[i],nb[i],e,m,raw));}
 I r=base_rank(S,stride);for(int i=0;i<B;i++)r+=ori[i]*stride[i];assert(r<N);return r;}
void prepare(){for(int b=1;b<=4;b++)makeprof(b);initrank();bool use[5]{};for(int i=0;i<B;i++)use[nb[i]]=true;for(int b=1;b<=4;b++)if(use[b]){int k=d+b;geom[b].resize(1u<<n);for(U A:submasks(n,k)){int e=pc(A&EL),m=pc(A&ML);auto key=make_tuple(b,e,m);auto &p=plans[key];if(!p)p=make_unique<Plan>(b,e,m);auto &g=geom[b][A];g.pl=p.get();int loc[J],i=0;for(U a=A;a;a^=bit(a))loc[i++]=first(a);g.gap.resize(p->holes.size()*(d+1));for(int h=0;h<(int)p->holes.size();h++){int y[12],j=0;for(U a=p->holes[h];a;a^=bit(a))y[j++]=loc[first(a)];assert(j==d+1);y[j]=n;for(int z=0;z<j;z++)g.gap[h*j+z]=y[z+1]-y[z];}}}printf("PARAM n=%d t=%d B=%d E=%d M=%d R=%d split=%d sign=%d cap=%llu floor=%llu states=%llu G=%d\n",n,t,B,E,M,R,splitkind,sgn,(unsigned long long)CAP,(unsigned long long)FLOOR,(unsigned long long)N,G);fflush(stdout);}
#include "mass6.hpp"
// Three-block solver; independent small literal oracle exercises every row.
struct StepResult{I mn,mx,visit;array<Z,4> dots;};
// Fold only the final G anonymous physical sites. A frozen pair fixes their
// counts, not their allocations. All physical allocations are evaluated before
// any abstract fiber is overwritten; classical dots sum the allocations.
StepResult step(int slot,I divisor,bool dot=false){assert(B==3);int b=nb[slot],a=(slot+1)%B,c=(slot+2)%B;const auto pools=submasks(n,d+b);const auto &as=choices[nb[a]][t-b];I lo=UINT64_MAX,hi=0,visit=0;Z dots[4]={};
 #pragma omp parallel reduction(min:lo) reduction(max:hi) reduction(+:visit,dots[:4])
 {vector<I> rr,sa,sc,x,y,best;vector<int> rep,fold;U S[BMAX];
 #pragma omp for schedule(dynamic,1)
 for(int pi=0;pi<(int)pools.size();pi++){U P0=pools[pi];if(!tailcanon(P0,ALL))continue;U F0=ALL^P0,Pvis=P0&~TL;int g=pc(P0&TL);const Plan&p=*geom[b][P0].pl;int K=p.nn[0],Z=K;for(int j=1;j<b;j++)Z=max(Z,p.nn[j]);x.resize(Z);y.resize(Z);rep.clear();fold.resize(K);
  U localtail=((1u<<g)-1)<<(p.k-g); // tail is always last in local physical order
  unordered_map<I,int> rid;rid.reserve(K);
  for(int j=0;j<K;j++){U mask=p.st[0][j].S,cm=(mask&~localtail)|firstbits(localtail,pc(mask&localtail));I key=I(cm)|(I(p.st[0][j].code)<<16);if(cm==mask){rid.emplace(key,rep.size());rep.push_back(j);}}
  for(int j=0;j<K;j++){U mask=p.st[0][j].S,cm=(mask&~localtail)|firstbits(localtail,pc(mask&localtail));fold[j]=rid.at(I(cm)|(I(p.st[0][j].code)<<16));}
  int K0=rep.size();rr.resize(K0);sa.resize(K0);sc.resize(K0);
  vector<U> phys;vector<DotFiber> df;for(U lm:submasks(G,g)){U pool=Pvis|_pdep_u32(lm,TL);assert(geom[b][pool].pl==&p);phys.push_back(pool);if(dot){df.emplace_back();df.back().preparePool(p,pool,ALL^pool);}}
  for(U am:as){U A0=_pdep_u32(am,F0);if(!tailcanon(A0,F0))continue;U C0=F0^A0;S[a]=A0;S[c]=C0;int pa=np[nb[a]][A0],pc1=np[nb[c]][C0];U last=0;I r=0,stride[BMAX]{};
   for(int j=0;j<K0;j++){U mask=p.st[0][rep[j]].S;if(j==0||mask!=last){last=mask;S[slot]=_pdep_u32(mask,P0);r=base_rank(S,stride);}rr[j]=r;r+=stride[slot];sa[j]=stride[a];sc[j]=stride[c];}
   best.assign(I(K0)*pa*pc1,extreme());int za=pc(A0&TL);U av=A0&~TL,cv=C0&~TL;
   for(int k=0;k<(int)phys.size();k++){U pool=phys[k],left=TL&~pool;const auto&gg=geom[b][pool];for(U lm:submasks(pc(left),za)){U ta=_pdep_u32(lm,left),A=av|ta,Cc=cv|(left^ta);assert(np[nb[a]][A]==pa&&np[nb[c]][Cc]==pc1);if(dot)df[k].prepareFrozen(pool,A,Cc,nb[a],nb[c]);
    for(int ia=0;ia<pa;ia++)for(int ic=0;ic<pc1;ic++){for(int j=0;j<K;j++){int q=fold[j];I id=rr[q]+I(ia)*sa[q]+I(ic)*sc[q];assert(id<N);x[j]=dec(vals.get(id));}if(dot)df[k].set(ia,ic);p.apply(gg.gap.data(),x.data(),y.data(),[&](int r,const I*v){if(dot)dots[r]+=df[k].dot(r,v);});I *v=best.data()+I(ia*pc1+ic)*K0;for(int j=0;j<K;j++)v[fold[j]]=valbest(v[fold[j]],x[j]);}
   }}
   for(int ia=0;ia<pa;ia++)for(int ic=0;ic<pc1;ic++)for(int j=0;j<K0;j++){I raw=best[I(ia*pc1+ic)*K0+j];assert(raw!=extreme());C code=enc(divround(raw,divisor));I id=rr[j]+I(ia)*sa[j]+I(ic)*sc[j];assert(id<N);vals.set(id,code);I z=dec(code);lo=min(lo,z);hi=max(hi,z);}visit+=I(K0)*pa*pc1;
  }
 }}assert(visit==N);return{lo,hi,visit,{dots[0],dots[1],dots[2],dots[3]}};}
void io(bool write,int fd,void*data,size_t bytes,size_t off){char*p=(char*)data;while(bytes){ssize_t z=write?pwrite(fd,p,min<size_t>(bytes,1u<<28),off):pread(fd,p,min<size_t>(bytes,1u<<28),off);if(z<0&&errno==EINTR)continue;assert(z>0);p+=z;off+=z;bytes-=z;}}
void snapshot(int fd){for(size_t i=0;i<N;){size_t k=min<size_t>(N-i,1u<<22);io(true,fd,vals.lo.data()+i,k,i);i+=k;}size_t hs=vals.hi.size()*4;for(size_t i=0;i<hs;){size_t k=min<size_t>(hs-i,1u<<22);io(true,fd,(char*)vals.hi.data()+i,k,N+i);i+=k;}assert(fdatasync(fd)==0);posix_fadvise(fd,0,0,POSIX_FADV_DONTNEED);}
pair<I,I> ratio(int fd){constexpr I CH=1000000;vector<uint8_t> old(CH);vector<uint32_t> high(CH/10);I a=sgn>0?UINT64_MAX:0,b=1;for(I i=0;i<N;){I k=min<I>(N-i,CH);io(false,fd,old.data(),k,i);io(false,fd,high.data(),((k+9)/10)*4,N+(i/10)*4);for(I j=0;j<k;j++){I x=dec(vals.get(i+j)),y=dec(C(old[j])|C(((high[j/10]>>(3*(j%10)))&7)<<8));if(sgn>0?Z(x)*b<Z(a)*y:Z(x)*b>Z(a)*y){a=x;b=y;}}i+=k;}posix_fadvise(fd,0,0,POSIX_FADV_DONTNEED);return{a,b};}
void test_oracle(){assert(n<=9&&t<=7);vector<vector<int>> qs;vector<int> q;function<void(U)> rec=[&](U S){if((int)q.size()==t){qs.push_back(q);return;}for(int y=0;y<n;y++)if(!(S>>y&1)){q.push_back(y);rec(S|(1u<<y));q.pop_back();}};rec(0);assert(N<=qs.size());I checks=0;for(int s:{1,-1}){sgn=s;for(int slot=0;slot<B;slot++){vals.resize(N);for(I j=0;j<N;j++)vals.set(j,enc(CAP/4+(j*1234567)%(CAP/2)));vector<I> want(N,extreme());int b=nb[slot];int next=(slot+1)%B;function<I(const vector<int>&,int)> literal=[&](const vector<int>&q,int r)->I{if(r==0)return dec(vals.get(rankq(q,next)));U S=0;for(int y:q)S|=1u<<y;I z=0;for(int p=0;p<n;p++){U V=(ALL^S)&((1u<<(p+1))-1);if(!V)continue;int y=31-__builtin_clz(V);vector<int> qq(q.begin()+1,q.end());qq.push_back(y);z+=literal(qq,r-1);}return z;};for(auto&q:qs){I j=rankq(q,slot),v=literal(q,b);want[j]=valbest(want[j],v);checks++;}I div=1;for(int j=0;j<b;j++)div*=n;array<Z,4> wantdots{};for(auto&q:qs){I mass=1;U occ=0;for(int y:q){mass*=parkmass(occ,y);occ|=1u<<y;}for(int r=0;r<b;r++)wantdots[r]+=Z(mass)*literal(q,r);}
 auto res=step(slot,div,true);assert(res.dots==wantdots);for(I j=0;j<N;j++){assert(want[j]!=extreme());assert(vals.get(j)==enc(divround(want[j],div)));}}}printf("ORACLE PASS literal=%llu\n",(unsigned long long)checks);}
int main(int argc,char**argv){assert(argc>=12);n=atoi(argv[1]);E=atoi(argv[2]);M=atoi(argv[3]);R=atoi(argv[4]);sgn=atoi(argv[5]);H=atoi(argv[6]);splitkind=atoi(argv[7]);bool oracle=atoi(argv[8]);for(int i=9;i<argc;i++){assert(B<BMAX);nb[B]=atoi(argv[i]);assert(nb[B]>=1&&nb[B]<=4);t+=nb[B++];}assert(B==3&&n<=18&&t<n&&n-t<=8&&E>=0&&M>=0&&E+M<=n&&R>=0&&R<=4&&abs(sgn)==1&&(splitkind==0||splitkind==1));ALL=(1u<<n)-1;EL=(1u<<E)-1;ML=((1u<<(E+M))-1)^EL;d=n-t;G=getenv("TAIL")?atoi(getenv("TAIL")):0;assert(0<=G&&G<=3&&E+M<=n-G);TL=((1u<<G)-1)<<(n-G);prepare();int ds=getenv("DOT_START")?atoi(getenv("DOT_START")):INT32_MAX,de=getenv("DOT_END")?atoi(getenv("DOT_END")):INT32_MAX;if(oracle||ds<INT32_MAX)prepareMass();if(oracle){test_oracle();return 0;}vals.assign(N,enc(CAP));int h0=0;cpp_int scale=1,cycle=1;I mn=CAP,mx=CAP;char tmp[]="/tmp/hier6-XXXXXX";int fd=mkstemp(tmp);assert(fd>=0);assert(unlink(tmp)==0);snapshot(fd);int slot=B-1;for(int h=h0;h<H;){int b=nb[slot];I power=1;for(int j=0;j<b;j++)power*=n;I div=ceildiv(mx*power,CAP);double start=omp_get_wtime();bool dot=t+h+b-1>=ds&&t+h<=de;auto q=step(slot,div,dot);if(dot)for(int r=0;r<b;r++)cout<<"dot m="<<t+h+r<<" value="<<printz(q.dots[r])<<" scale="<<scale<<" denom="<<CAP<<"\n";h+=b;mn=q.mn;mx=q.mx;scale*=div;cycle*=div;cout<<"h="<<h<<" slot="<<slot<<" b="<<b<<" div="<<div<<" min="<<mn<<" max="<<mx<<" sec="<<omp_get_wtime()-start<<"\n";if(h%t==0){auto [a,c]=ratio(fd);cout<<"cycle h="<<h<<" ratio="<<a<<"/"<<c<<" divprod="<<cycle<<" root="<<setprecision(12)<<powl(cycle.convert_to<long double>()*a/c,1.L/t)<<"\n";snapshot(fd);cycle=1;}cout<<flush;slot=(slot+B-1)%B;}assert(close(fd)==0);cout<<"COMPLETE h>="<<H<<"\n";}
