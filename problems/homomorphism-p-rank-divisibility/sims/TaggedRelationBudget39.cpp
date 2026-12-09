// Exhaustive binary d=4 matrix-pair relation budget. All computations exact over F_2.
#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <queue>
#include <set>
#include <vector>
using namespace std;
using U=uint32_t;
const int d=4,n=16;
const U Id=0x8421;
U col(U A,int j){return (A>>(4*j))&15;}
U matvec(U A,U v){U z=0;for(int j=0;j<4;j++)if(v>>j&1)z^=col(A,j);return z;}
U matmul(U A,U B){U z=0;for(int j=0;j<4;j++)z|=matvec(A,col(B,j))<<(4*j);return z;}
U canonical(U A){return min(A,A^Id);}
// Monomials encoded by subsets of the four variables. Ignore degree four (omega).
U wedge(int i,U v){U z=0;for(int j=0;j<4;j++)if(i!=j&&(v>>j&1))z^=1u<<((1<<i)|(1<<j));return z;}
U times(U v,int j){U z=0;for(int s=0;s<15;s++)if((v>>s&1)&&!(s>>j&1)){int t=s|(1<<j);if(t<15)z^=1u<<t;}return z;}
struct Rank{array<U,32>b{};int n=0;void add(U v){while(v){int i=31-__builtin_clz(v);if(b[i])v^=b[i];else{b[i]=v;n++;return;}}}};
struct Rel{array<U,10> r;array<array<U,4>,10> s;};
Rel rel(U A){Rel z;int t=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++){U a=wedge(i,col(A,j));if(i!=j)a^=wedge(j,col(A,i));z.r[t]=a;for(int k=0;k<4;k++)z.s[t][k]=times(a,k);t++;}return z;}
int cost(const Rel&a,const Rel&b){Rank r2,r3;for(int i=0;i<10;i++){r2.add(a.r[i]|(b.r[i]<<16));for(int j=0;j<4;j++)r3.add(a.s[i][j]|(b.s[i][j]<<16));}return r2.n+r3.n;}
int main(){vector<U> gens;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j)gens.push_back(Id^(1u<<(4*j+i)));vector<bool>seen(65536);vector<U> reps;for(U A=0;A<65536;A++)if(A==canonical(A)&&!seen[A]){reps.push_back(A);queue<U>q;q.push(A);seen[A]=true;while(!q.empty()){U x=q.front();q.pop();for(U g:gens){U y=canonical(matmul(matmul(g,x),g));if(!seen[y]){seen[y]=true;q.push(y);}}}}
vector<Rel> rs(65536);for(U A=0;A<65536;A++)rs[A]=rel(A);int m1=99,m2=99;uint64_t tests=0,low=0;array<uint64_t,21>dist{};for(U A:reps){if(A==0)continue;m1=min(m1,cost(rs[A],rs[0]));for(U B=0;B<65536;B++)if(B==canonical(B)&&B!=0&&B!=A){int c=cost(rs[A],rs[B]);m2=min(m2,c);dist[c]++;tests++;if(c<=7){low++;if(low<=20)cout<<"LOW A="<<hex<<A<<" B="<<B<<dec<<" cost="<<c<<"\n";}}}cout<<"reps="<<reps.size()<<" tests="<<tests<<" min_single="<<m1<<" min_independent_pair="<<m2<<" low="<<low<<"\n";for(int i=0;i<21;i++)if(dist[i])cout<<i<<" "<<dist[i]<<"\n";
}
