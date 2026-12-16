// Rigorous fixed-point path-cycle mean verifier. Input edge component intervals
// are constructed and checked by cert_fixed.py; each component error <= 2 ulps.
#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using boost::multiprecision::int256_t;
using I = __int128_t;
using W = int256_t;
struct C{I re=0, im=0;};
I parse(const std::string&s){I v=0; bool neg=s[0]=='-';for(size_t i=neg;i<s.size();++i){assert(s[i]>='0'&&s[i]<='9');v=v*10+(s[i]-'0');}return neg?-v:v;}
std::string str(I x){if(!x)return "0";bool neg=x<0;if(neg)x=-x;std::string a;while(x){a+=char('0'+x%10);x/=10;}if(neg)a+='-';std::reverse(a.begin(),a.end());return a;}
void addmul(W& re,W& im,C a,C b){re+=W(a.re)*b.re-W(a.im)*b.im;im+=W(a.re)*b.im+W(a.im)*b.re;}
int main(){
 int n,B;std::cin>>n>>B;assert(n>=3&&n<=26&&B>=16&&B<=116);const I sc=I(1)<<B;assert(sc>=24*n);
 std::vector<C> K(n);for(auto& x:K){std::string a,b;std::cin>>a>>b;x={parse(a),parse(b)};assert(x.re>=-sc-2&&x.re<=sc+2&&x.im>=-sc-2&&x.im<=sc+2);}assert(K[0].re==sc&&K[0].im==0);
 const int m=n-1;const uint32_t end=uint32_t(1)<<m;
 // Only keep entries for endpoints in S: each mask S occupies popcount(S) slots.
 std::vector<size_t> off(end+1);for(uint32_t s=0;s<end;++s)off[s+1]=off[s]+__builtin_popcount(s);
 std::vector<C> dp(off[end]);
 auto get=[&](uint32_t s,uint32_t bit){assert(s&bit);return dp[off[s]+__builtin_popcount(s&(bit-1))];};
 std::vector<I> lower(n+1,sc),upper(n+1,-sc);std::vector<uint32_t> worst(n+1);std::vector<uint64_t> count(n+1);const I err=8*n;
 for(uint32_t s=1;s<end;++s){
  int t=__builtin_popcount(s);W cr=0,ci=0;size_t idx=off[s];
  for(uint32_t js=s;js;js&=js-1){uint32_t bj=js&-js;int j=__builtin_ctz(bj)+1;uint32_t p=s^bj;C v;
   if(!p)v=K[j];else{W a=0,b=0;size_t pi=off[p];for(uint32_t is=p;is;is&=is-1){int i=__builtin_ctz(is)+1;addmul(a,b,dp[pi++],K[(j-i+n)%n]);}W den=W(sc)*(t-1);v={static_cast<I>(a/den),static_cast<I>(b/den)};}
   dp[idx++]=v;addmul(cr,ci,v,K[n-j]);
  }
  I value=static_cast<I>(cr/(W(sc)*t));int k=t+1;I lo=value-err,hi=value+err;
  if(lo<lower[k]){lower[k]=lo;worst[k]=s;}upper[k]=std::max(upper[k],hi);++count[k];
  if(s<end-1&&lo<=0){std::cerr<<"FAIL proper mask="<<s<<" degree="<<k<<" lower="<<str(lo)<<" upper="<<str(hi)<<"\n";return 1;}
  if(s==end-1&&hi>=0){std::cerr<<"FAIL full mask upper="<<str(hi)<<"\n";return 1;}
 }
 for(int k=2;k<=n;++k)std::cout<<"degree="<<k<<" masks="<<count[k]<<" min_lower_num="<<str(lower[k])<<" max_upper_num="<<str(upper[k])<<" worst_mask="<<worst[k]<<" / 2^"<<B<<"\n";
 std::cout<<"PASS n="<<n<<" proper="<<end-2<<" singleton=positive\n";
}
