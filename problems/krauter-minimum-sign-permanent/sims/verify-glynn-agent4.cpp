// Independent grouped Glynn sum, exact fixed-width signed modular arithmetic.
// Groups of consecutive rows agree outside pairwise disjoint exceptional sets.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
#include <omp.h>
using namespace std; using U=uint64_t; using W=__uint128_t;
struct Wide {
 U w[4]={};
 explicit Wide(U x=0){w[0]=x;}
 void mul(U x){W carry=0; for(int i=0;i<4;i++){W p=(W)w[i]*x+carry;w[i]=(U)p;carry=p>>64;}}
 void add(const Wide&x,bool neg){U carry=neg;for(int i=0;i<4;i++){W s=(W)w[i]+(neg?~x.w[i]:x.w[i])+carry;w[i]=(U)s;carry=s>>64;}}
 boost::multiprecision::cpp_int signed_value()const{using boost::multiprecision::cpp_int;cpp_int x=0;for(int i=3;i>=0;i--){x<<=64;x+=w[i];}if(w[3]>>63)x-=cpp_int(1)<<256;return x;}
};
struct Option{int s; vector<vector<int>> delta;};
struct Group{int m; vector<int>a,ec;vector<Option>opts;};
int main(int argc,char**argv){if(argc<3){cerr<<"usage matrix rows_per_group ... (last group singleton)\n";return 1;}vector<vector<int>> A;ifstream f(argv[1]);string row;while(f>>row){vector<int>r;for(char c:row){assert(c=='+'||c=='-');r.push_back(c=='+'?1:-1);}A.push_back(r);}int n=A.size();assert(n>0&&n<=48);for(auto&r:A)assert(r.size()==(size_t)n);vector<Group>gs;vector<int>own(n,-1);int start=0;U states=1;for(int a=2;a<argc;a++){Group g;g.m=stoi(argv[a]);assert(g.m>0&&g.m<=10&&start+g.m<=n);g.a=A[start];for(int j=0;j<n;j++){bool same=true;for(int k=1;k<g.m;k++)if(A[start+k][j]!=g.a[j])same=false;if(!same){assert(own[j]==-1);own[j]=gs.size();g.ec.push_back(j);}}assert(g.ec.size()<=9);bool last=a==argc-1;if(last)assert(g.m==1);int tmax=last?0:g.m;for(int t=0;t<=tmax;t++){Option o;o.s=g.m-2*t;for(int mask=0;mask<(1<<g.m);mask++)if(__builtin_popcount((unsigned)mask)==t){vector<int>d;for(int j:g.ec){int x=0;for(int k=0;k<g.m;k++)x+=((mask>>k&1)?-1:1)*(A[start+k][j]-g.a[j]);d.push_back(x);}o.delta.push_back(d);}g.opts.push_back(move(o));}states*=g.opts.size();start+=g.m;gs.push_back(move(g));}assert(start==n);int G=gs.size();vector<int>outside;for(int j=0;j<n;j++)if(own[j]==-1)outside.push_back(j);bool even=n%2==0;int scale=even?2:1;
 // Product of absolute factors in chunks; carries are exact mod 2^256.
 auto calc=[&](const vector<int>&t,const vector<int>&b,Wide&total){U chunk=1;Wide acc(1);bool neg=false;auto mul=[&](int64_t a){if(!a)return false;neg^=a<0;U x=(a<0)?-a:a;W p=(W)chunk*x;if(p>>64){acc.mul(chunk);chunk=x;}else chunk=(U)p;return true;};for(int j:outside){assert(b[j]%scale==0);if(!mul(b[j]/scale))return;}for(int i=0;i<G;i++){auto&g=gs[i];auto&o=g.opts[t[i]];int64_t local=0;for(auto&d:o.delta){int64_t z=1;for(size_t k=0;k<g.ec.size();k++){int x=b[g.ec[k]]+d[k];assert(x%scale==0);z*=x/scale;}local+=z;}if(t[i]&1)local=-local;if(!mul(local))return;}acc.mul(chunk);total.add(acc,neg);};
 Wide total;auto begin=chrono::steady_clock::now();
 #pragma omp parallel
 {int nt=omp_get_num_threads(),id=omp_get_thread_num();U lo=states*id/nt,hi=states*(id+1)/nt,x=lo;vector<int>t(G),b(n);Wide subtotal;for(int i=0;i<G;i++){auto&g=gs[i];t[i]=x%g.opts.size();x/=g.opts.size();for(int j=0;j<n;j++)b[j]+=g.opts[t[i]].s*g.a[j];}for(U z=lo;z<hi;z++){calc(t,b,subtotal);for(int i=0;i<G;i++){auto&g=gs[i];int old=g.opts[t[i]].s;bool roll=++t[i]==(int)g.opts.size();if(roll)t[i]=0;int diff=g.opts[t[i]].s-old;for(int j=0;j<n;j++)b[j]+=diff*g.a[j];if(!roll)break;}}
 #pragma omp critical
 total.add(subtotal,false);
 }
 auto val=total.signed_value();using boost::multiprecision::cpp_int;cpp_int bound=1;for(int k=1;k<=n;k++)bound*=k;if(!even)bound<<=n-1;else bound/=2;assert(bound<(cpp_int(1)<<255));assert(val<=bound&&val>=-bound);cpp_int per;if(even)per=val*2;else{cpp_int denom=cpp_int(1)<<(n-1);assert(val%denom==0);per=val/denom;}cout<<"n="<<n<<" states="<<states<<" grouped_sum="<<val<<" permanent="<<per<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
}
