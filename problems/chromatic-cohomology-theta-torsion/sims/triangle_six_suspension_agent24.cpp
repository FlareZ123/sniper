#include <array>
#include <vector>
#include <unordered_set>
#include <map>
#include <iostream>
#include <algorithm>
#include <numeric>
#include <cstdint>
#include <cassert>
#include <limits>
using namespace std;
using U=uint64_t;
int n=7, cap=6;
vector<array<int,3>> tr;
vector<array<int,2>> ed;
int eid[7][7];
vector<array<int,3>> te;
vector<U> em,vm;
unordered_set<U> seen;
map<vector<long long>,long long> counts;
map<vector<long long>,U> witnesses;
long long closed=0,steps=0,max_abs=1;
long long check(__int128 x){assert(x> -(__int128)numeric_limits<long long>::max() && x<(__int128)numeric_limits<long long>::max());long long z=(long long)x;max_abs=max(max_abs,abs(z));return z;}
int pc(U x){return __builtin_popcountll(x);}
int first(U x){return __builtin_ctzll(x);}
vector<long long> smith(U s){
 // All 21 edges may be used, with full boundary matrix. Tor H1 = Tor coker d2.
 vector<vector<long long>> a(ed.size(),vector<long long>(pc(s)));
 int j=0; for(U q=s;q;q&=q-1){int t=first(q);auto e=te[t];a[e[0]][j]=1;a[e[1]][j]=-1;a[e[2]][j]=1;++j;}
 int R=a.size(),C=j,k=0;vector<long long> out;
 while(k<R&&k<C){
   int i0=-1,j0=-1;for(int i=k;i<R;i++)for(int j=k;j<C;j++)if(a[i][j]&&(i0<0||abs(a[i][j])<abs(a[i0][j0])))i0=i,j0=j;
   if(i0<0)break;
   swap(a[k],a[i0]);for(int i=0;i<R;i++)swap(a[i][k],a[i][j0]);
   while(true){
      bool changed=false;
      for(int i=k+1;i<R;i++)if(a[i][k]){long long q=a[i][k]/a[k][k];for(int j=k;j<C;j++)a[i][j]=check((__int128)a[i][j]-(__int128)q*a[k][j]);if(a[i][k])swap(a[i],a[k]);changed=true;break;}
      if(changed)continue;
      for(int j=k+1;j<C;j++)if(a[k][j]){long long q=a[k][j]/a[k][k];for(int i=k;i<R;i++)a[i][j]=check((__int128)a[i][j]-(__int128)q*a[i][k]);if(a[k][j])for(int i=0;i<R;i++)swap(a[i][j],a[i][k]);changed=true;break;}
      if(changed)continue;
      int bad=-1;for(int i=k+1;i<R&&bad<0;i++)for(int j=k+1;j<C;j++)if(a[i][j]%a[k][k]){bad=i;break;}
      if(bad>=0){for(int j=k;j<C;j++)a[k][j]=check((__int128)a[k][j]+a[bad][j]);continue;}
      break;
   }
   if(abs(a[k][k])>1)out.push_back(abs(a[k][k]));k++;
 }
 return out;
}
void dfs(U s){
 if(!seen.insert(s).second)return;
 steps++;
 U allowed=((1ull<<tr.size())-1)^s;
 for(int v=0;v<n;v++){int p=pc(s&vm[v]);if(p>cap)return;if(p==cap)allowed&=~vm[v];}
 U choice=0;int best=100;
 for(U m:em)if(pc(m&s)==1){U a=m&allowed;int k=pc(a);if(k<best)best=k,choice=a;if(!k)return;}
 if(best==100){++closed;auto d=smith(s);counts[d]++;witnesses.emplace(d,s);choice=allowed;}
 for(U q=choice;q;q&=q-1)dfs(s|(q&-q));
}
int main(int argc,char**argv){if(argc>1)n=atoi(argv[1]);if(argc>2)cap=atoi(argv[2]);
 if(n<3||n>7||cap<1){cerr<<"require 3 <= n <= 7 and cap >= 1\n";return 1;}
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){eid[a][b]=ed.size();ed.push_back({a,b});}
 em.resize(ed.size());vm.resize(n);
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++){U bit=1ull<<tr.size();tr.push_back({a,b,c});te.push_back({eid[b][c],eid[a][c],eid[a][b]});for(int e:te.back())em[e]|=bit;for(int v:tr.back())vm[v]|=bit;}
 dfs(1);
 cerr<<"max_abs="<<max_abs<<" n="<<n<<" cap="<<cap<<" states="<<steps<<" closed="<<closed<<"\n";
 for(auto&[d,k]:counts){cout<<"SNF";for(auto a:d)cout<<" "<<a;cout<<" count="<<k<<" witness=";U s=witnesses[d];for(U q=s;q;q&=q-1){auto t=tr[first(q)];cout<<t[0]<<t[1]<<t[2]<<",";}cout<<"\n";}
}
