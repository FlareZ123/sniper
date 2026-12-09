#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
constexpr int p=3,q=9,n=5,N=59049,W=N-1,M=W/8,base=243;
int addtab[base][base],ex[W],lg[N];
int add(int x,int y){return addtab[x%base][y%base]+base*addtab[x/base][y/base];}
int mod(long long x,int m){int r=x%m;return r<0?r+m:r;}
int inv(int a,int m){for(int i=1;i<m;i++)if((long long)a*i%m==1)return i;assert(false);return 0;}
int typ(pair<int,int> t){int d=(t.second-t.first+n)%n;return min(d,n-d);}
int main(){
 for(int x=0;x<base;x++)for(int y=0;y<base;y++){int z=0,b=1;for(int i=0;i<5;i++,b*=3)z+=((x/b+y/b)%3)*b;addtab[x][y]=z;}
 fill(lg,lg+N,-1);int x=1;for(int i=0;i<W;i++){assert(x&&lg[x]==-1);ex[i]=x;lg[x]=i;int top=x/(N/3);x=x*3%N;if(top)x=add(x,top==1?add(32,32):32);}assert(x==1);
 vector<pair<int,int>> terms;vector<int> e;int pw[n]={1,9,81,729,6561};for(int i=0;i<n;i++)for(int j=i;j<n;j++){terms.emplace_back(i,j);e.push_back(pw[i]+pw[j]);}
 vector<vector<int>> ld(15,vector<int>(M));for(int i=0;i<15;i++)for(int t=0;t<M;t++){auto [a,b]=terms[i];int z=add(ex[t*pw[a]%W],ex[t*pw[b]%W]);assert(z);ld[i][t]=lg[z];}
 int shift[15];for(int i=0;i<15;i++){auto [a,b]=terms[i];a=(a+1)%n;b=(b+1)%n;if(a>b)swap(a,b);shift[i]=find(terms.begin(),terms.end(),make_pair(a,b))-terms.begin();}
 int bcount=0,bmixed=0;for(int i=0;i<15;i++)for(int j=i+1;j<15;j++){
   int g=gcd(abs(e[i]-e[j]),W);vector<bool> bad(g);for(int t=0;t<M;t++)bad[mod(ld[i][t]-ld[j][t]+W/2,g)]=true;
   int good=count(bad.begin(),bad.end(),false);bcount+=good;if(typ(terms[i])!=typ(terms[j])){bmixed+=good;assert(!good);}}
 assert(bcount==210&&bmixed==0);
 cout<<"binomial supports 105: admissible scaling cosets "<<bcount<<", mixed "<<bmixed<<endl;
 vector<int> ts(M);iota(ts.begin(),ts.end(),0);mt19937 rng(20261202);shuffle(ts.begin(),ts.end(),rng);
 int supports=0,mixed=0;long long iterations=0,labels=0,survivors=0;auto start=chrono::steady_clock::now();
 for(int a=0;a<15;a++)for(int b=a+1;b<15;b++)for(int c=b+1;c<15;c++){
   array<int,3> orig={a,b,c},s=orig;bool canonical=true;
   for(int h=1;h<n;h++){for(int& j:s)j=shift[j];sort(s.begin(),s.end());if(s<orig)canonical=false;}
   if(!canonical)continue;supports++;
   if(typ(terms[a])==typ(terms[b])&&typ(terms[b])==typ(terms[c]))continue;
   mixed++;
   int i=a,j=b,k=c;if(gcd(abs(e[j]-e[i]),W)!=8)swap(j,k);if(gcd(abs(e[j]-e[i]),W)!=8){swap(i,j);assert(gcd(abs(e[j]-e[i]),W)==8);}
   int u=mod((e[j]-e[i])/8,M),v=mod((e[k]-e[i])/8,M),mult=(long long)v*inv(u,M)%M;
   vector<int> offsets(W);for(int z=0;z<W;z++)offsets[z]=mod((long long)mult*(z-z%8),W);
   vector<uint8_t> bad(8*W);int remaining=8*W,used=0;
   // For t,y nonzero, B(y t,y)=0 iff after input scaling y, the
   // normalized coefficient pair satisfies D_i+c D_j+d D_k=0.
   // Enumerate all t/F_q* and all c!=0, solve for d, mark its orbit.
   for(int t:ts){used++;int di=ex[ld[i][t]],lj=ld[j][t],lk=ld[k][t];int pos=lj;
     for(int z=0;z<W;z++){
       int sum=add(di,ex[pos]);if(++pos==W)pos=0;if(!sum)continue;
       int logd=lg[sum]+W/2-lk-offsets[z];if(logd<0)logd+=W;if(logd<0)logd+=W;if(logd>=W)logd-=W;if(logd>=W)logd-=W;
       int id=(z%8)*W+logd;if(!bad[id]){bad[id]=1;remaining--;}
     }
     if(!remaining)break;
   }
   iterations+=(long long)used*W;labels+=8*W;survivors+=remaining;
   cout<<"support "<<i<<","<<j<<","<<k<<" types "<<typ(terms[i])<<typ(terms[j])<<typ(terms[k])<<" checked t="<<used<<" remaining="<<remaining<<endl;
   bool square_support=(i==0&&((j==1&&k==5)||(j==2&&k==9)));
   assert(remaining==(square_support?7:0));
   if(remaining){for(int id=0;id<8*W;id++)if(!bad[id]){
       assert(id/W>=1&&id/W<=7&&id%W==2*(id/W));
       cout<<"  planar c exponent "<<id/W<<" d exponent "<<id%W<<endl;}}
 }
 assert(supports==91&&mixed==85&&labels==40152640&&survivors==14);
 cout<<"support orbits="<<supports<<" mixed="<<mixed<<" tested pairs="<<labels<<" surviving="<<survivors<<" witness steps="<<iterations<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
