// Exact finite certificate for the synchronized marker construction. No search heuristic.
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
string tr(string s,int a){for(char &c:s)c='0'+(c-'0'+a)%3;return s;}
bool sf(const string&s){for(int i=0;i<(int)s.size();++i)for(int d=1;i+2*d<=(int)s.size();++d)if(s.compare(i,d,s,i+d,d)==0)return false;return true;}
void check_family(const vector<string>&B){
 vector<vector<string>> W(3);set<string> all;set<int> lens;
 int mn=100000,mx=0;for(auto b:B){assert(b.front()=='0'&&b.back()=='0');lens.insert(b.size());mn=min(mn,(int)b.size());mx=max(mx,(int)b.size());for(int a=0;a<3;++a){W[a].push_back(tr(b,a));assert(all.insert(tr(b,a)).second);}}
 int maxblocks=(mx-2)/mn+2; // at least one char in each end block
 vector<string> seq;long long local=0,sync=0;
 auto dfs=[&](auto&&self,int a,int n,string s)->void{
  if(n>0){if(n<=3){++local;assert(sf(s));}
   if(n<=maxblocks){++sync;int last=s.size()-seq.back().size();for(int off=0;off<(int)seq[0].size();++off)for(int l:lens){if(off+l<=last||off+l>(int)s.size())continue;if(n==1&&off==0&&l==(int)seq[0].size())continue;assert(!all.count(s.substr(off,l)));}}}
  if(n==max(3,maxblocks))return;
  for(int b=0;b<3;++b)if((n||b==0)&&b!=a)for(auto &u:W[b]){seq.push_back(u);self(self,b,n+1,s+u);seq.pop_back();}
 };dfs(dfs,-1,0,"");cout<<"family="<<B.size()<<" maxblocks="<<maxblocks<<" local="<<local<<" sync="<<sync<<" PASS"<<endl;
}
struct Design{string e;int marker;vector<int>A,C;};
const vector<Design> designs={
 {"010",0,{13},{23,24,27,29,30,31,33,34}},
 {"010",0,{13},{24,27,29,30,31,33,34,35}},
 {"010",0,{28,29},{24,25,26,27,30,31,32,33,34,35}},
 {"010",0,{30,31},{24,25,26,27,28,29,32,33,34,35}},
 {"02120",1,{23,29,30,31},{13,24,27,33,34}},
 {"012010",0,{30,31,34},{13,23,24,27,29,33}},
 {"02102120",4,{23,27,29,31,33},{13,24,30,34}},
 {"012102120210",5,{27,29,34,35},{13,24,30,31,33}}
};
constexpr int MAX=315;
void verify_design(const Design&d,const map<int,string>&B,vector<bool>&covered){
 const int m=d.e.size(),r=d.marker;assert(m>=3&&0<=r&&r<m&&d.e.front()=='0'&&d.e.back()=='0');for(int i=1;i<m;++i)assert(d.e[i]!=d.e[i-1]);set<int>S(d.A.begin(),d.A.end());for(int x:d.C)assert(S.insert(x).second);
 // The entire chosen family must be synchronizing, including internal containment checks.
 vector<string> words;for(int x:S)words.push_back(B.at(x));check_family(words);
 // Any short displacement D<m would need matching letters and matching marker types
 // at every pair except possibly the first pair (where a square starts inside a block).
 for(int b=1;b<3;++b)for(int c=0;c<3;++c)if(c!=b){string w=d.e+tr(d.e,b)+tr(d.e,c);for(int u=0;u<m;++u)for(int z=1;z<m;++z)if(w.compare(u,z,w,u+z,z)==0){bool mismatch=false;for(int i=1;i<z;++i)mismatch|=((u+i)%m==r)!=((u+i+z)%m==r);assert(mismatch);}}
 vector<vector<int>> choice(m,d.C);choice[r]=d.A;
 vector<set<int>>pre(m+1),suf(m+1);pre[0].insert(0);suf[m].insert(0);
 for(int i=0;i<m;++i)for(int a:pre[i])for(int x:choice[i])if(a+x<=MAX)pre[i+1].insert(a+x);
 for(int i=m-1;i>=0;--i)for(int a:suf[i+1])for(int x:choice[i])if(a+x<=MAX)suf[i].insert(a+x);
 // Masks: exact possibilities for each letter at each offset of each total length.
 vector<vector<unsigned char>>mask(MAX+1);for(int l:pre[m])mask[l].resize(l);
 for(int i=0;i<m;++i)for(int x:choice[i]){auto w=tr(B.at(x),d.e[i]-'0');for(int a:pre[i])for(int b:suf[i+1]){int l=a+x+b;if(l>MAX)continue;assert(!mask[l].empty());for(int j=0;j<x;++j)mask[l][a+j]|=1u<<(w[j]-'0');}}
 int new_count=0;for(int l=69;l<MAX;++l)if(!covered[l]&&!mask[l].empty()&&!mask[l+1].empty())for(int j=0;j<l-1;++j)if(mask[l][j]==7&&mask[l][j+1]==7&&mask[l+1][j]==7&&mask[l+1][j+1]==7){covered[l]=true;++new_count;break;}
 cout<<"marker pattern "<<d.e<<" at "<<r<<": "<<new_count<<" new consecutive-length intervals PASS"<<endl;
}
void verify21(){const string e="000011110000111111111",c="010220122102201021012";vector<string>blocks;auto B=[&](int a,int b){string s;for(int r=0;r<21;++r)s+=char('0'+((e[r]=='0'?a:b)+c[r]-'0')%3);return s;};
 assert(B(0,1)=="010201202102012102120"&&B(0,2)=="010212012102120210201");for(int a=0;a<3;++a)for(int b=0;b<3;++b)if(a!=b)blocks.push_back(B(a,b));
 int sync=0;for(int a=0;a<3;++a)for(int b=0;b<3;++b)if(a!=b)for(int c=0;c<3;++c)if(b!=c){string s=B(a,b)+B(b,c);for(int i=1;i<21;++i)for(auto w:blocks){assert(s.substr(i,21)!=w);++sync;}}
 int local=0;string w;auto dfs=[&](auto&&self)->void{if(w.size()==6){string s;for(int i=0;i<5;++i)s+=B(w[i]-'0',w[i+1]-'0');assert(sf(s));++local;return;}for(char z='0';z<='2';++z){w+=z;if(sf(w))self(self);w.pop_back();}};dfs(dfs);assert(local==42&&sync==1440);cout<<"p=21 synchronization="<<sync<<" local="<<local<<" PASS"<<endl;
}
int main(){vector<string>all={"01210212021012021201210","012102120210201021201210","0121021202102012021201210","01210212021020121021201210","0121021201210","012102010212021012021201210","0121020102120210121021201210","01210201021201210212010201210","012102010212012102012021201210","0121021201020120210201021201210","01210212021020102101201021201210","012102010212021012102012021201210","0121020102120121020120212010201210","01210201021201210212021012021201210"};map<int,string>B;for(auto s:all)assert(B.emplace(s.size(),s).second);
 check_family({B.at(23),B.at(24),B.at(25),B.at(26)}); // published CHOR four
 vector<string>longs;for(int l=24;l<=35;++l)longs.push_back(B.at(l));check_family(longs); // analytic large R
 string H="012021201210201021012102012021012102120102012102120210",P;for(int i=1;i<(int)H.size();i+=3)P+=H[i];assert(H.size()==54&&P=="120102101210201021");check_family({H});check_family({tr(P,2)});
 verify21();vector<bool>covered(MAX);for(auto d:designs)verify_design(d,B,covered);for(int l=69;l<MAX;++l)assert(covered[l]);cout<<"all 246 consecutive-length intervals [69,315] covered PASS"<<endl;
}
