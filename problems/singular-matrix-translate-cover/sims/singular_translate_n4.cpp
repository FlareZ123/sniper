#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
using M=uint16_t;
constexpr unsigned N=4, UNIV=1u<<(N*N), MASK=(1u<<N)-1;
M row_add(M x,unsigned i,unsigned j) { assert(i!=j); return x^(((x>>(N*j))&MASK)<<(N*i)); }
M col_add(M x,unsigned i,unsigned j) { assert(i!=j); M ans=x;for(unsigned r=0;r<N;++r) if((x>>(r*N+j))&1) ans^=M(1u<<(r*N+i));return ans; }
unsigned mat_rank(M x) { unsigned p=0; for(unsigned c=0;c<N;c++){ unsigned q=p;while(q<N && !(x&(1u<<(N*q+c)))) ++q; if(q==N)continue; if(q!=p){x=row_add(x,p,q);x=row_add(x,q,p);x=row_add(x,p,q);}for(unsigned r=p+1;r<N;r++)if(x&(1u<<(N*r+c)))x=row_add(x,r,p);++p;}return p; }
M diag(unsigned r) { M a=0;for(unsigned i=0;i<r;i++)a|=1u<<(N*i+i);return a; }
struct Gen { int ri,rj,ci,cj; M act(M x)const{if(ri>=0)x=row_add(x,ri,rj);if(ci>=0)x=col_add(x,ci,cj);return x;} };
vector<Gen> stabilizer(unsigned r){vector<Gen> g;for(unsigned i=0;i<N;i++)for(unsigned j=0;j<N;j++)if(i!=j){if(i<r&&j<r)g.push_back({int(i),int(j),int(j),int(i)});if(i>=r&&j>=r){g.push_back({int(i),int(j),-1,-1});g.push_back({-1,-1,int(i),int(j)});}if(i<r&&j>=r){g.push_back({int(i),int(j),-1,-1});g.push_back({-1,-1,int(i),int(j)});}}return g;}
int main(){vector<M> gl;array<uint8_t,UNIV> good{};for(unsigned a=0;a<UNIV;++a)if(mat_rank(M(a))==N){good[a]=1;gl.push_back(M(a));}assert(gl.size()==20160);
for(unsigned r=0;r<=N;r++){
 M a=diag(r); auto gens=stabilizer(r);for(auto g:gens)assert(g.act(a)==a);
 vector<M> s2;for(M x:gl)if(good[x^a])s2.push_back(x);
 array<uint8_t,UNIV> seen{};vector<M> queue;unsigned orbits=0,covered=0;size_t minS=UNIV,maxChecks=0;uint64_t tests=0;
 for(unsigned b=0;b<UNIV;b++)if(!seen[b]){
  ++orbits;queue.clear();queue.push_back(M(b));seen[b]=1;
  for(size_t k=0;k<queue.size();k++)for(auto g:gens){M c=g.act(queue[k]);if(!seen[c]){seen[c]=1;queue.push_back(c);}}
  covered+=queue.size();vector<M> s3;for(M x:s2)if(good[x^b])s3.push_back(x);minS=min(minS,s3.size());
  for(unsigned c=0;c<UNIV;c++){size_t checks=0;bool found=false;for(M x:s3){++checks;if(good[x^c]){found=true;break;}}tests+=checks;maxChecks=max(maxChecks,checks);if(!found){cerr<<"COUNTEREXAMPLE n=4 rank="<<r<<" A1="<<a<<" A2="<<b<<" A3="<<c<<" S3="<<s3.size()<<"\n";return 1;}}
 }
 assert(covered==UNIV); cout<<"rank "<<r<<": generators="<<gens.size()<<" orbits="<<orbits<<" covered="<<covered<<" pair_intersection="<<s2.size()<<" min_triple_intersection="<<minS<<" max_witness_checks="<<maxChecks<<" total_witness_checks="<<tests<<"\n";
}
cout<<"PASS: every four binary 4x4 matrices admit a common invertible translate.\n";
}
