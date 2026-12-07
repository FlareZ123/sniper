#include <cstdint>
#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <bitset>
#include <set>
#include <map>
#include <fstream>
using namespace std;
constexpr int p=5,N=p*p,MAX=225;
int mod(int x){x%=p;if(x<0)x+=p;return x;}
using P=array<int,2>;using T=array<int,5>;using B=bitset<MAX>;
int enc(P a){return a[0]*p+a[1];}P dec(int a){return {a/p,a%p};}
int ev(int a,int b,int t){auto x=dec(a),y=dec(b);return enc({mod((1-t)*x[0]+t*y[0]),mod((1-t)*x[1]+t*y[1])});}
vector<uint32_t> lines;vector<uint32_t> good[2];
vector<uint32_t> strips[16];
vector<int> endpoints[2];
void prep(){for(int s=0;s<=p;s++)for(int c=0;c<p;c++){uint32_t m=0;for(int x=0;x<p;x++){int z=s==p?enc({c,x}):enc({x,mod(s*x+c)});m|=1u<<z;}lines.push_back(m);}
 uint32_t H[2]={};for(int z=0;z<N;z++){auto a=dec(z);if(a[0]+a[1]<p)H[0]|=1u<<z;if(mod(-a[0])+mod(-a[1])<p)H[1]|=1u<<z;}
 for(int t=0;t<2;t++){good[t].push_back(H[t]);for(auto m:lines)if((m&H[t])==m)good[t].push_back(H[t]^m);}
 for(int s=0;s<=p;s++)for(int m=0;m<(1<<p);m++){int k=__builtin_popcount(m);if(k!=2&&k!=3)continue;uint32_t u=0;for(int c=0;c<p;c++)if(m>>c&1)u|=lines[s*p+c];strips[k*p].push_back(u);}
}
vector<T> ts;vector<B> masks[5];vector<B> stripMask[5];vector<int> chosen;long long nodes=0,solutions=0,combos=0;int n;ofstream out;
void dfs(B avail,array<uint32_t,5> rem){nodes++;if(chosen.size()==n){solutions++;for(int i:chosen){auto x=dec(ts[i][0]),y=dec(ts[i][1]);out<<x[0]<<" "<<x[1]<<" "<<y[0]<<" "<<y[1]<<" ";}out<<"\n";return;}
 int best=MAX+1;B cand;for(int t=0;t<5;t++){uint32_t m=rem[t];while(m){int x=__builtin_ctz(m);m&=m-1;B r=avail&masks[t][x];int k=r.count();if(!k)return;if(k<best){best=k;cand=r;if(k==1)goto found;}}}found:
 for(int i=0;i<ts.size();i++)if(cand[i]){auto rr=rem;B aa=avail;for(int t=0;t<5;t++){rr[t]^=1u<<ts[i][t];aa&=~masks[t][ts[i][t]];}chosen.push_back(i);dfs(aa,rr);chosen.pop_back();}
}
int main(int argc,char**argv){prep();n=argc>1?atoi(argv[1]):10;out.open(n==10?"base10.txt":"base15.txt");for(uint32_t A:good[0])for(uint32_t C:good[1]){if(__builtin_popcount(A)!=n||__builtin_popcount(C)!=n)continue;ts.clear();for(int a=0;a<N;a++)if(A>>a&1)for(int b=0;b<N;b++)if(C>>b&1){T z;z[0]=a;z[1]=b;for(int t=2;t<5;t++)z[t]=ev(a,b,t);ts.push_back(z);}for(int t=0;t<5;t++){masks[t].assign(N,B{});for(int i=0;i<ts.size();i++)masks[t][ts[i][t]].set(i);}
 for(int t=2;t<5;t++){stripMask[t].clear();for(uint32_t m:strips[n]){B r;for(int z=0;z<N;z++)if(m>>z&1)r|=masks[t][z];stripMask[t].push_back(r);}}
 for(int i=0;i<strips[n].size();i++)for(int j=0;j<strips[n].size();j++){B r=stripMask[2][i]&stripMask[3][j];if(r.count()<n)continue;for(int k=0;k<strips[n].size();k++){B r2=r&stripMask[4][k];if(r2.count()<n)continue;combos++;dfs(r2,{A,C,strips[n][i],strips[n][j],strips[n][k]});}}
 cerr<<"endpoints "<<A<<","<<C<<" combos "<<combos<<" nodes "<<nodes<<" sols "<<solutions<<"\n";
 }cerr<<"FINAL "<<n<<" combos "<<combos<<" nodes "<<nodes<<" solutions "<<solutions<<"\n";}
