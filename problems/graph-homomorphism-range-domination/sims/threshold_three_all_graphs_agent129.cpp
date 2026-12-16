// Exact labelled bipartite-graph diagnostic for the threshold-three theorem.
// g++ -O3 -std=c++17 threshold_three_all_graphs_agent129.cpp -o check; ./check 9
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <algorithm>
using U=uint64_t;
U cpath(int n){U a=0,b=1;for(int k=2;k<=n;k++){U c=a+b+(U(1)<<((k-2)/2));a=b;b=c;}return n?b:0;}
int main(int argc,char**argv){
 int maxn=argc>1?std::atoi(argv[1]):9; assert(maxn>=2&&maxn<=10);
 U total=0,connected=0;
 for(int n=2;n<=maxn;n++)for(int q=1;q<=n/2;q++){
  int p=n-q; U cnt=0; std::vector<std::pair<int,int>> all;
  for(int a=0;a<p;a++)for(int b=p;b<n;b++)all.emplace_back(a,b);
  for(U mask=1;mask<(U(1)<<all.size());mask++){
   total++;unsigned adj[10]={};
   for(int j=0;j<(int)all.size();j++)if(mask>>j&1){auto [a,b]=all[j];adj[a]|=1u<<b;adj[b]|=1u<<a;}
   int order[10]={0},par[10]={};unsigned seen=1;int end=1;
   for(int i=0;i<end;i++){int a=order[i];unsigned z=adj[a]&~seen;while(z){int b=__builtin_ctz(z);z&=z-1;seen|=1u<<b;order[end]=b;par[end++]=a;}}
   if(end!=n)continue;cnt++;connected++;
   U I=0;unsigned neigh[1<<10]={};for(unsigned s=0;s<(1u<<p);s++){
    if(s){unsigned bit=s&-s;neigh[s]=neigh[s^bit]|adj[__builtin_ctz(bit)];}
    I+=U(1)<<(q-__builtin_popcount(neigh[s]));
   }
   U W=2*I-(U(1)<<p)-(U(1)<<q),N=0,C=0;
   for(unsigned signs=0;signs<(1u<<(n-1));signs++){
    int h[10]={};for(int i=1;i<n;i++)h[order[i]]=h[par[i]]+((signs>>(i-1)&1)?1:-1);
    bool ok=true;for(int a=0;a<p&&ok;a++){unsigned z=adj[a];while(z){int b=__builtin_ctz(z);z&=z-1;if(std::abs(h[a]-h[b])!=1){ok=false;break;}}}
    if(!ok)continue;N++;auto mm=std::minmax_element(h,h+n);C+=*mm.second-*mm.first<=3;
   }
   if(C!=W || W*(U(1)<<(n-1))<cpath(n)*N){std::cerr<<"FAIL n="<<n<<" p="<<p<<" mask="<<mask<<" W="<<W<<" C="<<C<<" N="<<N<<"\n";return 1;}
  }
  std::cout<<n<<" "<<p<<"+"<<q<<" connected="<<cnt<<"\n";
 }
 std::cout<<"PASS "<<connected<<" connected graphs ("<<total<<" nonempty labelled adjacency matrices checked)\n";
}
