#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using F=array<int,27>;
int a3[27][27],s3[27][27],carry[27][27];vector<int>P;
int digit(int a,int i){return i==0?a/9:i==1?(a/3)%3:a%3;}
int id(int a,int b,int c){return a*9+b*3+c;}
int mod(int a){a%=3;return a<0?a+3:a;}
int pop(uint32_t a){return __builtin_popcount(a);}
void init(){for(int x=0;x<27;x++){
 if(x){int i=0;while(!digit(x,i))i++;if(digit(x,i)==1)P.push_back(x);}
 for(int y=0;y<27;y++){int a[3],b[3],c[3];for(int i=0;i<3;i++){int p=digit(x,i),q=digit(y,i);a[i]=(p+q)%3;b[i]=mod(p-q);c[i]=(p+q)/3;}a3[x][y]=id(a[0],a[1],a[2]);s3[x][y]=id(b[0],b[1],b[2]);carry[x][y]=id(c[0],c[1],c[2]);}
 }assert(P.size()==13);}
struct Pattern{array<int,9>f;uint32_t v,pl,mi;};
vector<Pattern> patterns(int bm,int sm){
 vector<array<int,3>> vr;for(int a=0;a<3;a++)for(int b=0;b<3;b++)for(int c=0;c<3;c++)if((bm>>a&1)&&(bm>>b&1)&&(sm>>c&1)&&(a+b+c)%3==0)vr.push_back({a,b,c});
 vector<Pattern>out;
 for(int flips=0;flips<8;flips++)for(auto a:vr)for(auto b:vr)for(auto c:vr){
  int U[3][3],V[3][3];array<array<int,3>,3>v{a,b,c};
  for(int i=0;i<3;i++)for(int j=0;j<3;j++){
   U[i][j]=id(i==2?2:0,0,i==2?0:1+((i+(flips>>j&1))%2));
   V[i][j]=id(0,j==2?2:0,v[i][j]);
  }
  bool ok=true;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(s3[U[i][(j+1)%3]][U[i][j]]!=s3[V[(i+1)%3][j]][V[i][j]])ok=false;
  if(!ok)continue;
  uint32_t vset=0,pl=0,mi=0;
  for(int i=0;i<3;i++)for(int j=0;j<3;j++){
   vset|=1u<<V[i][j];pl|=1u<<a3[U[i][j]][V[(i+1)%3][j]];mi|=1u<<s3[U[i][j]][V[(i+1)%3][(j+2)%3]];
  }
  if(pop(pl)>5||pop(mi)>5)continue;
  for(int si=0;si<3;si++)for(int sj=0;sj<3;sj++){
   // Reindex cyclically so the singleton positions may be arbitrary.
   auto u=[&](int i,int j){return U[(i+si)%3][(j+sj)%3];};auto v1=[&](int i,int j){return V[(i+si)%3][(j+sj)%3];};
   Pattern p{{},vset,pl,mi};
   auto nextu=[&](int i,int j,int f){return a3[a3[f][u(i,j)]][i==2?9:0];};
   auto nextv=[&](int i,int j,int f){return a3[a3[f][v1(i,j)]][j==2?3:0];};
   p.f[0]=0;for(int i=0;i<2;i++)p.f[(i+1)*3]=nextu(i,0,p.f[i*3]);
   for(int i=0;i<3;i++)for(int j=0;j<2;j++)p.f[i*3+j+1]=nextv(i,j,p.f[i*3+j]);
   for(int i=0;i<3;i++)for(int j=0;j<3;j++){
    assert(nextu(i,j,p.f[i*3+j])==p.f[((i+1)%3)*3+j]);assert(nextv(i,j,p.f[i*3+j])==p.f[i*3+(j+1)%3]);
   }
   out.push_back(p);
  }
 }
 return out;
}
int count(F const& f,int u){uint32_t m=0;for(int x=0;x<27;x++)m|=1u<<s3[s3[f[a3[x][u]]][f[x]]][carry[x][u]];return pop(m);}
int main(){init();long long triples=0,tested=0;int global=1000;map<int,long long>hist;
 for(int bm=1;bm<8;bm++)for(int sm=1;sm<8;sm++)if(pop(bm)+pop(sm)==4){
  auto ps=patterns(bm,sm);uint32_t wanted=0;for(int i=0;i<3;i++){if(bm>>i&1)wanted|=1u<<id(0,0,i);if(sm>>i&1)wanted|=1u<<id(0,2,i);}
  long long nt=0,ng=0;int best=1000;
  for(auto const&a:ps)for(auto const&b:ps)for(auto const&c:ps){
   if((a.v|b.v|c.v)!=wanted||pop(a.pl|b.pl|c.pl)>5||pop(a.mi|b.mi|c.mi)>5)continue;
   nt++;
   for(int z=0;z<27;z++){
    F f{};for(int i=0;i<3;i++)for(int j=0;j<3;j++){f[id(i,j,0)]=a.f[i*3+j];f[id(i,j,1)]=b.f[i*3+j];f[id(i,j,2)]=a3[c.f[i*3+j]][z];}
    assert(count(f,9)==3&&count(f,3)==4&&count(f,12)<=5&&count(f,15)<=5);
    int sum=0;for(int u:P)sum+=count(f,u);int D=1+2*sum;ng++;best=min(best,D);hist[D]++;
    if(D<125){cerr<<"COUNTEREXAMPLE B="<<bm<<" S="<<sm<<" D="<<D<<" f=";for(int x:f)cerr<<x<<",";cerr<<"\n";return 1;}
   }
  }
  triples+=nt;tested+=ng;global=min(global,best);cout<<"B="<<bm<<" S="<<sm<<" patterns="<<ps.size()<<" triples="<<nt<<" tested="<<ng<<" min="<<best<<"\n";
 }
 cout<<"PASS triples="<<triples<<" tested="<<tested<<" min="<<global<<" hist=";for(auto [k,v]:hist)cout<<k<<":"<<v<<",";cout<<"\n";
}
