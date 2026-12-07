#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std; using U=uint64_t; using V=__uint128_t;
int deg(U x){return x?63-__builtin_clzll(x):-1;}
int deg128(V x){return x>>64?64+deg(U(x>>64)):deg(U(x));}
U rem(U a,U b){for(int k=deg(a)-deg(b);k>=0;k=deg(a)-deg(b))a^=b<<k;return a;}
U rem128(V a,U b){for(int k=deg128(a)-deg(b);k>=0;k=deg128(a)-deg(b))a^=V(b)<<k;return U(a);}
U mul(U a,U b){U s=0;while(b){int k=__builtin_ctzll(b);s^=a<<k;b&=b-1;}return s;}
U gcd(U a,U b){while(b){U c=rem(a,b);a=b;b=c;}return a;}
U sqr(U x,U p){V s=0;while(x){int k=__builtin_ctzll(x);s^=V(1)<<(2*k);x&=x-1;}return rem128(s,p);}
bool irreducible(U p,int m){U x=2;for(int j=1;j<=m/2;j++){x=sqr(x,p);if(gcd(x^2,p)!=1)return false;}return true;}
struct Factor{int f,F,d,tau,shallow;vector<int>A;vector<unsigned char>good; vector<vector<unsigned int>>tab; vector<vector<U>>rows; double density;};
vector<Factor> readF(int m,const string&fname){ifstream in(fname);int N;in>>N;vector<Factor> fs;for(int k=0;k<N;k++){Factor f;int n;in>>f.f>>f.F>>f.d>>f.tau>>f.shallow>>n;f.A.resize(n);for(int&t:f.A)in>>t;fs.push_back(move(f));}for(auto &f:fs){int M=1<<f.d;f.good.assign(M*M,0);for(int q=0;q<M;q++)if(gcd(q,f.f?f.f:2)==1)for(int t:f.A){int o=rem(mul(q,t),f.F);int e=q^rem(mul(f.tau,o),f.F);f.good[e|(o<<f.d)]=1;}f.density=accumulate(f.good.begin(),f.good.end(),0.)/f.good.size();
  vector<int> coeff(m+1);for(int j=0;j<=m;j++){int z=f.f?j:m-j;int r=rem(U(1)<<(z/2),f.F);coeff[j]=r<<((z&1)*f.d);}f.tab.resize((m+16)/16);for(int b=0;b<(int)f.tab.size();b++){int len=min(16,m+1-b*16);f.tab[b].resize(1<<len);for(int i=1;i<(1<<len);i++){int j=__builtin_ctz(i);f.tab[b][i]=f.tab[b][i&(i-1)]^coeff[b*16+j];}}
  if(f.shallow)for(int t:f.A){vector<U> r(f.d,0);for(int j=0;j<=m;j++){int e=coeff[j]&(M-1),o=coeff[j]>>f.d;int q=e^rem(mul(f.tau,o),f.F),z=o^rem(mul(t,q),f.F);while(z){int k=__builtin_ctz(z);r[k]^=U(1)<<((j==m)?0:j);z&=z-1;}}f.rows.push_back(move(r));}
 }return fs;}
inline bool test(U p,const Factor&f){unsigned x=0;for(int j=0;j<(int)f.tab.size();j++,p>>=16){x^=f.tab[j][p&65535];}return f.good[x];}
struct Affine{array<U,64> row{}; bool add(U r){while(r>1){int k=deg(r);if(row[k])r^=row[k];else{row[k]=r;return true;}}return r==0;}};
U findP(int m,vector<Factor>&fs){vector<int> fixed,other;for(int i=0;i<(int)fs.size();i++)(fs[i].shallow?fixed:other).push_back(i);sort(other.begin(),other.end(),[&](int a,int b){return fs[a].density<fs[b].density;});
uint64_t classes=0,probes=0,passed=0; U answer=0; const U lead=U(1)<<m;
 auto dfs=[&](auto&&self,int k,const Affine&af)->bool{if(k==(int)fixed.size()){
  ++classes;U p=1; vector<U> basis;for(int j=1;j<m;j++)if(af.row[j]){if(__builtin_parityll(af.row[j]&p))p|=U(1)<<j;}else{U z=U(1)<<j;for(int i=j+1;i<m;i++)if(af.row[i]&&__builtin_parityll(af.row[i]&z))z|=U(1)<<i;basis.push_back(z);}p|=lead;
  for(U i=0;i<(U(1)<<basis.size());i++){if(i)p^=basis[__builtin_ctzll(i)];++probes;bool good=true;for(int j:other)if(!test(p,fs[j])){good=false;break;}if(!good)continue;for(int j:fixed)if(!test(p,fs[j])){good=false;break;}if(!good)continue;++passed;if(irreducible(p,m)){answer=p;return true;}}
  return false;
 }auto&f=fs[fixed[k]];for(auto&r:f.rows){Affine b=af;bool ok=true;for(U x:r)if(!b.add(x)){ok=false;break;}if(ok&&self(self,k+1,b))return true;}return false;};
 Affine a;dfs(dfs,0,a);cerr<<"m="<<m<<" classes="<<classes<<" probes="<<probes<<" localpass="<<passed<<"\n";return answer;
}
int main(int argc,char**argv){for(int i=2;i<argc;i++){int m=stoi(argv[i]);auto fs=readF(m,argv[1]);auto start=chrono::steady_clock::now();U p=findP(m,fs);cout<<m<<" "<<hex<<p<<dec<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}}
