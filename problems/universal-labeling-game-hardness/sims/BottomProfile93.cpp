#include <array>
#include <algorithm>
#include <cstdint>
#include <functional>
#include <unordered_map>
#include <vector>
#include <string>
#include <sstream>
#include <iostream>
using namespace std;
constexpr int NP=13*64;
constexpr pair<int,int> E[6]={{0,1},{0,2},{1,2},{0,3},{0,4},{3,4}};
struct Input{array<int,5>A{},F{};Input(const int*p){for(int i=1;i<=4;i++){A[i]=p[i-1]/64;F[i]=p[i-1]%64;}}};
struct Solver{
 Input in; const unsigned char*allowed;unordered_map<uint32_t,bool> cache;int s[5]{};
 Solver(const int*p,const unsigned char*a):in(p),allowed(a){}
 bool safe(int m){for(int i=1;i<=4;i++)if(s[i]&&(in.F[i]>>(s[i]-1)&1))return false;
 for(int j=0;j<6;j++)if(m>>j&1){auto[u,v]=E[j];if(in.A[u]+s[u]==in.A[v]+s[v])return false;}return true;}
 uint32_t key(int m){uint32_t k=m;for(int i=0;i<5;i++)k=(k<<4)|s[i];return k;}
 int output(){int f=0;for(int i=1;i<=4;i++){int d=in.A[i]+s[i]-s[0];if(d>=1&&d<=6)f|=1<<(d-1);}return s[0]*64+f;}
 bool win(int m){if(!safe(m))return false;if(m==63)return allowed[output()];auto k=key(m);auto it=cache.find(k);if(it!=cache.end())return it->second;
 bool ok=false;for(int j=0;j<6&&!ok;j++)if(!(m>>j&1)){auto[u,v]=E[j];int mm=m|1<<j;for(int t=3;t>=1;t--){s[u]+=t;bool a=win(mm);s[u]-=t;if(!a)continue;s[v]+=t;bool b=win(mm);s[v]-=t;if(b){ok=true;break;}}}cache.emplace(k,ok);return ok;}
};
int main(){
 vector<unsigned char>P(NP),Q(NP);for(int p=0;p<NP;p++)P[p]=(p%64&7)!=7;
 for(int k=0;k<2;k++){
  fill(Q.begin(),Q.end(),0);int a=0,b=0;
  for(int p=0;p<NP;p++)if(P[p]){++a;int x[4]={p,p,p,p};Solver s(x,P.data());if(s.win(0)){Q[p]=1;++b;}}
  cout<<a<<" -> "<<b<<"; leaf="<<int(Q[0])<<'\n';
  if(k==0&&(a!=728||b!=304||!Q[0]))return 1;
  if(k==1&&(a!=304||b!=139||Q[0]))return 1;
  P.swap(Q);
 }
}
