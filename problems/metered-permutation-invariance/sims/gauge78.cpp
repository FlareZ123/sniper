// Agent 78: per-visibility-mask gauge transport with two spatial factors.
// A13 factor boards, A68 exact prefix calibration.
#include "prefix_product68_renamed.hpp"
#include <boost/multiprecision/cpp_int.hpp>
using Big=boost::multiprecision::cpp_int;
Big big128(u128 x){Big z=(u64)(x>>64);z<<=64;z+=(u64)x;return z;}
i64 product_coef(i64 a,i64 b){
 assert(upper?(a<=0&&b<=0):(a>=0&&b>=0));
 u128 z=u128(upper?-a:a)*u128(upper?-b:b);
 z=(z+(upper?D-1:0))/D;
 assert(z<(u128(1)<<61));
 return upper?-i64(z):i64(z);
}
vector<Hull> joint_hulls(const Board&A,const Board&B){
 auto X=extract(A),Y=extract(B);vector<Hull> H(NS);
 #pragma omp parallel for schedule(dynamic,1)
 for(int s=0;s<NS;s++)if(feasible(s)){
  for(int r=A.rmin(s);r<=A.rmax(s);r++)
   for(P x:X[s][r].a)for(P y:Y[s][r].a)
    H[s].put({product_coef(x.x,y.x),product_coef(x.y,y.y)});
  H[s].flush();assert(!H[s].a.empty());
 }
 size_t vertices=0;for(auto&h:H)vertices+=h.a.size();
 cout<<"joint_vertices="<<vertices<<"\n";return H;
}
Big qdot(P p,const Big&x,const Big&y){return p.x*x+p.y*y;}
Big query(const Hull&H,const Big&x,const Big&y){
 assert(x>=0&&y>=0&&!H.a.empty());size_t l=0,r=H.a.size()-1;
 while(l<r){size_t m=(l+r)/2;if(qdot(H.a[m],x,y)<=qdot(H.a[m+1],x,y))r=m;else l=m+1;}
 Big z=qdot(H.a[l],x,y);if(upper)z=-z;assert(z>=0);return z;
}
vector<Big> gauge_advance(const vector<Hull>&H,const vector<Big>&u){
 vector<Big>next(NS);for(int s=0;s<NS;s++)if(feasible(s)){
  int j=s>>1,l=j|(1<<(T-1));next[s]=query(H[s],u[l],u[j]);assert(next[s]>0);
 }return next;
}
struct Calibration{
 vector<u128>lo,hi;vector<u64>mn,mx;
 Calibration(const Board&A,const Board&B):lo(NS),hi(NS),mn(NS),mx(NS){
  PrefixBank P(A,B);
  #pragma omp parallel for schedule(dynamic,1)
  for(int s=0;s<NS;s++)if(feasible(s)){
   int b=pc(s),h=T-b,stage[16]={},k=0,j=0;
   for(int i=0;i<T;i++)if(s&(1<<i))stage[++k]=j;else j++;
   const auto&v=A.v[s];const auto&w=B.v[s];
   mn[s]=u64(*min_element(v.begin(),v.end()))**min_element(w.begin(),w.end());
   mx[s]=u64(*max_element(v.begin(),v.end()))**max_element(w.begin(),w.end());
   assert(mn[s]>0);
   u128 z=P.X.dot(b,0,0,v)*P.Y.dot(h,0,0,w);
   for(int i=1;i<=b;i++)if(stage[i])z+=P.X.dot(b,i,0,v)*P.Y.dot(h,stage[i],0,w);
   for(int i=1;i<=b;i++)if(stage[i])for(int j=i+1;j<=b;j++)if(stage[j])
    z+=P.X.dot(b,i,j,v)*P.Y.dot(h,stage[i],stage[j],w);
   assert(z>=u128(mn[s])*P.partial[s]&&z<=u128(mx[s])*P.partial[s]);
   u64 residual=P.total[s]-P.partial[s];
   lo[s]=z+u128(mn[s])*residual;hi[s]=z+u128(mx[s])*residual;
  }
 }
 Big bound(const vector<Big>&u)const{
  Big z=0;for(int s=0;s<NS;s++)if(feasible(s))z+=u[s]*big128(upper?hi[s]:lo[s]);return z;
 }
};
u64 value(const Board&A,const Board&B,const vector<int>&q){
 int s=0;for(int i=0;i<T;i++)if(q[i]<L)s|=1<<i;
 auto val=[&](const Board&C){
  int b=C.count(s),k=0;vector<pair<int,int>> u;
  for(int i=0;i<T;i++)if((q[i]<L)==C.low)u.push_back({q[i]-(C.low?0:L),k++});
  sort(u.begin(),u.end());u64 code=0;u32 m=0;
  for(int j=0;j<b;j++){m|=1u<<u[j].first;code|=u64(u[j].second)<<(4*j);}
  return C.v[s][(size_t)C.loc.rank[b][m]*C.loc.pat[b].size()+C.loc.find(b,C.loc.canon(b,code))];
 };
 return u64(val(A))*val(B);
}
struct Row{vector<int>q;u32 mask;int s;u64 w,prefix;vector<int>edges;};
struct Oracle{
 vector<Row>rows;vector<Big> exact;unordered_map<u64,int>index;
 u64 key(const vector<int>&q){u64 k=0;for(int y:q)k=k*N+y;return k;}
 Oracle(const Board&A,const Board&B){
  if(N>8)return;
  vector<int>q;
  auto rec=[&](auto&&rec,u32 m,u64 prefix)->void{
   if(int(q.size())==T){
    int s=0;for(int i=0;i<T;i++)if(q[i]<L)s|=1<<i;
    index[key(q)]=rows.size();rows.push_back({q,m,s,value(A,B,q),prefix,{}});return;
   }
   for(int y=0;y<N;y++)if(!(m&(1u<<y))){
    int z=y+1;while(z<N&&(m&(1u<<z)))z++;
    q.push_back(y);rec(rec,m|(1u<<y),prefix*(z-y));q.pop_back();
   }
  };rec(rec,0,1);
  exact.assign(rows.size(),1);
  for(auto&r:rows)for(int a=0;a<N;a++){
   int y=a;while(y>=0&&(r.mask&(1u<<y)))y--;if(y<0)continue;
   auto q=r.q;rotate(q.begin(),q.begin()+1,q.end());q.back()=y;
   r.edges.push_back(index.at(key(q)));
  }
 }
 void check(const vector<Big>&u,const vector<Big>&next,const Big&scale,const Big&count){
  if(rows.empty())return;
  vector<Big>e(rows.size());Big total=0;
  for(size_t i=0;i<rows.size();i++){
   const auto&r=rows[i];Big v=u[r.s]*r.w;
   assert(upper?v>=exact[i]*scale:v<=exact[i]*scale);
   Big weighted=0;
   for(int j:r.edges){e[i]+=exact[j];weighted+=u[rows[j].s]*rows[j].w;}
   assert(upper?next[r.s]*r.w>=D*weighted:next[r.s]*r.w<=D*weighted);
   total+=exact[i]*r.prefix;
  }
  assert(upper?count>=total*scale:count<=total*scale);exact.swap(e);
 }
};
int main(int argc,char**argv){
 // n t L Klo Olo Khi Ohi upper threads checkpoint horizon
 assert(argc==12);N=atoi(argv[1]);T=atoi(argv[2]);L=atoi(argv[3]);G=N-L;NS=1<<T;
 int kl=atoi(argv[4]),ol=atoi(argv[5]),kh=atoi(argv[6]),oh=atoi(argv[7]),horizon=atoi(argv[11]);
 upper=atoi(argv[8]);omp_set_num_threads(atoi(argv[9]));
 assert(N<=18&&T<=11&&L>0&&G>0&&T<N&&horizon>=0);
 Board A(true,L,kl,ol),B(false,G,kh,oh);
 if(string(argv[10])!="-")restore(argv[10],A,B);
 auto H=joint_hulls(A,B);Calibration C(A,B);Oracle O(A,B);
 Big scale=Big(1)<<80;vector<Big>u(NS);
 for(int s=0;s<NS;s++)if(feasible(s)){
  if(upper)u[s]=(scale+C.mn[s]-1)/C.mn[s];else u[s]=scale/C.mx[s];assert(u[s]>0);
 }
 for(int h=0;h<=horizon;h++){
  auto next=gauge_advance(H,u);Big count=C.bound(u),rn=0,rd=1;
  for(int s=0;s<NS;s++)if(feasible(s)){
   Big a=next[s],b=u[s]*D;
   if(rn==0||(upper?a*rd>rn*b:a*rd<rn*b)){rn=a;rd=b;}
  }
  assert(rn>0);O.check(u,next,scale,count);
  cout<<"BOUND t="<<T<<" upper="<<upper<<" m="<<T+h<<" num="<<count<<" den="<<scale
      <<" rate_num="<<rn<<" rate_den="<<rd<<" approx="<<rn.convert_to<long double>()/rd.convert_to<long double>()<<"\n"<<flush;
  u.swap(next);scale*=D;
 }
 if(!O.rows.empty())cout<<"LITERAL_ORACLE PASS rows="<<O.rows.size()<<"\n";
}
