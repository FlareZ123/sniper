// A19: two fixed high shapes and independently iterated low-board gauges.
// A13 Ferrers boards. Common low and high survivor records throughout.
#define main product13_main
#include "parking_product_agent13.cpp"
#undef main
#include <boost/multiprecision/cpp_int.hpp>
#include <unordered_map>
#include <memory>
using Big=boost::multiprecision::cpp_int;
using Bank=unordered_map<u64,u64>;
using VV=vector<vector<u32>>;
using Family=array<VV,2>;
Big big128(u128 x){Big z=(u64)(x>>64);z<<=64;z+=(u64)x;return z;}
inline u64 ex(u64 a,u64 b){return upper?max(a,b):min(a,b);}
inline u64 best(u64 a,u64 b){return upper?min(a,b):max(a,b);}
inline u64 bad(){return upper?0:UINT64_MAX;}
// Correlated local candidates for both sources on a common projection.
// Shape 0 can be passed as a literal constant (avoids storing the fixed high board).
template<class Fn>void pairs(const Board&C,const VV* z0,const VV&z1,int s,Fn fn){
 auto& P=C.loc;int b=C.count(s),old=C.low?(s&1):!(s&1),k=b-old;
 int j=s>>1,ls=j|(1<<(T-1)),hs=j,a=C.low?ls:hs,f=C.low?hs:ls;
 const auto& a1=z1[a];const auto& f1=z1[f];const vector<u32>* a0=z0?&(*z0)[a]:nullptr,*f0=z0?&(*z0)[f]:nullptr;
 size_t K=P.pat[k].size(),K1=k<P.n&&k<T?P.pat[k+1].size():0;
 for(size_t mi=0;mi<P.masks[k].size();mi++){
  u32 m=P.masks[k][mi],holes=((1u<<P.n)-1)^m;
  int ys[32],gs[32],ranks[32],q=0;const u32 *vn1[32],*vn0[32],*an[32],*ao[32];size_t base[32];
  while(holes){int y=first(holes);holes&=holes-1;ys[q]=y;gs[q]=(holes?first(holes):P.n)-y;ranks[q]=pc(m&((1u<<y)-1));
   if(K1){base[q]=(size_t)P.rank[k+1][m|(1u<<y)]*K1;an[q]=P.addnew[k][ranks[q]].data();ao[q]=P.addold[k][ranks[q]].data();vn1[q]=a1.empty()?nullptr:a1.data()+base[q];vn0[q]=a0&&!a0->empty()?a0->data()+base[q]:nullptr;}
   else{assert(a1.empty()&&(!a0||a0->empty()));base[q]=0;an[q]=ao[q]=vn1[q]=vn0[q]=nullptr;}q++;
  }
  const u32* opp1=f1.empty()?nullptr:f1.data()+mi*K,*opp0=f0&&!f0->empty()?f0->data()+mi*K:nullptr;
  for(size_t p=0;p<K;p++){
   u32 w[2][32];array<u64,2>A{},Z{},F{};
   for(int h=0;h<q;h++){
    w[1][h]=vn1[h]?vn1[h][an[h][p]]:0;w[0][h]=z0?(vn0[h]?vn0[h][an[h][p]]:0):(vn1[h]?CAP:0);
    for(int i=0;i<2;i++)A[i]+=u64(gs[h])*w[i][h];
   }
   for(int i=0;i<2;i++)Z[i]=q?w[i][q-1]:0;
   F[1]=opp1?opp1[p]:0;F[0]=z0?(opp0?opp0[p]:0):(opp1?CAP:0);
   if(!old)fn(mi*K+p,A,Z,F,q?ys[0]:P.n);
   else for(int h=0;h<q;h++){
    array<u64,2>aa,zz;
    for(int i=0;i<2;i++){i64 d=i64(h?w[i][h-1]:0)-w[i][h];i64 x=i64(A[i])+gs[h]*d,y=i64(Z[i])+(h==q-1?d:0);assert(x>=0&&y>=0);aa[i]=x;zz[i]=y;}
    int r=h==0?(q>1?ys[1]:P.n):ys[0];fn(base[h]+ao[h][p],aa,zz,F,r);
   }
  }
 }
}
using Eight=array<Hull,8>;
int hid(int d,int i,int k){return 4*d+2*i+k;}
using High=vector<vector<Eight>>;
High high_support(const Board&B){
 High H(NS);
 #pragma omp parallel for schedule(dynamic,1)
 for(int s=0;s<NS;s++)if(feasible(s)){
  H[s].resize(G+1);
  pairs(B,nullptr,B.v,s,[&](size_t p,const auto&A,const auto&Z,const auto&F,int r){
   (void)Z;for(int d=0;d<2;d++)for(int i=0;i<2;i++)for(int k=0;k<2;k++){
    u32 den=d?B.v[s][p]:CAP;H[s][r][hid(d,i,k)].put({roundcoef(F[i],den),roundcoef(A[k],den)});
   }
  });
  for(int r=B.rmin(s);r<=B.rmax(s);r++)for(auto&h:H[s][r]){h.flush();assert(!h.a.empty());}
 }
 size_t v=0;for(auto&r:H)for(auto&x:r)for(auto&h:x)v+=h.a.size();cerr<<"high_hull_vertices="<<v<<"\n";return H;
}
struct Step{Family next;array<Rate,2> family,self;u64 scale=1;};
// Compute max over source pairs within each high-run fiber, then min over
// high runs and low predecessor completions (all inequalities reverse for upper).
Step step(const Board&A,const High&H,const Family&v,bool update,bool single=false){
 Step out;for(auto&x:out.next)x.resize(NS);vector<array<Rate,4>>rates(NS);u32 mx=0;
 #pragma omp parallel for schedule(dynamic,1) reduction(max:mx)
 for(int s=0;s<NS;s++)if(feasible(s)){
  size_t n=v[0][s].size();assert(n==v[1][s].size());if(update)for(int d=0;d<2;d++)out.next[d][s].assign(n,upper?0:UINT32_MAX);
  int r0=A.rmin(s),r1=A.rmax(s);
  pairs(A,&v[0],v[1],s,[&](size_t p,const auto&aa,const auto&zz,const auto&ff,int r_unused){
   (void)r_unused;
   u64 z[2]={bad(),bad()},self[2]={bad(),bad()};
   for(int r=r0;r<=r1;r++){
    u64 a[2]={aa[0]+u64(r)*zz[0],aa[1]+u64(r)*zz[1]};
    const auto&hh=H[s][r];
    for(int d=0;d<2;d++){
     u64 b=hh[hid(d,d,d)].query(a[d],ff[d]);self[d]=ex(self[d],b);u64 q=b;
     if(!single)for(int i=0;i<2;i++)for(int k=0;k<2;k++)if(i!=d||k!=d)q=best(q,hh[hid(d,i,k)].query(a[i],ff[k]));
     z[d]=ex(z[d],q);
    }
   }
   for(int d=0;d<2;d++){
    assert(z[d]&&z[d]!=UINT64_MAX);rates[s][d].put(z[d],u64(D)*v[d][s][p]);rates[s][2+d].put(self[d],u64(D)*v[d][s][p]);
    if(update){u64 div=u64(D)*32,y=upper?(z[d]+div-1)/div:z[d]/div;assert(y&&y<UINT32_MAX);u32& a=out.next[d][s][p];a=upper?max<u32>(a,y):min<u32>(a,y);}
   }
  });
  if(update)for(auto&x:out.next)for(u32 a:x[s]){assert(a&&a<UINT32_MAX);mx=max(mx,a);}
 }
 for(auto&rs:rates)for(int d=0;d<2;d++)if(rs[d].valid){out.family[d].put(rs[d].a,rs[d].b);out.self[d].put(rs[d+2].a,rs[d+2].b);}
 if(update){assert(mx);out.scale=u64(32)*mx;
 #pragma omp parallel for schedule(dynamic,1)
  for(int s=0;s<NS;s++)for(auto&x:out.next)for(u32& a:x[s]){u64 y=u64(a)*CAP;a=upper?(y+mx-1)/mx:y/mx;assert(a);}
 }return out;
}
// All unweighted prefix monomials from A68 occupancy-only DP.
Bank totals(int n,int final,int degree,bool low){
 using Rows=unordered_map<u64,vector<u64>>;Local C(n,0,0);Rows cur;cur[0]={1};
 for(int p=0;p<final;p++){
  Rows nxt;for(const auto&kv:cur){u64 key=kv.first;int used=0;for(int j=0;j<p;j++)used+=(key>>(4*j))&15;
   int maxmark=min(degree-used,low?1:degree);
   for(int k=0;k<=maxmark;k++){
    u64 kk=key|(u64(k)<<(4*p));auto&z=nxt[kk];assert(z.empty());z.assign(C.masks[p+1].size(),0);
    for(size_t mi=0;mi<C.masks[p].size();mi++){
     u32 mask=C.masks[p][mi],holes=((1u<<n)-1)^mask;
     while(holes){int y=first(holes);holes&=holes-1;u32 next=mask|(1u<<y);u64 w=(holes?first(holes):n)-y;
      if(low&&k)w=!holes;if(!low&&k){u32 rem=((1u<<n)-1)^next;int r=rem?first(rem):n;for(int j=0;j<k;j++)w*=r;}
      u128 val=u128(w)*kv.second[mi]+z[C.rank[p+1][next]];assert(val<=UINT64_MAX);z[C.rank[p+1][next]]=val;
     }
    }
   }
  }cur.swap(nxt);
 }Bank out;for(const auto&kv:cur){u128 sum=0;for(u64 q:kv.second)sum+=q;assert(sum<=UINT64_MAX);out.emplace(kv.first,u64(sum));}return out;
}
struct Term{int i,j;u64 mass;array<u128,2> high;};
struct Prefix{
 Marked X;vector<vector<Term>> terms;vector<u64> total,residual;vector<array<u32,2>> highmin,highmax;
 Prefix(const Board&A,const Board&B):X(A.loc,true,2),terms(NS),total(NS),residual(NS),highmin(NS),highmax(NS){
  Marked Y(B.loc,false,2);vector<Bank>ax(T+1),ay(T+1);
  for(int b=max(0,T-G);b<=min(L,T);b++){ax[b]=totals(L,b,b,true);ay[T-b]=totals(G,T-b,b,false);}
  u128 all=0;
  for(int s=0;s<NS;s++)if(feasible(s)){
   int b=pc(s),h=T-b,stage[16]={},k=0,j=0;for(int i=0;i<T;i++){if(s&(1<<i))stage[++k]=j;else j++;}
   const auto&w=B.v[s];highmin[s]={CAP,*min_element(w.begin(),w.end())};highmax[s]={CAP,*max_element(w.begin(),w.end())};
   u128 z=0,p=0;
   for(int m=0;m<(1<<b);m++){
    u64 x=0,y=0;bool ok=true;int ii=0,jj=0;for(int i=1;i<=b;i++)if(m&(1<<(i-1))){if(!stage[i]){ok=false;break;}x|=1ull<<(4*(i-1));y+=1ull<<(4*(stage[i]-1));if(!ii)ii=i;else jj=i;}
    if(!ok)continue;u128 mass=u128(ax[b].at(x))*ay[h].at(y);z+=mass;
    if(pc(m)<=2){p+=mass;if(!mass)continue;u128 h0=u128(CAP)*ay[h].at(y),h1=Y.dot(h,stage[ii],stage[jj],w);terms[s].push_back({ii,jj,u64(mass),{h0,h1}});}
   }
   assert(p<=z&&z<=UINT64_MAX);total[s]=z;residual[s]=z-p;all+=z;
  }
  u128 expected=N-T+1;for(int j=1;j<T;j++)expected*=N+1;assert(all==expected);cerr<<"prefix_mass="<<dec(all)<<" PASS\n";
 }
 array<u128,3> bound(const Family&v)const{
  vector<array<u128,3>> z(NS);
 #pragma omp parallel for schedule(dynamic,1)
  for(int s=0;s<NS;s++)if(feasible(s)){
   int b=pc(s);u128 sum=0;array<u128,2> a{};
   for(const auto&t:terms[s]){
    array<u128,2>c;for(int d=0;d<2;d++){c[d]=X.dot(b,t.i,t.j,v[d][s])*t.high[d];a[d]+=c[d];}
    sum+=upper?min(c[0],c[1]):max(c[0],c[1]);
   }
   array<u128,2>rem;
   for(int d=0;d<2;d++){const auto&w=v[d][s];u32 r=upper?*max_element(w.begin(),w.end()):*min_element(w.begin(),w.end());rem[d]=u128(residual[s])*r*(upper?highmax[s][d]:highmin[s][d]);a[d]+=rem[d];}
   z[s]={sum+(upper?min(rem[0],rem[1]):max(rem[0],rem[1])),a[0],a[1]};
  }
  array<u128,3>r{};for(auto a:z)for(int i=0;i<3;i++)r[i]+=a[i];return r;
 }
};
// Exact transport from a local family to a fixed stronger product witness.
// A finer low seed can be used without storing its joint state product.
Big qdot(P p,const Big&x,const Big&y){return p.x*x+p.y*y;}
Big bquery(const Hull&H,const Big&x,const Big&y){size_t l=0,r=H.a.size()-1;assert(!H.a.empty()&&x>=0&&y>=0);while(l<r){size_t m=(l+r)/2;if(qdot(H.a[m],x,y)<=qdot(H.a[m+1],x,y))r=m;else l=m+1;}Big z=qdot(H.a[l],x,y);if(upper)z=-z;assert(z>=0);return z;}
i64 prodcoef(i64 a,i64 b){assert(upper?(a<=0&&b<=0):(a>=0&&b>=0));u128 z=u128(upper?-a:a)*u128(upper?-b:b);z=(z+(upper?D-1:0))/D;assert(z<(u128(1)<<61));return upper?-i64(z):i64(z);}
struct Transport{
 vector<Hull> H;VV vg;vector<u32> wg;vector<u128> pref;
 Transport(const Board&seed,const Board&B,const Board&A):H(NS),vg(NS),wg(NS),pref(NS){
  assert(seed.loc.K>=A.loc.K&&seed.loc.O>=A.loc.O);
  auto X=extract(seed),Y=extract(B);
  #pragma omp parallel for schedule(dynamic,1)
  for(int s=0;s<NS;s++)if(feasible(s)){
   for(int r=seed.rmin(s);r<=seed.rmax(s);r++)for(P x:X[s][r].a)for(P y:Y[s][r].a)H[s].put({prodcoef(x.x,y.x),prodcoef(x.y,y.y)});H[s].flush();assert(!H[s].a.empty());
  }
  vector<vector<u32>>map(T+1);
  for(size_t b=0;b<seed.loc.pat.size();b++)for(u64 p:seed.loc.pat[b])map[b].push_back(A.loc.find(b,A.loc.canon(b,p)));
  #pragma omp parallel for schedule(dynamic,1)
  for(int s=0;s<NS;s++)if(feasible(s)){
   int b=seed.count(s);size_t K=seed.loc.pat[b].size(),J=A.loc.pat[b].size();vg[s].assign(A.loc.size(b),upper?UINT32_MAX:0);
   for(size_t mi=0;mi<seed.loc.masks[b].size();mi++)for(size_t p=0;p<K;p++){u32& a=vg[s][mi*J+map[b][p]];u32 x=seed.v[s][mi*K+p];a=upper?min(a,x):max(a,x);}
   for(u32 x:vg[s])assert(x&&x<UINT32_MAX);
   const auto&w=B.v[s];wg[s]=upper?*min_element(w.begin(),w.end()):*max_element(w.begin(),w.end());
  }
  // Prefix dot of the target product, computed exactly to degree two, with
  // the exact omitted mass calibrated by the literal mask extrema.
  Prefix P(seed,B);
  #pragma omp parallel for schedule(dynamic,1)
  for(int s=0;s<NS;s++)if(feasible(s)){
   int b=seed.count(s);const auto&v=seed.v[s];u128 z=0;for(auto&t:P.terms[s])z+=P.X.dot(b,t.i,t.j,v)*t.high[1];
   u32 ext=upper?*max_element(v.begin(),v.end()):*min_element(v.begin(),v.end());z+=u128(P.residual[s])*ext*(upper?P.highmax[s][1]:P.highmin[s][1]);pref[s]=z;
  }
  size_t vert=0;for(auto&h:H)vert+=h.a.size();cerr<<"transport_vertices="<<vert<<"\n";
 }
 void run(const Family&v,int h,const Big&num,const Big&den,int steps)const{
  const u64 K=1ull<<48;vector<Big>u(NS);u64 global=bad();
  vector<u64>g(NS);
  #pragma omp parallel for schedule(dynamic,1)
  for(int s=0;s<NS;s++)if(feasible(s)){
   u64 x=bad();const auto&a=v[0][s];const auto&b=v[1][s];assert(a.size()==vg[s].size());
   for(size_t i=0;i<a.size();i++){
    u64 p=best(u64(CAP)*a[i],u64(wg[s])*b[i]),q=u64(wg[s])*vg[s][i];u128 z=u128(p)*K;u64 w=(z+(upper?q-1:0))/q;x=ex(x,w);
   }assert(x&&x!=UINT64_MAX);g[s]=x;
  }
  for(int s=0;s<NS;s++)if(feasible(s)){global=ex(global,g[s]);u[s]=g[s];}
  Big scale=den*K;
  for(int k=0;k<=steps;k++){
   vector<Big>next(NS);Big count=0,rn=0,rd=1;
   for(int s=0;s<NS;s++)if(feasible(s)){
    int j=s>>1,l=j|(1<<(T-1));next[s]=bquery(H[s],u[l],u[j]);count+=big128(pref[s])*u[s];Big a=next[s],b=u[s]*D;
    if(rn==0||(upper?a*rd>rn*b:a*rd<rn*b)){rn=a;rd=b;}
   }
   cout<<"BOUND t="<<T<<" upper="<<upper<<" m="<<T+h+k<<" kind=transport-"<<h<<" num="<<count*num<<" den="<<scale<<" rate_num="<<rn<<" rate_den="<<rd<<" approx="<<rn.convert_to<long double>()/rd.convert_to<long double>()<<"\n";
   u.swap(next);scale*=D;
  }
  cout<<"TRANSPORT h="<<h<<" global="<<global<<"/"<<K<<"\n"<<flush;
 }
};
// Literal oracle: direct full-queue projection, exact continuation counts,
// checks both directed pointwise family transitions and exact prefix weights.
struct ORow{vector<int>q;int s;size_t l,h;u64 prefix;vector<int>edges;};
struct Oracle{
 vector<ORow>r;vector<Big>exact;unordered_map<u64,size_t>ix;
 u64 key(const vector<int>&q)const{u64 k=0;for(int y:q)k=k*N+y;return k;}
 Oracle(const Board&A,const Board&B){if(N>8)return;vector<int>q;
  auto rec=[&](auto&&rec,u32 m,u64 prefix)->void{if(int(q.size())==T){
   int s=0;for(int i=0;i<T;i++)if(q[i]<L)s|=1<<i;
   auto ind=[&](const Board&C){int b=C.count(s),k=0;vector<pair<int,int>> u;for(int y:q)if((y<L)==C.low)u.push_back({y-(C.low?0:L),k++});sort(u.begin(),u.end());u64 c=0;u32 m=0;for(int i=0;i<b;i++){m|=1u<<u[i].first;c|=u64(u[i].second)<<(4*i);}return size_t(C.loc.rank[b][m])*C.loc.pat[b].size()+C.loc.find(b,C.loc.canon(b,c));};
   ix[key(q)]=r.size();r.push_back({q,s,ind(A),ind(B),prefix,{}});return;
  }for(int y=0;y<N;y++)if(!(m&(1u<<y))){int z=y+1;while(z<N&&(m&(1u<<z)))z++;q.push_back(y);rec(rec,m|(1u<<y),prefix*(z-y));q.pop_back();}};rec(rec,0,1);
  exact.assign(r.size(),1);
  for(auto&a:r){u32 m=0;for(int y:a.q)m|=1u<<y;for(int x=0;x<N;x++){int y=x;while(y>=0&&(m&(1u<<y)))y--;if(y<0)continue;auto q=a.q;rotate(q.begin(),q.begin()+1,q.end());q.back()=y;a.edges.push_back(ix.at(key(q)));}}
 }
 u64 val(const Family&v,const Board&B,const ORow&a,int d)const{return u64(v[d][a.s][a.l])*(d?B.v[a.s][a.h]:CAP);}
 void check(const Family&v,const Board&B,const Step&st,const Big&num,const Big&den,const array<u128,3>&count,bool update){if(r.empty())return;
  Big total=0;vector<Big>e(r.size());
  for(size_t i=0;i<r.size();i++){
   const auto&a=r[i];u64 now=best(val(v,B,a,0),val(v,B,a,1));assert(upper?Big(now)*num>=exact[i]*den:Big(now)*num<=exact[i]*den);
   u64 x=0;for(int j:a.edges){x+=best(val(v,B,r[j],0),val(v,B,r[j],1));e[i]+=exact[j];}
   for(int d=0;d<2;d++){
    if(update){u128 lhs=u128(x)*CAP,rhs=u128(st.scale)*val(st.next,B,a,d);assert(upper?lhs<=rhs:lhs>=rhs);}
    auto R=st.family[d];u128 lhs=u128(x)*R.b,rhs=u128(R.a)*val(v,B,a,d);assert(upper?lhs<=rhs:lhs>=rhs);
   }
   total+=exact[i]*a.prefix;
  }
  Big bound=big128(count[0])*num;assert(upper?bound>=total*den:bound<=total*den);exact.swap(e);
 }
};
int main(int argc,char**argv){
 // n t L Klo Olo Khi Ohi upper threads high-seed horizon [single=0]
 assert(argc>=12&&argc<=16);N=atoi(argv[1]);T=atoi(argv[2]);L=atoi(argv[3]);G=N-L;NS=1<<T;int kl=atoi(argv[4]),ol=atoi(argv[5]),kh=atoi(argv[6]),oh=atoi(argv[7]),H=atoi(argv[11]);upper=atoi(argv[8]);omp_set_num_threads(atoi(argv[9]));bool single=argc>=13&&atoi(argv[12]);int trsteps=argc>=14?atoi(argv[13]):-1,seedkl=argc>=15?atoi(argv[14]):kl,seedol=argc>=16?atoi(argv[15]):ol;assert(N<=24&&T<=12&&L>0&&G>0&&T<N&&H>=0);
 Board A(true,L,kl,ol),B(false,G,kh,oh);for(auto&x:A.v)vector<u32>().swap(x);
 unique_ptr<Transport> trans;
 {Board seed(true,L,seedkl,seedol);if(string(argv[10])!="-")restore(argv[10],seed,B);if(trsteps>=0)trans=make_unique<Transport>(seed,B,A);}
 auto HH=high_support(B);Prefix prefix(A,B);Oracle oracle(A,B);Family v;for(auto&x:v)x.resize(NS);
 for(int s=0;s<NS;s++)if(feasible(s)){
  size_t n=A.loc.size(A.count(s));v[0][s].assign(n,CAP);u32 r=upper?prefix.highmin[s][1]:prefix.highmax[s][1];u64 K=u64(CAP)*CAP;u64 x=upper?(K+r-1)/r:K/r;assert(x&&x<UINT32_MAX);v[1][s].assign(n,x);
 }
 Big num=1,den=Big(CAP)*CAP;
 for(int h=0;h<=H;h++){
  auto start=chrono::steady_clock::now();if(trans&&(h%5==0||h==H))trans->run(v,h,num,den,trsteps);auto dot=prefix.bound(v);auto next=step(A,HH,v,h<H,single);Rate family;for(auto a:next.family)family.put(a.a,a.b);oracle.check(v,B,next,num,den,dot,h<H);
  auto emit=[&](const char*kind,u128 c,Rate r){cout<<"BOUND t="<<T<<" upper="<<upper<<" m="<<T+h<<" kind="<<kind<<" num="<<big128(c)*num<<" den="<<den<<" rate_num="<<r.a<<" rate_den="<<r.b<<" approx="<<(long double)r.a/r.b<<"\n";};
  emit("local-family",dot[0],family);emit("local-constant",dot[1],next.self[0]);emit("local-product",dot[2],next.self[1]);cout<<"STEP h="<<h<<" scale="<<next.scale<<"/"<<CAP<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n"<<flush;
  if(h<H){v.swap(next.next);num*=next.scale;den*=CAP;}
 }
 if(!oracle.r.empty())cout<<"LITERAL_ORACLE PASS rows="<<oracle.r.size()<<"\n";
}
