#include <algorithm>
#include <array>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <numeric>
#include <set>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using ll=long long;
int step[3], maximum, observed;ll expected, nodes;
vector<unsigned char>w[4],witness;
bool suffix_ok(const vector<unsigned char>&s){
 int n=s.size();const unsigned char*b=s.data();
 for(int d=1;2*d<=n;++d)
  if(b[n-1]==b[n-1-d] && b[n-2*d]==b[n-d] &&
     memcmp(b+n-2*d,b+n-d,d)==0) return false;
 return true;
}
void dfs(){
 if(++nodes>expected)throw runtime_error("node bound contradicted");
 int n=w[0].size();
 if(n>maximum)throw runtime_error("length bound contradicted");
 if(n>observed){observed=n;witness=w[0];}
 int mask=1;for(int j=0;j<3;j++)if(n%step[j]==0)mask|=1<<(j+1);
 for(int c=0;c<3;c++){
  if(c==w[0].back())continue;
  bool valid=true;int added=0;
  for(int j=0;j<4;j++)if(mask&(1<<j)){
   added|=1<<j;w[j].push_back(c);
   if(!suffix_ok(w[j])){valid=false;break;}
  }
  if(valid)dfs();
  for(int j=0;j<4;j++)if(added&(1<<j))w[j].pop_back();
 }
}
int main(){
 const set<pair<int,int>> negative={{3,4},{3,5},{3,7},{3,8},{3,9},{3,10},
 {4,5},{4,7},{4,9},{4,10},{4,14},{6,7},{5,8}};
 set<array<int,3>> seen;string line;ll total=0;
 while(getline(cin,line)){
  if(line.empty()||line[0]=='#')continue;
  istringstream row(line);array<int,3>a;
  if(!(row>>a[0]>>a[1]>>a[2]>>maximum>>expected))
    throw runtime_error("invalid row");
  if(!(3<=a[0]&&a[0]<a[1]&&a[1]<a[2]&&a[2]<=20&&maximum>=2&&expected>=1))
    throw runtime_error("invalid bounds");
  if(!seen.insert(a).second)throw runtime_error("duplicate row");
  for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)
   if(gcd(a[i],a[j])!=1||negative.count({a[i],a[j]}))
    throw runtime_error("pair not known positive by Proposition 28");
  copy(a.begin(),a.end(),step);
  w[0]={0,1};for(int i=1;i<4;i++)w[i]={0};
  nodes=0;observed=2;witness=w[0];dfs();
  if(nodes!=expected||observed!=maximum)throw runtime_error("table mismatch");
  cout<<a[0]<<","<<a[1]<<","<<a[2]<<" PASS "<<observed<<" "<<nodes<<" ";
  for(int x:witness)cout<<x;cout<<"\n";
  total+=nodes;
 }
 if(seen.size()!=61)throw runtime_error("expected 61 certificate rows");
 cout<<"PASS "<<seen.size()<<" triples, "<<total<<" normalized nodes\n";
}
