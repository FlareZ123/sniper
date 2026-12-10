#include <algorithm>
#include <bit>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Bits=uint64_t;
int main(int argc,char**argv){
 int n=stoi(argv[1]), k=stoi(argv[2]), cap=n+k-1,L=n+1,R=n+2; if(n>25||cap>=63||n<2)return 2;
 Mask N=Mask(1)<<(n+1),full=N-1;
 vector<vector<vector<Mask>>> F(n+2, vector<vector<Mask>>(R));
 for(int i=0;i<L;i++)F[1][i].push_back(Mask(1)<<i);
 F[1][L].push_back(0);
 vector<uint16_t> seen(N,0), mark(N,0); uint16_t stamp=0, gen=0;
 auto d=[&](int a,int b){if(a==L)return b==L?2:b+1;if(b==L)return a+1;return abs(a-b);};
 vector<Bits> groups(N,0);
 vector<vector<bool>> needed(n+2, vector<bool>(R,false));
 for(int v=0;v<R;v++)needed[v==L?2:v+1][v]=true;
 for(int s=n+1;s>=2;s--)for(int v=0;v<R;v++)if(needed[s][v])for(int u=0;u<R;u++){
  int a=d(u,v); if(a>=1&&a<s){needed[a][u]=true;needed[s-a][v]=true;}
 }
 auto t=chrono::steady_clock::now();
 for(int s=2;s<=n+1;s++){
  uint64_t count=0;
  for(int v=0;v<R;v++)if(needed[s][v]){
   auto& out=F[s][v];++stamp;
   for(int u=0;u<R;u++){
    int a=d(u,v);if(a<1||a>=s)continue;
    auto& A=F[a][u];auto& B=F[s-a][v];if(A.empty()||B.empty())continue;
    // Select ordinary nested loop vs exact enumeration of disjoint submasks.
    auto& X=(A.size()<B.size()?A:B);auto& Y=(A.size()<B.size()?B:A);
    // Large Cartesian product: mark Y, enumerate all disjoint masks if cheaper.
    uint64_t pairs=uint64_t(X.size())*Y.size();
    uint64_t subcount=0;
    if(pairs>1000000){for(Mask x:X){subcount+=(uint64_t(1)<<(n+1-popcount(x)));if(subcount>=pairs/2)break;}}
    auto add=[&](Mask z){if(seen[z]!=stamp&&s-popcount(z)<=cap){seen[z]=stamp;out.push_back(z);}};
    if(subcount && subcount<pairs/2){
      // sorted membership alternative to avoid a second huge array
      ++gen; for(Mask y:Y)mark[y]=gen;
      for(Mask x:X){Mask allowed=full^x;for(Mask y=allowed;;y=(y-1)&allowed){if(mark[y]==gen)add(x|y);if(y==0)break;}}
    }else{
     for(Mask x:X)for(Mask y:Y)if(!(x&y))add(x|y);
    }
   }
   count+=out.size();
   if(s==(v==L?2:v+1))for(Mask a:out){int ell=s-popcount(a);groups[a]|=Bits(1)<<ell;}
  }
  cerr<<"n="<<n<<" s="<<s<<" count="<<count<<" time="<<chrono::duration<double>(chrono::steady_clock::now()-t).count()<<"\n";
 }
 groups[1]|=1; // center singleton, no leaf singleton can reach target
 // No empty-mask group: purely leaf support cannot perform its first move.
 if(groups[0])return 3;
 vector<vector<Mask>> by(L);
 size_t gc=0;for(Mask a=1;a<N;a++)if(groups[a]){gc+=popcount(groups[a]); for(Mask z=a;z;z&=z-1)by[countr_zero(z)].push_back(a);}
 vector<Bits> cache(N,0); vector<uint8_t> done(N,0);cache[0]=1;done[0]=1;
 for(auto& v:by)sort(v.begin(),v.end(),[&](Mask a,Mask b){return popcount(a)>popcount(b);});
 size_t visited=0;
 auto part=[&](auto&& self,Mask A)->Bits{
  if(done[A])return cache[A]; ++visited;
  int root=-1;for(Mask z=A;z;z&=z-1){int i=countr_zero(z);if(root<0||by[i].size()<by[root].size())root=i;}
  Bits ans=0;
  auto use=[&](Mask B){Bits possible=self(self,A^B);for(Bits b=groups[B];b;b&=b-1){int l=countr_zero(b);ans|=possible<<l;}};
  if ((uint64_t(1)<<(popcount(A)-1))<by[root].size()){Mask pivot=Mask(1)<<root, rest=A^pivot; for(Mask B=rest;;B=(B-1)&rest){if(groups[B|pivot])use(B|pivot);if(B==0)break;}}else for(Mask B:by[root])if((A&B)==B)use(B);
  done[A]=1;return cache[A]=ans;
 };
 Bits result=part(part,full);cout<<"n="<<n<<" k="<<k<<" groups="<<gc<<" states="<<visited<<" feasible leafcounts=";for(int i=0;i<=cap;i++)if((result>>i)&1)cout<<i<<",";cout<<" answer="<<((result>>cap)&1)<<"\n";
 if((result>>cap)&1){
  vector<pair<int,int>> moves; int nextleaf=n+1,target=2*n+k;
  for(auto& row:F)for(auto& a:row)sort(a.begin(),a.end());
  auto has=[&](int s,int v,Mask A){auto &a=F[s][v];return binary_search(a.begin(),a.end(),A);};
  auto replay=[&](auto&& self,int s,int v,Mask A)->int{
   if(s==1)return v==L?nextleaf++:v;
   for(int u=0;u<R;u++){int a=d(u,v);if(a<1||a>=s)continue;
    for(Mask B=A;;B=(B-1)&A){Mask C=A^B;if(has(a,u,B)&&has(s-a,v,C)){int x=self(self,a,u,B),y=self(self,s-a,v,C);moves.emplace_back(x,y);return y;}if(!B)break;}
   }throw 1;
  };
  Mask A=full;int ell=cap;
  while(A){int root=countr_zero(A);bool found=false;for(Mask B=A;B;B=(B-1)&A){if(!(B&(Mask(1)<<root)))continue;
    for(Bits b=groups[B];b;b&=b-1){int l=countr_zero(b);if(l>ell||!((part(part,A^B)>>(ell-l))&1))continue;
     int s=popcount(B)+l;for(int v=0;v<R;v++)if(s==(v==L?2:v+1)&&has(s,v,B)){cout<<"group mask="<<B<<" leaves="<<l<<" root="<<v<<" mass="<<s<<"\n";int rr=replay(replay,s,v,B);moves.emplace_back(rr,target);found=true;break;}if(found){A^=B;ell-=l;break;}}
    if(found)break;
   }if(!found)throw 2;
  }
  if(ell||nextleaf!=target)throw 3;
  vector<int> cups(target+1,1);
  for(auto [u,v]:moves){int dd=u>n?(v>n?2:v+1):(v>n?u+1:abs(u-v));if(!cups[u]||!cups[v]||cups[u]!=dd)throw 4;cups[v]+=cups[u];cups[u]=0;cout<<u<<"->"<<v<<" ";}cout<<"\n";
  if(cups[target]!=target+1||moves.size()!=target)throw 5;cout<<"PASS actual labeled certificate, "<<moves.size()<<" moves\n";
 }

}
