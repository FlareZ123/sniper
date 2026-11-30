#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
using I=std::int64_t;
constexpr int D=4,N=5,Q=64,C=Q+1-D;
struct Leaf {int a,b;};
std::vector<Leaf> types;
std::array<int,4> A{},B{};
std::array<int,16> T{};
I ex[N+1][N+1][N+1],mix[N+1],powq[N+1],powr[N+1],powh[N+1];
I best=INT64_MAX;std::uint64_t total=0;
void add(Leaf p,int sign){for(int i=0;i<D;i++)if((p.a>>i)&1){A[i]+=sign;for(int j=0;j<D;j++)if((p.b>>j)&1)T[i*D+j]+=sign;}for(int j=0;j<D;j++)if((p.b>>j)&1)B[j]+=sign;}
void search(int depth,int low){if(depth==N){I x=C*powq[N]+C*(C-1)*powr[N];for(int i=0;i<D;i++)x+=C*(mix[A[i]]+mix[B[i]]);for(int i=0;i<D;i++)for(int j=0;j<D;j++)x+=ex[A[i]][B[j]][T[i*D+j]];best=std::min(best,x);total++;return;}for(int z=low;z<(int)types.size();z++){add(types[z],1);search(depth+1,z);add(types[z],-1);}}
int main(){for(int a=0;a<16;a++)for(int b=0;b<16;b++)if(__builtin_popcount(a)+__builtin_popcount(b)==D)types.push_back({a,b});powq[0]=powr[0]=powh[0]=1;for(int i=1;i<=N;i++){powq[i]=powq[i-1]*Q;powr[i]=powr[i-1]*(Q-1);powh[i]=powh[i-1]*(Q+1);}for(int a=0;a<=N;a++){mix[a]=powq[a]*powr[N-a];for(int b=0;b<=N;b++)for(int t=0;t<=N;t++)if(t<=a&&t<=b&&a+b-t<=N)ex[a][b][t]=powr[N-a-b+t]*powq[a+b-2*t]*powh[t];}search(0,0);
I expected=C*powq[N]+C*(C-1)*powr[N]+C*D*(powq[2]*powr[3]+powq[3]*powr[2])+14*(Q*Q-1)*powq[3]+2*(Q*Q-1)*(Q*Q-1)*Q;
std::cout<<"assignments "<<total<<", min "<<best<<", formula "<<expected<<"\n";return best!=expected;}
