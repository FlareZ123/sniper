// Exact closure for the triangle-free irregular active star (3 rows).
// g++ -O3 -std=c++17 StarResponseClosure108.cpp && ./a.out
#include <array>
#include <vector>
#include <unordered_map>
#include <unordered_set>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
using U=uint64_t;
int add[64][64],par[64];
int ix(int a,int b,int c){return a+4*b+16*c;}
array<int,3> vec(int i){return {i&3,(i>>2)&3,(i>>4)&3};}
struct Type{array<int,3> n;U mask;};
// Metadata: row counts capped at 3; singleton cut credits capped at 2;
// flags record whether any column has at least three stubs in each row.
int meta(array<int,3> r,array<int,3> c){return ix(r[0],r[1],r[2])+64*(c[0]+3*c[1]+9*c[2]);}
void decode(int m,array<int,3>&r,array<int,3>&c){r=vec(m%64);int x=m/64;c={x%3,x/3%3,x/9};}
int extend(int m,const Type&t){array<int,3>r,c;decode(m%1728,r,c);int sum=t.n[0]+t.n[1]+t.n[2];for(int i=0;i<3;i++){r[i]=min(3,r[i]+t.n[i]);c[i]=min(2,c[i]+min(t.n[i],sum-t.n[i]));}int flags=m/1728;for(int i=0;i<3;i++)if(t.n[i]==3)flags|=1<<i;return meta(r,c)+1728*flags;}
U sumset(U A,U B){if(__builtin_popcountll(A)>__builtin_popcountll(B))swap(A,B);U C=0;while(A){int i=__builtin_ctzll(A);A&=A-1;U b=B;while(b){int j=__builtin_ctzll(b);b&=b-1;C|=U(1)<<add[i][j];}}return C;}
struct State{U mask;int m;bool operator==(const State&o)const{return mask==o.mask&&m==o.m;}};
struct Hash{size_t operator()(const State&s)const{return hash<U>{}(s.mask ^ (U(s.m)*0x9e3779b97f4a7c15ULL));}};
bool admissible(int m){array<int,3>r,c;decode(m%1728,r,c);return *min_element(r.begin(),r.end())>=2&&*max_element(r.begin(),r.end())==3&&*min_element(c.begin(),c.end())==2;}
bool responds(U mask,int rv,int r){auto R=vec(r);for(int a=0;a<2;a++)for(int x=0;x<8;x++)if(__builtin_popcount((unsigned)x)==rv+2*a){int z[3];for(int i=0;i<3;i++)z[i]=((R[i]^(2*a))-((x>>i)&1)+4)%4;if(mask>>(ix(z[0],z[1],z[2]))&1)return true;}return false;}
int main(){for(int i=0;i<64;i++){auto a=vec(i);par[i]=(a[0]+a[1]+a[2])%2;for(int j=0;j<64;j++){auto b=vec(j);add[i][j]=ix((a[0]+b[0])%4,(a[1]+b[1])%4,(a[2]+b[2])%4);}}
 vector<Type> ts;for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int c=0;c<4;c++)if(a+b+c>=3)for(int p=0;p<2;p++){U M=0;for(int x=0;x<=a;x++)for(int y=0;y<=b;y++)for(int z=0;z<=c;z++)if((x+y+z)%2==p)M|=U(1)<<ix(x,y,z);ts.push_back({{a,b,c},M});}
 vector<vector<int>> next(1728*8,vector<int>(ts.size()));for(int m=0;m<1728*8;m++)for(int j=0;j<(int)ts.size();j++)next[m][j]=extend(m,ts[j]);
 vector<State> q={{1,0}};unordered_set<State,Hash>seen;seen.insert(q[0]);unsigned long long good=0,bad=0,ad=0;unordered_set<U>failm;
 for(size_t h=0;h<q.size();h++){
  State s=q[h];
  if(admissible(s.m)){ad++;int P=par[__builtin_ctzll(s.mask)];bool fail=false;for(int r=0;r<64;r++){int rv=par[r]^P;if(!responds(s.mask,rv,r)){bad++;fail=true;failm.insert(s.mask);}}if(!fail)good++;else assert(s.m/1728==0);}
  for(int j=0;j<(int)ts.size();j++){State t{sumset(s.mask,ts[j].mask),next[s.m][j]};if(seen.insert(t).second)q.push_back(t);}
 }
 assert(q.size()==3652 && ad==1877 && good==1709 && bad==408 && failm.size()==168);
 cout<<"types "<<ts.size()<<" states "<<q.size()<<" admissible "<<ad<<" complete "<<good<<" bad profiles "<<bad<<" bad masks "<<failm.size()<<"\n";
}
