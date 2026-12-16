#include <array>
#include <vector>
#include <string>
#include <iostream>
#include <cstdint>
#include <set>
#include <algorithm>
using namespace std;
string canon(string p){array<int,3> a; a.fill(-1); int z=0; for(char& c:p){int&v=a[c-'0']; if(v<0)v=z++;c='0'+v;}return p;}
string rot(const string& p,int s){return p.substr(s)+p.substr(0,s);}
// All alphabet translations preserve the simultaneous projection property.
// Hence the first source letter may be fixed to zero.
struct Res{int len; uint64_t nodes; bool found;};
Res test(const string& p,int maxlen,uint64_t limit){int n=p.size();set<string> S;for(int s=0;s<n;s++)S.insert(canon(rot(p,s)));vector<string> maps(S.begin(),S.end());vector<vector<array<int,3>>> pc(maps.size(),vector<array<int,3>>(maxlen+1));vector<int> w(maxlen);uint64_t nodes=0;bool found=false,abort=false;int largest=0;
 auto dfs=[&](auto&&self,int len)->void{nodes++;largest=max(largest,len);if(nodes>limit){abort=true;return;}if(len==maxlen){found=true;return;}for(int x=0;x<n;x++){if((len==0&&x!=0)||(len>0&&x==w[len-1]))continue;bool ok=true; for(int j=0;j<(int)maps.size();j++){int a=maps[j][x]-'0';pc[j][len+1]=pc[j][len];pc[j][len+1][a]++;for(int k=2;2*k<=len+1;k++)if(pc[j][len+1][0]-2*pc[j][len+1-k][0]+pc[j][len+1-2*k][0]==0&&pc[j][len+1][1]-2*pc[j][len+1-k][1]+pc[j][len+1-2*k][1]==0){ok=false;break;}if(!ok)break;}if(ok){w[len]=x;self(self,len+1);if(found||abort)return;}}};
 dfs(dfs,0);return {largest,nodes,found||abort};}
int main(int argc,char**argv){int n=atoi(argv[1]),maxlen=atoi(argv[2]);uint64_t limit=argc>3?stoull(argv[3]):1000000000;string p(n,'0');int good=0,bad=0,periodic=0,mx=0;uint64_t total=0;auto rec=[&](auto&&self,int i,int m)->void{if(i==n){array<int,3> ct{};for(char c:p)ct[c-'0']++;if(*min_element(ct.begin(),ct.end())<2)return;for(int s=1;s<n;s++)if(canon(rot(p,s))<p)return;for(int s=1;s<n;s++)if(rot(p,s)==p){periodic++;return;}auto r=test(p,maxlen,limit);total+=r.nodes;mx=max(mx,r.len);if(r.found){bad++;cout<<"UNRESOLVED "<<p<<" depth="<<r.len<<" nodes="<<r.nodes<<endl;}else{good++;if(r.len>=30)cout<<"long "<<p<<" depth="<<r.len<<" nodes="<<r.nodes<<endl;}return;}for(int x=0;x<=min(m+1,2);x++){p[i]='0'+x;self(self,i+1,max(m,x));}};rec(rec,0,-1);cout<<"n="<<n<<" excluded="<<good<<" periodic="<<periodic<<" unresolved="<<bad<<" largest="<<mx<<" total_nodes="<<total<<endl;}
