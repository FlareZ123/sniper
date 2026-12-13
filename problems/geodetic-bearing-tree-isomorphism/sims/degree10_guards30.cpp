#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std; using U=__uint128_t; using V=uint64_t; using W=boost::multiprecision::uint256_t;
int D,B,m; vector<int> deg,sz; vector<W> A;
V fact[11]={1,1,2,6,24,120,720,5040,40320,362880,3628800};
W poww(W a,int k){W w=1;while(k--)w*=a;return w;}
V powv(V a,int k){V w=1;while(k--)w*=a;return w;}
// cycle encoding: byte = 16*degree+length. 0 reserved sentinel.
struct Hash128 { size_t operator()(U x) const {return hash<V>{}(V(x)) ^ (hash<V>{}(V(x>>64))*0x9e3779b97f4a7c15ULL);} };
unordered_map<U,V,Hash128> fm;
U enc(const vector<int>& a){U k=0; for(int x:a)k=(k<<8)|x;return k;}
V fixed(U key){if(!key)return 1;auto it=fm.find(key);if(it!=fm.end())return it->second;
 int vals[10],n=0;for(U x=key;x;x>>=8)vals[n++]=x&255;
 int cap=D-vals[0]/16;V total=0;int mm=1<<(n-1);
 for(int mask=0;mask<mm;mask++){
  int L=vals[0]%16,g=L,k=0;U rem=0;for(int j=n-1;j>=1;j--)if(mask&(1<<(j-1))){L+=vals[j]%16;g=gcd(g,vals[j]%16);k++;}else rem=(rem<<8)|vals[j];
  V w=0;for(int q=1;q<=g;q++)if(g%q==0&&L<=cap*q)w+=powv(q,k);
  if(w)total+=w*fixed(rem);
 }
 fm[key]=total;return total;
}
struct Opt{vector<int> cyc; W wt;};
vector<vector<vector<Opt>>> opts;
void partitions(int d,W a,int n,int lo,vector<int>& cs,vector<Opt>& out,int orig){
 if(!n){V den=1;int run=0,last=-1;for(int x:cs){den*=x;if(x==last)run++;else{den*=fact[run];run=1;last=x;}}den*=fact[run];vector<int> cy;for(int x:cs)cy.push_back(16*d+x);out.push_back({cy,W(fact[orig]/den)*poww(a,cs.size())});return;}
 for(int j=lo;j<=n;j++){cs.push_back(j);partitions(d,a,n-j,j,cs,out,orig);cs.pop_back();}
}
W cntrec(vector<pair<int,int>>& types,int i,vector<int>& cyc,W weight){
 if(i==(int)types.size()){auto c=cyc;sort(c.begin(),c.end());return weight*fixed(enc(c));}
 auto [s,k]=types[i];W result=0;
 if(s>=m){cyc.push_back(16*deg[s]+1);result=cntrec(types,i+1,cyc,weight);cyc.pop_back();return result;}
 for(auto& o:opts[s][k]){for(int c:o.cyc)cyc.push_back(c);result+=cntrec(types,i+1,cyc,weight*o.wt);for(size_t j=0;j<o.cyc.size();j++)cyc.pop_back();}return result;
}
W count(const vector<int>& ss){vector<pair<int,int>> types;V den=1;for(int s:ss){if(s<m&&!types.empty()&&types.back().first==s)types.back().second++;else types.emplace_back(s,1);}for(auto [s,k]:types)den*=fact[k];vector<int> cyc;W x=cntrec(types,0,cyc,1);assert(x%den==0);return x/den;}
struct Row {W a=0;V wit=0;int ties=0;};
unordered_map<V,Row> tab; vector<V> exceptions; uint64_t all=0;
V encode_states(const vector<int>& ss){V v=0;for(int s:ss)v=(v<<6)|(s+1);return v;}
void handle(const vector<int>& ss){V encs=encode_states(ss);if(find(exceptions.begin(),exceptions.end(),encs)!=exceptions.end())return;int c=1;V gs=0;for(int s:ss)if(s<m)c+=sz[s];else gs=(gs<<4)|(deg[s]);V key=(gs<<16)|(V(c)<<4)|ss.size();assert(c<4096);W a=count(ss);auto& row=tab[key];if(a>row.a)row={a,encs,1};else if(a==row.a)row.ties++;all++;}
void enumerate(int d,int lo,vector<int>& ss){if(!d){handle(ss);return;}for(int i=lo;i<m+B;i++){ss.push_back(i);enumerate(d-1,i,ss);ss.pop_back();}}
int main(int argc,char**argv){if(argc!=2){cerr<<"usage guards states.txt\n";return 1;}ifstream in(argv[1]);in>>D>>m;B=D-1;assert(B<=10&&m+B<64);deg.resize(m+B);sz.resize(m+B);A.resize(m+B);opts.resize(m);for(int i=0;i<m;i++){unsigned long long a;in>>deg[i]>>sz[i]>>a;A[i]=a;opts[i].resize(B+1);for(int k=1;k<=B;k++){vector<int> cs;partitions(deg[i],A[i],k,1,cs,opts[i][k],k);}}
 for(int i=m;i<m+B;i++){deg[i]=i-m+1;sz[i]=0;A[i]=1;}
 int e;in>>e;while(e--){int k;in>>k;vector<int> ss(k);for(int& x:ss)in>>x;sort(ss.begin(),ss.end());exceptions.push_back(encode_states(ss));}
 for(int d=1;d<=B;d++){vector<int> ss;enumerate(d,0,ss);cerr<<"p="<<d<<" all="<<all<<" tab="<<tab.size()<<" cache="<<fm.size()<<"\n";}
 cout<<"# all "<<all<<" compressed "<<tab.size()<<"\n";
 for(auto& [key,row]:tab){int p=key&15,c=(key>>4)&4095;V gs=key>>16;cout<<p<<" "<<c<<" "<<gs<<" "<<row.a<<" "<<row.wit<<" "<<row.ties<<"\n";}
}
