#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <map>
#include <chrono>
#include <cstdint>
#include <cassert>
#include <omp.h>
#include <fstream>
#include <numeric>
using namespace std;
using U=uint64_t;
const int Q=64,H=6,W=6;
using Bits=array<U,W>;
int M[Q][Q],sq[Q],iv[Q],tr[Q],co[Q][H];U traceMask[Q];
int mul(int a,int b){int r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&Q)a^=67;}return r;}
int high(const Bits&x){for(int i=W-1;i>=0;i--)if(x[i])return i*64+63-__builtin_clzll(x[i]);return -1;}
void xors(Bits&x,const Bits&y){for(int i=0;i<W;i++)x[i]^=y[i];}
int parity(const Bits&x,const Bits&y){U v=0;for(int i=0;i<W;i++)v^=x[i]&y[i];return __builtin_parityll(v);}
void flip(Bits&x,int i){x[i>>6]^=U(1)<<(i&63);}
bool bit(const Bits&x,int i){return (x[i>>6]>>(i&63))&1;}
vector<Bits> kernel(const vector<int>&X){
 int k=X.size(),n=k*H;vector<Bits>r(n),piv(n);vector<bool>used(n,false);
 for(int i=0;i<k;i++){
  int x=X[i],v=0;for(int j=0;j<k;j++)if(i!=j){int w=iv[x^X[j]];v^=w;
   for(int b=0;b<H;b++){unsigned c=co[w][b];while(c){int s=__builtin_ctz(c);c&=c-1;flip(r[i*H+s],j*H+b);}}
  }
  for(int b=0;b<H;b++){unsigned c=co[v][b];while(c){int s=__builtin_ctz(c);c&=c-1;flip(r[i*H+s],i*H+b);}flip(r[i*H+b],i*H+b);}
 }
 for(auto&v:r)while(true){int p=high(v);if(p<0)break;if(used[p])xors(v,piv[p]);else{piv[p]=v;used[p]=true;break;}}
 vector<Bits>K;for(int i=0;i<n;i++)if(!used[i]){Bits v{};flip(v,i);for(int p=0;p<n;p++)if(used[p]&&parity(v,piv[p]))flip(v,p);K.push_back(v);}return K;
}
int get(const Bits&v,int i){int z=0;for(int j=0;j<H;j++)z|=int(bit(v,i*H+j))<<j;return z;}
// All constant shifts at once. Translating y by c^2 leaves fiber multiplicities
// unchanged; only the trace label flips by Tr(c/a).
U test(const vector<int>&X,const Bits&V){
 int k=X.size();int y[Q],cnt[Q]{};U C=~U(0);for(int i=0;i<k;i++){int v=get(V,i);C&=~(U(1)<<v);y[i]=sq[X[i]^v];cnt[y[i]]++;}if(!C)return 0;
 int rho=0;for(int n:cnt)if(n){if(!rho)rho=n;else if(n!=rho)return 0;}
 if(rho>k-Q/2)return 0;
 // Check all finite nonzero slopes, most failures at first one.
 for(int a=1;a<Q;a++){
  fill(cnt,cnt+Q,0);for(int i=0;i<k;i++)cnt[y[i]^M[a][X[i]]]++;
  int z[2]={0,0};for(int b=0;b<Q;b++)if(cnt[b]){int t=tr[M[b][sq[iv[a]]]];if(z[t]&&z[t]!=cnt[b])return 0;z[t]=cnt[b];}
  if(z[0]&&z[1]){if(z[1]==z[0]+1)C&=~traceMask[iv[a]];else if(z[0]==z[1]+1)C&=traceMask[iv[a]];else return 0;}
  else{int t=!!z[1];if(z[t]==1)C&=(t?traceMask[iv[a]]:~traceMask[iv[a]]);}
  if(!C)return 0;
 }
 return C;
}
// Canonical semilinear images among those containing 0 and 1, by
// normalization of every ordered pair and all six field automorphisms.
U maps[Q][Q][H][Q];
U canonical(U mask){
 int D[Q],n=0;U v=mask;while(v){int x=__builtin_ctzll(v);v&=v-1;D[n++]=x;}
 U best=~U(0);
 for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j){
  for(int h=0;h<H;h++){
   const U* p=maps[D[i]][D[j]][h];U w=3;
   // All remaining points are distinct, so a partial image is a lower bound.
   for(int k=0;k<n;k++)if(k!=i&&k!=j){w|=p[D[k]];if(w>=best)break;}
   if(w<best)best=w;
  }
 }
 return best;
}
vector<U> extend(const vector<U>&S,int n){
 size_t m=S.size()*(Q-n);vector<U> C(m);
 #pragma omp parallel for schedule(dynamic,128)
 for(size_t i=0;i<S.size();i++){
  U free=~S[i];size_t j=i*(Q-n);while(free){U b=free&-free;free^=b;C[j++]=canonical(S[i]|b);}
 }
 sort(C.begin(),C.end());C.erase(unique(C.begin(),C.end()),C.end());C.shrink_to_fit();return C;
}
void run(const vector<U>&S,int e){
 vector<long long> dims(64);long long vecs=0,sol=0;auto st=chrono::steady_clock::now();
 #pragma omp parallel
 {
 vector<long long> ld(64);long long lv=0,ls=0;
 #pragma omp for schedule(dynamic,256)
 for(size_t t=0;t<S.size();t++){
  U mask=S[t];vector<int>X;for(int x=0;x<Q;x++)if(!(mask>>x&1))X.push_back(x);
  auto K=kernel(X);int d=K.size();ld[d]++;assert(d<63);U N=U(1)<<d;Bits V{};
  for(U i=0;i<N;i++){if(i)xors(V,K[__builtin_ctzll(i)]);lv++;U C=test(X,V);if(C){ls+=__builtin_popcountll(C);
   #pragma omp critical
   {cout<<"SURVIVOR mask "<<hex<<mask<<dec<<" v";for(int j=0;j<(int)X.size();j++)cout<<" "<<get(V,j);cout<<" shiftmask "<<hex<<C<<dec<<endl;}
  }}
  if(t%100000==0){
   #pragma omp critical
   cout<<"progress e "<<e<<" index "<<t<<" / "<<S.size()<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;
  }
 }
 #pragma omp critical
 {for(int i=0;i<64;i++)dims[i]+=ld[i];vecs+=lv;sol+=ls;}
 }
 cout<<"COMPLETE e "<<e<<" orbits "<<S.size()<<" vecs "<<vecs<<" dims";for(int i=0;i<64;i++)if(dims[i])cout<<" "<<i<<":"<<dims[i];cout<<" sol "<<sol<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;
}
int main(int argc,char**argv){for(int x=0;x<Q;x++)for(int y=0;y<Q;y++)M[x][y]=mul(x,y);for(int x=0;x<Q;x++){sq[x]=M[x][x];if(x){for(int y=1;y<Q;y++)if(M[x][y]==1)iv[x]=y;assert(iv[x]);}}
 for(int x=0;x<Q;x++){int z=x;for(int j=0;j<H;j++){tr[x]^=z;z=sq[z];}assert(tr[x]<2);for(int j=0;j<H;j++)co[x][j]=M[x][sq[1<<j]];}
 for(int r=0;r<Q;r++)for(int c=0;c<Q;c++)if(tr[M[r][c]])traceMask[r]|=U(1)<<c;
 for(int x=0;x<Q;x++)for(int y=0;y<Q;y++)if(x!=y)for(int z=0;z<Q;z++){
 int v=M[iv[x^y]][x^z];for(int h=0;h<H;h++){maps[x][y][h][z]=U(1)<<v;v=sq[v];}}
 int end=argc>1?stoi(argv[1]):10;assert(end>=2&&end<=10);vector<U>S={3};
 for(int n=2;n<end;n++){
 auto st=chrono::steady_clock::now();S=extend(S,n);cout<<"generated "<<n+1<<" orbits "<<S.size()<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;
 if(n+1==6||n+1==8||n+1==10){ofstream f("/tmp/dense64_semilinear_"+to_string(n+1)+".bin",ios::binary);f.write((char*)S.data(),S.size()*sizeof(U));}
 if(n+1==6||n+1==8||n+1==10)run(S,n+1);
 }
}
