// Binary AU rank-three, n=7: two-coordinate Moore perturbation over GF(2^m).
// Complete flags up to scalar and Frobenius equivalence, exact perturbations per flag.
// g++ -O3 -std=c++17 rank7_two_perturbation.cpp -o rank7_two
// ./rank7_two 9
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <set>
#include <vector>
using namespace std;
using U=uint16_t;
int Q,mod;
U mul[512][512],inv[512],sq[512],four[512];
U det2[512][512];
struct Plane { int a,b; array<int,8> reps; };
vector<Plane> planes;
array<array<int,16>,32> reps;
struct Candidate{U a,b;int n;};
struct Line{U a,b;};
U prod(U a,U b){int r=0;for(int x=a,y=b;y;y>>=1){if(y&1)r^=x;x<<=1;if(x&Q)x^=mod;}return r;}
void setup(int m){
 Q=1<<m; mod=(m==9?529:283); // x^9+x^4+1, x^8+x^4+x^3+x+1
 for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)mul[a][b]=prod(a,b);
 for(int a=1;a<Q;a++){for(int b=1;b<Q;b++)if(mul[a][b]==1){inv[a]=b;break;}assert(inv[a]);}
 for(int a=0;a<Q;a++)sq[a]=mul[a][a];for(int a=0;a<Q;a++)four[a]=sq[sq[a]];
 for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)det2[a][b]=mul[mul[a][b]][a^b];
 for(int a=1;a<32;a++)for(int b=a+1;b<32;b++)if((a^b)>b){Plane p{a,b,{}};int k=0;for(int r=0;r<32;r++)if(r<=(r^a)&&r<=(r^b)&&r<=(r^a^b))p.reps[k++]=r;assert(k==8);planes.push_back(p);}assert(planes.size()==155);
 for(int a=1;a<32;a++){int k=0;for(int r=0;r<32;r++)if(r<(r^a))reps[a][k++]=r;assert(k==16);}
}
int tr(int a,int m){int t=0;for(int i=0;i<m;i++){t^=a;a=sq[a];}assert(t==0||t==1);return t;}
vector<array<U,7>> v_reps(int m){
 vector<array<U,7>> out;set<int> seen;
 for(int b=(m==9?2:1);b<(m==9?Q:2);b++){
  if(seen.count(b))continue;
  if(m==9){int a=b;for(int j=0;j<m;j++){for(int z:{a,a^1,(int)inv[a],(int)(inv[a]^1),(int)inv[a^1],(int)(inv[a^1]^1)})seen.insert(z);a=sq[a];}}
  array<U,7> bas{};array<bool,512> span{};span[0]=true;int k=0;
  for(int z=1;z<Q;z++)if(!span[z]&&!tr(z,m)&&(m==8||!tr(mul[b][z],m))){assert(k<7);bas[k++]=z;for(int w=0;w<Q;w++)if(span[w])span[w^z]=true;}
  assert(k==7);out.push_back(bas);
 }
 if(m==9)assert(seen.size()==510);return out;
}
vector<array<U,7>> all_flags(int m){vector<array<U,7>> out;auto vs=v_reps(m);cerr<<"V orbits="<<vs.size()<<"\n";
 for(auto bas:vs){array<U,128> x{};for(int i=0;i<7;i++)for(int j=0;j<(1<<i);j++)x[j+(1<<i)]=x[j]^bas[i];
  for(int a=1;a<128;a++)for(int b=a+1;b<128;b++)if((a^b)>b){array<U,7> nb{};array<bool,128> span{};span[0]=true;int k=0;
   auto push=[&](int z){assert(k<7);nb[k++]=x[z];for(int w=0;w<128;w++)if(span[w])span[w^z]=true;};
   for(int z=1;z<128;z++)if(!span[z]&&!__builtin_parity(a&z)&&!__builtin_parity(b&z))push(z);assert(k==5);
   for(int z=1;z<128;z++)if(!span[z])push(z);assert(k==7);out.push_back(nb);
  }
 }
 assert(out.size()==2667*vs.size());return out;
}
void print_arr(const array<U,7>& b){for(auto t:b)cout<<t<<",";}
int main(int argc,char**argv){
 int m=argc>1?stoi(argv[1]):9;assert(m==8||m==9);setup(m);auto all=all_flags(m);
 uint64_t rank1_candidates=0,rank2_candidates=0,zero=0,flags=0;
 for(auto bas:all){
  array<U,128> x{};for(int i=0;i<7;i++)for(int j=0;j<(1<<i);j++)x[j+(1<<i)]=x[j]^bas[i];
  int hist[3][512]{};
  for(const Plane &p:planes){U a=x[p.a],b=x[p.b];U c=sq[a]^sq[b]^mul[a][b],d=det2[a][b];for(int j=1;j<=3;j++)for(int r:p.reps){U t=x[(j<<5)|r];U l=four[t]^mul[c][sq[t]]^mul[d][t];hist[j-1][l]++;}}
  for(int j=0;j<3;j++){int n=0;for(int t=0;t<Q;t++)n+=hist[j][t];assert(n==1240);assert(hist[j][0]==0);}
  vector<Candidate> cs;
  for(int a=1;a<Q;a++)if(hist[0][a]<=1)for(int b=1;b<Q;b++)if(a!=b&&hist[1][b]<=1){int n=hist[0][a]+hist[1][b]+hist[2][a^b];if(n<=1)cs.push_back({U(a),U(b),n});}
  rank1_candidates+=cs.size();
  // Every rank-2 projection triple is <h,c+u,d+v>, with u,v mod <h>.
  for(int h=1;h<32&&!cs.empty();h++){
   U a=x[h];array<Line,256> lines{};int k=0;
   for(int u:reps[h])for(int v:reps[h]){U b=x[32|u],d=x[64|v];U A=det2[a][d],B=det2[a][b],G=det2[b][d];assert(B);U D=mul[A][four[b]]^mul[B][four[d]]^mul[G][four[a]];lines[k++]={mul[A][inv[B]],mul[D][inv[B]]};}
   for(const auto &l:lines){size_t w=0;for(auto c:cs){c.n+=(c.b==(mul[l.a][c.a]^l.b));if(c.n<=1)cs[w++]=c;}cs.resize(w);if(cs.empty())break;}
  }
  rank2_candidates+=cs.size();for(auto c:cs){if(c.n==0){zero++;continue;}cout<<"FOUND m="<<m<<" mod="<<mod<<" flag="<<flags<<" basis=";print_arr(bas);cout<<" delta="<<c.a<<","<<c.b<<"\n";return 0;}
  flags++;
  if(flags%1000==0)cerr<<"flags="<<flags<<" rank1-candidates="<<rank1_candidates<<" rank2-candidates="<<rank2_candidates<<" zero="<<zero<<"\n";
 }
 cout<<"DONE m="<<m<<" mod="<<mod<<" flags="<<flags<<" rank1-candidates="<<rank1_candidates<<" rank2-candidates="<<rank2_candidates<<" zero="<<zero<<"\n";
}
