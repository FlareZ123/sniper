// Adapted from Agent10's exact signed-digit carry recursion; no geometry pruning here.
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <algorithm>
using I=int64_t;
struct R{I a,b,c,d;bool zero()const{return a==0&&b==0&&c==0&&d==0;}};
int K,L,C[100]; I nodes=0,arith=0;
I checked(__int128 x){assert(x>-1000000000LL&&x<1000000000LL);return (I)x;}
R divide(R r,I z){assert((r.a+z)%5==0);I e=-(r.a+z)/5;return {checked((__int128)r.b-10*(__int128)e),checked((__int128)r.c+9*(__int128)e),checked((__int128)r.d-4*(__int128)e),checked(e)};}
void rec(int i,R r,int S,int A,int B){++nodes;int pa=K*L-A,pb=(K-1)*L-B;assert(pa>=0&&pb>=0);if(S-1>pb/i||1-S>pa/i)return;
 int n=A-B;
 if(r.zero()&&S==1&&n>=1&&n<=L&&B<=(K-1)*n&&i>1&&C[i-1]!=0){++arith;std::cout<<n<<" "<<A<<" "<<B<<" "<<i-1;for(int j=0;j<i;j++)std::cout<<' '<<C[j];std::cout<<'\n';}
 if(i>L)return;
 int lo=-pb/i,hi=pa/i;I start=lo+((-r.a-lo)%5+5)%5;
 for(I z=start;z<=hi;z+=5){int a=A+i*std::max<I>(0,z),b=B+i*std::max<I>(0,-z);assert(a<=K*L&&b<=(K-1)*L);C[i]=z;rec(i+1,divide(r,z),S+z,a,b);}
}
int main(int argc,char**argv){assert(argc==3);K=std::atoi(argv[1]);L=std::atoi(argv[2]);assert(K>=2&&K<=8&&L>=1&&L<100);for(int c=1-K*L;c<=(K-1)*L+1;c++)if(c%5==0){C[0]=c;rec(1,divide({0,0,0,0},c),c,0,0);}std::cerr<<"K="<<K<<" L="<<L<<" nodes="<<nodes<<" arithmetic="<<arith<<'\n';}
