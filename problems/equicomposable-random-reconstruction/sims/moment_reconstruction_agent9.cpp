#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std;
using Vec=vector<int>;
struct Data { Vec moments, symmetric, ac, full; };
Data data(uint32_t x,int L) {
  int n=L+1;
  Vec b(n), s(n), f(n);
  for(int i=1;i<n;i++){ b[i]=(x>>(i-1))&1; s[i]=s[i-1]+b[i]; }
  Data d;
  for(int i=0;i<n;i++) { d.symmetric.push_back(b[i]+b[(n-i)%n]); f[i]=b[i]-b[(n-i)%n]; }
  for(int j=0;j<n;j++){ int c=0; for(int i=0;i<n;i++) c+=f[i]*f[(i+j)%n]; d.ac.push_back(c); }
  for(int l=1;l<n;l++){
    int a=0,c=0; Vec h(l+1);
    for(int i=0;i+l<n;i++){ int w=s[i+l]-s[i]; a+=w;c+=w*w;h[w]++; }
    d.moments.push_back(a);d.moments.push_back(c);d.full.insert(d.full.end(),h.begin(),h.end());
  }
  return d;
}
uint32_t rev(uint32_t x,int L){uint32_t y=0;for(int i=0;i<L;i++) y=(y<<1)|((x>>i)&1);return y;}
string word(uint32_t x,int L){string s;for(int i=0;i<L;i++)s+=char('0'+((x>>i)&1));return s;}
int main(int argc,char**argv){
 int maxL=argc>1?stoi(argv[1]):16;
 uint64_t words=0,orbits=0,moment_mates=0,strict=0;
 bool example=false;
 for(int L=1;L<=maxL;L++){
   map<Vec,uint32_t> seen;
   uint64_t collisions=0,strictL=0;
   for(uint32_t x=0;x<(1u<<L);x++){
     words++; if(x>rev(x,L)) continue;orbits++;
     Data d=data(x,L);
     auto it=seen.emplace(d.moments,x);
     if(!it.second){
       collisions++;Data e=data(it.first->second,L);
       assert(d.symmetric==e.symmetric);assert(d.ac==e.ac);
       if(d.full!=e.full){strictL++;if(!example){cout<<"first strict moment collision: L="<<L<<" "<<word(it.first->second,L)<<" "<<word(x,L)<<"\n";example=true;}}
     }
   }
   moment_mates+=collisions;strict+=strictL;
   cout<<"L="<<L<<" non-first reversal orbits in moment class="<<collisions<<" with different full spectrum from first="<<strictL<<"\n";
 }
 cout<<"PASS "<<words<<" words, "<<orbits<<" reversal orbits, "<<moment_mates<<" non-first moment orbits, "<<strict<<" strict compared with first"<<endl;
}
