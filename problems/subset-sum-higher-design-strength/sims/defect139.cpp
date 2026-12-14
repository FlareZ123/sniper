// Rank-free enumeration of centered scalar profiles by defect H=e-c.
// A139. Exact integer arithmetic, and one-sided primality/compositeness tests.
// Usage: defect139 Hmax [Dlo Dhi] [Hlo] [known] (known=1 uses A42/A60/A19).
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
#include <array>
#include <chrono>
#include <omp.h>
using namespace std;
using u64=uint64_t; using u128=__uint128_t;
static u64 mul(u64 a,u64 b,u64 q){return (u128)a*b%q;}
static u64 powmod(u64 a,u64 e,u64 q){u64 z=1;a%=q;for(;e;e>>=1,a=mul(a,a,q))if(e&1)z=mul(z,a,q);return z;}
static bool possible_prime(u64 p){
  static const int qs[]={2,3,5,7,11,13,17,19,23,29,31,37,41,43,47};
  if(p<2)return false;
  for(int q:qs){if(p==(u64)q)return true;if(p%q==0)return false;}
  // Every rejection is a strong Fermat witness. Passing is not used as a proof of primality.
  u64 k=p-1;int s=0;while(!(k&1)){k>>=1;s++;}
  for(u64 a:{2ULL,325ULL,9375ULL,28178ULL,450775ULL,9780504ULL,1795265022ULL}){
    if(a%p==0)continue;u64 x=powmod(a,k,p);if(x==1||x==p-1)continue;
    bool ok=false;for(int j=1;j<s;j++){x=mul(x,x,p);if(x==p-1){ok=true;break;}}
    if(!ok)return false;
  }return true;
}
static vector<int> spf;
static void divisors(int n, vector<int>& z){
  z.clear();z.push_back(1);
  while(n>1){int q=spf[n],power=1;size_t old=z.size();do{n/=q;power*=q;for(size_t i=0;i<old;i++)z.push_back(z[i]*power);}while(n>1&&n%q==0);}
}
struct Qdata{int q;vector<unsigned char> square;vector<vector<int>> orbit;};
static vector<Qdata> mods1,mods2;
static bool prime_small(int n){if(n<2)return false;for(int k=2;k*k<=n;k++)if(n%k==0)return false;return true;}
static void setup(){
  constexpr int P1=5040,P2=720720;
  for(int q=3;q<=P2+1;q+=2)if(P2%(q-1)==0&&prime_small(q)){
    Qdata m{q,vector<unsigned char>(q),{}};
    for(int x=0;x<q;x++)m.square[1LL*x*x%q]=1;
    if(P1%(q-1)==0){
      m.orbit.resize(q);
      for(int a=1;a<q;a++) {auto& v=m.orbit[a];v.push_back(1);for(int x=a;x!=1;x=1LL*x*a%q)v.push_back(x);}
      mods1.push_back(move(m));
    }else mods2.push_back(move(m));
  }
  assert(mods1.size()==26&&mods2.size()==54);
}
struct Profile{u64 p,v;int D,c,t;};
static bool square_at(const Profile& f,const Qdata& q,u64 x){
  u64 Q=q.q,p=f.p%Q,c=f.c%Q,t=f.t%Q,d=f.D%Q;
  u64 m=d*x%Q,P=p*x%Q;
  u64 M=(m+Q-2)%Q,N=((p+1)*m+Q-2)%Q;
  u64 z=((c*P%Q)*(c*P%Q)+4*(c*t%Q)*(M*N%Q))%Q;
  return q.square[z];
}
// Returns 0 (first-stage contradiction), 1 (second-stage contradiction), 2 (unresolved).
static int cover(const Profile& f,vector<int>& r,vector<int>& work,vector<unsigned char>& ok){
  int L=1;r.clear();r.push_back(0);
  for(const auto& q:mods1){
    int a=f.p%q.q;if(!a)continue;const auto& orbit=q.orbit[a];int o=orbit.size();
    ok.resize(o);int count=0;
    for(int j=0;j<o;j++)count+=(ok[j]=square_at(f,q,orbit[j]));
    if(!count)return 0;if(count==o)continue;
    int T=lcm(L,o);work.clear();
    for(int j:r)for(int k=j;k<T;k+=L)if(ok[k%o])work.push_back(k);
    if(work.empty())return 0;r.swap(work);L=T;
  }
  // Lift only as far as necessary, not immediately to the full 720720.
  for(const auto& q:mods2){
    int a=f.p%q.q;if(!a)continue;
    // q-1 is a period whether or not a has smaller order.
    int o=q.q-1,T=lcm(L,o);assert(720720%T==0);
    work.clear();
    for(int j:r)for(int k=j;k<T;k+=L)if(square_at(f,q,powmod(a,k%o,q.q)))work.push_back(k);
    if(work.empty())return 1;r.swap(work);L=T;
  }
  return 2;
}
struct Count{u64 base=0,pairs=0,arith=0,known=0,parity=0,composite=0,stage1=0,stage2=0,unresolved=0;u64 maxp=0;};
int main(int argc,char** argv){
  int Hmax=argc>1?atoi(argv[1]):1000000;
  int Dlo=argc>2?atoi(argv[2]):3,Dhi=argc>3?atoi(argv[3]):1000000000;
  int Hlo=argc>4?atoi(argv[4]):1,known=argc>5?atoi(argv[5]):1;
  assert(1<=Hlo&&Hlo<=Hmax&&Hmax<=100000000);
  if(!(Dlo&1))Dlo++;
  // c<=a+t, hence t(D^2-1)<=H+a<=2H; if known a' >=3, <=4H/3.
  while(Dhi>3&&Dhi>2*Hmax+1)Dhi=2*Hmax+1;
  int Dmax=3;while(1LL*(Dmax+2)*(Dmax+2)-1<=2LL*Hmax)Dmax+=2;
  Dhi=min(Dhi,Dmax);if(!(Dhi&1))Dhi--;
  int cap=max(Hmax,Dhi>0?(Dhi-1)*(Dhi-2):1);
  spf.resize(cap+1);for(int q=2;q<=cap;q++)if(!spf[q]){spf[q]=q;if(1LL*q*q<=cap)for(int j=q*q;j<=cap;j+=q)if(!spf[j])spf[j]=q;}
  setup();
  int threads=omp_get_max_threads();vector<Count> stats(threads);
  auto start=chrono::steady_clock::now();
  #pragma omp parallel for schedule(dynamic,1)
  for(int D=Dlo;D<=Dhi;D+=2){
    auto& z=stats[omp_get_thread_num()];
    vector<int> cs,as,bs,r,work;vector<unsigned char> ok;
    int DD=D*D,F=(D-1)*(D-2);divisors(F,cs);
    for(int c:cs){
      // A60's exact all-numerator min(v,p-v)>200000 implies E>100000.
      if(known&&100000LL*c>=Hmax+c)continue;
      int tlo=max(1,(Hlo+c+DD-1)/DD),thi=(Hmax+c)/DD;
      if(known)tlo=max(tlo,int((100000LL*c+DD)/DD)); // E=D^2 t/c >100000
      for(int t=tlo;t<=thi;t++){
        int H=DD*t-c;if(gcd(c,t)!=1)continue;assert(H>=Hlo&&H<=Hmax);z.base++;
        divisors(H,as);divisors(t,bs);
        for(int a:as){int aa=H/a;
          if(known&&(a<=2||a==4||aa<=2||aa==4))continue;
          if(1LL*t*(DD-1)>H+a)continue;
          for(int b:bs){z.pairs++;
            if((a+b)%c||gcd(a,b)!=1||gcd(b,D)!=1)continue;
            u64 K=(a+b)/c;if(!K)continue;
            u64 nn=1+(u64)aa*K;assert(nn%b==0);u64 n=nn/b;
            u64 p=1+(u64)(a+b)*n,v=1+(u64)a*n;
            assert(v==(u64)DD*(t/b)*K&&p-v==(u64)b*n&&gcd(p,(u64)D)==1&&p-v>=2);
            z.arith++;z.maxp=max(z.maxp,p);
            if(known&&(p<=10000000||min(v,p-v)<=200000)){z.known++;continue;}
            if(!(p&1)){z.parity++;continue;}
            if(!possible_prime(p)){z.composite++;continue;}
            int code=cover({p,v,D,c,t},r,work,ok);
            if(code==0)z.stage1++;else if(code==1)z.stage2++;else{
              z.unresolved++;
              #pragma omp critical
              cout<<"UNRESOLVED H="<<H<<" D="<<D<<" c="<<c<<" t="<<t<<" a="<<a<<" b="<<b<<" p="<<p<<" v="<<v<<" residue_count="<<r.size()<<endl;
            }
          }
        }
      }
    }
  }
  Count S;for(auto& z:stats){S.base+=z.base;S.pairs+=z.pairs;S.arith+=z.arith;S.known+=z.known;S.parity+=z.parity;S.composite+=z.composite;S.stage1+=z.stage1;S.stage2+=z.stage2;S.unresolved+=z.unresolved;S.maxp=max(S.maxp,z.maxp);}
  assert(S.arith==S.known+S.parity+S.composite+S.stage1+S.stage2+S.unresolved);
  cout<<"COMPLETE H=["<<Hlo<<","<<Hmax<<"] D=["<<Dlo<<","<<Dhi<<"] known="<<known<<" bases="<<S.base<<" divisor_pairs="<<S.pairs<<" profiles="<<S.arith<<" prior="<<S.known<<" even="<<S.parity<<" composite="<<S.composite<<" stage1="<<S.stage1<<" stage2="<<S.stage2<<" unresolved="<<S.unresolved<<" maxp="<<S.maxp<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  return S.unresolved?1:0;
}
