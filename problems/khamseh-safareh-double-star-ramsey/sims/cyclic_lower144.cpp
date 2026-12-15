// Exhaustive search of uniform cyclic three-color templates with
// every nonedge color-codegree lambda > n/8. No claim beyond this family.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}
int main(int argc,char**argv){
  if(argc<2)return 2;
  int n=atoi(argv[1]),lam=argc>2?atoi(argv[2]):n/8+1;
  if(n<3||n>64||lam<1)return 2;
  int h=(n-1)/2,r=n/2;bool even=n%2==0;
  U universe=(U(1)<<r)-1, ring=n==64?~U(0):(U(1)<<n)-1;
  auto degreeOK=[&](int d){return d>=lam && d*(d-1)>=lam*(n-1-d);};
  set<int> ds;
  for(int a=1;a<n;++a)for(int b=a;b<n;++b){
    int c=n-1-a-b;
    if(c<b||!degreeOK(a)||!degreeOK(b)||!degreeOK(c))continue;
    if((a%2+b%2+c%2)!=(even?1:0))continue;
    ds.insert(a);ds.insert(b);ds.insert(c);
  }
  cout<<"N "<<n<<" LAMBDA "<<lam<<" feasible degrees";for(int d:ds)cout<<" "<<d;cout<<"\n";
  auto expand=[&](U x){
    U s=0;for(int i=1;i<=h;++i)if(x&(U(1)<<(i-1)))s|=(U(1)<<i)|(U(1)<<(n-i));
    if(even&&(x&(U(1)<<h)))s|=U(1)<<(n/2);
    return s;
  };
  auto good=[&](U x){
    U s=expand(x);
    for(int g=1;g<=r;++g)if(!(s&(U(1)<<g))){
      U rot=((s<<g)|(s>>(n-g)))&ring;
      if(pc(s&rot)<lam)return false;
    }
    return true;
  };
  vector<U> G;uint64_t tested=0;
  for(int d:ds){
    int k=d/2;U flag=d%2?U(1)<<h:0;
    if(k>h)continue;
    uint64_t before=tested,old=G.size();
    if(k==0){++tested;if(good(flag))G.push_back(flag);}
    else {
      U x=(U(1)<<k)-1,limit=U(1)<<h;
      while(x<limit){
        ++tested;if(good(x|flag))G.push_back(x|flag);
        U u=x&(-x),v=x+u;x=v+(((v^x)/u)>>2);
      }
    }
    cout<<"DEGREE "<<d<<" tested "<<tested-before<<" good "<<G.size()-old<<"\n";
  }
  unordered_set<U> lookup(G.begin(),G.end());
  bool found=false;U A=0,B=0,C=0;
  for(U a:G){
    if(!(a&1))continue;
    U rest=universe^a,first=rest&(-rest);
    if(G.size()<(U(1)<<(pc(rest)-1))){
      for(U b:G)if((b&first)&&!(b&a)&&lookup.count(rest^b)){
        A=a;B=b;C=rest^b;found=true;break;
      }
    }else{
      U tail=rest^first;
      for(U t=tail;;t=(t-1)&tail){
        U b=t|first;
        if(lookup.count(b)&&lookup.count(rest^b)){A=a;B=b;C=rest^b;found=true;break;}
        if(!t)break;
      }
    }
    if(found)break;
  }
  if(found){
    assert((A|B|C)==universe && !(A&B)&&!(B&C)&&!(A&C));
    for(U x:{A,B,C}){
      assert(good(x));U s=expand(x);int minc=n;
      cout<<"SET";
      for(int i=1;i<n;++i)if(s&(U(1)<<i))cout<<" "<<i;
      for(int g=1;g<n;++g)if(!(s&(U(1)<<g))){
        U rot=((s<<g)|(s>>(n-g)))&ring;minc=min(minc,pc(s&rot));
      }
      cout<<" MIN "<<minc<<" DEG "<<pc(s)<<"\n";
    }
  }
  cout<<"RESULT "<<(found?"FOUND":"NONE")<<" n="<<n<<" lambda="<<lam<<" tested="<<tested<<" good="<<G.size()<<"\n";
  return 0;
}
