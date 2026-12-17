// A19: two-witness, branchwise-switching mask gauge with termwise prefix bounds.
// Reuses the pinned A13 product and A68/A78 calibration/hull code.
#include "gauge78_renamed.hpp"
using Eight=array<Hull,8>;
using PairGauge=array<vector<Big>,2>;
constexpr u64 C0=u64(CAP)*CAP;
int id(int d,int i,int k){return 4*d+2*i+k;}
Big directed(const Big&a,const Big&b){return upper?max(a,b):min(a,b);}
Big envelope(const Big&a,const Big&b){return upper?min(a,b):max(a,b);}

// Shape 0 is the literal constant CAP^2. Shape 1 is the fitted product.
// Each half of a mixed row uses the same predecessor, including its initial
// high occupied run r. The denominator shape is independent of the sources.
vector<Eight> switching_hulls(const Board&A,const Board&B){
 vector<Eight> H(NS);
 #pragma omp parallel for schedule(dynamic,1)
 for(int s=0;s<NS;s++)if(feasible(s)){
  int j=s>>1,l=j|(1<<(T-1)),r0=A.rmin(s),r1=A.rmax(s);
  vector<Eight>X(G+1),Y(G+1);
  A.candidates(s,[&](size_t p,u64 a,u64 z,u64 f,int r){
   u64 a0=u64(L-r)*CAP,z0=r<L?CAP:0,f0=feasible(j)?CAP:0;
   for(int d=0;d<2;d++)for(int i=0;i<2;i++)for(int k=0;k<2;k++){
    u32 den=d?A.v[s][p]:CAP;int w=id(d,i,k);
    i64 yy=roundcoef(k?f:f0,den);
    for(int v=r0;v<=r1;v++)
     X[v][w].put({roundcoef(i?a+u64(v)*z:a0+u64(v)*z0,den),yy});
   }
  });
  B.candidates(s,[&](size_t p,u64 a,u64 z,u64 f,int r){
   (void)z;
   u64 f0=feasible(l)?CAP:0,a0=u64(G-r)*CAP;
   for(int d=0;d<2;d++)for(int i=0;i<2;i++)for(int k=0;k<2;k++){
    u32 den=d?B.v[s][p]:CAP;int w=id(d,i,k);
    Y[r][w].put({roundcoef(i?f:f0,den),roundcoef(k?a:a0,den)});
   }
  });
  for(int r=r0;r<=r1;r++)for(int w=0;w<8;w++){
   X[r][w].flush();Y[r][w].flush();
   assert(!X[r][w].a.empty()&&!Y[r][w].a.empty());
   for(P x:X[r][w].a)for(P y:Y[r][w].a)
    H[s][w].put({product_coef(x.x,y.x),product_coef(x.y,y.y)});
  }
  for(auto&h:H[s]){h.flush();assert(!h.a.empty());}
 }
 size_t vertices=0;for(auto&hs:H)for(auto&h:hs)vertices+=h.a.size();
 cout<<"switch_vertices="<<vertices<<"\n"<<flush;return H;
}
PairGauge switch_advance(const vector<Eight>&H,const PairGauge&u){
 PairGauge v={vector<Big>(NS),vector<Big>(NS)};
 for(int s=0;s<NS;s++)if(feasible(s)){
  int j=s>>1,l=j|(1<<(T-1));
  for(int d=0;d<2;d++){
   bool first=true;
   for(int i=0;i<2;i++)for(int k=0;k<2;k++){
    Big z=query(H[s][id(d,i,k)],u[i][l],u[k][j]);
    v[d][s]=first?z:envelope(v[d][s],z);first=false;
   }
   assert(v[d][s]>0);
  }
 }return v;
}
struct Term{u128 c,lo,hi;};
struct TermCalibration{
 vector<vector<Term>>terms;vector<u64>mn,mx;
 TermCalibration(const Board&A,const Board&B):terms(NS),mn(NS),mx(NS){
  PrefixBank P(A,B);
  #pragma omp parallel for schedule(dynamic,1)
  for(int s=0;s<NS;s++)if(feasible(s)){
   int b=pc(s),h=T-b,stage[16]={},k=0,j=0;
   for(int i=0;i<T;i++)if(s&(1<<i))stage[++k]=j;else j++;
   const auto&v=A.v[s];const auto&w=B.v[s];
   mn[s]=u64(*min_element(v.begin(),v.end()))**min_element(w.begin(),w.end());
   mx[s]=u64(*max_element(v.begin(),v.end()))**max_element(w.begin(),w.end());
   assert(mn[s]>0);
   u128 used=0;
   auto add=[&](int i,int j){
    if((i&&!stage[i])||(j&&!stage[j]))return;
    u64 x=0,y=0;
    for(int z:{i,j})if(z){x|=1ull<<(4*(z-1));y+=1ull<<(4*(stage[z]-1));}
    u128 mass=u128(P.ax[b].at(x))*P.ay[h].at(y);
    u128 dot=P.X.dot(b,i,j,v)*P.Y.dot(h,stage[i],stage[j],w);
    assert(dot>=mass*mn[s]&&dot<=mass*mx[s]);
    terms[s].push_back({mass*C0,dot,dot});used+=mass;
   };
   add(0,0);
   for(int i=1;i<=b;i++){add(i,0);for(int j=i+1;j<=b;j++)add(i,j);}
   assert(used==P.partial[s]);
   u64 rem=P.total[s]-P.partial[s];
   terms[s].push_back({u128(rem)*C0,u128(rem)*mn[s],u128(rem)*mx[s]});
  }
 }
 // The sum of termwise maxima/minima is at least as sharp as choosing
 // a single witness after summing all terms in a mask.
 array<Big,4> count(const PairGauge&u)const{
  array<Big,4>z{}; // termwise, maskwise, constant, product
  for(int s=0;s<NS;s++)if(feasible(s)){
   Big c=0,p=0;
   for(const auto&t:terms[s]){
    Big a=big128(t.c)*u[0][s],b=big128(upper?t.hi:t.lo)*u[1][s];
    z[0]+=envelope(a,b);c+=a;p+=b;
   }
   z[1]+=envelope(c,p);z[2]+=c;z[3]+=p;
  }
  assert(upper?z[0]<=z[1]:z[0]>=z[1]);return z;
 }
};
struct BigRate{
 Big n=0,d=1;
 void put(const Big&a,const Big&b){assert(a>0&&b>0);if(n==0||(upper?a*d>n*b:a*d<n*b)){n=a;d=b;}}
};
void emit(int h,const Big&c,const Big&scale,const BigRate&r,const char*kind){
 assert(c>0&&r.n>0);
 cout<<"BOUND t="<<T<<" upper="<<upper<<" m="<<T+h<<" num="<<c<<" den="<<scale
     <<" rate_num="<<r.n<<" rate_den="<<r.d<<" kind="<<kind<<"\n";
}
void literal_check(Oracle&O,const PairGauge&u,const PairGauge&next,
                   const vector<Eight>&H,const Big&scale,const Big&count){
 if(O.rows.empty())return;
 vector<Big>e(O.rows.size());Big total=0;
 for(size_t p=0;p<O.rows.size();p++){
  const auto&r=O.rows[p];Big v=envelope(C0*u[0][r.s],r.w*u[1][r.s]);
  assert(upper?v>=O.exact[p]*scale:v<=O.exact[p]*scale);
  int j=r.s>>1,l=j|(1<<(T-1));
  for(int d=0;d<2;d++)for(int i=0;i<2;i++)for(int k=0;k<2;k++){
   Big actual=0;
   for(int z:r.edges){
    const auto&q=O.rows[z];int src=(q.s&(1<<(T-1)))?i:k;
    actual+=u[src][q.s]*(src?q.w:C0);
   }
   Big a=query(H[r.s][id(d,i,k)],u[i][l],u[k][j])*(d?r.w:C0);
   assert(upper?a>=D*actual:a<=D*actual);
  }
  Big ev=0;for(int z:r.edges){e[p]+=O.exact[z];const auto&q=O.rows[z];ev+=envelope(C0*u[0][q.s],q.w*u[1][q.s]);}
  Big nv=envelope(C0*next[0][r.s],r.w*next[1][r.s]);
  assert(upper?nv>=D*ev:nv<=D*ev);
  total+=O.exact[p]*r.prefix;
 }
 assert(upper?count>=total*scale:count<=total*scale);O.exact.swap(e);
}
int main(int argc,char**argv){
 // n t L Klo Olo Khi Ohi upper threads checkpoint horizon
 assert(argc==12);N=atoi(argv[1]);T=atoi(argv[2]);L=atoi(argv[3]);G=N-L;NS=1<<T;
 int kl=atoi(argv[4]),ol=atoi(argv[5]),kh=atoi(argv[6]),oh=atoi(argv[7]),horizon=atoi(argv[11]);
 upper=atoi(argv[8]);omp_set_num_threads(atoi(argv[9]));
 assert(N<=20&&T<=11&&L>0&&G>0&&T<N&&horizon>=0);
 Board A(true,L,kl,ol),B(false,G,kh,oh);
 if(string(argv[10])!="-")restore(argv[10],A,B);
 auto H=switching_hulls(A,B);TermCalibration C(A,B);Oracle O(A,B);
 Big scale=(Big(1)<<64)*C0;
 PairGauge u={vector<Big>(NS),vector<Big>(NS)};
 vector<Big>baseline(NS);
 for(int s=0;s<NS;s++)if(feasible(s)){
  u[0][s]=scale/C0;
  if(upper)u[1][s]=(scale+C.mn[s]-1)/C.mn[s];else u[1][s]=scale/C.mx[s];
  assert(u[1][s]>0);baseline[s]=u[1][s];
 }
 int switch_gain=0,term_gain=0;
 for(int h=0;h<=horizon;h++){
  auto next=switch_advance(H,u);auto counts=C.count(u);
  BigRate family,r0,r1;Big oldcount=0;
  vector<Big>nextbase(NS);
  for(int s=0;s<NS;s++)if(feasible(s)){
   int j=s>>1,l=j|(1<<(T-1));
   for(int d=0;d<2;d++)family.put(next[d][s],D*u[d][s]);
   r0.put(query(H[s][id(0,0,0)],u[0][l],u[0][j]),D*u[0][s]);
   r1.put(query(H[s][id(1,1,1)],u[1][l],u[1][j]),D*u[1][s]);
   assert(upper?u[1][s]<=baseline[s]:u[1][s]>=baseline[s]);
   nextbase[s]=query(H[s][id(1,1,1)],baseline[l],baseline[j]);
   for(const auto&t:C.terms[s])oldcount+=big128(upper?t.hi:t.lo)*baseline[s];
  }
  assert(upper?counts[0]<=oldcount:counts[0]>=oldcount);
  switch_gain+=counts[0]!=oldcount;term_gain+=counts[0]!=counts[1];
  if(h==0){assert(counts[0]==counts[2]);}
  literal_check(O,u,next,H,scale,counts[0]);
  emit(h,counts[0],scale,family,"family");
  emit(h,counts[2],scale,r0,"constant");
  emit(h,counts[3],scale,r1,"product");
  cout<<"GAIN m="<<T+h<<" old="<<oldcount<<" mask="<<counts[1]<<" terms="<<counts[0]<<"\n"<<flush;
  u.swap(next);baseline.swap(nextbase);scale*=D;
 }
 cout<<"SWITCH_SUMMARY switch_gain="<<switch_gain<<" term_gain="<<term_gain<<"\n";
 if(!O.rows.empty())cout<<"SWITCH_LITERAL_ORACLE PASS rows="<<O.rows.size()<<"\n";
}
