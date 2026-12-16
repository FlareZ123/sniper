// Exact exclusion by distinct residues; any collision is inconclusive.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint64_t;using W=__uint128_t;
constexpr U MOD=(U(1)<<61)-1;
U add(U a,U b){U s=a+b;return s>=MOD?s-MOD:s;}
U sub(U a,U b){return a>=b?a-b:a+MOD-b;}
U mul(U a,U b){W x=W(a)*b;U y=U(x&MOD)+U(x>>61);return y>=MOD?y-MOD:y;}
constexpr U X=153824782641U;
struct Eval{U p,q;};
Eval step(Eval a,U x,U w){return {sub(mul(x,a.p),mul(w*w,a.q)),add(a.p,mul(add(x,2*w),a.q))};}
struct Entry{U h;uint32_t bits;uint8_t q;};
std::vector<Entry> v;
int N;
// The first core vertex is implicit zero. A core must end in a one.
void rec(int n,Eval a,uint32_t bits){
 if(n>=2 && (bits&(1u<<(n-2)))){
  Eval c=a;for(int t=n;t<N;++t)c=step(c,X,1);
  v.push_back({c.p,bits,(uint8_t)n});
 }
 if(n==N-1)return;
 rec(n+1,step(a,X,0),bits);
 rec(n+1,step(a,X,2),bits|(1u<<(n-1)));
}
int main(int argc,char**argv){int maxn=argc>1?std::atoi(argv[1]):24;if(maxn<2||maxn>26)return 2;for(N=2;N<=maxn;++N){v.clear();v.reserve(1u<<(N-2));rec(1,{X,1},0);Eval c={X,1};for(int t=1;t<N;++t)c=step(c,X,1);v.push_back({c.p,0,1});if(v.size()!=(1u<<(N-2)))return 3;std::sort(v.begin(),v.end(),[](auto&a,auto&b){return a.h<b.h;});for(size_t i=1;i<v.size();++i)if(v[i].h==v[i-1].h){std::cout<<"INCONCLUSIVE residue collision "<<N<<" "<<v[i-1].q<<":"<<v[i-1].bits<<" "<<v[i].q<<":"<<v[i].bits<<std::endl;return 1;}std::cout<<N<<" "<<v.size()<<" distinct residues"<<std::endl;}}
