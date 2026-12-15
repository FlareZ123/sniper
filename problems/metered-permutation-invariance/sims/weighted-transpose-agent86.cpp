// Agent 86: weighted transpose of Agent 6's insertion-closed block plan.
// A6 supplies the mask/profile ranking; this program propagates prefix density.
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
constexpr int J=20, BMAX=4, Q=4096;
constexpr I CAP=I(8191)<<14;
int n,t,B,E,M,R,sgn,H,splitkind,nb[BMAX],d,nt,kind; U ALL,EL,ML;
int pc(U x){return __builtin_popcount(x);} int first(U x){assert(x);return __builtin_ctz(x);} U bit(U x){return x&-x;}
I ceildiv(I x,I y){assert(y);return x/y+(x%y!=0);} I divround(I x,I y){return sgn>0?x/y:ceildiv(x,y);}
I dec(C c){if(c<Q)return c;return I(Q+(c-Q)%Q)<<((c-Q)/Q);}
C enc(I x){assert(x<=CAP);if(x<Q)return C(x);int e=max(0,51-__builtin_clzll(x));I m=divround(x,I(1)<<e);if(m==2*Q){++e;m=Q;}assert(e<=14&&Q<=m&&m<2*Q);return C(Q+e*Q+m-Q);}
I refstep(U S,int y){if(!kind)return 1;int j=y+(kind==1?-1:1);I w=1;while(j>=0&&j<n&&(S>>j&1)){++w;j+=kind==1?-1:1;}return w;}
I reforder(const vector<int>& a){I w=1;U S=0;for(int y:a){w*=refstep(S,y);S|=1u<<y;}return w;}
I localref(U pool,C order,int b){I w=1;U S=0;for(int i=0;i<b;i++){int y=first(_pdep_u32(1u<<((order>>(4*i))&15),pool));w*=refstep(S,y);S|=1u<<y;}return w;}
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
struct Group{C hole,S,o;C in[12],out[12];};
struct Plan{int b,k,w,e,m,nn[5]{};U el,ml,all;vector<State> st[5];vector<Group> groups[5];vector<U> holes;vector<int> hm;unordered_map<I,C> index[5];
 I key(U S,C c,C o){return S|(I(c)<<k)|(I(o)<<(k+16));}
 Plan(int b_,int e_,int m_):b(b_),k(d+b),w(d+1),e(e_),m(m_),el((1u<<e)-1),ml(((1u<<(e+m))-1)^el),all((1u<<k)-1),holes(submasks(k,w)),hm(1u<<k,-1){
  for(int z=0;z<(int)holes.size();z++)hm[holes[z]]=z;
  for(int r=0;r<b;r++){int j=b-r;for(U S:submasks(k,j))for(C c:codes(b,S,el,ml))ordered(all^S,r,0,0,[&](C o){int id=st[r].size();assert(id<65535);st[r].push_back({C(S),c,o});assert(index[r].emplace(key(S,c,o),C(id)).second);});nn[r]=st[r].size();}
  nn[b]=nn[0];
  for(int r=1;r<=b;r++){int j=b-r;for(U S:submasks(k,j))for(C c:codes(b,S,el,ml))ordered(all^S,r-1,0,0,[&](C o){U unused=all^(S|maskof(o,r-1));assert(pc(unused)==w);Group g{};g.hole=hm[unused];g.S=S;g.o=o;int i=0;for(U x=unused;x;x^=bit(x),i++){int y=first(x);U A=S|(1u<<y);C c1=append(b,S,el,ml,c,y),o1=C(y|(o<<4));g.in[i]=index[r-1].at(key(A,c1,o));if(r<b)g.out[i]=index[r].at(key(S,c,o1));else{U A1=maskof(o1,b);C c2=ordercode(b,b,A1,el,ml,o1);g.out[i]=index[0].at(key(A1,c2,0));}}groups[r].push_back(g);});}
  for(int r=0;r<b;r++)index[r].clear();
  for(int r=1;r<b;r++){vector<int> hits(nn[r]);for(auto&g:groups[r])for(int j=0;j<w;j++)hits[g.out[j]]++;for(int x:hits)assert(x==1);}
 }
 template<class F> void apply(const uint8_t* gap,U pool,I* x,I* y,F part)const{
  part(0,x);
  for(int r=1;r<=b;r++){
   if(r==b)fill(y,y+nn[b],extreme());
   for(auto &g:groups[r]){
    const auto* a=gap+g.hole*w;I z[12],sum=0;U S=_pdep_u32(g.S,pool),hh=holes[g.hole];int loc[12],ii=0;
    for(U v=hh;v;v^=bit(v),++ii){loc[ii]=first(v);int yy=first(_pdep_u32(bit(v),pool));z[ii]=x[g.in[ii]]*refstep(S,yy);sum+=z[ii];}
    assert(ii==w);
    for(int j=0;j<w;j++){
     I u=I(a[j])*(sum-z[j])+(j+1<w?I(a[j+1])*z[j+1]:0);
     int k=g.out[j];
     if(r==b){I den=localref(pool,C(loc[j]|(g.o<<4)),b);y[k]=valbest(y[k],divround(u,den));}
     else y[k]=u;
    }
   }
   swap(x,y);if(r<b)part(r,x);
  }
  if(b&1)copy(x,x+nn[b],y);
 }

};
map<tuple<int,int,int>,unique_ptr<Plan>> plans;
struct Geometry{const Plan* pl=nullptr;vector<uint8_t> gap;};
vector<Geometry> geom[5];
vector<I> cnt[BMAX+1]; vector<vector<I>> off[BMAX]; vector<U> choices[5][J]; vector<int> rankmask; vector<int> np[5]; vector<C> vals;
I N;
void initrank(){rankmask.resize(1u<<n);for(int a=0;a<=n;a++){auto v=submasks(n,a);for(int j=0;j<(int)v.size();j++)rankmask[v[j]]=j;}for(int b=1;b<=4;b++){np[b].resize(1u<<n);for(U S:submasks(n,b))np[b][S]=codes(b,S,EL,ML).size();for(int k=b;k<=n;k++)choices[b][k]=submasks(k,b);}
 for(int i=0;i<=B;i++)cnt[i].resize(1u<<n);for(U A:submasks(n,n-t))cnt[B][A]=1;
 int rem=n-t;for(int i=B-1;i>=0;i--){rem+=nb[i];off[i].resize(1u<<n);for(U A:submasks(n,rem)){auto &o=off[i][A];auto &vs=choices[nb[i]][rem];o.resize(vs.size());I s=0;for(int j=0;j<(int)vs.size();j++){U S=_pdep_u32(vs[j],A);o[j]=s;s+=I(np[nb[i]][S])*cnt[i+1][A^S];}cnt[i][A]=s;}}N=cnt[0][ALL];}
I base_rank(const U* S,I* stride){U A=ALL;I r=0;for(int i=0;i<B;i++){U loc=_pext_u32(S[i],A);r+=off[i][A][rankmask[loc]];A^=S[i];stride[i]=cnt[i+1][A];}return r;}
I rankq(const vector<int>& q,int slot){U S[BMAX]{};I stride[BMAX],ori[BMAX];int pos=0;for(int k=0;k<B;k++){int i=(slot+k)%B;C o=0;for(int j=0;j<nb[i];j++){int y=q[pos++];S[i]|=1u<<y;o|=C(y)<<(4*j);} // global physical site may be 16: handle without 4-bit site packing.
 C raw=0;for(int j=0;j<nb[i];j++){int y=q[pos-nb[i]+j];raw|=C(nb[i]-1-j)<<(4*pc(S[i]&((1u<<y)-1)));}auto[e,m]=detail6(S[i],EL,ML);ori[i]=codeid(nb[i],S[i],EL,ML,canon(nb[i],nb[i],e,m,raw));}
 I r=base_rank(S,stride);for(int i=0;i<B;i++)r+=ori[i]*stride[i];assert(r<N);return r;}
void prepare(){for(int b=1;b<=4;b++)makeprof(b);initrank();bool use[5]{};for(int i=0;i<B;i++)use[nb[i]]=true;for(int b=1;b<=4;b++)if(use[b]){int k=d+b;geom[b].resize(1u<<n);for(U A:submasks(n,k)){int e=pc(A&EL),m=pc(A&ML);auto key=make_tuple(b,e,m);auto &p=plans[key];if(!p)p=make_unique<Plan>(b,e,m);auto &g=geom[b][A];g.pl=p.get();int loc[J],i=0;for(U a=A;a;a^=bit(a))loc[i++]=first(a);g.gap.resize(p->holes.size()*(d+1));for(int h=0;h<(int)p->holes.size();h++){int y[12],j=0;for(U a=p->holes[h];a;a^=bit(a))y[j++]=loc[first(a)];assert(j==d+1);y[j]=n;for(int z=0;z<j;z++)g.gap[h*j+z]=y[z+1]-y[z];}}}printf("PARAM n=%d t=%d B=%d E=%d M=%d R=%d split=%d sign=%d cap=%llu kind=%d states=%llu\n",n,t,B,E,M,R,splitkind,sgn,(unsigned long long)CAP,kind,(unsigned long long)N);fflush(stdout);}
// Sum of reference weights in each partial or full profile.
vector<vector<I>> refMass[5];
int physical_code(int b,U S,const vector<int>& rev){
 C raw=0;for(int j=0;j<(int)rev.size();j++)raw|=C(j)<<(4*pc(S&((1u<<rev[j])-1)));
 auto [e,m]=detail6(S,EL,ML);return codeid(b,S,EL,ML,canon(b,rev.size(),e,m,raw));
}
vector<int> sites(U S){vector<int> a;for(;S;S^=bit(S))a.push_back(first(S));return a;}
void prepareRef(){
 for(int b=1;b<=4;b++){
  refMass[b].resize(1u<<n);
  for(int j=0;j<=b;j++)for(U S:submasks(n,j)){
   auto &v=refMass[b][S];v.resize(codes(b,S,EL,ML).size());auto a=sites(S);
   do{v[physical_code(b,S,a)]+=reforder(a);}while(next_permutation(a.begin(),a.end()));
  }
 }
}
I classmass(U prev,const vector<int>& chron){I v=1;for(int y:chron){assert(!(prev>>y&1));U free=(ALL^prev)&~((1u<<(y+1))-1);v*=free?first(free)-y:n-y;prev|=1u<<y;}return v;}
struct Rat{I a,b;};
vector<Rat> initial_ratios(int b,U S,U prev){
 vector<Rat> v(np[b][S],{0,0});auto rev=sites(S);
 do{int c=physical_code(b,S,rev);I w=reforder(rev);vector<int> chron(rev.rbegin(),rev.rend());I a=classmass(prev,chron);Rat &z=v[c];if(!z.b||(sgn>0?Z(a)*z.b<Z(z.a)*w:Z(a)*z.b>Z(z.a)*w))z={a,w};}while(next_permutation(rev.begin(),rev.end()));
 return v;
}
I factorial(int x){I v=1;for(int j=2;j<=x;j++)v*=j;return v;}
pair<I,I> init_density(){
 vals.resize(N);I mx=0,mn=UINT64_MAX,visit=0,init=factorial(t);auto masks=submasks(n,nb[0]);
 #pragma omp parallel for reduction(min:mn) reduction(max:mx) reduction(+:visit) schedule(dynamic,1)
 for(int i=0;i<(int)masks.size();i++){
  U S[4]={masks[i],0,0,0},A=ALL^S[0];auto v0=initial_ratios(nb[0],S[0],0);
  for(U k:choices[nb[1]][n-nb[0]]){
   S[1]=_pdep_u32(k,A);U A2=A^S[1];auto v1=initial_ratios(nb[1],S[1],S[0]);
   for(U l:choices[nb[2]][n-nb[0]-nb[1]]){
    S[2]=_pdep_u32(l,A2);auto v2=initial_ratios(nb[2],S[2],S[0]|S[1]);I stride[4],r=base_rank(S,stride);
    for(int a=0;a<(int)v0.size();a++)for(int b=0;b<(int)v1.size();b++)for(int c=0;c<(int)v2.size();c++){
     I num=v0[a].a*v1[b].a*v2[c].a,den=init*v0[a].b*v1[b].b*v2[c].b;
     assert(Z(num)*CAP<=UINT64_MAX);I x=divround(num*CAP,den);I id=r+I(a)*stride[0]+I(b)*stride[1]+I(c)*stride[2];assert(id<N);
     C code=enc(x);vals[id]=code;I z=dec(code);mn=min(mn,z);mx=max(mx,z);++visit;
    }
   }
  }
 }
 assert(visit==N);return{mn,mx};
}
string printz(Z a){if(!a)return "0";string s;while(a){s.push_back('0'+a%10);a/=10;}reverse(s.begin(),s.end());return s;}
struct StepResult{I mn,mx,visit;array<Z,4> dots;bool overflow;};
StepResult step(int slot,I divisor,bool dot=true){
 assert(B==3);int b=nb[slot],a=(slot+1)%B,c=(slot+2)%B;const auto pools=submasks(n,d+b);const auto &as=choices[nb[a]][t-b];I lo=UINT64_MAX,hi=0,visit=0;Z dots[4]={};int overflow=0;
 #pragma omp parallel reduction(min:lo) reduction(max:hi) reduction(+:visit,dots[:4]) reduction(|:overflow)
 {
 vector<I> rr,sa,sc,x,y,masses[4];U S[BMAX];
 #pragma omp for schedule(dynamic,1)
 for(int pi=0;pi<(int)pools.size();pi++){
  U pool=pools[pi],F=ALL^pool;const auto&g=geom[b][pool];const Plan&p=*g.pl;
  if(dot)for(int r=0;r<b;r++){
   masses[r].resize(p.nn[r]);
   for(int j=0;j<p.nn[r];j++){const State &st=p.st[r][j];U phys=_pdep_u32(st.S,pool);int id=codeid(b,phys,EL,ML,st.code);masses[r][j]=refMass[b][phys][id];}
  }
  for(U am:as){
   S[a]=_pdep_u32(am,F);S[c]=F^S[a];int pa=np[nb[a]][S[a]],pc1=np[nb[c]][S[c]];int K=p.nn[0],sz=K;for(int j=1;j<b;j++)sz=max(sz,p.nn[j]);
   rr.resize(K);sa.resize(K);sc.resize(K);x.resize(sz);y.resize(sz);U last=0;I r=0,stride[BMAX]{};
   for(int j=0;j<K;j++){U mask=p.st[0][j].S;if(j==0||mask!=last){last=mask;S[slot]=_pdep_u32(mask,pool);r=base_rank(S,stride);}rr[j]=r;r+=stride[slot];sa[j]=stride[a];sc[j]=stride[c];}
   for(int ia=0;ia<pa;ia++)for(int ic=0;ic<pc1;ic++){
    for(int j=0;j<K;j++){I id=rr[j]+I(ia)*sa[j]+I(ic)*sc[j];assert(id<N);x[j]=dec(vals[id]);}
    I fm=refMass[nb[a]][S[a]][ia]*refMass[nb[c]][S[c]][ic];
    p.apply(g.gap.data(),pool,x.data(),y.data(),[&](int r,const I*v){if(dot){Z z=0;for(int j=0;j<p.nn[r];j++)z+=Z(masses[r][j])*v[j];dots[r]+=z*fm;}});
    for(int j=0;j<K;j++){I raw=x[j],v=divround(raw,divisor);if(v>CAP){overflow=1;v=CAP;}C code=enc(v);I id=rr[j]+I(ia)*sa[j]+I(ic)*sc[j];vals[id]=code;I z=dec(code);lo=min(lo,z);hi=max(hi,z);}
    visit+=K;
   }
  }
 }
 }
 assert(visit==N);return{lo,hi,visit,{dots[0],dots[1],dots[2],dots[3]},bool(overflow)};
}
void io(bool write,int fd,void*data,size_t bytes,size_t off){char*p=(char*)data;while(bytes){ssize_t z=write?pwrite(fd,p,min<size_t>(bytes,1u<<28),off):pread(fd,p,min<size_t>(bytes,1u<<28),off);if(z<0&&errno==EINTR)continue;assert(z>0);p+=z;off+=z;bytes-=z;}}
void snapshot(int fd){for(size_t i=0;i<N;){size_t k=min<size_t>(N-i,1u<<22);io(true,fd,vals.data()+i,k*2,i*2);assert(fdatasync(fd)==0);posix_fadvise(fd,i*2,k*2,POSIX_FADV_DONTNEED);i+=k;}}
pair<I,I> ratio(int fd){vector<C> old(1u<<22);I a=sgn>0?UINT64_MAX:0,b=1;for(size_t i=0;i<N;){size_t k=min<size_t>(N-i,old.size());io(false,fd,old.data(),k*2,i*2);posix_fadvise(fd,i*2,k*2,POSIX_FADV_DONTNEED);for(size_t j=0;j<k;j++){I x=dec(vals[i+j]),y=dec(old[j]);if(!y){assert(sgn>0||!x);continue;}if(sgn>0?Z(x)*b<Z(a)*y:Z(x)*b>Z(a)*y){a=x;b=y;}}i+=k;}return{a,b};}
I queue_ref(const vector<int>&q,int slot){int pos=0;I w=1;for(int k=0;k<B;k++){int b=nb[(slot+k)%B];vector<int> rev;for(int j=b-1;j>=0;j--)rev.push_back(q[pos+j]);w*=reforder(rev);pos+=b;}return w;}
I qkey(const vector<int>&q){I key=0;for(int x:q)key=key*n+x;return key;}
void test_oracle(){
 assert(n<=9&&t<=7);vector<vector<int>> qs;vector<int> q;unordered_map<I,int> qi;
 function<void(U)> rec=[&](U S){if((int)q.size()==t){qi[qkey(q)]=qs.size();qs.push_back(q);return;}for(int y=0;y<n;y++)if(!(S>>y&1)){q.push_back(y);rec(S|(1u<<y));q.pop_back();}};rec(0);
 assert(N<=qs.size());I checks=0;
 for(int sign:{1,-1}){
  sgn=sign;init_density();vector<I> initial(N,extreme());
  for(auto&q:qs){I j=rankq(q,0),a=classmass(0,q),w=queue_ref(q,0);initial[j]=valbest(initial[j],divround(a*CAP,factorial(t)*w));}
  for(I j=0;j<N;j++)assert(vals[j]==enc(initial[j]));
  for(int slot=0;slot<B;slot++){
   vals.resize(N);for(I j=0;j<N;j++)vals[j]=enc(1000+(j*1237)%1000);
   vector<I> density(qs.size()),next(qs.size());
   for(int i=0;i<(int)qs.size();i++)density[i]=dec(vals[rankq(qs[i],slot)])*queue_ref(qs[i],slot);
   int b=nb[slot];array<Z,4> dots{};
   for(int r=0;r<b;r++){
    fill(next.begin(),next.end(),0);
    for(int i=0;i<(int)qs.size();i++){
     auto&q=qs[i];dots[r]+=density[i];U S=0;for(int y:q)S|=1u<<y;
     for(int p=0;p<n;p++){U V=(ALL^S)&((1u<<(p+1))-1);if(!V)continue;int y=31-__builtin_clz(V);vector<int> qq(q.begin()+1,q.end());qq.push_back(y);next[qi.at(qkey(qq))]+=density[i];}
    }
    density.swap(next);
   }
   I div=1;for(int j=0;j<b;j++)div*=n;div*=factorial(b);vector<I> want(N,extreme());
   for(int i=0;i<(int)qs.size();i++){auto&q=qs[i];int nxt=(slot+1)%B;I j=rankq(q,nxt);I v=divround(density[i],queue_ref(q,nxt));want[j]=valbest(want[j],v);checks++;}
   auto res=step(slot,div,true);assert(!res.overflow&&res.dots==dots);
   for(I j=0;j<N;j++){assert(want[j]!=extreme());assert(vals[j]==enc(divround(want[j],div)));}
  }
 }
 cout<<"ORACLE PASS literal="<<checks<<" kind="<<kind<<"\n";
}
int main(int argc,char**argv){
 assert(argc==13);n=atoi(argv[1]);E=atoi(argv[2]);M=atoi(argv[3]);R=atoi(argv[4]);sgn=atoi(argv[5]);H=atoi(argv[6]);splitkind=atoi(argv[7]);kind=atoi(argv[8]);bool oracle=atoi(argv[9]);
 for(int i=10;i<argc;i++){assert(B<BMAX);nb[B]=atoi(argv[i]);assert(nb[B]>=1&&nb[B]<=4);t+=nb[B++];}
 assert(B==3&&n<=18&&t<n&&n-t<=8&&E>=0&&M>=0&&E+M<=n&&R>=0&&R<=4&&abs(sgn)==1&&(splitkind==0||splitkind==1)&&0<=kind&&kind<=2);
 ALL=(1u<<n)-1;EL=(1u<<E)-1;ML=((1u<<(E+M))-1)^EL;d=n-t;prepare();prepareRef();if(oracle){test_oracle();return 0;}
 auto init=init_density();I mn=init.first,mx=init.second;cout<<"INIT min="<<mn<<" max="<<mx<<" scale="<<factorial(t)<<"\n"<<flush;
 char tmp[]="/tmp/transpose86-XXXXXX";int fd=mkstemp(tmp);assert(fd>=0);assert(unlink(tmp)==0);snapshot(fd);
 cpp_int scale=factorial(t),cycle=1;int slot=0;
 I mult=getenv("SCALE_MULT")?strtoull(getenv("SCALE_MULT"),nullptr,10):64;assert(mult>0&&mult<=1024);
 for(int h=0;h<H;){
  int b=nb[slot];I power=mult;for(int j=0;j<b;j++)power*=n;
  // A small divisor can clip lower densities safely. Upper clipping aborts,
  // hence no upper certificate is emitted after a saturated step.
  assert(Z(mx)*power<=UINT64_MAX);I div=max(I(1),ceildiv(mx*power,CAP));double start=omp_get_wtime();auto q=step(slot,div,true);
  for(int r=0;r<b;r++)cout<<"dot m="<<t+h+r<<" value="<<printz(q.dots[r])<<" scale="<<scale<<" denom="<<CAP<<"\n";
  if(q.overflow&&sgn<0){cout<<"INCONCLUSIVE upper overflow; increase SCALE_MULT\n"<<flush;return 3;}
  h+=b;mn=q.mn;mx=q.mx;scale*=div;cycle*=div;
  cout<<"h="<<h<<" slot="<<slot<<" b="<<b<<" div="<<div<<" min="<<mn<<" max="<<mx<<" clipped="<<q.overflow<<" sec="<<omp_get_wtime()-start<<"\n";
  if(h%t==0){auto [a,c]=ratio(fd);if(a==UINT64_MAX&&sgn>0){cout<<"INCONCLUSIVE all previous lower values zero\n"<<flush;return 4;}
   cout<<"cycle h="<<h<<" ratio="<<a<<"/"<<c<<" divprod="<<cycle<<" root="<<setprecision(12)<<powl(cycle.convert_to<long double>()*a/c,1.L/t)<<"\n";snapshot(fd);cycle=1;}
  cout<<flush;slot=(slot+1)%B;
 }
 assert(close(fd)==0);cout<<"COMPLETE h>="<<H<<"\n";
}
