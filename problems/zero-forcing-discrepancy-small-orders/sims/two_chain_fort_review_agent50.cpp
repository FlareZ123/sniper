// Independent census for Agent29 pin b26d9ed3da2b0c6052c9136f2dde849ccab52008.
// Build: g++ -std=c++17 -O3 two_chain_fort_review_agent50.cpp -o census
// Run: ./census 7 15
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint32_t;using L=uint64_t;
int n,r,s;U all,adj[16],closed[16];L graphs,dominated,feasible,maximal_count;
bool fort(U F){if(!F)return false;U B=all^F;while(B){int u=__builtin_ctz(B);B&=B-1;U a=adj[u]&F;if(a && !(a&(a-1)))return false;}return true;}
bool white_ok(U W){for(U a=W;a;a=(a-1)&W)if(fort(a))return false;return true;}
void check(U W){++dominated;if(!white_ok(W))return;++feasible;U B=all^W;while(B){U v=B&-B;B^=v;bool witness=false;U a=W;for(;;){if(fort(a|v)){witness=true;break;}if(!a)break;a=(a-1)&W;}if(!witness)return;}++maximal_count;std::cout<<"WITNESS "<<n<<" "<<r<<" "<<W<<"\n";for(int u=0;u<n;++u)std::cout<<adj[u]<<",";std::cout<<"\n";}
void inspect(){++graphs;for(int u=0;u<n;++u)closed[u]=adj[u]|(1u<<u);for(int a=0;a<n;++a)for(int b=a+1;b<n;++b){U W=(1u<<a)|(1u<<b),N=closed[a]|closed[b];if(N==all)check(W);for(int c=b+1;c<n;++c)if((N|closed[c])==all)check(W|(1u<<c));}}
// Choose the entire neighbor subset of each row.
// A nonempty next row must have min column >= max occupied prior column.
// Empty rows preserve the previous bound.
void gen(int i,int lower,bool nonempty){if(i==r){if(nonempty)inspect();return;}gen(i+1,lower,nonempty);U available=((1u<<s)-1)^((1u<<lower)-1);for(U B=available;B;B=(B-1)&available){adj[i]|=B<<r;for(U bits=B;bits;bits&=bits-1)adj[r+__builtin_ctz(bits)]|=1u<<i;gen(i+1,31-__builtin_clz(B),true);adj[i]^=B<<r;for(U bits=B;bits;bits&=bits-1)adj[r+__builtin_ctz(bits)]^=1u<<i;}}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):7,hi=argc>2?atoi(argv[2]):15;if(lo<2||hi>15||lo>hi)return 2;for(n=lo;n<=hi;++n){all=(1u<<n)-1;graphs=dominated=feasible=maximal_count=0;for(r=1;r<=n/2;++r){s=n-r;for(int u=0;u<n;++u)adj[u]=0;for(int u=1;u<n;++u)if(u!=r){adj[u]|=1u<<(u-1);adj[u-1]|=1u<<u;}gen(0,0,false);}std::cout<<"n="<<n<<" graphs="<<graphs<<" dominating_pairs_triples="<<dominated<<" feasible="<<feasible<<" maximal="<<maximal_count<<std::endl;if(maximal_count)return 1;}return 0;}
