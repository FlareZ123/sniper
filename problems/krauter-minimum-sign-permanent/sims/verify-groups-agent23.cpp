#include <boost/multiprecision/cpp_int.hpp>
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
#include <omp.h>
using namespace std;using U=uint64_t;using I=boost::multiprecision::int512_t;
struct Option{int s,sign;vector<vector<int>> q;};
struct Group{int m,d,row,col;vector<int>a;vector<Option>opts;};
int main(int argc,char**argv){if(argc<5){cerr<<"usage matrix exception-count-offset group sizes... (last group must be a singleton)\n";return 2;}ifstream f(argv[1]);vector<string>A;string s;while(f>>s)A.push_back(s);int n=A.size();for(auto&r:A){assert(r.size()==(size_t)n);for(char x:r)assert(x=='+'||x=='-');}int diff=stoi(argv[2]),r=0,c=0;vector<Group> gs;U states=1;for(int arg=3;arg<argc;arg++){Group g;g.m=stoi(argv[arg]);g.d=max(0,g.m-diff);g.row=r;g.col=c;assert(g.m>0&&g.m<=10&&r+g.m<=n&&c+g.d<=n);g.a.resize(n);for(int j=0;j<n;j++){g.a[j]=A[r][j]=='+'?1:-1;if(j<c||j>=c+g.d)for(int k=1;k<g.m;k++)assert(A[r+k][j]==A[r][j]);}for(int t=0;t<=g.m;t++){Option o;o.s=g.m-2*t;o.sign=t%2?-1:1;for(int mask=0;mask<(1<<g.m);mask++)if(__builtin_popcount((unsigned)mask)==t){vector<int>q(g.d);for(int k=0;k<g.m;k++)for(int j=0;j<g.d;j++)q[j]+=(mask>>k&1?-1:1)*(A[r+k][c+j]=='+'?1:-1);o.q.push_back(move(q));}g.opts.push_back(move(o));}if(arg==argc-1){assert(g.m==1&&g.d==0);g.opts.resize(1);}states*=g.opts.size();gs.push_back(move(g));r+=gs.back().m;c+=gs.back().d;}assert(r==n);int k=gs.size();I total=0;auto start=chrono::steady_clock::now();
#pragma omp parallel
 {I local=0;int tid=omp_get_thread_num(),nt=omp_get_num_threads();U lo=states*tid/nt,hi=states*(tid+1)/nt,x=lo;vector<int> t(k),b(n);for(int i=0;i<k;i++){auto&g=gs[i];t[i]=x%g.opts.size();x/=g.opts.size();for(int j=0;j<n;j++)b[j]+=g.opts[t[i]].s*g.a[j];}
 for(U z=lo;z<hi;z++){
  // Independent direct sign-subset sum; fix last singleton positive.
  // Product of group local sums and remaining column sums.
  I prod=1;for(int j=c;j<n&&prod!=0;j++)prod*=b[j];
  for(int i=0;i<k&&prod!=0;i++){auto&g=gs[i];auto&o=g.opts[t[i]];long long sum=0;for(auto&q:o.q){long long p=1;for(int j=0;j<g.d;j++)p*=b[g.col+j]-o.s*g.a[g.col+j]+q[j];sum+=p;}prod*=sum*o.sign;}
  local+=prod;
  for(int i=0;i<k;i++){auto&g=gs[i];int prev=g.opts[t[i]].s;bool roll=++t[i]==(int)g.opts.size();if(roll)t[i]=0;int dt=g.opts[t[i]].s-prev;for(int j=0;j<n;j++)b[j]+=dt*g.a[j];if(!roll)break;}
 }
#pragma omp critical
 {total+=local;}
 }
 I denom=I(1)<<(n-1);assert(total%denom==0);I permanent=total/denom;cout<<"n="<<n<<" grouped_states="<<states<<" numerator="<<total<<" permanent="<<permanent<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}
