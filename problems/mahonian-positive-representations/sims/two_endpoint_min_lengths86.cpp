#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
int digit(int x, const vector<int>& v,int c,int mode){
 int t=0,k=1,m=v.size(),s=mode/4,l=mode/2%2,h=mode%2;
 for(int y:v){t+=y<x;k+=y<c;}
 return t<k?s*(m+1-k)+(l?k-1-t:t):(1-s)*k+(h?m-t:t-k);
}
int mak(const vector<int>& v){
 int r=0;
 for(int i=0;i+1<(int)v.size();++i) if(v[i]>v[i+1]){
  ++r;for(int j=0;j<i;++j)r+=v[j]<v[i+1];
  for(int j=i+2;j<(int)v.size();++j)r+=v[j]<v[i];
 }return r;
}
int value(const vector<int>& w,int m){
 int n=w.size(); if(n<=1)return 0;
 vector<int> tail(w.begin()+1,w.end());
 int r=digit(w[0],tail,w[1],m/8);if(n==2)return r;
 vector<int> mid(w.begin()+1,w.end()-1);
 return r+mak(mid)+digit(w.back(),mid,w[n-2],m%8);
}
int rankperm(const vector<int>& a){
 int r=0; for(int i=0;i<(int)a.size();i++){int x=0;for(int j=i+1;j<(int)a.size();j++)x+=a[i]>a[j];r=r*(a.size()-i)+x;}
 return r;
}
struct Tuple{vector<int> inds; int mask,k,offset;};
vector<Tuple> tuples(int n){
 vector<Tuple> out;int offs[]={0,0,4,20,116};
 for(int b=1;b<(1<<n);++b){vector<int> inds;for(int j=0;j<n;++j)if(b>>j&1)inds.push_back(j);int k=inds.size();if(k>4)continue;
 int mask=(inds[0]==0)+((inds.back()==n-1)<<k);
 for(int j=1;j<k;j++)mask|=(inds[j]==inds[j-1]+1)<<j;
 out.push_back({inds,mask,k,offs[k]});}
 return out;
}
array<int,884> counts(const vector<int>& w,const vector<Tuple>& ts){
 array<int,884> a{}; for(auto &t:ts){vector<int> x;for(int j:t.inds)x.push_back(w[j]);
 int off=t.offset+rankperm(x)*(1<<(t.k+1));
 for(int s=t.mask;;s=(s-1)&t.mask){++a[off+s];if(!s)break;}
 }return a;
}

int main(){
 vector<vector<pair<int,int>>> cert(64);
 int count; if(!(cin>>count) || count!=49) return 2;
 int mode,terms; for(int j=0;j<count;++j){
  if(!(cin>>mode>>terms)||mode<0||mode>=64||terms<1||!cert[mode].empty())return 2;
  for(int z=0;z<terms;++z){int c,v;if(!(cin>>c>>v)||c<0||c>=884||v<=0)return 2;cert[mode].push_back({c,v});}
 }
 long long checks=0;
 for(int n=1;n<=8;++n){vector<int>w(n);iota(w.begin(),w.end(),1);auto ts=tuples(n);
  do{auto a=counts(w,ts);for(int m=0;m<64;m++)if(!cert[m].empty()){
    long long x=0;for(auto p:cert[m])x+=(long long)a[p.first]*p.second;
    if(x!=value(w,m)){cerr<<"FAIL "<<n<<" "<<m<<"\n";return 1;}++checks;
  }}while(next_permutation(w.begin(),w.end()));
 }
 if(checks!=2265417)return 2;
 cout<<"PASS "<<checks<<" exact positive comparisons through S8\n";
}
