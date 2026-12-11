// Exact signed-digit exclusion for maximal-clique membership cap 2 or 3.
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <algorithm>
using I=int64_t;
struct R{I a,b,c,d;bool zero()const{return a==0&&b==0&&c==0&&d==0;}};
int K,L,C[100]; I nodes=0,arith=0,tailhits=0,finalhits=0;
I checked(__int128 x){assert(x>-1000000000LL&&x<1000000000LL);return (I)x;}
R divide(R r,I z){assert((r.a+z)%5==0);I e=-(r.a+z)/5;return {checked((__int128)r.b-10*(__int128)e),checked((__int128)r.c+9*(__int128)e),checked((__int128)r.d-4*(__int128)e),checked(e)};}
bool tails(int i){int A=0,B=0;for(int j=i-1;j>=1;j--){if(C[j]<0)B-=j*C[j];if((K-1)*A<2*B)return false;if(C[j]>0)A+=j*C[j];}return true;}
bool floorcaps(int i){for(int w=1;w<i;w++){int a=0,b=0;for(int j=w;j<i;j++){if(C[j]<0)b+=(j/w)*(-C[j]);if(j>w&&C[j]>0)a+=(j/w)*C[j];}if(a<2*b)return false;}return true;}
bool geometry(int i,int n,int A){int iso=std::max(0,C[1]);if(A+2*iso>3*n||(i-1>1&&i-1>n-iso))return false;for(int j=1;j<i;j++)if(C[j]<0){int k=0;for(int u=j+1;u<i;u++)k+=std::max(0,C[u]);if(k+(3*n-A-2*iso)/(j+1)<2)return false;}return true;}
void rec(int i,R r,int S,int A,int B){++nodes;int pa=K*L-A,pb=(K-1)*L-B;assert(pa>=0&&pb>=0);if(S-1>pb/i||1-S>pa/i)return;
 int n=A-B;
 if(r.zero()&&S==1&&n>=1&&n<=L&&B<=(K-1)*n&&i>1&&C[i-1]!=0){++arith;if(tails(i)){++tailhits;if(K==2?floorcaps(i):geometry(i,n,A)){++finalhits;std::cout<<"SURVIVOR n="<<n<<" digits";for(int j=0;j<i;j++)std::cout<<' '<<C[j];std::cout<<'\n';}}}
 if(i>L)return;
 int lo=-pb/i,hi=pa/i;I start=lo+((-r.a-lo)%5+5)%5;
 for(I z=start;z<=hi;z+=5){int a=A+i*std::max<I>(0,z),b=B+i*std::max<I>(0,-z);assert(a<=K*L&&b<=(K-1)*L);C[i]=z;rec(i+1,divide(r,z),S+z,a,b);}
}
int main(int argc,char**argv){assert(argc==3);K=std::atoi(argv[1]);L=std::atoi(argv[2]);assert((K==2||K==3)&&L>=1&&L<100);for(int c=1-K*L;c<=(K-1)*L+1;c++)if(c%5==0){C[0]=c;rec(1,divide({0,0,0,0},c),c,0,0);}std::cout<<"K="<<K<<" L="<<L<<" nodes="<<nodes<<" arithmetic="<<arith<<" tail="<<tailhits<<" final="<<finalhits<<'\n';if((K==2&&L==86)||(K==3&&L==40))assert(finalhits==0);}
