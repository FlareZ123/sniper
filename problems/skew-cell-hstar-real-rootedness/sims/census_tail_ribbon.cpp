// Build: g++ -O3 -std=c++17 census_tail_ribbon.cpp -lgmpxx -lgmp -o census_tail_ribbon
// Include the exact integer Bernstein/Sturm checker and binomial tables.
#define main census3_main
#include "census3.cpp"
#undef main
#include <tuple>
static const int LIM=96;
static Z HK[LIM][LIM][LIM];
static void init_hooks(int cap){
 // HK[b][t][m]: weak maps of the hook with a row of b and t further
 // cells in the column below its first cell.  Condition on the first value.
 for(int b=1;b<=cap;b++)for(int t=0;b+t<=cap;t++)for(int m=0;m<=cap;m++){
  HK[b][t][m]=ch(m+b-1,b-1)*ch(m+t,t);
  if(m)HK[b][t][m]+=HK[b][t][m-1];
 }
}
static V fromE(const V&E,int n){
 V H(E.size());
 for(size_t k=0;k<E.size();k++){for(size_t j=0;j<=k;j++){if(j%2)mpz_submul(H[k].get_mpz_t(),E[k-j].get_mpz_t(),C[n+1][j].get_mpz_t());else mpz_addmul(H[k].get_mpz_t(),E[k-j].get_mpz_t(),C[n+1][j].get_mpz_t());}assert(H[k]>=0);}
 assert(H[0]==1);while(H.back()==0)H.pop_back();return H;
}
static V tailpoly(int s,int b,int c,int t){
 int n=s+b+t,L=s+c,o=b-c;
 assert(s>=1&&b>=1&&t>=0&&c>=0&&o>=1&&o<=s);
 int d=n-std::max({s,b,t+1,o+1,t+1+(c==0)});
 // For t=0 the same bound holds.  Column expansion in the Kreweras determinant:
 // E = C(m+s,s)*HK[b,t,m] - C(m+o,o-1)*shifted_hook(L,t,m).
 // shifted_hook = C(m+L,L)*C(m+t+1,t+1) - HK[L,t+1,m].
 V E(d+1);
 for(int m=0;m<=d;m++){
  Z shifted=ch(m+L,L)*ch(m+t+1,t+1)-HK[L][t+1][m];
  E[m]=ch(m+s,s)*HK[b][t][m]-ch(m+o,o-1)*shifted;
  assert(E[m]>0);
 }
 return fromE(E,n);
}
static V ribbonpoly(int s,int b,int t,const std::vector<V>&W){
 // s cells above the last cell of the middle row (length b),
 // t below its first cell. Condition on middle row endpoint values u<=v,
 // then r=v-u. W[m][r] sums the two vertical-chain counts over u.
 int n=s+b+t,d=n-std::max({s+1,b,t+1});V E(d+1);
 for(int m=0;m<=d;m++){
  for(int r=0;r<=m;r++)mpz_addmul(E[m].get_mpz_t(),W[m][r].get_mpz_t(),ch(r+b-2,b-2).get_mpz_t());
  assert(E[m]>0);
 }
 return fromE(E,n);
}
static std::vector<V> ribbonweights(int s,int t,int d){
 std::vector<V> W(d+1);for(int m=0;m<=d;m++){
  W[m].resize(m+1);
  for(int r=0;r<=m;r++)for(int u=0;u<=m-r;u++)mpz_addmul(W[m][r].get_mpz_t(),ch(u+r+s,s).get_mpz_t(),ch(m-u+t,t).get_mpz_t());
 }return W;
}
static V product(const V&p,const V&q){V z(p.size()+q.size()-1);for(size_t i=0;i<p.size();i++)for(size_t j=0;j<q.size();j++)z[i+j]+=p[i]*q[j];return z;}
static void selftest(){
 // Known nonreal polynomials, with overlapping tails and all-negative roots
 // including dyadic and non-dyadic repeated roots.  No numerical root routine.
 for(int s=1;s<=12;s++)for(int b=1;b<=12;b++)for(int o=1;o<=std::min(s,b);o++){
  assert(tailpoly(s,b,b-o,1)==poly3(s,b,1,o,1));
 }
 for(int s=1;s<=10;s++)for(int b=2;b<=10;b++)for(int t=1;t<=10;t++){
  auto w=ribbonweights(s,t,s+b+t);auto p=ribbonpoly(s,b,t,w);
  if(s==1)assert(p==tailpoly(s,b,b-1,t));
  if(t==1)assert(p==tailpoly(t,b,b-1,s));
 }
 V H=poly3(46,45,1,39,1);assert(H==tailpoly(46,45,6,1));int sp=0;assert(bernstein(H,sp)==0);assert(negroots(H)<(int)H.size()-1);
 for(int a=1;a<=5;a++)for(int b=1;b<=5;b++){
  V z={1};for(int c=1;c<=4;c++)z=product(z,V{a,c*b});for(int k=0;k<2;k++)z=product(z,V{1,1});
  sp=0;int q=bernstein(z,sp);assert(q!=0);assert(negroots(z)==(int)z.size()-1);
  V w=product(z,V{1,1,1});sp=0;q=bernstein(w,sp);assert(q!=1);assert(negroots(w)==(int)w.size()-3);
 }
 std::cout<<"SELFTEST PASS\n";
}
struct Stat{long long count=0,bad=0,fall=0,splits=0;int maxsp=0;};
static void check(Stat&stat,const V&H,const std::string&shape){int sp=0,r=bernstein(H,sp);++stat.count;stat.splits+=sp;stat.maxsp=std::max(stat.maxsp,sp);if(r==-1){++stat.fall;r=negroots(H)==(int)H.size()-1;}if(!r){++stat.bad;std::cout<<"BAD "<<shape<<" degree="<<H.size()-1<<" negative_roots="<<negroots(H)<<"\nH=";for(auto&h:H)std::cout<<h<<",";std::cout<<std::endl;}}
static void report(const char* family,int lo,int hi,int n,const Stat&st){std::cout<<"DONE "<<family<<" s="<<lo<<".."<<hi<<" N="<<n<<" count="<<st.count<<" nonreal="<<st.bad<<" fallback="<<st.fall<<" splits="<<st.splits<<" maxsplit="<<st.maxsp<<std::endl;}
int main(int argc,char**argv){init();assert(argc==2||argc==5||argc==6);if(argc==2){init_hooks(91);selftest();return 0;}std::string mode=argv[1];int cap=atoi(argv[2]),lo=atoi(argv[3]),hi=atoi(argv[4]);int floor=argc==6?atoi(argv[5]):3;assert(cap<LIM-1&&cap>=floor&&floor>=3&&lo>=1&&hi>=lo);std::vector<Stat> stats(cap+1);
 if(mode=="tail"){
  init_hooks(cap);
  for(int s=lo;s<=hi&&s+3<=cap;s++)for(int b=1;s+b+2<=cap;b++)for(int o=1;o<=std::min(s,b);o++)for(int t=std::max(2,floor-s-b);s+b+t<=cap;t++){
   int c=b-o,n=s+b+t;V H=tailpoly(s,b,c,t);check(stats[n],H,"tail "+std::to_string(s)+","+std::to_string(b)+","+std::to_string(c)+","+std::to_string(t));
  }
 }else if(mode=="ribbon"){
  for(int s=lo;s<=hi&&s+3<=cap;s++)for(int t=1;t<=s&&s+t+2<=cap;t++){
   int d=std::min(s+t,cap-std::max(s+1,t+1));auto W=ribbonweights(s,t,d);
   for(int b=std::max(2,floor-s-t);s+b+t<=cap;b++){
    int n=s+b+t;V H=ribbonpoly(s,b,t,W);check(stats[n],H,"ribbon "+std::to_string(s)+","+std::to_string(b)+","+std::to_string(t));
   }
  }
 }else assert(false);
 for(int n=floor;n<=cap;n++)report(mode.c_str(),lo,hi,n,stats[n]);
}
