// Independent integer capacity certificate for the 13-line e=0 H=4 trade.
// No Fourier inversion, modular linear system, or first-positive-row enumeration.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Mask=unsigned __int128;
static Mask bit(int i){return Mask(1)<<i;}
static int pc(Mask m){return __builtin_popcountll((uint64_t)m)+__builtin_popcountll((uint64_t)(m>>64));}
static Mask low(Mask m){return m&(-m);}
static int binom(int n,int k){if(k<0||k>n)return 0;k=min(k,n-k);int a=1;for(int i=1;i<=k;i++)a=a*(n-i+1)/i;return a;}
struct Cover{
 vector<Mask> c; vector<int> q;
 uint64_t nodes=0;
 function<void(Mask)> leaf;
 void choose(Mask a, int k, Mask picked, Mask remain,Mask selected){
  if(k==0){dfs(remain,selected|picked);return;}
  while(pc(a)>=k){Mask b=low(a);a^=b;choose(a,k-1,picked|b,remain,selected);}
 }
 void dfs(Mask avail, Mask selected){
  ++nodes;
  while(true){
   bool change=false;
   for(size_t i=0;i<c.size();i++){
    Mask a=c[i]&avail;int k=q[i]-pc(c[i]&selected),n=pc(a);
    if(k<0||k>n)return;
    if(n && (k==0||k==n)){avail^=a;if(k)selected|=a;change=true;}
   }
   if(!change)break;
  }
  if(!avail){for(size_t i=0;i<c.size();i++)assert(pc(selected&c[i])==q[i]);leaf(selected);return;}
  int best=-1,score=100000000,kbest=0;
  for(size_t i=0;i<c.size();i++){
   int n=pc(avail&c[i]),k=q[i]-pc(selected&c[i]);
   if(!n)continue;
   assert(0<k&&k<n);int z=binom(n,k);
   if(z<score){score=z;best=i;kbest=k;}
  }
  assert(best>=0);
  Mask a=avail&c[best];choose(a,kbest,0,avail^a,selected);
 }
};
int rot(int m,int t){return int(((uint64_t(m)<<t)|(uint64_t(m)>>(17-t)))&131071);}
int main(){
 set<array<int,4>> Bset;
 for(int a=0;a<17;a++)for(int b=a+1;b<17;b++)for(int c=b+1;c<17;c++)for(int d=c+1;d<17;d++){
  array<int,4> v{a,b,c,d},best{17,17,17,17};
  for(int s=1;s<17;s++)for(int u=0;u<17;u++){auto w=v;for(int &x:w)x=(s*x+u)%17;sort(w.begin(),w.end());best=min(best,w);}
  Bset.insert(best);
 }
 set<array<int,3>> Tset;
 for(int a=1;a<17;a++)for(int b=a+1;b<17;b++)for(int c=b+1;c<17;c++){
  array<int,3> v{a,b,c},best{17,17,17};
  for(int s=1;s<17;s++){auto w=v;for(int &x:w)x=s*x%17;sort(w.begin(),w.end());best=min(best,w);}
  Tset.insert(best);
 }
 vector<int> K;
 for(int m=1;m<131072;m++){
  if(__builtin_popcount((unsigned)m)>8)continue;
  bool ok=true;for(int t=1;t<17;t++)if(rot(m,t)<m){ok=false;break;}
  if(ok)K.push_back(m);
 }
 assert(Bset.size()==11&&Tset.size()==35&&K.size()==3855);
 uint64_t signed_count=0,nonnegative=0,cases=0,impossible_initial=0,nodes=0;
 const Mask all=(Mask(1)<<68)-1;
 for(auto B:Bset)for(auto T:Tset){
  Cover cv;cv.c.resize(55);cv.q.resize(55);
  for(int i=0;i<4;i++)for(int k=0;k<17;k++){
   Mask b=bit(17*i+k);cv.c[i]|=b;
   for(int j=0;j<3;j++)cv.c[4+17*j+(B[i]+T[j]*k)%17]|=b;
  }
  for(int m:K){
   ++cases;Mask neg=0;
   for(int i=0;i<4;i++)neg|=Mask(m)<<(17*i);
   bool viable=true;
   for(int i=0;i<55;i++){
    cv.q[i]=pc(cv.c[i]&neg);
    if(cv.q[i]>pc(cv.c[i]&~neg)){viable=false;break;}
   }
   if(!viable){++impossible_initial;continue;}
   cv.leaf=[&](Mask pos){
    ++signed_count;assert(!(neg&pos));
    bool ok=true;
    for(int t=0;t<17;t++){
     int sums[17]={};
     for(int i=0;i<4;i++)for(int k=0;k<17;k++){
      Mask b=bit(17*i+k);sums[(B[i]+t*k)%17]+=bool(pos&b)-bool(neg&b);
     }
     if(t==0||find(T.begin(),T.end(),t)!=T.end()){for(int z:sums)assert(z==0);}
     else if(*min_element(sums,sums+17)<-1)ok=false;
    }
    if(!ok)return;
    ++nonnegative;
    const array<int,4> expectB{0,1,4,5};
    const array<int,3> expectT{1,4,5};
    assert(B==expectB&&T==expectT&&m==1);
    for(int i=0;i<4;i++)for(int k=0;k<17;k++)
      assert(bool(pos&bit(17*i+k))==(k==(3*B[i]+1)%17));
    cout<<"EXCEPTION B=0,1,4,5 T=1,4,5 negative=0 positive=3*beta+1\n";
   };
   cv.dfs(all^neg,0);
  }
  nodes+=cv.nodes;
 }
 assert(cases==1484175&&signed_count==61&&nonnegative==1);
 cout<<"PASS geometries=385 canonical-negative-sets=3855 cases="<<cases
     <<" rejected-initial="<<impossible_initial<<" nodes="<<nodes
     <<" signed-trades="<<signed_count<<" nonnegative="<<nonnegative<<"\n";
}
