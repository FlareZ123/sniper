// Exact exhaustive census of compressed five-fiber relation spans.
// g++ -O3 -std=c++17 five_fiber_span107.cpp -o /tmp/five107 && /tmp/five107
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using I=__int128_t; using U=__uint128_t;
struct Hash { size_t operator()(I x) const {uint64_t a=(uint64_t)x,b=(uint64_t)(U(x)>>64);a^=b+0x9e3779b97f4a7c15ULL+(a<<6)+(a>>2);return a;} };
int det(const vector<vector<int>>& M){int n=M.size();if(!n)return 1;if(n==1)return M[0][0];int s=0;for(int j=0;j<n;j++)if(M[0][j]){vector<vector<int>> N(n-1,vector<int>(n-1));for(int a=1;a<n;a++)for(int b=0,k=0;b<n;b++)if(b!=j)N[a-1][k++]=M[a][b];s+=(j%2?-1:1)*M[0][j]*det(N);}return s;}
struct Model{vector<int> pivs,rows,freeidx;vector<vector<int>> coeff;int D=1;bool nonzero=true;};
Model make_model(const vector<int>& p){Model z;int n=p.size();
 // Greedy nonsingular minor: maximality implies its order is matrix rank.
 for(int r=0;r<4;r++){
  bool found=false;for(int i=0;i<4&&!found;i++)if(find(z.rows.begin(),z.rows.end(),i)==z.rows.end())for(int j=0;j<n&&!found;j++)if(find(z.pivs.begin(),z.pivs.end(),j)==z.pivs.end()){
    auto rr=z.rows,cc=z.pivs;rr.push_back(i);cc.push_back(j);vector<vector<int>> A(rr.size(),vector<int>(cc.size()));for(int a=0;a<(int)rr.size();a++)for(int b=0;b<(int)cc.size();b++)A[a][b]=(p[cc[b]]>>rr[a])&1;int D=det(A);if(D){z.rows=rr;z.pivs=cc;z.D=D;found=true;}
  }if(!found)break;
 }
 int r=z.rows.size();vector<vector<int>> A(r,vector<int>(r));for(int a=0;a<r;a++)for(int b=0;b<r;b++)A[a][b]=(p[z.pivs[b]]>>z.rows[a])&1;
 // Cramer's rule: D*v_j - sum_b coeff[j][b]*v_piv[b] is a quotient coordinate.
 for(int j=0;j<n;j++)if(find(z.pivs.begin(),z.pivs.end(),j)==z.pivs.end()){
  z.freeidx.push_back(j);vector<int> c(r);for(int b=0;b<r;b++){auto B=A;for(int a=0;a<r;a++)B[a][b]=(p[j]>>z.rows[a])&1;c[b]=det(B);}z.coeff.push_back(c);
 }
 if(z.D<0){z.D=-z.D;for(auto&c:z.coeff)for(auto&v:c)v=-v;}
 // If a unit coordinate is zero in the quotient, all classes have even size.
 for(int b=0;b<r;b++){bool any=false;for(auto&c:z.coeff)if(c[b])any=true;if(!any)z.nonzero=false;}return z;
}
bool distinct_rows(const vector<int>& p){array<unsigned,5> rows{};for(int k=0;k<(int)p.size();k++)for(int j=1;j<5;j++)if(p[k]>>(j-1)&1)rows[j]|=1u<<k;sort(rows.begin(),rows.end());return adjacent_find(rows.begin(),rows.end())==rows.end();}
int spectrum(const vector<int>& p,const Model&z){int n=p.size(),r=z.pivs.size(),f=z.freeidx.size();assert(z.nonzero);int bound=z.D;for(auto &c:z.coeff){int b=z.D;for(int t:c)b+=abs(t);bound=max(bound,b);}int bits=1;while((1<<bits)<=bound)bits++;assert(f*bits<120);
 // Integer codes agree iff quotient vectors agree, by reduction modulo the radix.
 vector<I> w(n);for(int j=0;j<f;j++){I b=I(1)<<(bits*j);w[z.freeidx[j]]+=z.D*b;for(int t=0;t<r;t++)w[z.pivs[t]]-=z.coeff[j][t]*b;}
 unordered_map<I,uint8_t,Hash> seen;seen.reserve(1u<<n);I x=0;unsigned prev=0;for(unsigned i=0;i<(1u<<n);i++){unsigned gray=i^(i>>1);if(i){unsigned diff=gray^prev;int j=__builtin_ctz(diff);x+=(gray&diff)?w[j]:-w[j];}prev=gray;auto &c=seen[x];++c;if(c>5)return 0;}
 int s=0;for(auto &kv:seen)s|=1<<kv.second;assert(s&(1<<5));return s;
}
int main(){uint64_t distinct=0,nonzero=0,bounded=0;array<uint64_t,64> hist{};
 for(unsigned mask=1;mask<(1u<<15);mask++){vector<int> p;for(int i=0;i<15;i++)if(mask>>i&1)p.push_back(i+1);if(!distinct_rows(p))continue;++distinct;
  auto z=make_model(p);if(!z.nonzero)continue;++nonzero;int s=spectrum(p,z);if(!s)continue;++bounded;++hist[s];
 }
 cout<<"total=32767 distinct="<<distinct<<" nonzero="<<nonzero<<" bounded="<<bounded<<"\n";
 for(int s=0;s<64;s++)if(hist[s])cout<<"mask="<<s<<" count="<<hist[s]<<"\n";
 assert(distinct==31692&&nonzero==25792&&bounded==11149);
 assert(hist[46]==173&&hist[54]==75&&hist[62]==10901);
 for(int s=0;s<64;s++)if(hist[s])assert((s&(1<<2))&&((s&(1<<3))||(s&(1<<4))));
}
