#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <set>
#include <algorithm>
using U=uint64_t;
struct Graph{std::vector<U> adj;int add(){adj.push_back(0);return adj.size()-1;}void edge(int a,int b){adj[a]|=U(1)<<b;adj[b]|=U(1)<<a;}U all()const{return (U(1)<<adj.size())-1;}U close(U s)const{for(;;){U t=s;for(U b=s;b;b&=b-1){U w=adj[__builtin_ctzll(b)]&~s;if(w&&!(w&(w-1)))t|=w;}if(s==t)return s;s=t;}}};
void module(Graph&g){int x=g.add(),y=g.add();g.edge(0,x);g.edge(x,y);g.edge(y,1);}
struct R{std::set<int> normalized_forcing_sizes;int ir=-1;};
R calc(Graph h,int q){for(int i=0;i<q;++i)module(h);U all=h.all();std::vector<U> c(all+1);for(U s=0;s<=all;++s)c[s]=h.close(s);R r;for(U s=0;s<=all;++s){bool ok=true;for(U b=s;b;b&=b-1){U v=b&-b;if(c[s^v]&v){ok=false;break;}}if(!ok)continue;int k=__builtin_popcountll(s)-q;r.ir=std::max(r.ir,k);if(c[s]==all)r.normalized_forcing_sizes.insert(k);}return r;}
int main(){long graphs=0,comparisons=0,subsets=0;for(int n=2;n<=5;++n){int m=n*(n-1)/2;for(int bits=0;bits<(1<<m);++bits){Graph h;for(int i=0;i<n;++i)h.add();int k=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++k)if(bits>>k&1)h.edge(i,j);++graphs;R prev=calc(h,2);subsets+=1L<<(n+4);for(int q=3;q<=4;++q){R now=calc(h,q);subsets+=1L<<(n+2*q);if(now.normalized_forcing_sizes!=prev.normalized_forcing_sizes||now.ir>prev.ir){std::cerr<<"failure n="<<n<<" bits="<<bits<<" q="<<q<<" ir="<<prev.ir<<","<<now.ir<<"\n";return 1;}++comparisons;prev=now;}}}std::cout<<"arbitrary labelled cores="<<graphs<<" consecutive comparisons="<<comparisons<<" subsets="<<subsets<<" PASS\n";}
