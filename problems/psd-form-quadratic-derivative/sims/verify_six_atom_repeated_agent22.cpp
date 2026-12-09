// Exact exclusion of repeated-support nonproportional-ray six-atom designs.
// Arbitrary amplitudes and overlapping covers disjoint from the center. C++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <cstdlib>
using namespace std;
using Mask=uint64_t;
using W=array<int64_t,6>;
constexpr int FULL=63;
constexpr Mask SINGLE=(1ULL<<1)|(1ULL<<2)|(1ULL<<4)|(1ULL<<8)|(1ULL<<16)|(1ULL<<32);
vector<int> high,low;
array<vector<pair<int,int>>,64> splits;
int c[6],budget;
long long tested,certified,low_tested;
int64_t largest;
int pc(int m){return __builtin_popcount((unsigned)m);}
bool has(Mask v,int m){return (v>>m)&1;}
int64_t wt(int m,const W& v){int64_t s=0;while(m){int i=__builtin_ctz(m);m&=m-1;s+=v[i];}return s;}

// Return true only upon finding an EXACT positive subinvariant. Give each
// row every size<=3 mask optimistically, and the full complement for k<=2.
bool dual(Mask H, bool opt=true){
  vector<pair<int,int>> rows[6];
  for(int i=0;i<6;i++){
    int C=FULL^(1<<i); bool ok[4][64]={};
    if(opt){ok[min(2,c[i])][C]=true;
    if(c[i]==3)for(int m=C;m;m=(m-1)&C)if(pc(m)<=3||has(H,m))ok[3][m]=true;}
    else{vector<int> vs;for(int m=C;m;m=(m-1)&C)if(has(H|SINGLE,m))vs.push_back(m);
      for(int m:vs){ok[c[i]][m]=true;for(int q:vs){ok[min(2,c[i])][m|q]=true;for(int z:vs)ok[1][m|q|z]=true;}}}
    for(int k=1;k<=c[i];k++)for(int m=1;m<=FULL;m++)if(ok[k][m]){
      bool dom=false;for(int l=k;l<=c[i]&&!dom;l++)for(int q=1;q<=FULL;q++)
        if(ok[l][q]&&(q&m)==m&&(q!=m||l!=k)){dom=true;break;}
      if(!dom)rows[i].push_back({m,k});
    }
  }
  W v;for(int i=0;i<6;i++)v[i]=128*c[i];
  for(int iter=0;iter<2000;iter++){
    bool changed=false;
    for(int i=0;i<6;i++)for(auto [m,k]:rows[i]){
      int64_t a=k*wt(m,v),b=16-k,t=(a+b-1)/b;
      if(t>v[i]){v[i]=t;changed=true;}
      if(v[i]>10000000)return false;
    }
    if(!changed){
      // Direct verification of ALL rows, not just maximal ones.
      for(int i=0;i<6;i++){
        int C=FULL^(1<<i);
        if(opt){assert(2*wt(C,v)<=14*v[i]);
        if(c[i]==3)for(int m=C;m;m=(m-1)&C)if(pc(m)<=3||has(H,m))assert(3*wt(m,v)<=13*v[i]);}
        else{vector<int> vs;for(int m=C;m;m=(m-1)&C)if(has(H|SINGLE,m))vs.push_back(m);
          for(int m:vs){assert(c[i]*wt(m,v)<=(16-c[i])*v[i]);for(int q:vs){assert(2*wt(m|q,v)<=14*v[i]);for(int z:vs)assert(wt(m|q|z,v)<=15*v[i]);}}}
      }
      largest=max(largest,*max_element(v.begin(),v.end()));return true;
    }
  }
  return false; // no conclusion from failed search
}
long long support_fail=0,mult_test=0,mult_survive=0;
int cards[64];
vector<int> aux;
// Necessary count bound and singleton-direction coverage for arbitrary
// multiplicities. Full-support rays in one projective line give at most
// r-2 relations; a line has at most two proper-support boundary rays.
bool possible(){
 int k=0,all=0,direct=0,maxrel=0;
 for(int p:aux){k+=cards[p];all|=p;int child[64]={};
  for(auto [a,b]:splits[p])if(cards[a]&&cards[b]){child[a]=cards[a];child[b]=cards[b];if(pc(a)==1)direct|=a;if(pc(b)==1)direct|=b;}
  int cnt=0;for(int a=1;a<63;a++)cnt+=child[a];
  int q=cards[p];maxrel+=q*(cnt/2)+q*(q-1)/2;
 }
 if(maxrel<k)return false;
 // A pair of same-support rays can lie in a plane with at most one
 // singleton boundary ray when that support has size >=3. For size2,
 // both singleton relations were already counted as direct.
 int missing=all&~direct;bool can[64]={};can[0]=true;
 for(int p:aux)if(pc(p)>=3)for(int z=0;z<cards[p]*(cards[p]-1)/2;z++)
  for(int m=63;m>=0;m--)if(can[m]){int t=p&missing&~m;while(t){int b=t&-t;t-=b;can[m|b]=true;}}
 if(!can[missing])return false;
 // Potential relation graphs, separately for every atom. Collapse rays
 // with equal support optimistically.
 for(int i=0;i<6;i++){
  int bit=1<<i;Mask need=0,reach=1ULL<<bit;
  for(int p:aux)if(p&bit)need|=1ULL<<p;
  bool changed=true;
  while(changed){Mask old=reach;
   for(int p:aux)if(p&bit){
    if(cards[p]>=2){
      // A line with two full-support rays and any proper child ray can
      // connect the parent support to that child on its atoms.
      for(int a=(p-1)&p;a;a=(a-1)&p)if(cards[a]&&(a&bit)){
        Mask row=(1ULL<<p)|(1ULL<<a);if(row&reach)reach|=row;
      }
    }
    for(auto [a,b]:splits[p])if(cards[a]&&cards[b]){
      Mask row=1ULL<<p;if(a&bit)row|=1ULL<<a;if(b&bit)row|=1ULL<<b;
      if(row&reach)reach|=row;
    }
   }
   changed=old!=reach;
  }
  if(need&~reach)return false;
 }
 return true;
}
void mult(int pos,int rem){
 if(pos==(int)aux.size()){
  if(rem)return;
  ++mult_test;
  if(possible()){
    ++mult_survive;cout<<"POSSIBLE D="<<25-budget<<" masks:";
    for(int p:aux)cout<<" "<<p<<":"<<cards[p];cout<<endl;exit(1);
  }
  return;
 }
 int p=aux[pos];for(int e=0;e<=rem;e++){cards[p]=1+e;mult(pos+1,rem-e);}cards[p]=1;
}
void helper(Mask H,Mask L,int pos,int rem){
 ++low_tested;
 int d=__builtin_popcountll(H|L);
 if(d<budget && !dual(H|L,false)){
  ++support_fail;aux.clear();for(int p=1;p<63;p++)if(has(H|L,p))aux.push_back(p);
  fill(cards,cards+64,0);for(int i=0;i<6;i++)cards[1<<i]=1;
  for(int p:aux)cards[p]=1;
  for(int extra=1;extra<=budget-d;extra++)mult(0,extra);
 }
 if(rem<=1)return;
 for(int i=pos;i<(int)low.size();i++)helper(H,L|(1ULL<<low[i]),i+1,rem-1);
}
void enumerate(Mask H,int pos,int used){
  ++tested;
  if(dual(H))++certified;else if(used<budget)helper(H,0,0,budget-used);
  if(used==budget-1)return;
  for(int i=pos;i<(int)high.size();i++)enumerate(H|(1ULL<<high[i]),i+1,used+1);
}
int main(){
  for(int m=1;m<63;m++)if(pc(m)>=2){
    if(pc(m)>=4)high.push_back(m);else low.push_back(m);
    for(int a=(m-1)&m;a;a=(a-1)&m)for(int b=(m-1)&m;b;b=(b-1)&m)if(a<b&&(a|b)==m)splits[m].push_back({a,b});
  }
  assert(high.size()==21&&low.size()==35);
  for(int D:{18,17}){
    tested=certified=low_tested=largest=support_fail=mult_test=mult_survive=0;budget=25-D;
    for(int i=0;i<6;i++)c[i]=3;if(D==17)c[5]=2;
    enumerate(0,0,0);
    if(D==18)assert(tested==82160&&certified==66293&&low_tested==162027&&support_fail==105231&&mult_test==679056&&mult_survive==0&&largest==1152);
    else assert(tested==198440&&certified==184098&&low_tested==397557&&support_fail==180361&&mult_test==1409727&&mult_survive==0&&largest==768);
    cout<<"D="<<D<<" budget="<<budget<<" high="<<tested<<" positive dual="<<certified
      <<" low completions="<<low_tested<<" precise dual not found="<<support_fail<<" multiplicities="<<mult_test<<" survive="<<mult_survive<<" max certificate entry="<<largest<<" PASS\n";
  }
}
