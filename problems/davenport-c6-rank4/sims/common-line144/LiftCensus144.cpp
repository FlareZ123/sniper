// Exact rank-free singleton lift census for fixed projected twelve-type patterns.
#include <array>
#include <vector>
#include <map>
#include <algorithm>
#include <fstream>
#include <iostream>
#include <chrono>
#include <cstdint>
#include <cassert>
using namespace std;
int add[125][125], mul[5][125], neg[125], inv[5]={0,1,3,2,4};
int addv(int a,int b){int c=0,p=1;for(int j=0;j<3;j++){c+=((a%5+b%5)%5)*p;a/=5;b/=5;p*=5;}return c;}
struct R{uint32_t a[4]{};void put(int i,int v){if(v)a[v-1]|=1u<<i;}int at(int i)const{for(int j=0;j<4;j++)if(a[j]>>i&1)return j+1;return 0;}uint32_t nz()const{return a[0]|a[1]|a[2]|a[3];}R scaled(int k)const{R z;for(int i=1;i<=4;i++)z.a[(i*k)%5-1]=a[i-1];return z;} R plus(const R&b)const{R c;uint32_t x1=a[0],x2=a[1],x3=a[2],x4=a[3],y1=b.a[0],y2=b.a[1],y3=b.a[2],y4=b.a[3],x0=~nz(),y0=~b.nz();c.a[0]=(x0&y1)|(x1&y0)|(x2&y4)|(x3&y3)|(x4&y2);c.a[1]=(x0&y2)|(x1&y1)|(x2&y0)|(x3&y4)|(x4&y3);c.a[2]=(x0&y3)|(x1&y2)|(x2&y1)|(x3&y0)|(x4&y4);c.a[3]=(x0&y4)|(x1&y3)|(x2&y2)|(x3&y1)|(x4&y0);return c;}};
struct Gauss{R rows[24]{};int rank=0;bool add(R r){while(r.nz()){int j=__builtin_ctz(r.nz());if(j==24)return false;int c=r.at(j);if(!rows[j].nz()){rows[j]=r.scaled(inv[c]);rank++;return true;}r=r.plus(rows[j].scaled(5-c));}return true;}};
void calibrate(){
 for(int x=0;x<5;x++)for(int y=0;y<5;y++){R a,b;a.put(0,x);b.put(0,y);assert(a.plus(b).at(0)==(x+y)%5);for(int k=1;k<5;k++)assert(a.scaled(k).at(0)==x*k%5);}
 uint32_t seed=20261214;auto rnd=[&](){seed=1664525u*seed+1013904223u;return (seed>>16)%5;};
 for(int test=0;test<1000;test++){
  vector<array<int,25>> A;Gauss g;bool consistent=true;int nr=1+test%50;
  for(int i=0;i<nr;i++){array<int,25> v{};R a;for(int j=0;j<25;j++){v[j]=rnd();a.put(j,v[j]);}A.push_back(v);if(consistent&&!g.add(a))consistent=false;}
  int r=0;for(int j=0;j<24;j++){int k=r;while(k<nr&&!A[k][j])k++;if(k==nr)continue;swap(A[k],A[r]);int b=inv[A[r][j]];for(int l=j;l<25;l++)A[r][l]=A[r][l]*b%5;for(int k=r+1;k<nr;k++){int c=A[k][j];for(int l=j;l<25;l++)A[k][l]=(A[k][l]+5-c*A[r][l]%5)%5;}r++;}
  bool ok=true;for(int k=r;k<nr;k++)if(A[k][24])ok=false;assert(ok==consistent);if(ok)assert(r==g.rank);
 }
}
struct Group{int w;vector<int>masks;int special=-1,sgn=0;};
struct Case{
 array<int,12>u{},x{};vector<int>freeidx;vector<Group>groups;vector<array<int,4>>mono;R eval[125][5][5];vector<array<uint8_t,128>>lpart,rpart;int last_rank=0;long long tests=0,coll=0,consistent=0;int rankcnt[25]{};int n3=0;
 void setup(){// Greedy quotient basis: labels are expressed in F5^3.
  bool span[125]{};span[0]=1;for(int i=0;i<12;i++){if(span[u[i]]){freeidx.push_back(i);continue;}bool old[125];copy(span,span+125,old);for(int a=0;a<125;a++)if(old[a])for(int j=1;j<=4;j++)span[add[a][mul[j][u[i]]]]=1;}assert(freeidx.size()==9);
  for(int d:{3,1})for(int a=0;a<=d;a++)for(int b=0;b<=d-a;b++)for(int c=0;c<=d-a-b;c++)mono.push_back({a,b,c,d-a-b-c});
  assert(mono.size()==24);
  for(int w=0;w<125;w++)for(int t=0;t<5;t++)for(int rhs=0;rhs<5;rhs++){R r;int a[4]={w%5,w/5%5,w/25,t};for(int j=0;j<24;j++){int s=1;for(int k=0;k<4;k++)for(int l=0;l<mono[j][k];l++)s=s*a[k]%5;r.put(j,s);}r.put(24,rhs);eval[w][t][rhs]=r;}
  int total=0;for(int a:u)total=add[total][a];map<int,vector<int>>gm;vector<int>masks,sign;int sp=-1,ss=0;
  for(int E=0;E<2048;E++){int bin=0,w=mul[3][total];for(int i=0;i<12;i++)if(E>>i&1){bin^=i+4;w=add[w][neg[u[i]]];}if(bin)continue;int s=1;if(neg[w]<w){s=4;w=neg[w];}int ix=masks.size();masks.push_back(E);sign.push_back(s);gm[w].push_back(ix);if(E==0){sp=ix;ss=s;}}
  assert(masks.size()==128&&sp==0);for(auto &[w,m]:gm){Group g{w,m};if(find(m.begin(),m.end(),sp)!=m.end()){g.special=sp;g.sgn=ss;}groups.push_back(g);}sort(groups.begin(),groups.end(),[](auto&a,auto&b){if((a.special>=0)!=(b.special>=0))return a.special>=0;return a.masks.size()>b.masks.size();});
  auto table=[&](int lo,int hi){int nn=1;for(int i=lo;i<hi;i++)nn*=5;vector<array<uint8_t,128>>v(nn);for(int k=0;k<nn;k++){int tmp=k;array<int,12>xx{};for(int i=lo;i<hi;i++){xx[freeidx[i]]=tmp%5;tmp/=5;}int sum=0;for(int a:xx)sum+=a;for(int j=0;j<128;j++){int t=3*sum;for(int i=0;i<12;i++)if(masks[j]>>i&1)t-=xx[i];v[k][j]=((t%5+5)%5*sign[j])%5;}}return v;};lpart=table(0,4);rpart=table(4,9);
 }
 bool check(int a,int b){tests++;const auto&L=lpart[a];const auto&Rr=rpart[b];int ts=(L[0]+Rr[0])%5;Gauss g;for(auto &G:groups){int bits=0;for(int j:G.masks)if(j!=G.special)bits|=1<<((L[j]+Rr[j])%5);if(G.special>=0){if(bits>>ts&1){coll++;return false;}if(!g.add(eval[G.w][ts][G.sgn]))return false;}for(int t=0;t<5;t++)if(bits>>t&1)if(!g.add(eval[G.w][t][0]))return false;}last_rank=g.rank;rankcnt[g.rank]++;consistent++;return true;}
 void run(int idx,const string&out){setup();ofstream f(out);for(int b=0;b<(int)rpart.size();b++)for(int a=0;a<(int)lpart.size();a++){// normalize first nonzero lift coordinate to one.
  int k=a?a:b;while(k&&k%5==0)k/=5;if(k&&k%5!=1)continue;if(!check(a,b))continue; if(u==array<int,12>{1,1,5,5,25,25,31,31,26,26,30,30}&&last_rank==24)continue; array<int,12>x{};int c=a;for(int i=0;i<4;i++){x[freeidx[i]]=c%5;c/=5;}c=b;for(int i=4;i<9;i++){x[freeidx[i]]=c%5;c/=5;}if(a==0&&b==0)n3++;for(int i=0;i<12;i++)f<<u[i]+125*x[i]<<' ';f<<'\n';}
  cout<<"TYPE "<<idx<<" groups "<<groups.size()<<" tested "<<tests<<" empty-collision "<<coll<<" consistent "<<consistent<<" span3 "<<n3<<" ranks";for(int j=0;j<=24;j++)if(rankcnt[j])cout<<' '<<j<<':'<<rankcnt[j];cout<<endl;}
};
int main(int argc,char**argv){calibrate();for(int a=0;a<125;a++)for(int b=0;b<125;b++)add[a][b]=addv(a,b);for(int a=0;a<125;a++){for(int i=1;i<5;i++)mul[i][a]=add[mul[i-1][a]][a];neg[a]=mul[4][a];}if(argc!=3){cerr<<"usage: LiftCensus144 types.txt output-prefix\n";return 2;}ifstream f(argv[1]);if(!f)return 2;int idx=0;while(true){Case c;for(int&a:c.u)if(!(f>>a))return 0;auto st=chrono::steady_clock::now();c.run(idx,string(argv[2])+to_string(idx)+".txt");cout<<"seconds "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;idx++;}}
