#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <map>
#include <set>
using namespace std;
using Mask=__uint128_t;
constexpr int N=125;
using Row=array<int,4>;
int add[N][N],neg[N];
int mod(int a){return (a%5+5)%5;}
void init(){for(int a=0;a<N;a++){neg[a]=mod(-(a%5))+5*mod(-(a/5%5))+25*mod(-(a/25));for(int b=0;b<N;b++)add[a][b]=mod(a%5+b%5)+5*mod(a/5%5+b/5%5)+25*mod(a/25+b/25);}}
Mask bit(int a){return Mask(1)<<a;} bool has(Mask m,int a){return (m&bit(a))!=0;}
int pop(Mask m){return __builtin_popcountll((uint64_t)m)+__builtin_popcountll((uint64_t)(m>>64));}
int next(Mask &m){int i=(uint64_t)m?__builtin_ctzll((uint64_t)m):64+__builtin_ctzll((uint64_t)(m>>64));m&=m-1;return i;}
Mask shift(Mask m,int a){Mask t=0;while(m){int i=next(m);t|=bit(add[i][a]);}return t;}
struct Case {array<int,N> q; Mask F; int T;array<int,3> outside;};
vector<Case> cases;
void gen(){
 set<array<int,2*N+1>> seen;map<int,int> sizes;int zsf=0;
 for(int b=25;b<N;b++)for(int c=b;c<N;c++){
   array<int,3> rep={25,b,c};bool canon=true;
   for(int u:rep)for(int sw=0;sw<2;sw++){
     int inv=1;while(mod(inv*(u/25))!=1)++inv;
     array<int,3> q{};for(int i=0;i<3;i++){int v=rep[i],z=mod(v/25*inv),x=mod(v%5-z*(u%5)),y=mod(v/5%5-z*(u/5%5));if(sw)swap(x,y);q[i]=x+5*y+25*z;}sort(q.begin(),q.end());if(q<rep)canon=false;
   }
   if(!canon)continue;
   vector<int>a={1,1,1,5,5,5,25,b,c};Mask S=1;bool ok=1;for(int x:a){Mask t=shift(S,x);if(t&1){ok=0;break;}S|=t;}if(!ok)continue;zsf++;
   array<int,N>q{};q[0]=1;int T=0;for(int x:a){auto old=q;for(int s=0;s<N;s++)q[s]=mod(old[s]-old[add[s][neg[x]]]);T=add[T][x];}
   Mask F=0;for(int s=0;s<N;s++)if(!has(S,neg[s]))F|=bit(s);
   array<int,2*N+1> key{};for(int s=0;s<N;s++){key[s]=q[s];key[N+s]=has(F,s);}key[2*N]=T;
   if(seen.insert(key).second){cases.push_back({q,F,T,{25,b,c}});sizes[pop(F)]++;}
 }
 cerr<<"zsf "<<zsf<<" distinct "<<cases.size()<<"\n";for(auto [k,v]:sizes)cerr<<k<<":"<<v<<" ";cerr<<"\n";
}
Mask good[N][N],crossm[N][N],fshift[N],ge[N],nonzero=(bit(N)-2);
long long tested=0,rowsA=0,B2=0,B3=0,B4=0,crossOK=0,survivors=0;
int sum4(Row const &r){return add[add[r[0]][r[1]]][add[r[2]][r[3]]];}
void check(Case const &C){
  const auto &q=C.q; Mask F=C.F;
  for(int a=0;a<N;a++){ge[a]=nonzero&~(bit(a)-1);fshift[a]=shift(F,neg[a]);}
  for(int x=0;x<N;x++)for(int y=0;y<N;y++){
    Mask m=0;int a=neg[x],b=neg[y],ab=add[a][b];
    int k=q[0]-q[a]-q[b]+q[ab];
    for(int z=1;z<N;z++){int c=neg[z];int v=mod(k-q[c]+q[add[a][c]]+q[add[b][c]]-q[add[ab][c]]);if(v==1)m|=bit(z);}
    good[x][y]=m;crossm[x][y]=m&fshift[add[x][y]];
  }
  for(int a=1;a<N;a++)for(int b=a;b<N;b++){
    Mask cm=good[a][b]&ge[b];while(cm){int c=next(cm);Mask dm=good[a][b]&good[a][c]&good[b][c]&ge[c]&fshift[add[add[a][b]][c]];
      while(dm){int d=next(dm);Row A={a,b,c,d};++rowsA;int sa=sum4(A);
        Mask pair[4][N]={};for(int z=1;z<4;z++){int u=add[A[0]][A[z]],v=0;for(int j=1;j<4;j++)if(j!=z&&j<(j^z))v=add[A[j]][A[j^z]];for(int x=1;x<N;x++)pair[z][x]=fshift[add[u][x]]&fshift[add[v][x]];}
        // S4 lets A be sorted; translation of row B lets B[0] be its minimum.
        for(int b0=a;b0<N;b0++){
          Mask D0[4];bool ok=true;for(int k=0;k<4;k++){D0[k]=crossm[A[k]][b0]&ge[a];if(!D0[k])ok=false;}if(!ok)continue;
          Mask b1m=pair[1][b0]&ge[b0];while(b1m){int b1=next(b1m);Mask D1[4];bool ok=true;for(int k=0;k<4;k++){D1[k]=D0[k]&crossm[A[k^1]][b1];if(!D1[k])ok=false;}if(!ok)continue;++B2;
            Mask b2m=pair[2][b0]&pair[3][b1]&good[b0][b1]&ge[b0];while(b2m){int b2=next(b2m);Mask D2[4];bool ok=true;for(int k=0;k<4;k++){D2[k]=D1[k]&crossm[A[k^2]][b2];if(!D2[k])ok=false;}if(!ok)continue;++B3;
              int b012=add[add[b0][b1]][b2];Mask b3m=pair[3][b0]&pair[2][b1]&pair[1][b2]&good[b0][b1]&good[b0][b2]&good[b1][b2]&ge[b0]&fshift[b012]&fshift[add[sa][b012]];
              while(b3m){int b3=next(b3m);Row B={b0,b1,b2,b3},Bs=B;sort(Bs.begin(),Bs.end());if(Bs<A)continue;++B4;
                Mask D[4];bool ok=true;for(int k=0;k<4;k++){D[k]=D2[k]&crossm[A[k^3]][b3];if(!D[k])ok=false;}if(!ok)continue;++crossOK;
                int sb=sum4(B),sd=neg[add[C.T][add[sa][sb]]];if(!has(F,sd))continue;
                Mask d0m=D[0];while(d0m){int d0=next(d0m);Mask d1m=D[1]&pair[1][d0];while(d1m){int d1=next(d1m);Mask d2m=D[2]&pair[2][d0]&pair[3][d1]&good[d0][d1];while(d2m){int d2=next(d2m),d3=add[sd][neg[add[add[d0][d1]][d2]]];if(!has(D[3]&pair[3][d0]&pair[2][d1]&pair[1][d2]&good[d0][d1]&good[d0][d2]&good[d1][d2],d3))continue;
                  Row E={d0,d1,d2,d3},Es=E;sort(Es.begin(),Es.end());if(Es<A)continue;
                  // Test every binary-zero singleton set against exact missing-sum mask.
                  int ys[12]={a,b,c,d,b0,b1,b2,b3,d0,d1,d2,d3};bool ok=true;for(int m=1;m<4095&&ok;m++){int bin=0;for(int j=0;j<12;j++)if(m>>j&1)bin^=j+4;if(bin)continue;int s=0;for(int j=0;j<12;j++)if(m>>j&1)s=add[s][ys[j]];if(!has(F,s))ok=false;}
                  if(ok){survivors++;cerr<<"SURVIVOR outside ";for(int x:C.outside)cerr<<x<<' ';cerr<<" labels ";for(int x:ys)cerr<<x<<' ';cerr<<"\n";}
                }}}
              }
            }
          }
        }
      }
    }
  }
  ++tested;
}
int main(int argc,char **argv){init();gen();int lo=argc>1?stoi(argv[1]):0,hi=argc>2?stoi(argv[2]):cases.size();for(int i=lo;i<hi;i++){check(cases[i]);if((i-lo+1)%10==0||hi==i+1)cerr<<"done "<<i+1<<" A "<<rowsA<<" B2 "<<B2<<" B3 "<<B3<<" B4 "<<B4<<" cross "<<crossOK<<" survivors "<<survivors<<"\n";}}
