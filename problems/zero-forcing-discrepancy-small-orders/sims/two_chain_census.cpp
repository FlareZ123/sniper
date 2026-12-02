#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <cstdlib>
using U=uint32_t;using L=uint64_t;
int n,p,q; U full,A[16]; L graphs,dominated,feasible,violations;
static inline int bit(U x){return __builtin_ctz(x);}
static inline bool force(U W){while(W){U blue=full^W;U next=0;while(blue){int v=bit(blue);blue&=blue-1;U h=A[v]&W;if(h&&!(h&(h-1)))next|=h;}if(!next)return false;W&=~next;}return true;}
static inline bool maximal(U W){if(!force(W))return false;++feasible;U blue=full^W;while(blue){U b=blue&-blue;blue^=b;if(force(W|b))return false;}return true;}
void inspect(){++graphs;U N[16];for(int i=0;i<n;++i)N[i]=A[i]|(1u<<i);
 for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){U d=N[i]|N[j],W=(1u<<i)|(1u<<j);if(d==full){++dominated;if(maximal(W)){++violations;std::cout<<"VIOLATION "<<n<<" "<<p<<" "<<W<<" ";for(int a=0;a<n;++a)std::cout<<A[a]<<",";std::cout<<"\n";}}
 for(int k=j+1;k<n;++k)if((d|N[k])==full){++dominated;U T=W|(1u<<k);if(maximal(T)){++violations;std::cout<<"VIOLATION "<<n<<" "<<p<<" "<<T<<" ";for(int a=0;a<n;++a)std::cout<<A[a]<<",";std::cout<<"\n";}}
 }}
// Add cross edges in lexicographic order, with weakly increasing second coordinate.
// This enumerates each nonempty noncrossing edge set once; the two paths ensure connectivity.
void rec(int i,int j){inspect();for(int x=i;x<p;++x){int start=x==i?j+1:j;for(int y=start;y<q;++y){A[x]|=1u<<(p+y);A[p+y]|=1u<<x;rec(x,y);A[x]^=1u<<(p+y);A[p+y]^=1u<<x;}}}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):7,hi=argc>2?atoi(argv[2]):15;if(lo<2||hi>15||lo>hi)return 2;for(n=lo;n<=hi;++n){full=(1u<<n)-1;graphs=dominated=feasible=violations=0;for(p=1;p<=n/2;++p){q=n-p;std::fill(A,A+16,0u);for(int i=0;i<p-1;++i){A[i]|=1u<<(i+1);A[i+1]|=1u<<i;}for(int i=p;i<n-1;++i){A[i]|=1u<<(i+1);A[i+1]|=1u<<i;}for(int i=0;i<p;++i)for(int j=0;j<q;++j){A[i]|=1u<<(p+j);A[p+j]|=1u<<i;rec(i,j);A[i]^=1u<<(p+j);A[p+j]^=1u<<i;}}std::cout<<"n="<<n<<" graphs="<<graphs<<" dominating_pairs_triples="<<dominated<<" feasible="<<feasible<<" maximal="<<violations<<std::endl;if(violations)return 1;} }
