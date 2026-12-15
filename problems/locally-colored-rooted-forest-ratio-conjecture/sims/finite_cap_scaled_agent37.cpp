// Exact directed-rounding coefficient enclosures with fixed-width scaling.
// Reuse the already checked binary convolution and its exact full-integer reference.
#define main exact_engine_main
#include "finite_cap_online_agent37.cpp"
#undef main
struct ScaledEngine {
 int N,m; bool up;
 Z P,qn=2386855,qd=10000000;
 V t,f,B,af,powq; std::vector<V>A,S,acc;
 ScaledEngine(int N,int m,bool up):N(N),m(m),up(up),P(Z(1)<<128),t(N+1),f(N+1),B(N+1),af(N+1),powq(N+1),A(m+1,V(N+1)),S(m+1,V(N+1)),acc(m+1,V(N+1)){
   assert(m>=1&&N>=1);f[0]=P;A[0][0]=P;powq[0]=P;
   for(int i=1;i<=N;++i)powq[i]=round(powq[i-1]*qn,qd);
   t[1]=powq[1];
 }
 Z round(const Z &x,const Z &d){Z z;if(up)mpz_cdiv_q(z.get_mpz_t(),x.get_mpz_t(),d.get_mpz_t());else mpz_fdiv_q(z.get_mpz_t(),x.get_mpz_t(),d.get_mpz_t());return z;}
 Z scaled(const Z&a,const Z&b){if(a==0||b==0)return 0;return round(a*b,P);}
 void leaf(int n){
   for(int k=n;k<=N;k+=n)B[k]+=round(t[n]*n*powq[k-n],P);
   f[n]=round(af[n]+B[n]*P,P*n);
   for(int j=1;j<=m&&j<=n;++j)if(n%j==0)S[j][n]=scaled(f[n/j],powq[n-n/j]);
   for(int k=1;k<=std::min(m,n);++k){
     Z z=acc[k][n];if(n%k==0)z+=S[k][n]*P;
     A[k][n]=round(z,P*k);
   }
   if(n<N){Z z=0;for(int k=1;k<=std::min(m,n);++k)z+=A[k][n];t[n+1]=round(z*qn,qd);}
 }
 void pair(const V&a,const V&b,V&out,int l,int mid,int r){
   int p=std::min(mid,r-l);
   product(a,l,mid,b,1,p,out,mid,r);
   product(a,1,std::min(l,r-l),b,l,mid,out,mid,r);
 }
 void solve(int l,int r){
   if(r-l==1){leaf(l);return;}int mid=l+(r-l)/2;solve(l,mid);
   pair(B,f,af,l,mid,r);
   for(int k=2;k<=m;++k)for(int j=1;j<k;++j)pair(S[j],A[k-j],acc[k],l,mid,r);
   solve(mid,r);
 }
 Counts run(){solve(1,N+1);return {std::move(t),std::move(f)};}
};
int main(int argc,char**argv){
 if(argc==1){
   for(int m=3;m<=10;++m){
     const int N=301;
     auto a=Engine(N,m).run(),l=ScaledEngine(N,m,false).run(),u=ScaledEngine(N,m,true).run();
     Z P=Z(1)<<128,pn=1,pd=1;
     for(int n=0;n<=N;++n){
       assert(l.t[n]*pd<=P*a.t[n]*pn&&P*a.t[n]*pn<=u.t[n]*pd);
       assert(l.f[n]*pd<=P*a.f[n]*pn&&P*a.f[n]*pn<=u.f[n]*pd);
       pn*=2386855;pd*=10000000;
     }
   }
   std::cout<<"SCALED_REFERENCE_ENCLOSURE_PASS"<<std::endl;return 0;
 }
 assert(argc>=3);int s=std::stoi(argv[1]),N=std::stoi(argv[2]);
 auto al=ScaledEngine(N,s-1,false).run(),au=ScaledEngine(N,s-1,true).run();
 auto bl=ScaledEngine(N,s,false).run(),bu=ScaledEngine(N,s,true).run();
 for(int n=1;n<=N;++n){
  assert(al.t[n]<=au.t[n]&&bl.t[n]<=bu.t[n]);
  assert(al.f[n]<=au.f[n]&&bl.f[n]<=bu.f[n]);
  if(n>s){Z cross=bl.t[n]*al.f[n-1]-au.t[n]*bu.f[n-1];if(cross<=0){std::cout<<"UNCERTAIN "<<s<<" "<<n<<std::endl;return 1;}}
 }
 std::cout<<"SCALED_CROSS_PASS "<<s<<" "<<N<<std::endl;
 if(argc>=5){
  Z num(argv[3]),den(argv[4]);Z qn=2386855,qd=10000000;
  assert(bl.t[N]*den*qd>bu.f[N-1]*num*qn);
  std::cout<<"SCALED_CROSSOVER_PASS "<<s<<" "<<N<<" "<<num<<"/"<<den<<std::endl;
 }
 // Approximate display only, not a certificate.
 std::cout<<"RATIO_LOWER "<<bl.t[N].get_d()/bu.f[N-1].get_d()*10000000/2386855<<std::endl;
}
