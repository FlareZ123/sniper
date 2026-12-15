// Exact independent F5 certificate for G1 in only one row + G2 + G3.
// Rank 0/1 and rows with >=3 repeats are excluded analytically.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using R=array<int,4>; using Tensor=array<int,4>;
const int N=25;
Tensor tensor(int n){Tensor t{};for(int &x:t){x=n%5;n/=5;}return t;}
int tv(const Tensor&t,int x,int y,int z){int r=0;for(int i=0;i<2;++i)for(int j=0;j<2;++j)for(int k=0;k<2;++k)r+=t[i+j+k]*(i?x/5:x%5)*(j?y/5:y%5)*(k?z/5:z%5);return r%5;}
int det(int u,int v){return ((u%5)*(v/5)-(u/5)*(v%5)+20)%5;}
int changed(const Tensor&t,int u,int v){return tv(t,u,u,u)+5*tv(t,u,u,v)+25*tv(t,u,v,v)+125*tv(t,v,v,v);}
bool repeated(const R&r){for(int i=0;i<4;i++){int count=0;for(int j=0;j<4;j++)count+=(r[j]==r[i]);if(count>2)return true;}return false;}
bool g3(const R&a,const R&b,const R&c,int t[N][N][N]){for(int j=0;j<4;j++)for(int k=0;k<4;k++){int s=0;for(int i=0;i<4;i++)s+=t[a[i]][b[i^j]][c[i^k]];if(s%5!=2)return false;}return true;}
int main(){
 const array<int,6> reps={0,125,25,130,255,276},sizes={1,24,120,240,80,160};
 set<int> seen;for(int j=0;j<6;j++){set<int> o;auto t=tensor(reps[j]);for(int u=0;u<N;u++)for(int v=0;v<N;v++)if(det(u,v))o.insert(changed(t,u,v));assert((int)o.size()==sizes[j]);for(int x:o)assert(seen.insert(x).second);cout<<"orbit rep="<<reps[j]<<" size="<<o.size()<<"\n";}assert(seen.size()==625);for(int i=0;i<625;i++)assert(seen.count(i));
 long long ta=0,tc=0,ab=0,abg2=0,c1=0,c3=0;
 for(int n: {25,130,255,276}){
  auto T=tensor(n);int t[N][N][N];uint32_t m[N][N];
  for(int i=0;i<N;i++)for(int j=0;j<N;j++){m[i][j]=0;for(int k=0;k<N;k++){t[i][j][k]=tv(T,i,j,k);if(t[i][j][k]==1)m[i][j]|=1u<<k;}}
  vector<R>A,B;
  for(int x=1;x<N;x++)for(int y=1;y<N;y++)for(uint32_t s=m[x][y];s;s&=s-1){int z=__builtin_ctz(s);for(uint32_t q=m[x][y]&m[x][z]&m[y][z];q;q&=q-1){int w=__builtin_ctz(q);R b={x,y,z,w};if(!repeated(b)&&x<=y&&x<=z&&x<=w&&y<=z&&z<=w)A.push_back(b);}}
  for(int x=1;x<N;x++)for(int y=x;y<N;y++)for(int z=x;z<N;z++)for(int w=x;w<N;w++){R b={x,y,z,w};if(!repeated(b))B.push_back(b);}
  cout<<"rep="<<n<<" A="<<A.size()<<" B="<<B.size()<<"\n";tc++;ta+=A.size();
  for(R a:A)for(R b:B){ab++;uint32_t ms[4];bool ok=true;for(int k=0;k<4;k++){ms[k]=(1u<<25)-1;for(int i=0;i<4;i++)ms[k]&=m[a[i]][b[i^k]];if(!ms[k]){ok=false;break;}}if(!ok)continue;abg2++;
   for(uint32_t s0=ms[0];s0;s0&=s0-1)for(uint32_t s1=ms[1];s1;s1&=s1-1)for(uint32_t s2=ms[2];s2;s2&=s2-1)for(uint32_t s3=ms[3];s3;s3&=s3-1){R c={__builtin_ctz(s0),__builtin_ctz(s1),__builtin_ctz(s2),__builtin_ctz(s3)};c1++;if(!g3(a,b,c,t))continue;c3++;for(int q:T)cout<<q;cout<<" "<<a[0]<<","<<a[1]<<","<<a[2]<<","<<a[3]<<" "<<b[0]<<","<<b[1]<<","<<b[2]<<","<<b[3]<<" "<<c[0]<<","<<c[1]<<","<<c[2]<<","<<c[3]<<"\n";}
  }
 }
 cout<<"tensor count="<<tc<<" TA="<<ta<<" AB="<<ab<<" ABG2="<<abg2<<" G1,G2="<<c1<<" G1,G2,G3="<<c3<<"\n";
 assert(tc==4&&ta==186&&ab==16530192&&abg2==34173&&c1==74301&&c3==0);
 cout<<"PASS: one-row G1 rank-two obstruction over F5\n";
}
