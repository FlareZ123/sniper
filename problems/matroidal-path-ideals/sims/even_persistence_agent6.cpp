// g++ -O3 -std=c++17 even_persistence_agent6.cpp -o check && ./check 9
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <stdexcept>
#include <vector>
using namespace std; using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}int pos(U x){return __builtin_ctz(x);}
void require(bool v){if(!v)throw runtime_error("certificate mismatch");}
int main(int argc,char**argv){int maxh=argc>1?atoi(argv[1]):9;require(maxh>=3&&maxh<=12);
 for(int h=3;h<=maxh;h++){
  int n=2*h+3,N=1<<n,r=h-2;U C=(1u<<h)-1,D=((1u<<r)-1)<<h;
  int a1=h+r,a2=a1+1,b=a2+1,z=b+1,g=z+1;U X=(1u<<a1)|(1u<<a2)|(1u<<b)|(1u<<z),G=1u<<g,AA=(1u<<a1)|(1u<<a2),BB=(1u<<b)|(1u<<z);require(g==n-1);
  vector<U> adj(n);auto add=[&](int i,int j){adj[i]|=1u<<j;adj[j]|=1u<<i;};
  for(int j=2;j<h;j++)add(1,j);
  for(int j=h;j<h+r;j++)for(int i=0;i<h;i++)add(i,j);
  add(0,a1);add(1,a1);add(0,a2);add(1,a2);add(0,b);add(2,b);add(0,z);add(h==3?2:3,z);add(0,g);
  vector<U> ep(N);vector<U> even,odd;uint64_t states=0;
  for(U S=1;S<(U)N;S++){
   int t=pc(S);if(t==1)ep[S]=S;else for(U u=S;u;u&=u-1){U x=u&-u;if(ep[S^x]&adj[pos(x)])ep[S]|=x;}
   ++states;bool allcore=(S&C)==C;int d=pc(S&D),k=pc(S&X);bool hasg=S&G;
   bool samepair=(S&AA)==AA||(h==3&&(S&BB)==BB);
   if(t==2*h){bool pred=allcore&&(d==r||(d==r-1&&!(hasg&&samepair)));require(bool(ep[S])==pred);if(ep[S])even.push_back(S);}
   if(t==2*h+1){bool pred=allcore&&((d==r&&(!hasg||!samepair))||(d==r-1&&!hasg&&k==4));require(bool(ep[S])==pred);if(ep[S])odd.push_back(S);}
   if(t>2*h+1)require(ep[S]==0);
  }
  require(even.size()==(h==3?18:10+9*r));require(odd.size()==(h==3?9:9+r));
  set<U> E(even.begin(),even.end()),O(odd.begin(),odd.end());uint64_t ex=0;
  for(U A:even)for(U B:even)for(U u=A&~B;u;u&=u-1){U x=u&-u;bool ok=false;for(U v=B&~A;v;v&=v-1){++ex;if(E.count((A^x)|(v&-v))){ok=true;break;}}require(ok);}
  U d=D&-D,A=C|D|G|(1u<<a1)|(1u<<b),B=C|(D^d)|X;require(O.count(A)&&O.count(B));for(U v=B&~A;v;v&=v-1)require(!O.count((A^d)|(v&-v)));
  cout<<"h="<<h<<" n="<<n<<" even="<<even.size()<<" odd="<<odd.size()<<" DP states="<<states<<" exchange candidates="<<ex<<" PASS\n";
 }
}
