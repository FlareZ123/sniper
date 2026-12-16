// Exact alternating-sign shortcut; fallback to the original GMP Sturm.
#define main old_sturm_main
#include "prism_fixedq_sturm32.cpp"
#undef main
#include <cmath>
#include <limits>

struct Sample{int n,e;}; // positive dyadic n*2^e
long double ld(const Z&z){if(z==0)return 0;size_t bits=mpz_sizeinbase(z.get_mpz_t(),2);if(bits<=64)return (long double)z.get_ui();Z a;mpz_tdiv_q_2exp(a.get_mpz_t(),z.get_mpz_t(),bits-64);return std::ldexp((long double)a.get_ui(),int(bits)-64);}
int exact_sign(const P&p,Sample s){Z v=p.back();if(s.e>=0){for(int i=int(p.size())-2;i>=0;i--){v*=-s.n;mpz_mul_2exp(v.get_mpz_t(),v.get_mpz_t(),s.e);v+=p[i];}}else{Z t;int d=0;for(int i=int(p.size())-2;i>=0;i--){v*=-s.n;d-=s.e;mpz_mul_2exp(t.get_mpz_t(),p[i].get_mpz_t(),d);v+=t;}}return sign(v);}
std::pair<int,long double> approx_sign(const std::vector<long double>&p,long double x){long double f=0,g=0;int d=int(p.size())-1;int parity=1;if(x<=1){for(int i=d;i>=0;i--){f=f*(-x)+p[i];g=g*x+p[i];}}else{x=1/x;for(int i=0;i<=d;i++){f=f*(-x)+p[i];g=g*x+p[i];}parity=d%2?-1:1;}return {(f>0?1:f<0?-1:0)*parity,g==0?0:std::abs(f)/g};}
// Floating point only proposes samples. The exact ordered sign sequence is the certificate.
bool sign_proof(const P&p,int grid){int d=int(p.size())-1;if(d==0)return true;std::vector<long double>a;for(auto&z:p){if(z<=0)return false;a.push_back(ld(z));}long double mn=1e9,mx=-1e9;for(int i=0;i<d;i++){long double v=std::log2(a[i]/a[i+1]);mn=std::min(mn,v);mx=std::max(mx,v);}if(!std::isfinite(mn)||!std::isfinite(mx)||mx-mn>1000)return false;int lo=int(std::floor(mn))-2,hi=int(std::ceil(mx))+2;int lg=0;while((1<<lg)<grid)lg++;assert((1<<lg)==grid);
 int old=0;long double best=-1;Sample rep{};std::vector<Sample> samples;
 for(int e=lo;e<=hi;e++)for(int n=grid;n<2*grid;n++){Sample s{n,e-lg};auto [sg,score]=approx_sign(a,std::ldexp((long double)n,s.e));if(!sg)continue;if(sg!=old){if(old)samples.push_back(rep);old=sg;best=-1;}if(score>best){best=score;rep=s;}}
 if(old)samples.push_back(rep);int prev=1,changes=0;for(auto s:samples){int sg=exact_sign(p,s);if(sg&&sg!=prev){changes++;prev=sg;}}int last=d%2?-1:1;if(last!=prev)changes++;return changes==d;}
int main(int argc,char**argv){if(argc<3){std::cerr<<"usage: checker q file [start [stop]]\n";return 2;}int q=atoi(argv[1]);std::ifstream in(argv[2]);assert(in);long long start=argc>3?atoll(argv[3]):0,stop=argc>4?atoll(argv[4]):(1LL<<60);int k,r;long long line=0,passed=0,degs=0,dp=0,signs=0,sturm=0;auto begin=std::chrono::steady_clock::now();while(in>>k>>r){assert(k>=1&&r>=0);std::vector<int>a(r);int C=0;for(int&i:a){assert(bool(in>>i));assert(i>0&&i<k);C+=i;}assert(C<=k&&std::is_sorted(a.begin(),a.end()));if(line++<start)continue;if(line-1>=stop)break;
 std::vector<Z> vals;P H=hstar(q,k,a,&vals);bool ok=sign_proof(H,8)||sign_proof(H,16)||sign_proof(H,32);if(ok)signs++;else{sturm++;ok=simple_negative(H);}if(!ok){std::cerr<<"FAIL q="<<q<<" k="<<k<<" a=";for(int x:a)std::cerr<<x<<",";std::cerr<<" H=";for(auto&z:H)std::cerr<<z<<",";std::cerr<<"\n";return 1;}
 // Every 127th residual: independent all-m DP, and Sturm even when signs passed.
 if((line-1)%127==0){assert(simple_negative(H));for(int m=0;m<int(vals.size());m++){assert(vals[m]==count_dp(m,k,a,q));dp++;}}
 passed++;degs+=H.size()-1;if(passed%1000==0)std::cerr<<"progress q="<<q<<" passed="<<passed<<" line="<<line<<" signs="<<signs<<" sturm="<<sturm<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
 }
 std::cout<<"PASS q="<<q<<" start="<<start<<" stop="<<std::min(stop,line)<<" profiles="<<passed<<" degrees="<<degs<<" independent_dp_values="<<dp<<" sign_certificates="<<signs<<" sturm_fallback="<<sturm<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-begin).count()<<"\n";
}
