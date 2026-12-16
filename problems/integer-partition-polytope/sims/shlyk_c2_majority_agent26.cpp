#include <boost/multiprecision/cpp_int.hpp>
#include <vector>
#include <iostream>
#include <stdexcept>
#include <map>
#include <set>
using namespace std;
using Z=boost::multiprecision::cpp_int;
void check(bool b, const char* message, int n) {if(!b)throw runtime_error(string(message)+" n="+to_string(n));}
Z choose(int n,int k){Z a=1;for(int i=1;i<=k;++i)a=a*(n-i+1)/i;return a;}
void enumerate(int n,int lo,vector<int>& v,long long& total,long long& collision,long long& high){
 if(n==0){++total; map<int,int> m; for(int w:v)++m[w]; set<int>S{0}; for(auto [w,c]:m){set<int>T;for(int j=0;j<=c;++j)for(int s:S)if(!T.insert(s+j*w).second){++collision;return;}S=move(T);}if(m.size()>=3)++high;return;}
 for(int w=lo;w<=n;++w){v.push_back(w);enumerate(n-w,w,v,total,collision,high);v.pop_back();}
}
int main(){const int M=613,N=(1<<15)-1;vector<Z>p(N+1);p[0]=1;
 // Euler pentagonal recurrence.
 for(int n=1;n<=N;++n)for(int k=1;k*(3*k-1)/2<=n;++k){int a=k*(3*k-1)/2,b=k*(3*k+1)/2; if(k&1){p[n]+=p[n-a];if(b<=n)p[n]+=p[n-b];}else{p[n]-=p[n-a];if(b<=n)p[n]-=p[n-b];}}
 for(int n=M+1;n<=N;++n){int H=0;while((1<<(H+1))<=n+1)++H;check(p[n]>2*(n+1)*(choose(n+H,H)-1),"coarse bound",n);}
 // Exact product-bounded partitions. All counts use unbounded integers.
 vector<vector<Z>> D(M+1,vector<Z>(M+2));D[0][1]=1;
 for(int w=1;w<=M;++w)for(int n=M-w;n>=0;--n)for(int q=1;2*q<=M+1;++q)if(D[n][q]!=0){int limit=min((M-n)/w,(M+1)/q-1);for(int m=1;m<=limit;++m)D[n+m*w][q*(m+1)]+=D[n][q];}
 for(int n=12;n<=M;++n){Z b=0;for(int q=1;q<=n+1;++q)b+=D[n][q];check(p[n]>2*b,"product bound",n);}
 for(int n=1;n<=11;++n){long long total=0,collision=0,high=0;vector<int> v;enumerate(n,1,v,total,collision,high);check(p[n]==total,"small partition count",n);check(collision>=high,"small high-index bound",n);cout<<n<<" "<<collision<<" "<<high<<"\n";}
 cout<<"PASS: 11 small, "<<M-11<<" product, "<<N-M<<" coarse cases\n";
}
