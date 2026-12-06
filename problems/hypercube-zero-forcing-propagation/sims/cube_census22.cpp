#include <cassert>
#include <cstdint>
#include <iostream>
#include <array>
#include <vector>
using U=uint64_t;
int d,N; U full,lo[6];
U shift(U x,int i){int b=1<<i; return ((x&lo[i])<<b)|((x&~lo[i])>>b);}
int pt(U s){int t=0;while(s!=full){U w=full^s,one=0,many=0;for(int i=0;i<d;i++){U x=shift(w,i);many|=one&x;one^=x;}U f=s&one&~many;U y=0;for(int i=0;i<d;i++)y|=shift(f,i);y&=w;if(!y)return 0;s|=y;t++;}return t;}
int main(){for(d=2;d<=5;d++){N=1<<d;full=(1ULL<<N)-1;for(int i=0;i<d;i++){lo[i]=0;for(int j=0;j<N;j++)if(!(j&(1<<i)))lo[i]|=1ULL<<j;}
 U fixed=1;for(int i=1;i<d;i++)fixed|=1ULL<<(1<<i);std::vector<int> free;for(int j=2;j<N;j++)if(!(fixed>>j&1))free.push_back(j);int n=free.size(),k=N/2-d;U c=(1ULL<<k)-1,lim=1ULL<<n;std::array<uint64_t,65> count{};std::array<U,65> witness{};do{U s=fixed;for(U bits=c;bits;bits&=bits-1)s|=1ULL<<free[__builtin_ctzll(bits)];int t=pt(s);count[t]++;witness[t]=s;if(k==0)break;U a=c&-c,b=c+a;c=b+(((c^b)/a)>>2);}while(c<lim);uint64_t total=0;std::cout<<"d="<<d<<" anchored sets\n";for(int t=0;t<=N/2;t++)if(count[t]){std::cout<<t<<" "<<count[t]<<" 0x"<<std::hex<<witness[t]<<std::dec<<"\n";total+=count[t];}std::cout<<"total "<<total<<"\n";}}
