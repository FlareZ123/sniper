// Integer interval certificate for a batch of congruent-number elliptic curves.
// C++17 + Boost.Multiprecision headers. No floating-point operations.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <string>
#include <fstream>
#include <thread>
#include <mutex>
#include <atomic>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using boost::multiprecision::cpp_int;
using U=__uint128_t; using I=__int128_t; using u64=uint64_t;
constexpr u64 Q=1ULL<<62;
U ceildiv(U a,U b){return a/b+(a%b!=0);}
string dec(I x){if(x<0)return "-"+dec(-x);string s;do{s+=char('0'+x%10);x/=10;}while(x);reverse(s.begin(),s.end());return s;}
struct Interval{u64 lo,hi;};
// Machin's identity: pi=16 atan(1/5)-4 atan(1/239).
// Enclose each alternating sum by exact rational arithmetic.
struct Rat{cpp_int a,b;};
Rat add(Rat x,Rat y){return{x.a*y.b+y.a*x.b,x.b*y.b};}
Rat scale(Rat x,int k){return{x.a*k,x.b};}
Rat atan_partial(int p,int terms){Rat r{0,1};cpp_int power=p;for(int j=0;j<terms;++j){r=add(r,{j%2?-1:1,cpp_int(2*j+1)*power});power*=p*p;}return r;}
void constants(){cpp_int S("1000000000000000000000000000000"),pl("3141592653589793238462643383279"),sl("1414213562373095048801688724209");
 Rat lo=add(scale(atan_partial(5,30),16),scale(atan_partial(239,31),-4));
 Rat hi=add(scale(atan_partial(5,31),16),scale(atan_partial(239,30),-4));
 assert(lo.a*S>pl*lo.b && hi.a*S<(pl+1)*hi.b);
 assert(sl*sl<2*S*S && (sl+1)*(sl+1)>2*S*S);}
Interval c_interval(int D){cpp_int S("1000000000000000000000000000000"),pl("3141592653589793238462643383279"),sl("1414213562373095048801688724209");
 cpp_int dl=cpp_int(2)*D*(D%2?sl:S),dh=cpp_int(2)*D*(D%2?sl+1:S);
 cpp_int l=pl*Q/dh,h=((pl+1)*Q+dl-1)/dl;return{l.convert_to<u64>(),h.convert_to<u64>()};}
Interval exp_interval(Interval c,int num,int den){cpp_int d=cpp_int(Q)*den,a=cpp_int(c.hi)*num,b=cpp_int(c.lo)*num;assert(a<2*d);
 auto poly=[&](cpp_int x,int n,bool up){cpp_int numerator=1,denominator=1,power=1;for(int k=1;k<=n;k++){power*=x;numerator*=k*d;if(k%2)numerator-=power;else numerator+=power;denominator*=k*d;}assert(numerator>=0);cpp_int v=numerator*Q;if(up)v+=denominator-1;return (v/denominator).convert_to<u64>();};return{poly(a,19,false),poly(b,20,true)};}
Interval mul(Interval a,Interval b){return{u64(U(a.lo)*b.lo/Q),u64(ceildiv(U(a.hi)*b.hi,Q))};}
vector<int> coeff(int N){vector<int>a((N+3)/4);for(int b=0;int64_t(b)*b+1<=N;b+=2)for(int x=1;int64_t(x)*x+int64_t(b)*b<=N;x+=2){int val=((x+b)%4==1?x:-x)*(b?2:1);a[(int64_t(x)*x+int64_t(b)*b-1)/4]+=val;}return a;}
struct Char{bool even;vector<int>pr;vector<vector<int8_t>> sym;Char(int n):even(n%2==0){if(even){n/=2;assert(n%2);}for(int p=3;int64_t(p)*p<=n;p+=2)if(n%p==0){pr.push_back(p);n/=p;assert(n%p);}if(n>1)pr.push_back(n);for(int p:pr){vector<int8_t>s(p,-1);s[0]=0;for(int64_t j=1;j<=p/2;j++)s[j*j%p]=1;sym.push_back(move(s));}}
int get(int n){int z=even&&n%8==5?-1:1;for(size_t i=0;i<pr.size();i++){z*=sym[i][n%pr[i]];if(!z)break;}return z;}};
struct Wide{U lo,hi;};
Wide g(Interval e,int num,int den=1){return{U(e.lo)*den/num,ceildiv(U(e.hi)*den,num)};}
void step(Wide& T,Wide a,Wide b,int hn,int hd){T.lo+=(a.lo+b.lo)*hn/(2*hd);T.hi+=ceildiv((a.hi+b.hi)*hn,2*hd);}
int main(int argc,char**argv){assert(argc>=2);constants();vector<int>ds;int Dread;ifstream input(argv[1]);while(input>>Dread)ds.push_back(Dread);assert(!ds.empty());int cutoff=argc>2?stoi(argv[2]):22;int threads=argc>3?stoi(argv[3]):3;assert(cutoff==22 && threads>=1 && threads<=3);vector<int>Ns;int Nmax=0;for(int D:ds){assert(D%8>=5);auto c=c_interval(D);int N=int(ceildiv(U(cutoff)*Q,c.lo));N+=(4-(N-1)%4)%4;N=max(N,101);assert(U(c.lo)*N>=U(cutoff)*Q);Ns.push_back(N);Nmax=max(Nmax,N);}auto a=coeff(Nmax);
 atomic<size_t> idx(0); mutex output; auto worker=[&]{for(;;){size_t j=idx.fetch_add(1);if(j>=ds.size())break;int D=ds[j],N=Ns[j];auto c=c_interval(D);Char chi(D);constexpr int B=101;vector<Interval> e((N-1)/4+1);e[0]=exp_interval(c,1,1);auto m=exp_interval(c,4,1);for(size_t i=1;i<e.size();++i)e[i]=mul(e[i-1],m);
 vector<Interval> f(16*B-15);f[0]=e[0];auto mf=exp_interval(c,1,16);for(size_t i=1;i<f.size();++i)f[i]=mul(f[i-1],mf);
 U tailIntegral=ceildiv(U(e.back().hi)*Q,U(c.lo)*N);Wide T{0,tailIntegral};I lo=0,hi=0;
 auto term=[&](int n,U err){int an=a[(n-1)/4]*chi.get(n);U l=T.lo>err?T.lo-err:0,h=T.hi;U v=an<0?-(int64_t)an:an;if(an>=0){lo+=I(v*l/n);hi+=I(ceildiv(v*h,n));}else{lo-=I(ceildiv(v*h,n));hi-=I(v*l/n);}};
 for(int n=N;n>=B;n-=4){term(n,ceildiv(U(2)*Q,U(n)*n));if(n>B)step(T,g(e[(n-5)/4],n-4),g(e[(n-1)/4],n),4,1);}
 for(int k=16*B-1;k>=16;--k){step(T,g(f[k-16],k,16),g(f[k+1-16],k+1,16),1,16);if(k%64==16){int n=k/16;term(n,ceildiv(U(2)*Q,B*B)+ceildiv(Q,U(2048)*n*n));}}
 U tail=ceildiv(U(8)*e.back().hi*Q,U(cutoff)*c.lo);lo=2*lo-I(tail);hi=2*hi+I(tail);
 // Integer outward-rounded derivative interval in units 1/1000.
 I milo=lo*1000/I(Q)-(lo<0),mihi=hi*1000/I(Q)+1;lock_guard<mutex> guard(output);
 cout<<(lo>0?"PASS ":"HOLD ")<<"D="<<D<<" cutoff="<<N<<" fixed-point c=["<<c.lo<<","<<c.hi<<"] derivative in ["<<dec(milo)<<","<<dec(mihi)<<"]/1000\n"<<flush;
 }};vector<thread> pool;for(int i=0;i<threads;i++)pool.emplace_back(worker);for(auto& t:pool)t.join();
}
