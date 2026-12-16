// Literal diagnostic for the OR-then-mandatory inverse classification.
// g++ -O3 -std=c++17 -Wall -Wextra naples_or_then_mandatory12.cpp -o check && ./check 7
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Vec=vector<int>;
using Key=pair<Vec,Vec>; // OR thresholds, mandatory suffix thresholds; 0 means irrelevant.
static uint64_t runs=0;
static bool park(const Vec&a,const Vec&r){
  ++runs;
  int n=a.size(); unsigned free=(1u<<n)-1;
  for(int i=0;i<n;++i){
    int lo=max(0,a[i]-r[i]);
    unsigned back=free & ((1u<<(a[i]+1))-1u) & ~((1u<<lo)-1u);
    unsigned forward=free & ~((1u<<(a[i]+1))-1u);
    if(back) free ^= 1u<<(31-__builtin_clz(back));
    else if(forward) free ^= forward & -forward;
    else return false;
  }
  return true;
}
static bool next_word(Vec&a,int n){
  for(int i=(int)a.size()-1;i>=0;--i){if(++a[i]<n)return true;a[i]=0;}
  return false;
}
static set<Key> actual(int n){
  set<Key> out; Vec a(n),top(n),b(n),r(n),t(n),f(n);
  for(int i=0;i<n;++i)top[i]=i;
  do {
    // Coordinate minima of the up-set, read from each top-coordinate line.
    b=top; int first=n;
    for(int i=1;i<n;++i){r=top;while(r[i]>0){--r[i];if(!park(a,r)){++r[i];break;}}
      b[i]=r[i]; if(b[i])first=min(first,i);}
    if(first==n||first<3||park(a,b))continue;
    // In the desired class, b plus a single marker is exactly a minimum.
    fill(t.begin(),t.end(),0); int active=0, last=-1;
    for(int i=1;i<n;++i){if(b[i])continue;r=b;
      for(int s=1;s<=i;++s){r[i]=s;if(park(a,r)){t[i]=s;++active;last=i;break;}}
    }
    if(active<2||last>=first)continue;
    f=top; for(int i=1;i<n;++i)if(t[i])f[i]=t[i]-1;
    if(!park(a,f))out.emplace(t,b);
  }while(next_word(a,n));
  return out;
}
static Vec witness(const Vec&t,const Vec&b){
  int n=t.size(),k=-1; Vec I;for(int i=1;i<n;++i)if(t[i]){I.push_back(i);k=i;}
  assert(I.size()>=2&&k+1<n);
  // zero-based car indices and preferences; h denotes the zero-based special hole.
  int h=n-k-1; Vec a(n,-1),reserved(k+1,0); // high region h,...,n-1
  for(size_t l=0;l<I.size();++l){a[I[l]]=h+t[I[l]];if(l)reserved[t[I[l]]]=1;}
  int p=1;
  for(int i=0;i<=k;++i)if(!t[i]){while(reserved[p])++p;assert(p<=k);a[i]=h+p++;}
  for(int i=k+1;i<n;++i)a[i]=n-i-1+b[i];
  for(int x:a)assert(0<=x&&x<n);
  return a;
}
static void check_witness(const Key&key){
  const auto&t=key.first;const auto&b=key.second;int n=t.size();Vec a=witness(t,b),r(n),top(n);
  for(int i=0;i<n;++i)top[i]=i;
  Vec f=top;for(int i=1;i<n;++i)if(t[i])f[i]=t[i]-1;
  assert(!park(a,f));
  for(int i=1;i<n;++i){if(t[i]){r=b;r[i]=t[i];assert(park(a,r));}if(b[i]){r=top;r[i]=b[i]-1;assert(!park(a,r));}}
  // Full strategy truth-table replay through n<=6 (not just boundary checks).
  if(n<=6){r.assign(n,0);do{bool orOK=false,andOK=true;for(int i=1;i<n;++i){if(t[i]&&r[i]>=t[i])orOK=true;if(b[i]&&r[i]<b[i])andOK=false;}assert(park(a,r)==(orOK&&andOK));
    int i=n-1;while(i>=0&&++r[i]>i){r[i]=0;--i;}if(i<0)break;
  }while(true);}
}
static void suffix(int p,Vec&t,Vec&b,set<Key>&out){int n=t.size();if(p==n){if(any_of(b.begin(),b.end(),[](int v){return v>0;})){Key key(t,b);check_witness(key);out.insert(key);}return;}for(int x=0;x<=p;++x){b[p]=x;suffix(p+1,t,b,out);}b[p]=0;}
static void prefix(int i,int k,int lastI,int lastT,int count,Vec&t,Vec&b,set<Key>&out){
  if(i==k+1){if(count>=2)suffix(k+1,t,b,out);return;}
  if(i!=k){t[i]=0;prefix(i+1,k,lastI,lastT,count,t,b,out);}
  for(int x=1;x<=i;++x){if(count&&(x<=lastT||x>lastI+1))continue;t[i]=x;prefix(i+1,k,i,x,count+1,t,b,out);}t[i]=0;
}
static set<Key> predicted(int n){set<Key>out;Vec t(n),b(n);for(int k=2;k<n-1;++k)prefix(1,k,-1,0,0,t,b,out);return out;}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):7;assert(4<=maxn&&maxn<=10);
  for(int n=4;n<=maxn;++n){runs=0;auto A=actual(n);auto R=runs;auto P=predicted(n);assert(A==P);uint64_t W=1;for(int i=0;i<n;++i)W*=n;
    cout<<"n="<<n<<" words="<<W<<" targets="<<P.size()<<" census_runs="<<R<<" witness_runs="<<runs-R<<" PASS\n";}
}
